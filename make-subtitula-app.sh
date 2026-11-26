#!/usr/bin/env bash
# ============================================================
#  Subtitula — instalador para macOS en un solo comando
#
#      bash make-subtitula-app.sh
#
#  Descarga Subtitula.app, la deja instalada en Aplicaciones
#  y quita la cuarentena para que no pida permisos extra.
#  (También puedes hacerlo a mano: descarga el ZIP, descomprime
#  y arrastra la app a Aplicaciones.)
# ============================================================
set -euo pipefail

URL="https://preview-chat-88eae8a8-cd1b-4de4-9937-f9cc534f76bf.space-z.ai/Subtitula-mac.zip"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

command -v curl >/dev/null || { echo "Necesitas curl (viene de serie en macOS)."; exit 1; }
command -v unzip >/dev/null || { echo "Necesitas unzip (viene de serie en macOS)."; exit 1; }

echo "↓  Descargando Subtitula..."
curl -fsSL "$URL" -o "$TMP/subtitula.zip"

echo "…  Descomprimiendo..."
unzip -q "$TMP/subtitula.zip" -d "$TMP"

APP="$TMP/Subtitula.app"
if [ ! -d "$APP" ]; then
  echo "✗  El ZIP no contiene Subtitula.app. Descarga el ZIP a mano desde el README."
  exit 1
fi

DEST="/Applications/Subtitula.app"
TARGET_DIR="/Applications"

# Si no se puede escribir en /Applications, usa ~/Applications
if [ ! -w "/Applications" ]; then
  TARGET_DIR="$HOME/Applications"
  DEST="$TARGET_DIR/Subtitula.app"
  mkdir -p "$TARGET_DIR"
  echo "i  Sin permisos para /Applications: se instalará en $TARGET_DIR"
fi

echo "…  Instalando en $TARGET_DIR..."
rm -rf "$DEST"
cp -R "$APP" "$DEST"
xattr -dr com.apple.quarantine "$DEST" 2>/dev/null || true
chmod +x "$DEST/Contents/MacOS/Subtitula" 2>/dev/null || true

echo ""
echo "✓  Subtitula instalada en:"
echo "     $DEST"
echo ""
echo "   Ábrela desde Spotlight o Launchpad."
echo "   La primera vez: clic derecho sobre la app → Abrir → Abrir"
echo "   (normal: la app no está firmada por el App Store)."
echo ""
