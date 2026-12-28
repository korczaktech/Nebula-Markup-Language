#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
output="${1:-$root/build/nml}"
command -v nebula >/dev/null 2>&1 || { echo "Nebula não encontrado no PATH." >&2; exit 1; }
command -v cc >/dev/null 2>&1 || { echo "Compilador C (cc) não encontrado." >&2; exit 1; }
mkdir -p "$(dirname "$output")"
c_file="$(mktemp "${TMPDIR:-/tmp}/nml-cli-XXXXXX.c")"
trap 'rm -f "$c_file"' EXIT
(cd "$root" && nebula check source/main.nbx)
(cd "$root" && nebula emit-c source/main.nbx -o "$c_file")
cc -std=c11 -O2 "$c_file" -o "$output"
"$output" check "$root/tests/integration/fixtures/cli.nml" >/dev/null
printf 'NML CLI compilada: %s\n' "$output"
