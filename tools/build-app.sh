#!/usr/bin/env bash
set -Eeuo pipefail

usage() {
  cat <<'EOF'
Uso:
  nml build <projeto.nsl> <estilo> <saida.nmlapp> [tema] [largura] [altura] [orientacao] [densidade]
  nml build <app.nml> <visual.nsl> <estilo> <saida.nmlapp> [tema] [largura] [altura] [orientacao] [densidade]

A primeira forma usa o manifesto programa-base e descobre arquivos NML,
arquivos visuais e módulos NSL importados. A segunda é a forma direta.
EOF
}

if [[ ${1:-} == "-h" || ${1:-} == "--help" ]]; then
  usage
  exit 0
fi

mode="direct"
if [[ ${1:-} == *.nsl && ${2:-} != *.nsl ]]; then
  mode="manifest"
  if [[ $# -lt 3 || $# -gt 8 ]]; then usage; exit 2; fi
  project_manifest="$(realpath "$1")"
  style_name="$2"
  output="$3"
  theme="${4:--}"
  width="${5:-1280}"
  height="${6:-800}"
  orientation="${7:-paisagem}"
  density="${8:-1000}"
  style_input="$project_manifest"
  project_root="$(dirname "$project_manifest")"
  app_source_root="$project_root"
else
  if [[ $# -lt 4 || $# -gt 9 ]]; then usage; exit 2; fi
  app="$(realpath "$1")"
  styles="$(realpath "$2")"
  style_name="$3"
  output="$4"
  theme="${5:--}"
  width="${6:-1280}"
  height="${7:-800}"
  orientation="${8:-paisagem}"
  density="${9:-1000}"
  style_input="$styles"
  project_root="$(dirname "$styles")"
fi

NML_BIN="${NML_BIN:-nml}"
NSL_BIN="${NSL_BIN:-nsl}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
MERGER="$ROOT/tools/merge-style-ir.py"

command -v "$NML_BIN" >/dev/null 2>&1 || { echo "NML não encontrado: $NML_BIN" >&2; exit 127; }
command -v "$NSL_BIN" >/dev/null 2>&1 || { echo "NSL não encontrado: $NSL_BIN" >&2; exit 127; }
command -v python3 >/dev/null 2>&1 || { echo "Python 3 é necessário para mesclar Style-IR." >&2; exit 127; }
command -v tar >/dev/null 2>&1 || { echo "tar não encontrado." >&2; exit 127; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/ir" "$tmp/package"
: > "$tmp/application-files.txt"
: > "$tmp/visual-files.txt"
: > "$tmp/resource-files.txt"
: > "$tmp/copied-files.txt"

copy_file_from_root() {
  local source="$1"
  local root="$2"
  local category="$3"
  source="$(realpath "$source")"
  root="$(realpath "$root")"
  case "$source" in
    "$root"/*) ;;
    *) echo "Arquivo do projeto fora da raiz autorizada: $source" >&2; return 1 ;;
  esac
  local relative="$(realpath --relative-to="$root" "$source")"
  if grep -Fxq "$relative" "$tmp/copied-files.txt"; then return 0; fi
  mkdir -p "$tmp/package/$(dirname "$relative")"
  cp "$source" "$tmp/package/$relative"
  printf '%s\n' "$relative" >> "$tmp/copied-files.txt"
  if [[ "$category" == "application" ]]; then
    printf '%s\n' "$relative" >> "$tmp/application-files.txt"
  elif [[ "$category" == "visual" ]]; then
    printf '%s\n' "$relative" >> "$tmp/visual-files.txt"
  elif [[ "$category" == "resource" ]]; then
    printf '%s\n' "$relative" >> "$tmp/resource-files.txt"
  fi
}

copy_project_file() {
  copy_file_from_root "$1" "$project_root" "$2"
}

if [[ "$mode" == "manifest" ]]; then
  if ! "$NSL_BIN" project-info "$project_manifest" > "$tmp/project-info.txt"; then
    cat "$tmp/project-info.txt" >&2
    echo "NSL não conseguiu interpretar o manifesto programa-base: $project_manifest" >&2
    exit 1
  fi
  mapfile -t application_paths < <(sed -n 's/^NSL-APPLICATION|//p' "$tmp/project-info.txt")
  [[ ${#application_paths[@]} -gt 0 ]] || { echo "Manifesto NSL não declarou arquivo de aplicação." >&2; exit 1; }
  for source in "${application_paths[@]}"; do
    [[ "$source" == /* ]] || source="$project_root/$source"
    copy_project_file "$source" application
  done
  while IFS= read -r -d '' source; do
    copy_project_file "$source" application
  done < <(find "$project_root" -type f -name '*.nml' -not -path '*/.git/*' -not -path '*/build/*' -not -path '*/dist/*' -print0)
  app_entry="$(head -n 1 "$tmp/application-files.txt")"
  app="$project_root/$app_entry"
  mapfile -t visual_paths < <(sed -n 's/^NSL-VISUAL|//p' "$tmp/project-info.txt")
  for source in "${visual_paths[@]}"; do
    [[ "$source" == /* ]] || source="$project_root/$source"
    copy_project_file "$source" visual
  done
  mapfile -t dependency_paths < <(sed -n 's/^NSL-DEPENDENCY|//p' "$tmp/project-info.txt")
  for source in "${dependency_paths[@]}"; do
    [[ "$source" == /* ]] || source="$project_root/$source"
    copy_project_file "$source" module
  done
  copy_project_file "$project_manifest" project
  nsl_entry="$(basename "$project_manifest")"
  project_entry="$nsl_entry"
else
  app_source_root="$(dirname "$app")"
  app_root="$app_source_root"
  app_entry="app.nml"
  if [[ -z "${styles_root:-}" ]]; then styles_root="$(dirname "$style_input")"; fi
  project_root="$styles_root"
  mkdir -p "$tmp/package"
  cp "$app" "$tmp/package/$app_entry"
  printf '%s\n' "$app_entry" >> "$tmp/application-files.txt"
  printf '%s\n' "$app_entry" >> "$tmp/copied-files.txt"
  while IFS= read -r -d '' source; do
    [[ "$(realpath "$source")" == "$app" ]] && continue
    copy_file_from_root "$source" "$app_source_root" application
  done < <(find "$app_source_root" -type f -name '*.nml' -not -path '*/.git/*' -not -path '*/build/*' -not -path '*/dist/*' -print0)
  copy_project_file "$style_input" visual
  "$NSL_BIN" dependencies "$style_input" > "$tmp/dependencies.txt"
  mapfile -t dependency_paths < <(sed -n 's/^NSL-DEPENDENCY|//p' "$tmp/dependencies.txt")
  for source in "${dependency_paths[@]}"; do
    [[ "$source" == /* ]] || source="$project_root/$source"
    copy_project_file "$source" module
  done
  nsl_entry="$(realpath --relative-to="$project_root" "$style_input")"
  project_entry=""
fi

[[ -n "$app" && -f "$app" ]] || { echo "Arquivo NML de entrada não encontrado." >&2; exit 1; }

app_root="$project_root"
if [[ "$mode" == "direct" ]]; then app_root="$(dirname "$app")"; fi

"$NSL_BIN" check "$style_input"

(
  cd "$app_root"
  "$NML_BIN" check "$app"
)

mapfile -t resource_rows < <(cd "$app_root" && "$NML_BIN" resources "$app")
for row in "${resource_rows[@]}"; do
  IFS='|' read -r marker owner_file resource_path <<<"$row"
  [[ "$marker" == "NML-RESOURCE" && -n "$owner_file" && -n "$resource_path" ]] || {
    echo "Recurso NML inválido: $row" >&2
    exit 1
  }
  [[ "$owner_file" == /* ]] || owner_file="$app_root/$owner_file"
  resource_source="$(dirname "$owner_file")/$resource_path"
  if [[ "$mode" == "manifest" ]]; then
    copy_project_file "$resource_source" resource
  else
    copy_file_from_root "$resource_source" "$app_source_root" resource
  fi
done

mapfile -t elements < <(cd "$app_root" && "$NML_BIN" elements "$app" | sed -n 's/^NML-ELEMENT|/NML-ELEMENT|/p')
[[ ${#elements[@]} -gt 0 ]] || { echo "NML não exportou elementos visuais." >&2; exit 1; }

ir_files=()
compiled=0
for row in "${elements[@]}"; do
  IFS='|' read -r marker id tag name <<<"$row"
  [[ "$marker" == "NML-ELEMENT" && "$id" =~ ^[1-9][0-9]*$ && -n "$tag" ]] || {
    echo "Binding NML inválido: $row" >&2
    exit 1
  }
  reference="-"
  [[ -n "$name" ]] && reference="@$tag.$name"
  ir="$tmp/ir/$id.nslir"
  log="$tmp/ir/$id.log"
  if "$NSL_BIN" compile "$style_input" "$style_name" "$id" "$tag" "$reference" "$theme" \
      "$width" "$height" "$orientation" "$density" >"$ir" 2>"$log"; then
    if grep -q '^NSL-STYLE-IR|2|' "$ir"; then
      ir_files+=("$ir")
      compiled=$((compiled + 1))
    else
      echo "NSL não produziu Style-IR v2 para $tag/$name." >&2
      cat "$log" >&2
      exit 1
    fi
  else
    if grep -q 'nenhuma propriedade visual foi resolvida' "$log" || grep -q 'nenhuma propriedade visual foi resolvida' "$ir"; then
      echo "Sem estilo aplicável: $tag/$name (ID $id)." >&2
      continue
    fi
    cat "$log" >&2
    cat "$ir" >&2
    exit 1
  fi
done

[[ "$compiled" -gt 0 ]] || {
  echo "Nenhum estilo foi aplicado. Verifique o nome do estilo e os seletores NSL." >&2
  exit 1
}

python3 "$MERGER" -o "$tmp/package/app.nslir" "${ir_files[@]}"
if ! (
  cd "$app_root"
  "$NML_BIN" style-check "$app" "$tmp/package/app.nslir"
) > "$tmp/style-check.log" 2>&1; then
  echo "Falha na validação do Style-IR da aplicação." >&2
  cat "$tmp/style-check.log" >&2
  exit 1
fi
if ! (
  cd "$app_root"
  "$NML_BIN" render "$app" "$tmp/package/app.nslir" "$width" "$height"
) > "$tmp/package/preview.ppm" 2> "$tmp/render.stderr"; then
  echo "Falha ao renderizar a prévia NML ($width x $height)." >&2
  cat "$tmp/render.stderr" >&2
  cat "$tmp/package/preview.ppm" >&2
  exit 1
fi
if ! grep -q '^P3

python3 - "$tmp/package/manifest.json" "$style_name" "$theme" "$width" "$height" "$orientation" "$density" "$compiled" "$app_entry" "$nsl_entry" "$project_entry" "$tmp/application-files.txt" "$tmp/visual-files.txt" "$tmp/resource-files.txt" <<'PY'
import json, sys
from pathlib import Path
target, style, theme, width, height, orientation, density, count, nml_entry, nsl_entry, project_entry, app_file, visual_file, resource_file = sys.argv[1:]
read_list = lambda path: Path(path).read_text(encoding="utf-8").splitlines()
Path(target).write_text(json.dumps({
  "format": "NML-APP",
  "version": 1,
  "nml": nml_entry,
  "nml_files": read_list(app_file),
  "project_manifest": project_entry or None,
  "nsl": nsl_entry,
  "visual_files": read_list(visual_file),
  "resources": read_list(resource_file),
  "style_ir": "app.nslir",
  "style_ir_version": 2,
  "default_style": style,
  "theme": None if theme == "-" else theme,
  "viewport": {
    "width": int(width),
    "height": int(height),
    "orientation": orientation,
    "density_milli": int(density)
  },
  "styled_elements": int(count)
}, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
PY

mkdir -p "$(dirname "$output")"
tar -czf "$output" -C "$tmp/package" .
echo "NML: aplicação compilada e validada: $output ($compiled elemento(s) estilizado(s))."
 "$tmp/package/preview.ppm"; then
  echo "O renderizador NML não produziu um arquivo PPM válido." >&2
  head -n 8 "$tmp/package/preview.ppm" >&2
  exit 1
fi

python3 - "$tmp/package/manifest.json" "$style_name" "$theme" "$width" "$height" "$orientation" "$density" "$compiled" "$app_entry" "$nsl_entry" "$project_entry" "$tmp/application-files.txt" "$tmp/visual-files.txt" "$tmp/resource-files.txt" <<'PY'
import json, sys
from pathlib import Path
target, style, theme, width, height, orientation, density, count, nml_entry, nsl_entry, project_entry, app_file, visual_file, resource_file = sys.argv[1:]
read_list = lambda path: Path(path).read_text(encoding="utf-8").splitlines()
Path(target).write_text(json.dumps({
  "format": "NML-APP",
  "version": 1,
  "nml": nml_entry,
  "nml_files": read_list(app_file),
  "project_manifest": project_entry or None,
  "nsl": nsl_entry,
  "visual_files": read_list(visual_file),
  "resources": read_list(resource_file),
  "style_ir": "app.nslir",
  "style_ir_version": 2,
  "default_style": style,
  "theme": None if theme == "-" else theme,
  "viewport": {
    "width": int(width),
    "height": int(height),
    "orientation": orientation,
    "density_milli": int(density)
  },
  "styled_elements": int(count)
}, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
PY

mkdir -p "$(dirname "$output")"
tar -czf "$output" -C "$tmp/package" .
echo "NML: aplicação compilada e validada: $output ($compiled elemento(s) estilizado(s))."
