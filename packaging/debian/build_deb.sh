#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:-1.4.12}"
BINARY_PATH="${2:-build/ximage}"
ARCH="${3:-$(dpkg --print-architecture 2>/dev/null || echo amd64)}"
OUT_DIR="${4:-.}"

if [ ! -f "$BINARY_PATH" ]; then
    echo "ERROR: Binary not found at '$BINARY_PATH'. Build ximage first (cmake -B build && cmake --build build)." >&2
    exit 1
fi

PKG_NAME="ximage"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

install -d -m 0755 \
    "$STAGE/DEBIAN" \
    "$STAGE/usr/bin" \
    "$STAGE/usr/share/applications" \
    "$STAGE/usr/share/icons/hicolor/scalable/apps" \
    "$STAGE/usr/share/icons/hicolor/256x256/apps" \
    "$STAGE/usr/share/doc/$PKG_NAME"

install -m 0755 "$BINARY_PATH" "$STAGE/usr/bin/ximage"
strip --strip-unneeded "$STAGE/usr/bin/ximage" 2>/dev/null || true

install -m 0644 packaging/debian/ximage.desktop "$STAGE/usr/share/applications/ximage.desktop"
install -m 0644 packaging/debian/ximage.svg "$STAGE/usr/share/icons/hicolor/scalable/apps/ximage.svg"
if [ -f assets/ximage-icon-256.png ]; then
    install -m 0644 assets/ximage-icon-256.png "$STAGE/usr/share/icons/hicolor/256x256/apps/ximage.png"
fi
install -m 0644 packaging/debian/copyright "$STAGE/usr/share/doc/$PKG_NAME/copyright"
if [ -f README.md ]; then
    install -m 0644 README.md "$STAGE/usr/share/doc/$PKG_NAME/README.md"
fi

INSTALLED_SIZE="$(du -sk "$STAGE/usr" | awk '{print $1}')"

# Cross-distro Debian/Ubuntu runtime dependencies (supports both classic and t64 library packages)
DEPENDS="libc6, libgtk-3-0t64 | libgtk-3-0, libcairo2, libgdk-pixbuf-2.0-0, libglib2.0-0t64 | libglib2.0-0, libcurl4t64 | libcurl4"

cat > "$STAGE/DEBIAN/control" <<EOF
Package: $PKG_NAME
Version: $VERSION
Section: graphics
Priority: optional
Architecture: $ARCH
Installed-Size: $INSTALLED_SIZE
Depends: $DEPENDS
Maintainer: bommerts <https://github.com/bommerts/xImage>
Homepage: https://github.com/bommerts/xImage
Description: Lightning-fast image browser, viewer, and editor
 xImage is a lightweight, lightning-fast desktop image viewer and editor
 written in C and inspired by FastStone Image Viewer. Features Light, Dark,
 and Follow System themes, remembered window size and position, live
 RGB+Luminance histogram, one-click magnifier loupe, 11 resampling algorithms,
 color and effect tools, and GitHub Releases update checks.
EOF

cat > "$STAGE/DEBIAN/postinst" <<'EOF'
#!/bin/sh
set -e
if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database -q /usr/share/applications || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -q -t -f /usr/share/icons/hicolor || true
fi
exit 0
EOF

cat > "$STAGE/DEBIAN/postrm" <<'EOF'
#!/bin/sh
set -e
if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database -q /usr/share/applications || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -q -t -f /usr/share/icons/hicolor || true
fi
exit 0
EOF

chmod 0755 "$STAGE/DEBIAN/postinst" "$STAGE/DEBIAN/postrm"
chmod 0644 "$STAGE/DEBIAN/control"

mkdir -p "$OUT_DIR"
DEB_FILE="$OUT_DIR/${PKG_NAME}_${VERSION}_${ARCH}.deb"
dpkg-deb --build --root-owner-group "$STAGE" "$DEB_FILE"

echo "Built Debian package: $DEB_FILE"
dpkg-deb --info "$DEB_FILE"
dpkg-deb --contents "$DEB_FILE"
