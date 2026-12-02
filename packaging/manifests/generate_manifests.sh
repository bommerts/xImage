#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:?Usage: generate_manifests.sh <version> <assets_dir>}"
ASSETS_DIR="${2:?Usage: generate_manifests.sh <version> <assets_dir>}"
REPO_OWNER="bommerts"
REPO_NAME="xImage"
BASE_URL="https://github.com/${REPO_OWNER}/${REPO_NAME}/releases/download/v${VERSION}"

sha_of() {
    local file="$1"
    if [ -f "$file" ]; then
        sha256sum "$file" | awk '{print $1}'
    else
        echo ""
    fi
}

# 1. Generate SHA256SUMS.txt for all binary/installer assets
(
    cd "$ASSETS_DIR"
    rm -f SHA256SUMS.txt ximage.rb bommerts.xImage.winget.yaml
    sha256sum * > SHA256SUMS.txt
)

# 2. Generate Homebrew Cask (ximage.rb) for macOS Universal DMG
DMG_FILE="${ASSETS_DIR}/xImage-${VERSION}-macos-universal.dmg"
DMG_SHA="$(sha_of "$DMG_FILE")"
if [ -n "$DMG_SHA" ]; then
    cat > "${ASSETS_DIR}/ximage.rb" <<EOF
cask "ximage" do
  version "${VERSION}"
  sha256 "${DMG_SHA}"

  url "${BASE_URL}/xImage-#{version}-macos-universal.dmg"
  name "xImage"
  desc "Lightning-fast native image browser, viewer, and editor written in C"
  homepage "https://github.com/${REPO_OWNER}/${REPO_NAME}"

  app "xImage.app"

  zap trash: [
    "~/Library/Application Support/xImage",
  ]
end
EOF
fi

# 3. Generate WinGet single-file manifest (bommerts.xImage.winget.yaml) for Windows x64 + ARM64
WIN_X64_FILE="${ASSETS_DIR}/xImage-Setup-${VERSION}.exe"
WIN_ARM64_FILE="${ASSETS_DIR}/xImage-Setup-${VERSION}-arm64.exe"
WIN_X64_SHA="$(sha_of "$WIN_X64_FILE" | tr '[:lower:]' '[:upper:]')"
WIN_ARM64_SHA="$(sha_of "$WIN_ARM64_FILE" | tr '[:lower:]' '[:upper:]')"

if [ -n "$WIN_X64_SHA" ]; then
    cat > "${ASSETS_DIR}/bommerts.xImage.winget.yaml" <<EOF
PackageIdentifier: bommerts.xImage
PackageVersion: ${VERSION}
PackageLocale: en-US
Publisher: bommerts
PublisherUrl: https://github.com/${REPO_OWNER}
PackageName: xImage
PackageUrl: https://github.com/${REPO_OWNER}/${REPO_NAME}
License: MIT
ShortDescription: Lightning-fast native desktop image browser, full-screen viewer, and editor written in C.
InstallerType: exe
Scope: user
InstallModes:
  - interactive
  - silent
InstallerSwitches:
  Silent: /S
  SilentWithProgress: /S
Installers:
  - Architecture: x64
    InstallerUrl: ${BASE_URL}/xImage-Setup-${VERSION}.exe
    InstallerSha256: ${WIN_X64_SHA}
EOF
    if [ -n "$WIN_ARM64_SHA" ]; then
        cat >> "${ASSETS_DIR}/bommerts.xImage.winget.yaml" <<EOF
  - Architecture: arm64
    InstallerUrl: ${BASE_URL}/xImage-Setup-${VERSION}-arm64.exe
    InstallerSha256: ${WIN_ARM64_SHA}
EOF
    fi
    cat >> "${ASSETS_DIR}/bommerts.xImage.winget.yaml" <<EOF
ManifestType: singleton
ManifestVersion: 1.6.0
EOF
fi

echo "Generated release checksums and package manager manifests in $ASSETS_DIR:"
ls -lh "$ASSETS_DIR"
