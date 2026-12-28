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
grep -Fq './manifest.json' "$TMP/contents"
grep -Fq './preview.ppm' "$TMP/contents"
mkdir -p "$TMP/unpacked"
tar -xzf "$TMP/demo.nmlapp" -C "$TMP/unpacked"
grep -Fxq 'P3' "$TMP/unpacked/preview.ppm"
grep -Fxq '255' "$TMP/unpacked/preview.ppm"
echo "NML build integration: testes aprovados."
