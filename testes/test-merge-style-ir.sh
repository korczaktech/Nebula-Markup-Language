#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
FIXTURE="$ROOT/testes/fixtures/estilo_nsl_v2.ir"
python3 "$ROOT/tools/merge-style-ir.py" -o "$TMP/merged.nslir" "$FIXTURE"
grep -Fxq 'NSL-STYLE-IR|2|1|5' "$TMP/merged.nslir"
grep -Fxq 'X|END|13' "$TMP/merged.nslir"
sed 's/^X|END|13$/X|END|12/' "$FIXTURE" > "$TMP/bad-footer.nslir"
if python3 "$ROOT/tools/merge-style-ir.py" -o "$TMP/invalid.nslir" "$TMP/bad-footer.nslir" >/dev/null 2>&1; then
  echo "Style-IR com contagem de rodapé incorreta foi aceito." >&2
  exit 1
fi
sed 's/^P|1|/P|99|/' "$FIXTURE" > "$TMP/bad-node.nslir"
if python3 "$ROOT/tools/merge-style-ir.py" -o "$TMP/invalid.nslir" "$TMP/bad-node.nslir" >/dev/null 2>&1; then
  echo "Propriedade associada a nó inexistente foi aceita." >&2
  exit 1
fi
echo "NML Style-IR merger tests: 3 verificações aprovadas"
