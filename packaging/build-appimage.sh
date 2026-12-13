#!/bin/sh
# Build dist/Helix-<version>-x86_64.AppImage from this source tree.
#
# The AppImage bundles the Helix scripts, icon and desktop entry. It uses the
# host's python3 + PyGObject (GTK3), flatpak and wmctrl, since those are system
# libraries a portable image cannot sensibly ship.
set -eu

VERSION="${VERSION:-1.2.2}"
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
ARCH="${ARCH:-x86_64}"
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

APPDIR="$WORK/Helix.AppDir"
mkdir -p "$APPDIR/usr/lib/helix" \
         "$APPDIR/usr/share/applications" \
         "$APPDIR/usr/share/icons/hicolor/scalable/apps"

install -m 755 "$ROOT"/bin/helix-launcher "$ROOT"/bin/helix-fps-overlay \
    "$ROOT"/bin/helix-lowend "$ROOT"/bin/helix-optimize \
    "$ROOT"/bin/helix-watchdog "$ROOT"/bin/helix-watch-rename \
    "$APPDIR/usr/lib/helix/"

install -m 644 "$ROOT/share/applications/helix.desktop" \
    "$APPDIR/usr/share/applications/helix.desktop"
install -m 644 "$ROOT/assets/helix-icon.svg" \
    "$APPDIR/usr/share/icons/hicolor/scalable/apps/helix-launcher.svg"

# AppImage root: icon named after Icon= in the desktop entry, plus .DirIcon.
install -m 644 "$ROOT/assets/helix-icon.svg" "$APPDIR/helix-launcher.svg"
cp -f "$APPDIR/helix-launcher.svg" "$APPDIR/.DirIcon"
# The AppRun below owns the Exec line; the root desktop file is only metadata.
sed 's/^Exec=helix-launcher$/Exec=helix-launcher/' \
    "$ROOT/share/applications/helix.desktop" > "$APPDIR/helix.desktop"
chmod 644 "$APPDIR/helix.desktop"

install -m 755 "$ROOT/packaging/appimage/AppRun" "$APPDIR/AppRun"

# --- appimagetool ---------------------------------------------------------
TOOL="${APPIMAGETOOL:-}"
if [ -z "$TOOL" ]; then
    TOOL=$(command -v appimagetool 2>/dev/null || true)
fi
if [ -z "$TOOL" ]; then
    CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/helix"
    TOOL="$CACHE/appimagetool-$ARCH.AppImage"
    if [ ! -x "$TOOL" ]; then
        mkdir -p "$CACHE"
        echo "downloading appimagetool to $TOOL"
        curl -fsSL -o "$TOOL" \
          "https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-$ARCH.AppImage"
        chmod +x "$TOOL"
    fi
fi

mkdir -p "$ROOT/dist"
OUT="$ROOT/dist/Helix-${VERSION}-${ARCH}.AppImage"
rm -f "$OUT"

# The tool is itself an AppImage; extract-and-run avoids needing FUSE here.
ARCH="$ARCH" APPIMAGE_EXTRACT_AND_RUN=1 "$TOOL" --no-appstream "$APPDIR" "$OUT"
chmod +x "$OUT"
echo "built $OUT"
