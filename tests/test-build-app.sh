#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
NML_BIN="${NML_BIN:-nml}"
NSL_BIN="${NSL_BIN:-nsl}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
bash "$ROOT/tools/build-app.sh" \
  "$ROOT/tests/integration/fixtures/cli.nml" \
  "${NSL_FIXTURE:-$ROOT/external/NSL/tests/fixtures/app.nsl}" \
  cartao "$TMP/demo.nmlapp" - 800 600 paisagem 1000
tar -tzf "$TMP/demo.nmlapp" > "$TMP/contents"
grep -Fq './app.nml' "$TMP/contents"
grep -Fq './components.nml' "$TMP/contents"
grep -Fq './assets/logo.svg' "$TMP/contents"
grep -Fq './app.nslir' "$TMP/contents"
grep -Fq './app.nsl' "$TMP/contents"
grep -Fq './base.nsl' "$TMP/contents"
grep -Fq './manifest.json' "$TMP/contents"
grep -Fq './preview.ppm' "$TMP/contents"
mkdir -p "$TMP/unpacked"
tar -xzf "$TMP/demo.nmlapp" -C "$TMP/unpacked"
grep -Fxq 'P3' "$TMP/unpacked/preview.ppm"
grep -Fxq '255' "$TMP/unpacked/preview.ppm"
grep -Fq '49 87 213' "$TMP/unpacked/preview.ppm"
python3 - "$TMP/unpacked/manifest.json" <<'PY'
import json, sys
from pathlib import Path
manifest = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
assert manifest["style_ir_version"] == 2
assert manifest["nsl"] == "app.nsl"
assert manifest["styled_elements"] == 2
PY
mkdir -p "$TMP/project"
python3 - "$ROOT/tests/integration/fixtures/cli.nml" "$TMP/project/app.nml" <<'PY'
import sys
from pathlib import Path
source = Path(sys.argv[1]).read_text(encoding="utf-8")
needle = "nml raiz(aplicacao): {"
import_node = """nml raiz(aplicacao): {
    importar(componentes): {
        arquivo: "components.nml";
        como: componentes;
    };
"""
if needle not in source:
    raise SystemExit("raiz NML de fixture não encontrada")
Path(sys.argv[2]).write_text(source.replace(needle, import_node, 1), encoding="utf-8")
PY
cat > "$TMP/project/components.nml" <<'NML'
nml raiz(componentes): {
    recurso(icone): {
        caminho: "assets/component.svg";
    };
};
NML
if ! (cd "$TMP/project" && "$NML_BIN" elements app.nml) > "$TMP/project/elements.txt"; then
  cat "$TMP/project/elements.txt" >&2
  echo "Falha ao enumerar elementos NML com importação." >&2
  exit 1
fi
if grep -q '|importar|' "$TMP/project/elements.txt"; then
  echo "Diretiva importar foi exposta como elemento visual." >&2
  exit 1
fi
cp "${NSL_FIXTURE:-$ROOT/external/NSL/tests/fixtures/app.nsl}" "$TMP/project/theme.nsl"
mkdir -p "$TMP/project/assets"
cp "$ROOT/tests/integration/fixtures/assets/logo.svg" "$TMP/project/assets/logo.svg"
cp "$ROOT/tests/integration/fixtures/assets/component.svg" "$TMP/project/assets/component.svg"
cat > "$TMP/project/rules.nsl" <<'RULES'
nsl visual(regras): {
    regra(titulo-principal, @texto.titulo): {
        fundo: "#3157D5";
    };
};
RULES
cp "$(dirname "${NSL_FIXTURE:-$ROOT/external/NSL/tests/fixtures/app.nsl}")/base.nsl" "$TMP/project/base.nsl"
cp "$(dirname "${NSL_FIXTURE:-$ROOT/external/NSL/tests/fixtures/app.nsl}")/alt.nsl" "$TMP/project/alt.nsl"
cat > "$TMP/project/project.nsl" <<'MANIFEST'
nsl programa-base(teste): {
    arquivo(unico): "app.nml";
    visual(claro): "theme.nsl";
    visual(escuro): "alt.nsl";
    visual(regras): "rules.nsl";
    versao(unico): 2.0;
};
MANIFEST
bash "$ROOT/tools/build-app.sh" \
  "$TMP/project/project.nsl" - "$TMP/manifest.nmlapp" - 800 600 paisagem 1000
mkdir -p "$TMP/manifest-unpacked"
tar -xzf "$TMP/manifest.nmlapp" -C "$TMP/manifest-unpacked"
test -f "$TMP/manifest-unpacked/project.nsl"
test -f "$TMP/manifest-unpacked/components.nml"
test -f "$TMP/manifest-unpacked/theme.nsl"
test -f "$TMP/manifest-unpacked/alt.nsl"
test -f "$TMP/manifest-unpacked/rules.nsl"
test -f "$TMP/manifest-unpacked/base.nsl"
python3 - "$TMP/manifest-unpacked/manifest.json" <<'PY'
import json, sys
from pathlib import Path
manifest = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
assert manifest["nml"] == "app.nml"
assert set(manifest["nml_files"]) == {"app.nml", "components.nml"}
assert manifest["project_manifest"] == "project.nsl"
assert set(manifest["visual_files"]) == {"theme.nsl", "alt.nsl", "rules.nsl"}
assert manifest["style_ir_version"] == 2
assert set(manifest["resources"]) == {"assets/logo.svg", "assets/component.svg"}
assert manifest["styled_elements"] == 1
PY
grep -Fq '#3157D5' "$TMP/manifest-unpacked/app.nslir"
grep -Fxq 'P3' "$TMP/manifest-unpacked/preview.ppm"
echo "NML build integration: testes aprovados."
