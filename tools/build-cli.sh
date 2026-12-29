#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
output="${1:-$root/build/nml}"
NEBULA_BIN="${NEBULA:-nebula}"
command -v "$NEBULA_BIN" >/dev/null 2>&1 || { echo "Nebula não encontrado: $NEBULA_BIN" >&2; exit 1; }
command -v cc >/dev/null 2>&1 || { echo "Compilador C (cc) não encontrado." >&2; exit 1; }
mkdir -p "$(dirname "$output")"
c_file="$(mktemp "${TMPDIR:-/tmp}/nml-cli-XXXXXX.c")"
trap 'rm -f "$c_file"' EXIT
(cd "$root" && "$NEBULA_BIN" check source/main.nbx)
(cd "$root" && "$NEBULA_BIN" emit-c source/main.nbx -o "$c_file" --no-opt)
cc -std=c11 -O2 "$c_file" -o "$output"
"$output" check "$root/testes/integration/fixtures/cli.nml" >/dev/null
printf 'NML CLI compilada: %s\n' "$output"
