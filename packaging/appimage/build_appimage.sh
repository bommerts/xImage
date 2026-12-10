#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:-1.4.12}"
BINARY_PATH="${2:-build/ximage}"
ARCH="${3:-$(uname -m)}"
OUT_DIR="${4:-dist}"

if [ ! -f "$BINARY_PATH" ]; then
    echo "ERROR: Binary not found at '$BINARY_PATH'. Build ximage first." >&2
    exit 1
fi

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

APPDIR="$STAGE/xImage.AppDir"
mkdir -p \
    "$APPDIR/usr/bin" \
    "$APPDIR/usr/share/applications" \
    "$APPDIR/usr/share/icons/hicolor/256x256/apps" \
    "$APPDIR/usr/share/icons/hicolor/scalable/apps"

install -m 0755 "$BINARY_PATH" "$APPDIR/usr/bin/ximage"
strip --strip-unneeded "$APPDIR/usr/bin/ximage" 2>/dev/null || true

sed 's|^Exec=/usr/bin/ximage|Exec=ximage|' packaging/debian/ximage.desktop > "$APPDIR/ximage.desktop"
cp "$APPDIR/ximage.desktop" "$APPDIR/usr/share/applications/ximage.desktop"

install -m 0644 assets/ximage-icon-256.png "$APPDIR/ximage.png"
install -m 0644 assets/ximage-icon-256.png "$APPDIR/.DirIcon"
install -m 0644 assets/ximage-icon-256.png "$APPDIR/usr/share/icons/hicolor/256x256/apps/ximage.png"
install -m 0644 packaging/debian/ximage.svg "$APPDIR/usr/share/icons/hicolor/scalable/apps/ximage.svg"

cat > "$APPDIR/AppRun" <<'EOF'
#!/bin/sh
HERE="$(dirname "$(readlink -f "$0")")"
exec "$HERE/usr/bin/ximage" "$@"
EOF
chmod 0755 "$APPDIR/AppRun"

APPIMAGETOOL="$STAGE/appimagetool"
TOOL_URL="https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-${ARCH}.AppImage"
curl -fsSL -o "$APPIMAGETOOL" "$TOOL_URL"
chmod 0755 "$APPIMAGETOOL"

mkdir -p "$OUT_DIR"
OUT_FILE="$OUT_DIR/xImage-${VERSION}-${ARCH}.AppImage"
rm -f "$OUT_FILE"

ARCH="$ARCH" "$APPIMAGETOOL" --appimage-extract-and-run "$APPDIR" "$OUT_FILE"
chmod 0755 "$OUT_FILE"

echo "Built AppImage: $OUT_FILE"
ls -lh "$OUT_FILE"
"$OUT_FILE" --appimage-extract-and-run --version
