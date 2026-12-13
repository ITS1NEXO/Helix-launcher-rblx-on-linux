#!/bin/sh
# Install Helix into ~/.local (or $PREFIX).
set -eu
PREFIX="${PREFIX:-$HOME/.local}"
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

install -d "$PREFIX/bin" "$PREFIX/share/applications" \
           "$PREFIX/share/icons/hicolor/scalable/apps"
for f in helix-launcher helix-fps-overlay helix-lowend helix-optimize \
         helix-watchdog helix-watch-rename; do
    install -m 755 "$HERE/bin/$f" "$PREFIX/bin/$f"
done
install -m 644 "$HERE/share/applications/helix.desktop" \
    "$PREFIX/share/applications/helix.desktop"
install -m 644 "$HERE/assets/helix-icon.svg" \
    "$PREFIX/share/icons/hicolor/scalable/apps/helix-launcher.svg"

if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -q -t "$PREFIX/share/icons/hicolor" >/dev/null 2>&1 || true
fi

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$PREFIX/share/applications" >/dev/null 2>&1 || true
fi
echo "Helix installed to $PREFIX/bin/helix-launcher"
