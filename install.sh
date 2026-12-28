#!/usr/bin/env bash
set -Eeuo pipefail
REPO="${NML_REPOSITORY:-korczaktech/Nebula-Markup-Language}"
VERSION="${NML_VERSION:-latest}"
PREFIX="${NML_PREFIX:-$HOME/.local}"
BIN_DIR="${NML_BIN_DIR:-$PREFIX/bin}"
SHARE_DIR="${NML_SHARE_DIR:-$PREFIX/share}"
DEST="$SHARE_DIR/nml"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
fail(){ echo "[NML] erro: $*" >&2; exit 1; }
[[ "$(uname -s)" == Linux ]] || fail "esta distribuição suporta Linux."
case "$(uname -m)" in x86_64|amd64) ;; *) fail "arquitetura não suportada: $(uname -m)";; esac
command -v curl >/dev/null 2>&1 || fail "curl não encontrado."
ASSET="nml-linux-x86_64.tar.gz"
if [[ "$VERSION" == latest ]]; then
  URL="https://github.com/$REPO/releases/latest/download/$ASSET"
else
  URL="https://github.com/$REPO/releases/download/${VERSION}/$ASSET"
fi
curl -fsSL "$URL" -o "$TMP/package.tar.gz" || fail "pacote nativo não publicado para a versão $VERSION."
tar -tzf "$TMP/package.tar.gz" | grep -Fxq "nml/bin/nml" || fail "pacote inválido: binário NML ausente."
tar -tzf "$TMP/package.tar.gz" | grep -Fxq "nml/bin/nsl" || fail "pacote inválido: NSL não está incluída."
tar -xzf "$TMP/package.tar.gz" -C "$TMP"
[[ -x "$TMP/nml/bin/nml" && -x "$TMP/nml/bin/nsl" ]] || fail "binários do pacote estão incompletos."
"$TMP/nml/bin/nml" --version >/dev/null 2>&1 || true
mkdir -p "$BIN_DIR" "$SHARE_DIR"
rm -rf "$DEST.new"
mv "$TMP/nml" "$DEST.new"
rm -rf "$DEST"
mv "$DEST.new" "$DEST"
cat > "$BIN_DIR/nml" <<LAUNCHER
#!/usr/bin/env bash
set -Eeuo pipefail
NML_HOME="${NML_HOME:-$DEST}"
if [[ "${1:-}" == "nsl" ]]; then shift; exec "\$NML_HOME/bin/nsl" "\$@"; fi
exec "\$NML_HOME/bin/nml" "\$@"
LAUNCHER
chmod 0755 "$BIN_DIR/nml"
ln -sf "$DEST/bin/nsl" "$BIN_DIR/nsl"
echo "[NML] pacote instalado em $DEST"
echo "[NML] NML e NSL estão disponíveis sem instalar Nebula."
case ":$PATH:" in *":$BIN_DIR:"*) ;; *) echo "Adicione ao PATH: export PATH=\"$BIN_DIR:\$PATH\"";; esac
