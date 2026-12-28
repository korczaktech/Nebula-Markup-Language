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
tar -tzf "$TMP/demo.nmlapp" | grep -Fq './app.nml'
tar -tzf "$TMP/demo.nmlapp" | grep -Fq './app.nslir'
tar -tzf "$TMP/demo.nmlapp" | grep -Fq './manifest.json'
tar -tzf "$TMP/demo.nmlapp" | grep -Fq './preview.ppm'
mkdir -p "$TMP/unpacked"
tar -xzf "$TMP/demo.nmlapp" -C "$TMP/unpacked"
grep -Fxq 'P3' "$TMP/unpacked/preview.ppm"
grep -Fxq '255' "$TMP/unpacked/preview.ppm"
echo "NML build integration: testes aprovados."
