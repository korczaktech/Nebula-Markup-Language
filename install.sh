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
[[ "$REPO" =~ ^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ ]] || fail "repositório inválido: $REPO"
download_package(){
  local version="$1" url
  [[ "$version" == latest || "$version" =~ ^v?[0-9]+\.[0-9]+\.[0-9]+([.-][A-Za-z0-9.-]+)?$ ]] || fail "versão inválida: $version"
  if [[ "$version" == latest ]]; then
    url="https://github.com/$REPO/releases/latest/download/nml-linux-x86_64.tar.gz"
  else
    local tag="$version"
    [[ "$tag" == v* ]] || tag="v$tag"
    url="https://github.com/$REPO/releases/download/$tag/nml-linux-x86_64.tar.gz"
  fi
  curl -fsSL "$url" -o "$2" || fail "pacote nativo não publicado para $version."
  local base="${url%/*}"
  curl -fsSL "$base/SHA256SUMS" -o "$TMP/SHA256SUMS" || fail "checksum da release não encontrado."
  local expected
  expected="$(awk '$2 == "nml-linux-x86_64.tar.gz" { print $1 }' "$TMP/SHA256SUMS")"
  [[ -n "$expected" ]] || fail "checksum do pacote NML ausente."
  printf '%s  %s\n' "$expected" "$2" | sha256sum -c - >/dev/null || fail "checksum do pacote NML inválido."
}
[[ "$(uname -s)" == Linux ]] || fail "esta distribuição suporta Linux."
case "$(uname -m)" in x86_64|amd64) ;; *) fail "arquitetura não suportada: $(uname -m)";; esac
command -v curl >/dev/null 2>&1 || fail "curl não encontrado."
download_package "$VERSION" "$TMP/package.tar.gz"
tar -tzf "$TMP/package.tar.gz" > "$TMP/PACKAGE_CONTENTS" || fail "pacote compactado inválido."
grep -Fxq "nml/bin/nml" "$TMP/PACKAGE_CONTENTS" || fail "pacote inválido: binário NML ausente."
grep -Fxq "nml/bin/nsl" "$TMP/PACKAGE_CONTENTS" || fail "pacote inválido: NSL não está incluída."
grep -Fxq "nml/tools/build-app.sh" "$TMP/PACKAGE_CONTENTS" || fail "pacote inválido: builder NML ausente."
grep -Fxq "nml/tools/merge-style-ir.py" "$TMP/PACKAGE_CONTENTS" || fail "pacote inválido: mesclador Style-IR ausente."
tar -xzf "$TMP/package.tar.gz" -C "$TMP"
[[ -x "$TMP/nml/bin/nml" && -x "$TMP/nml/bin/nsl" && -x "$TMP/nml/tools/build-app.sh" && -f "$TMP/nml/tools/merge-style-ir.py" ]] || fail "arquivos do pacote estão incompletos."
env -i "$TMP/nml/bin/nml" help >/dev/null 2>&1 || fail "o binário NML não executa isoladamente."
env -i "$TMP/nml/bin/nsl" --version >/dev/null 2>&1 || fail "o binário NSL do pacote não executa isoladamente."
mkdir -p "$BIN_DIR" "$SHARE_DIR"
BACKUP="$DEST.previous"
rm -rf "$DEST.new" "$BACKUP"
mv "$TMP/nml" "$DEST.new"
if [[ -e "$DEST" ]]; then mv "$DEST" "$BACKUP"; fi
if ! mv "$DEST.new" "$DEST"; then
  [[ ! -e "$BACKUP" ]] || mv "$BACKUP" "$DEST"
  fail "não foi possível ativar a instalação nova."
fi
rm -rf "$BACKUP"
cat > "$BIN_DIR/nml" <<'LAUNCHER'
#!/usr/bin/env bash
set -Eeuo pipefail
NML_HOME="${NML_HOME:-@INSTALL_DIR@}"
NML_REPOSITORY="${NML_REPOSITORY:-@REPOSITORY@}"
case "${1:-}" in
  nsl) shift; exec "$NML_HOME/bin/nsl" "$@" ;;
  build) shift; NML_BIN="$NML_HOME/bin/nml" NSL_BIN="$NML_HOME/bin/nsl" exec "$NML_HOME/tools/build-app.sh" "$@" ;;
  preview)
    shift
    [[ $# -ge 4 ]] || { echo "Uso: nml preview <arquivo.nml> <arquivo.nslir|-> <largura> <altura> [saida.ppm]" >&2; exit 2; }
    NML_FILE="$1"; STYLE_IR="$2"; WIDTH="$3"; HEIGHT="$4"; OUTPUT="${5:-preview.ppm}"
    "$NML_HOME/bin/nml" render "$NML_FILE" "$STYLE_IR" "$WIDTH" "$HEIGHT" > "$OUTPUT"
    if command -v xdg-open >/dev/null 2>&1; then
      xdg-open "$OUTPUT" >/dev/null 2>&1 &
    else
      echo "[NML] preview salvo em $OUTPUT (instale xdg-utils para abrir automaticamente)."
    fi
    exit 0
    ;;
  help|--help|-h)
    "$NML_HOME/bin/nml" "$@"
    echo "Launcher: nml build <projeto.nsl> ... | nml preview <arquivo.nml> <arquivo.nslir|-> <largura> <altura> [saida.ppm]"
    exit 0
    ;;
  uninstall)
    rm -rf "$NML_HOME"
    rm -f -- "$0" "@BIN_DIR@/nsl"
    echo "[NML] desinstalação concluída."
    exit 0
    ;;
  update)
    VERSION="${2:-latest}"
    [[ "$VERSION" == latest || "$VERSION" =~ ^v?[0-9]+\.[0-9]+\.[0-9]+([.-][A-Za-z0-9.-]+)?$ ]] || { echo "[NML] versão inválida: $VERSION" >&2; exit 2; }
    TMP_UPDATE="$(mktemp -d)"
    trap 'rm -rf "$TMP_UPDATE"' EXIT
    if [[ "$VERSION" == latest ]]; then
      URL="https://github.com/$NML_REPOSITORY/releases/latest/download/nml-linux-x86_64.tar.gz"
    else
      TAG="$VERSION"; [[ "$TAG" == v* ]] || TAG="v$TAG"
      URL="https://github.com/$NML_REPOSITORY/releases/download/$TAG/nml-linux-x86_64.tar.gz"
    fi
    curl -fsSL "$URL" -o "$TMP_UPDATE/package.tar.gz"
    BASE="${URL%/*}"
    curl -fsSL "$BASE/SHA256SUMS" -o "$TMP_UPDATE/SHA256SUMS"
    EXPECTED="$(awk '$2 == "nml-linux-x86_64.tar.gz" { print $1 }' "$TMP_UPDATE/SHA256SUMS")"
    [[ -n "$EXPECTED" ]]
    printf '%s  %s\n' "$EXPECTED" "$TMP_UPDATE/package.tar.gz" | sha256sum -c - >/dev/null
    tar -tzf "$TMP_UPDATE/package.tar.gz" > "$TMP_UPDATE/PACKAGE_CONTENTS"
    grep -Fxq "nml/bin/nml" "$TMP_UPDATE/PACKAGE_CONTENTS"
    grep -Fxq "nml/bin/nsl" "$TMP_UPDATE/PACKAGE_CONTENTS"
    grep -Fxq "nml/tools/build-app.sh" "$TMP_UPDATE/PACKAGE_CONTENTS"
    grep -Fxq "nml/tools/merge-style-ir.py" "$TMP_UPDATE/PACKAGE_CONTENTS"
    tar -xzf "$TMP_UPDATE/package.tar.gz" -C "$TMP_UPDATE"
    test -x "$TMP_UPDATE/nml/bin/nml" && test -x "$TMP_UPDATE/nml/bin/nsl" && test -x "$TMP_UPDATE/nml/tools/build-app.sh" && test -f "$TMP_UPDATE/nml/tools/merge-style-ir.py"
    BACKUP="$NML_HOME.previous"
    rm -rf "$NML_HOME.new" "$BACKUP"
    mv "$TMP_UPDATE/nml" "$NML_HOME.new"
    if [[ -e "$NML_HOME" ]]; then mv "$NML_HOME" "$BACKUP"; fi
    if ! mv "$NML_HOME.new" "$NML_HOME"; then
      [[ ! -e "$BACKUP" ]] || mv "$BACKUP" "$NML_HOME"
      echo "[NML] não foi possível ativar a atualização." >&2
      exit 1
    fi
    rm -rf "$BACKUP"
    echo "[NML] atualização concluída."
    exit 0
    ;;
esac
exec "$NML_HOME/bin/nml" "$@"
LAUNCHER
sed -i -e "s|@INSTALL_DIR@|$DEST|g" -e "s|@BIN_DIR@|$BIN_DIR|g" -e "s|@REPOSITORY@|$REPO|g" "$BIN_DIR/nml"
chmod 0755 "$BIN_DIR/nml"
ln -sf "$DEST/bin/nsl" "$BIN_DIR/nsl"
echo "[NML] NML e NSL instaladas em $DEST"
echo "[NML] execução independente do Nebula."
case ":$PATH:" in *":$BIN_DIR:"*) ;; *) echo "Adicione ao PATH: export PATH=\"$BIN_DIR:\$PATH\"";; esac
