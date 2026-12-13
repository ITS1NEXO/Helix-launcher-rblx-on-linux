#!/bin/sh
# Build dist/helix_<version>_all.deb from this source tree.
set -eu

VERSION="${VERSION:-1.2.0}"
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
PKG=$(mktemp -d)
trap 'rm -rf "$PKG"' EXIT

mkdir -p "$PKG/DEBIAN" "$PKG/usr/bin" "$PKG/usr/lib/helix" \
         "$PKG/usr/share/applications" "$PKG/usr/share/doc/helix" \
         "$PKG/usr/share/icons/hicolor/scalable/apps"

install -m 755 "$ROOT"/bin/helix-launcher "$ROOT"/bin/helix-fps-overlay \
    "$ROOT"/bin/helix-lowend "$ROOT"/bin/helix-optimize \
    "$ROOT"/bin/helix-watchdog "$ROOT"/bin/helix-watch-rename \
    "$PKG/usr/lib/helix/"

printf '#!/bin/sh\nexec /usr/lib/helix/helix-launcher "$@"\n' > "$PKG/usr/bin/helix"
chmod 755 "$PKG/usr/bin/helix"

sed 's/^Exec=helix-launcher$/Exec=helix/' \
    "$ROOT/share/applications/helix.desktop" \
    > "$PKG/usr/share/applications/helix.desktop"

install -m 644 "$ROOT/README.md" "$ROOT/NOTICE" "$PKG/usr/share/doc/helix/"
install -m 644 "$ROOT/assets/helix-icon.svg" \
    "$PKG/usr/share/icons/hicolor/scalable/apps/helix-launcher.svg"

cat > "$PKG/usr/share/doc/helix/copyright" <<'EOF'
Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/
Upstream-Name: Helix
Source: distributed with the Helix source repository

Files: *
Copyright: 2026 Helix contributors
License: GPL-3.0-or-later
 This program is free software: you can redistribute it and/or modify it
 under the terms of the GNU General Public License as published by the Free
 Software Foundation, either version 3 of the License, or (at your option)
 any later version.
 .
 This program is distributed in the hope that it will be useful, but WITHOUT
 ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 more details.
 .
 On Debian systems the complete license text is in
 /usr/share/common-licenses/GPL-3.
 .
 Credits: Sober Contributors and VinegarHQ (see NOTICE). Helix is an
 independent project, not affiliated with Roblox Corporation or VinegarHQ.
EOF

cat > "$PKG/DEBIAN/control" <<EOF
Package: helix
Version: $VERSION
Section: games
Priority: optional
Architecture: all
Maintainer: Helix contributors <helix@users.noreply.github.com>
Depends: python3, python3-gi, gir1.2-gtk-3.0, flatpak, wmctrl, libnotify-bin
Recommends: mangohud
Description: lightweight Roblox launcher for low-end Linux devices
 Helix launches Roblox through Sober and adds performance profiles,
 memory controls, an FPS overlay and automatic freeze recovery.
 .
 It does not modify or bypass the Roblox client.
EOF

cat > "$PKG/DEBIAN/postinst" <<'EOF'
#!/bin/sh
set -e
if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database /usr/share/applications >/dev/null 2>&1 || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -q -t /usr/share/icons/hicolor >/dev/null 2>&1 || true
fi
EOF
cp "$PKG/DEBIAN/postinst" "$PKG/DEBIAN/postrm"
chmod 755 "$PKG/DEBIAN/postinst" "$PKG/DEBIAN/postrm"

mkdir -p "$ROOT/dist"
dpkg-deb --build --root-owner-group "$PKG" "$ROOT/dist/helix_${VERSION}_all.deb"
echo "built $ROOT/dist/helix_${VERSION}_all.deb"
