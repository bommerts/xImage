#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:-1.4.10}"
BINARY_PATH="${2:-build/ximage}"
OUT_DIR="${3:-dist}"

if [ ! -f "$BINARY_PATH" ]; then
    echo "ERROR: Binary not found at '$BINARY_PATH'. Build ximage first." >&2
    exit 1
fi

ABS_BIN="$(realpath "$BINARY_PATH")"
REPO_DIR="$(pwd)"
TOPDIR="$(mktemp -d)"
trap 'rm -rf "$TOPDIR"' EXIT

mkdir -p "$TOPDIR"/{BUILD,RPMS,SOURCES,SPECS,SRPMS}

SPEC_FILE="$TOPDIR/SPECS/ximage.spec"
cat > "$SPEC_FILE" <<'EOF'
%define debug_package %{nil}

Name:           ximage
Version:        %{_ver}
Release:        1
Summary:        Lightning-fast image browser, viewer, and editor
License:        MIT
URL:            https://github.com/bommerts/xImage
Requires:       gtk3
Requires:       libcurl

%description
xImage is a lightweight, fast desktop image browser, viewer, and editor
written in C and inspired by FastStone Image Viewer. Features Light, Dark,
and Follow System themes, remembered window placement, live RGB+Luminance
histogram, one-click magnifier loupe, 11 resampling algorithms, color and
effect tools, and GitHub Releases update checks.

%install
install -d -m 0755 \
    %{buildroot}/usr/bin \
    %{buildroot}/usr/share/applications \
    %{buildroot}/usr/share/icons/hicolor/scalable/apps \
    %{buildroot}/usr/share/icons/hicolor/256x256/apps \
    %{buildroot}/usr/share/doc/ximage

install -m 0755 "%{_srcbin}" %{buildroot}/usr/bin/ximage
strip --strip-unneeded %{buildroot}/usr/bin/ximage 2>/dev/null || true

install -m 0644 "%{_repodir}/packaging/debian/ximage.desktop" %{buildroot}/usr/share/applications/ximage.desktop
install -m 0644 "%{_repodir}/packaging/debian/ximage.svg" %{buildroot}/usr/share/icons/hicolor/scalable/apps/ximage.svg
if [ -f "%{_repodir}/assets/ximage-icon-256.png" ]; then
    install -m 0644 "%{_repodir}/assets/ximage-icon-256.png" %{buildroot}/usr/share/icons/hicolor/256x256/apps/ximage.png
fi
install -m 0644 "%{_repodir}/packaging/debian/copyright" %{buildroot}/usr/share/doc/ximage/copyright
if [ -f "%{_repodir}/README.md" ]; then
    install -m 0644 "%{_repodir}/README.md" %{buildroot}/usr/share/doc/ximage/README.md
fi

%post
if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database -q /usr/share/applications || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -q -t -f /usr/share/icons/hicolor || true
fi

%postun
if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database -q /usr/share/applications || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -q -t -f /usr/share/icons/hicolor || true
fi

%files
/usr/bin/ximage
/usr/share/applications/ximage.desktop
/usr/share/icons/hicolor/scalable/apps/ximage.svg
/usr/share/icons/hicolor/256x256/apps/ximage.png
/usr/share/doc/ximage/copyright
/usr/share/doc/ximage/README.md
EOF

rpmbuild -bb \
    --define "_topdir $TOPDIR" \
    --define "_ver $VERSION" \
    --define "_srcbin $ABS_BIN" \
    --define "_repodir $REPO_DIR" \
    "$SPEC_FILE"

mkdir -p "$OUT_DIR"
cp "$TOPDIR"/RPMS/*/*.rpm "$OUT_DIR"/

RPM_FILE="$(ls "$OUT_DIR"/ximage-"${VERSION}"-*.rpm | head -n 1)"
echo "Built RPM package: $RPM_FILE"
rpm -qip "$RPM_FILE"
rpm -qlp "$RPM_FILE"
