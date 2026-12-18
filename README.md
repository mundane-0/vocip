# VocIP

A small native GTK4 desktop app for Linux that shows the UDP voice connection used by Yapfast, Discord, and compatible community clients — with one-click copy buttons and a persistent connection history.

![VocIP screenshot](docs/screenshot.png)

## Features

- Live view of the current voice endpoint (`IP:port`), local address, client name, and PID, refreshed every 2 seconds.
- **Copy IP** and **Copy port** buttons for the active connection.
- Persistent **history** of connections with client, start/end time, duration, and per-row copy buttons.
- **Clear history** button with a confirmation dialog.
- Compact window that expands when the history panel is opened.
- Native GTK4 look with automatic light and dark theme support.
- No telemetry and no network requests; everything stays on your machine.

## Supported clients

- Yapfast
- Discord (including modded clients such as Vencord and BetterDiscord, which run inside Discord)
- Vesktop
- Equicord
- Legcord
- ArmCord
- WebCord
- GoofCord
- Abaddon
- Ripcord

## How it works

VocIP scans `/proc` for supported client executables, then uses `ss -H -unap` to find established UDP sockets owned by those processes. A socket is treated as a voice connection when its remote port is in the Discord voice UDP ranges (`19294–19344` and `50000–65535`), which Yapfast and the compatible clients above use as well.

The connection history is stored locally at:

```
${XDG_DATA_HOME:-~/.local/share}/vocip/history.json
```

Up to 500 entries are kept. Active connections are tracked while the app is running and resumed on the next launch.

## AppImage

A prebuilt x86_64 AppImage is attached to the [latest release](../../releases/latest). It bundles Python, PyGObject, GTK 4, and `ss`, was built on Ubuntu 22.04, and requires glibc 2.35 or newer. FUSE 2 is needed to run AppImages; alternatively use `--appimage-extract-and-run`.

```sh
chmod +x VocIP-0.1.0-x86_64.AppImage
./VocIP-0.1.0-x86_64.AppImage
```

The AppImage accepts the same CLI flags as `vocip` (`--test`, `--history`, `--version`, `--help`).

## Requirements

- Linux (Wayland or X11)
- Python 3 with PyGObject
- GTK 4.6 or newer (`Gtk.AlertDialog` is used on GTK 4.10+; older versions fall back to `Gtk.MessageDialog`)
- `ss` from `iproute2`

Example packages:

| Distribution | Command |
| --- | --- |
| Arch Linux | `sudo pacman -S python python-gobject gtk4 iproute2` |
| Debian / Ubuntu | `sudo apt install python3 python3-gi gir1.2-gtk-4.0 iproute2` |
| Fedora | `sudo dnf install python3 python3-gobject gtk4 iproute` |

The clients must be running as your user. Sockets hidden by strict sandboxing may not be visible to `ss` or `/proc`.

## Installation

Clone or download this repository, then run:

```sh
./install.sh
```

The script installs:

- `vocip` to `~/.local/bin/vocip`
- a launcher entry to `~/.local/share/applications/vocip.desktop`
- an icon to `~/.local/share/icons/hicolor/scalable/apps/vocip.svg`

Make sure `~/.local/bin` is in your `PATH`, then start **VocIP** from your application launcher or run:

```sh
vocip
```

To uninstall, remove `~/.local/bin/vocip` and `~/.local/share/applications/vocip.desktop`. Delete `~/.local/share/vocip` if you also want to remove the saved history.

## Usage

- **Refresh** updates the view immediately; it also refreshes automatically every 2 seconds.
- **Copy IP** / **Copy port** copy the remote endpoint of the active connection.
- **History** expands the list of recorded connections. Each row has its own **IP** and **Port** copy buttons.
- **Clear history** removes all recorded connections after confirmation.

Command-line options:

```
vocip            open the window
vocip --test     print detected voice connections as JSON
vocip --history  print the connection history as JSON
vocip --version  print the version
vocip --help     show this help
```

## License

MIT — see [LICENSE](LICENSE).
