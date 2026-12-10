#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:-1.4.11}"
BINARY_PATH="${2:-build/xImage}"
OUT_DIR="${3:-dist}"

if [ ! -f "$BINARY_PATH" ]; then
    echo "ERROR: Binary not found at '$BINARY_PATH'. Build xImage first." >&2
    exit 1
fi

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

APP_BUNDLE="$STAGE/xImage.app"
mkdir -p "$APP_BUNDLE/Contents/MacOS" "$APP_BUNDLE/Contents/Resources"

cp "$BINARY_PATH" "$APP_BUNDLE/Contents/MacOS/xImage"
chmod 0755 "$APP_BUNDLE/Contents/MacOS/xImage"

# Generate native macOS .icns icon from 256x256 PNG asset
if [ -f "assets/ximage-icon-256.png" ]; then
    ICONSET="$STAGE/xImage.iconset"
    mkdir -p "$ICONSET"
    sips -z 16 16     assets/ximage-icon-256.png --out "$ICONSET/icon_16x16.png"      >/dev/null
    sips -z 32 32     assets/ximage-icon-256.png --out "$ICONSET/icon_16x16@2x.png"   >/dev/null
    sips -z 32 32     assets/ximage-icon-256.png --out "$ICONSET/icon_32x32.png"      >/dev/null
    sips -z 64 64     assets/ximage-icon-256.png --out "$ICONSET/icon_32x32@2x.png"   >/dev/null
    sips -z 128 128   assets/ximage-icon-256.png --out "$ICONSET/icon_128x128.png"    >/dev/null
    sips -z 256 256   assets/ximage-icon-256.png --out "$ICONSET/icon_128x128@2x.png" >/dev/null
    sips -z 256 256   assets/ximage-icon-256.png --out "$ICONSET/icon_256x256.png"    >/dev/null
    sips -z 512 512   assets/ximage-icon-256.png --out "$ICONSET/icon_256x256@2x.png" >/dev/null
    sips -z 512 512   assets/ximage-icon-256.png --out "$ICONSET/icon_512x512.png"    >/dev/null
    iconutil -c icns "$ICONSET" -o "$APP_BUNDLE/Contents/Resources/xImage.icns"
    rm -rf "$ICONSET"
fi

cat > "$APP_BUNDLE/Contents/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleDevelopmentRegion</key>
    <string>en</string>
    <key>CFBundleDisplayName</key>
    <string>xImage</string>
    <key>CFBundleExecutable</key>
    <string>xImage</string>
    <key>CFBundleIconFile</key>
    <string>xImage</string>
    <key>CFBundleIdentifier</key>
    <string>com.bommerts.xImage</string>
    <key>CFBundleInfoDictionaryVersion</key>
    <string>6.0</string>
    <key>CFBundleName</key>
    <string>xImage</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>${VERSION}</string>
    <key>CFBundleVersion</key>
    <string>${VERSION}</string>
    <key>LSMinimumSystemVersion</key>
    <string>11.0</string>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>CFBundleDocumentTypes</key>
    <array>
        <dict>
            <key>CFBundleTypeName</key>
            <string>Image File</string>
            <key>CFBundleTypeRole</key>
            <string>Editor</string>
            <key>LSHandlerRank</key>
            <string>Alternate</string>
            <key>LSItemContentTypes</key>
            <array>
                <string>public.image</string>
                <string>public.jpeg</string>
                <string>public.png</string>
                <string>com.compuserve.gif</string>
                <string>com.microsoft.bmp</string>
                <string>public.tiff</string>
                <string>org.webmproject.webp</string>
                <string>public.heic</string>
                <string>public.heif</string>
                <string>public.avif</string>
                <string>com.microsoft.ico</string>
                <string>public.camera-raw-image</string>
            </array>
            <key>CFBundleTypeExtensions</key>
            <array>
                <string>jpg</string>
                <string>jpeg</string>
                <string>png</string>
                <string>gif</string>
                <string>bmp</string>
                <string>tif</string>
                <string>tiff</string>
                <string>webp</string>
                <string>heic</string>
                <string>heif</string>
                <string>avif</string>
                <string>ico</string>
                <string>tga</string>
                <string>dng</string>
                <string>cr2</string>
                <string>nef</string>
                <string>arw</string>
            </array>
        </dict>
    </array>
</dict>
</plist>
EOF

# Ad-hoc sign so Apple Silicon macOS launches cleanly
codesign --force --deep --sign - "$APP_BUNDLE"
codesign --verify --deep --strict "$APP_BUNDLE"

DMG_STAGE="$STAGE/dmg-root"
mkdir -p "$DMG_STAGE"
cp -R "$APP_BUNDLE" "$DMG_STAGE/xImage.app"
ln -s /Applications "$DMG_STAGE/Applications"
if [ -f README.md ]; then
    cp README.md "$DMG_STAGE/README.md"
fi

mkdir -p "$OUT_DIR"
DMG_FILE="$OUT_DIR/xImage-${VERSION}-macos-universal.dmg"
rm -f "$DMG_FILE"

hdiutil create \
    -volname "xImage ${VERSION}" \
    -srcfolder "$DMG_STAGE" \
    -ov \
    -format UDZO \
    "$DMG_FILE"

hdiutil verify "$DMG_FILE"
echo "Built macOS universal DMG: $DMG_FILE"
lipo -info "$APP_BUNDLE/Contents/MacOS/xImage"
ls -lh "$DMG_FILE"
