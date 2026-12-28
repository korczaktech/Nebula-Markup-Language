#!/usr/bin/env bash
set -Eeuo pipefail

usage() {
  cat <<'EOF'
Uso:
  nml build <app.nml> <tema.nsl> <estilo> <saida.nmlapp> [tema] [largura] [altura] [orientacao] [densidade]

Compila o NML, solicita ao NSL uma Style-IR v2 para cada elemento e empacota
fontes + Style-IR validada em um artefato .nmlapp independente dos compiladores.
EOF
}

if [[ ${1:-} == "-h" || ${1:-} == "--help" || $# -lt 4 || $# -gt 9 ]]; then
  usage
  [[ ${1:-} == "-h" || ${1:-} == "--help" ]] && exit 0
  exit 2
fi

app="$(realpath "$1")"
styles="$(realpath "$2")"
style_name="$3"
output="$4"
theme="${5:--}"
width="${6:-1280}"
height="${7:-800}"
orientation="${8:-paisagem}"
density="${9:-1000}"
NML_BIN="${NML_BIN:-nml}"
NSL_BIN="${NSL_BIN:-nsl}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
MERGER="$ROOT/tools/merge-style-ir.py"

command -v "$NML_BIN" >/dev/null 2>&1 || { echo "NML não encontrado: $NML_BIN" >&2; exit 127; }
command -v "$NSL_BIN" >/dev/null 2>&1 || { echo "NSL não encontrado: $NSL_BIN" >&2; exit 127; }
command -v python3 >/dev/null 2>&1 || { echo "Python 3 é necessário para mesclar Style-IR." >&2; exit 127; }
command -v tar >/dev/null 2>&1 || { echo "tar não encontrado." >&2; exit 127; }

"$NML_BIN" check "$app"
"$NSL_BIN" check "$styles"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/ir" "$tmp/package"
mapfile -t elements < <("$NML_BIN" elements "$app" | sed -n 's/^NML-ELEMENT|/NML-ELEMENT|/p')
[[ ${#elements[@]} -gt 0 ]] || { echo "NML não exportou elementos visuais." >&2; exit 1; }

ir_files=()
compiled=0
for row in "${elements[@]}"; do
  IFS='|' read -r marker id tag name <<<"$row"
  [[ "$marker" == "NML-ELEMENT" && "$id" =~ ^[1-9][0-9]*$ && -n "$tag" ]] || {
    echo "Binding NML inválido: $row" >&2; exit 1;
  }
  reference="-"
  [[ -n "$name" ]] && reference="@$tag.$name"
  ir="$tmp/ir/$id.nslir"
  log="$tmp/ir/$id.log"
  if "$NSL_BIN" compile "$styles" "$style_name" "$id" "$tag" "$reference" "$theme" \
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

[[ "$compiled" -gt 0 ]] || { echo "Nenhum estilo foi aplicado. Verifique o nome do estilo e os seletores NSL." >&2; exit 1; }
python3 "$MERGER" -o "$tmp/package/app.nslir" "${ir_files[@]}"
"$NML_BIN" style-check "$app" "$tmp/package/app.nslir"
"$NML_BIN" render "$app" "$tmp/package/app.nslir" "$width" "$height" > "$tmp/package/preview.ppm"
grep -q '^P3cp "$styles" "$tmp/package/theme.nsl"
python3 - "$tmp/package/manifest.json" "$style_name" "$theme" "$width" "$height" "$orientation" "$density" "$compiled" <<'PY'
import json, sys
from pathlib import Path
target, style, theme, width, height, orientation, density, count = sys.argv[1:]
Path(target).write_text(json.dumps({
  "format": "NML-APP",
  "version": 1,
  "nml": "app.nml",
  "nsl": "theme.nsl",
  "style_ir": "app.nslir",
  "style_ir_version": 2,
  "default_style": style,
  "theme": None if theme == "-" else theme,
  "viewport": {"width": int(width), "height": int(height), "orientation": orientation, "density_milli": int(density)},
  "styled_elements": int(count)
}, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
PY
mkdir -p "$(dirname "$output")"
tar -czf "$output" -C "$tmp/package" .
echo "NML: aplicação compilada e validada: $output ($compiled elemento(s) estilizado(s))."
 "$tmp/package/preview.ppm"

cp "$app" "$tmp/package/app.nml"
cp "$styles" "$tmp/package/theme.nsl"
python3 - "$tmp/package/manifest.json" "$style_name" "$theme" "$width" "$height" "$orientation" "$density" "$compiled" <<'PY'
import json, sys
from pathlib import Path
target, style, theme, width, height, orientation, density, count = sys.argv[1:]
Path(target).write_text(json.dumps({
  "format": "NML-APP",
  "version": 1,
  "nml": "app.nml",
  "nsl": "theme.nsl",
  "style_ir": "app.nslir",
  "style_ir_version": 2,
  "default_style": style,
  "theme": None if theme == "-" else theme,
  "viewport": {"width": int(width), "height": int(height), "orientation": orientation, "density_milli": int(density)},
  "styled_elements": int(count)
}, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
PY
mkdir -p "$(dirname "$output")"
tar -czf "$output" -C "$tmp/package" .
echo "NML: aplicação compilada e validada: $output ($compiled elemento(s) estilizado(s))."
