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
echo "NML build integration: testes aprovados."
