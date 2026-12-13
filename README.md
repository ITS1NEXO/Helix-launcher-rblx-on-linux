# Helix

<img src="assets/helix-icon.svg" alt="Helix logo" width="96" height="96">

### A lightweight Roblox launcher for Linux

Performance controls • Memory limits • Render scaling • FPS overlay

---

## About

**Helix** is a Linux launcher for Roblox, designed with low-end hardware in
mind. It runs the official Roblox client through
[Sober](https://sober.vinegarhq.org/) and brings launch controls and
performance options together in one place.

**Supported distributions:** any modern Linux distribution via the
**AppImage**, and Ubuntu, Debian and Linux Mint via the **`.deb`** package.
Other distributions can also run the `.deb` through `dpkg` conversion tools or
install straight from source.

The goal is to make configuring a Roblox-on-Linux setup clearer and more
approachable, especially on systems with limited resources.

Helix only starts the installed `org.vinegarhq.Sober` Flatpak and edits
Sober's supported configuration files. It does not patch the Roblox client,
inject code, or attempt to bypass anti-cheat systems.

## Features

The current Helix interface includes:

- **Performance profiles** for choosing a suitable configuration
  (performance / balanced / quality).
- **Render-scale control** to adjust rendering resolution.
- **RAM limit control** to configure the memory cap.
- **Roblox status indicator** to show whether Roblox is running.
- **One-click launch control** from the main window.
- **Optional FPS overlay** — a small click-through badge showing measured FPS.
- **Freeze recovery** - restarts the client only when it really dies, and
  warns instead of killing a live session when memory runs low.
- **Window naming** so the running client is labelled **Helix**.

> Available controls and their behavior may depend on the current build and
> the underlying Roblox compatibility runtime.

## Screenshots

Screenshots of the current application will be added here.

## Requirements

- Linux with Flatpak and [Sober](https://flathub.org/apps/org.vinegarhq.Sober)
  (`org.vinegarhq.Sober`)
- Python 3 with GTK3 / PyGObject (`python3-gi`, `gir1.2-gtk-3.0`)
- `wmctrl` and `libnotify-bin` for the window watcher and desktop notices

## Installation

### AppImage (any distribution, no root needed)

Download `Helix-1.2.2-x86_64.AppImage` from
[Releases](../../releases), then:

```sh
chmod +x Helix-1.2.2-x86_64.AppImage
./Helix-1.2.2-x86_64.AppImage
```

The first run adds **Helix** (with its icon) to your application menu, pointing
at that AppImage. Move the AppImage and run it once more to refresh the
shortcut. Set `HELIX_NO_SHORTCUT=1` to skip the menu entry.

If your distribution does not ship FUSE 2 (`libfuse2` on Ubuntu 22.04+/Mint,
`fuse2` on Arch), run it with:

```sh
./Helix-1.2.2-x86_64.AppImage --appimage-extract-and-run
```

The AppImage uses your system Python 3 + GTK3, Flatpak and `wmctrl`; it does
not bundle them.

### Debian package (Ubuntu, Debian, Linux Mint)

Download the latest `.deb` from [Releases](../../releases), or build it
yourself (see below), then:

```sh
sudo apt install ./helix_1.2.2_all.deb
```

Start **Helix** from your application menu, or run `helix`.

### From source

```sh
./install.sh                      # installs into ~/.local
# or: PREFIX=/usr/local sudo ./install.sh
```

Run it without installing:

```sh
./bin/helix-launcher
```

### Building the packages

```sh
./packaging/build-deb.sh          # dist/helix_<version>_all.deb
./packaging/build-appimage.sh     # dist/Helix-<version>-x86_64.AppImage
```

## Compatibility

Helix runs on **any modern Linux distribution** through the AppImage, and
ships a native `.deb` for **Ubuntu, Debian and Linux Mint**.

Actual Roblox compatibility and performance depend on the distribution
version, graphics drivers, hardware, and the compatibility runtime. Sober
itself needs a working Flatpak setup and OpenGL 3.0+ (or a suitable software
renderer).

## Relationship to Sober

Helix is an independent launcher built **on top of** Sober. It is not a fork
of Sober and does not include Sober or Vinegar source code; it drives the
installed Flatpak and its configuration.

Sober and Vinegar are the work of their own communities and are credited
below. If upstream source is ever included in this repository, its original
license, copyright notices, and required attributions will be retained, and
Helix-specific changes will be clearly distinguished from upstream work.

## Credits

- **Sober Contributors** — the community building Sober, the Roblox client for
  Linux.
- **VinegarHQ** — the team behind Sober and Vinegar (`org.vinegarhq`).

Thank you for making Roblox usable on Linux.

## Contributing

Contributions, bug reports, and practical testing feedback are welcome. Please
include:

- Your Linux distribution and version.
- Your hardware and graphics driver.
- The Helix build or commit you tested.
- Clear steps to reproduce any issue.

## Disclaimer

Helix is an independent community project. It is not affiliated with,
endorsed by, or sponsored by Roblox Corporation or VinegarHQ. Roblox is a
trademark of Roblox Corporation. Use at your own risk and follow Roblox's
terms of service.

## License

Copyright (c) 2026 Helix contributors.

Licensed under the GNU General Public License v3.0 or later
(`SPDX-License-Identifier: GPL-3.0-or-later`). See [LICENSE](LICENSE) and
[NOTICE](NOTICE).

---

Made for Linux. Built with the community.
