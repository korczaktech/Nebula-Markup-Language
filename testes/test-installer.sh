#!/bin/bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/package/nml/bin" "$TMP/package/nml/tools" "$TMP/mock-bin" "$TMP/home"
cat > "$TMP/package/nml/bin/nml" <<'NML'
#!/bin/bash
if [[ "${1:-}" == "help" ]]; then exit 0; fi
if [[ "${1:-}" == "render" ]]; then
  echo P3
  echo '1 1'
  echo 255
  echo '0 0 0'
  exit 0
fi
echo "NML native test: ${*:-help}"
NML
cat > "$TMP/package/nml/bin/nsl" <<'NSL'
#!/bin/bash
if [[ "${1:-}" == "--version" ]]; then echo "NSL 1.0.0"; exit 0; fi
echo "NSL native test: ${*:-help}"
NSL
cat > "$TMP/package/nml/tools/build-app.sh" <<'BUILD'
#!/bin/bash
set -euo pipefail
test -x "${NML_BIN:-}"
test -x "${NSL_BIN:-}"
echo "NML build test: ${*}"
BUILD
printf 'print("merge test")\n' > "$TMP/package/nml/tools/merge-style-ir.py"
chmod 0755 "$TMP/package/nml/bin/"* "$TMP/package/nml/tools/build-app.sh"
tar -czf "$TMP/package.tar.gz" -C "$TMP/package" nml
cat > "$TMP/mock-bin/curl" <<'CURL'
#!/bin/bash
set -euo pipefail
out=""
url=""
while (($#)); do
  if [[ "$1" == "-o" ]]; then out="$2"; shift 2;
  elif [[ "$1" == http* ]]; then url="$1"; shift;
  else shift; fi
done
if [[ "$url" == */SHA256SUMS ]]; then
  printf '%s  nml-linux-x86_64.tar.gz\n' "$(sha256sum "$MOCK_NML_PACKAGE" | awk '{print $1}')" > "$out"
else
  printf '%s' "$url" > "$MOCK_LAST_URL"
  cp "$MOCK_NML_PACKAGE" "$out"
fi
CURL
chmod 0755 "$TMP/mock-bin/curl"
cat > "$TMP/mock-bin/xdg-open" <<'OPEN'
#!/bin/bash
printf '%s' "$1" > "$OPENED_PREVIEW"
OPEN
chmod 0755 "$TMP/mock-bin/xdg-open"
export MOCK_NML_PACKAGE="$TMP/package.tar.gz"
export MOCK_LAST_URL="$TMP/last-url.txt"
export NML_REPOSITORY="test-owner/test-repo"
export OPENED_PREVIEW="$TMP/opened-preview.txt"
export HOME="$TMP/home"
export NML_PREFIX="$HOME/.local"
export PATH="$TMP/mock-bin:/usr/bin:/bin"
bash "$ROOT/install.sh"
unset NML_REPOSITORY
"$HOME/.local/bin/nml" --version | grep -Fq "NML native test"
"$HOME/.local/bin/nml" build demo.nml tema.nsl cartao demo.nmlapp | grep -Fq "NML build test"
"$HOME/.local/bin/nml" preview app.nml - 640 480 "$TMP/preview.ppm"
grep -Fxq "P3" "$TMP/preview.ppm"
for attempt in {1..20}; do [[ -f "$OPENED_PREVIEW" ]] && break; sleep 0.1; done
test "$(cat "$OPENED_PREVIEW")" = "$TMP/preview.ppm"
"$HOME/.local/bin/nml" nsl --version | grep -Fq "NSL 1.0.0"
"$HOME/.local/bin/nml" update
grep -Fq "github.com/test-owner/test-repo/releases/latest/download/nml-linux-x86_64.tar.gz" "$MOCK_LAST_URL"
"$HOME/.local/bin/nml" nsl --version | grep -Fq "NSL 1.0.0"
"$HOME/.local/bin/nml" uninstall
test ! -e "$HOME/.local/bin/nml"
test ! -e "$HOME/.local/share/nml"
echo "NML installer tests: 7 verificações aprovadas"
