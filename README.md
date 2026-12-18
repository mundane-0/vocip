# VocIP

A small native GTK4 app for Linux that shows the UDP voice connection used by Yapfast, Discord, and compatible clients — with one-click copy buttons and connection history.

![VocIP screenshot](docs/screenshot.png)

## Quick start

### AppImage

Download `VocIP-0.1.1-x86_64.AppImage` from the [latest release](../../releases/latest), then run it:

```sh
chmod +x VocIP-0.1.1-x86_64.AppImage
./VocIP-0.1.1-x86_64.AppImage
```

- x86_64 only; requires glibc 2.35 or newer.
- Bundles Python, PyGObject, GTK 4, and `ss` — no installation needed.
- Needs FUSE 2. If FUSE is unavailable, run with `--appimage-extract-and-run`.

The AppImage accepts the same [command-line options](#usage) as `vocip`.

### From source

Requirements: Linux, Python 3 with PyGObject, GTK 4.6 or newer, and `ss` from `iproute2`.

```sh
git clone https://github.com/mundane-0/vocip.git
cd vocip
./install.sh
vocip
```

`install.sh` adds:

- `vocip` to `~/.local/bin/vocip`
- a launcher entry to `~/.local/share/applications/vocip.desktop`
- the icon to `~/.local/share/icons/hicolor/scalable/apps/vocip.svg`

Package names by distribution:

| Distribution | Command |
| --- | --- |
| Arch Linux | `sudo pacman -S python python-gobject gtk4 iproute2` |
| Debian / Ubuntu | `sudo apt install python3 python3-gi gir1.2-gtk-4.0 iproute2` |
| Fedora | `sudo dnf install python3 python3-gobject gtk4 iproute` |

## Features

- Live view of the current voice endpoint (`IP:port`), local address, client, and PID, refreshed every 2 seconds.
- **Copy IP** and **Copy port** buttons for the active connection.
- Persistent **history** (up to 500 entries) with client, start/end time, duration, and per-row copy buttons.
- **Clear history** button with a confirmation dialog.
- Compact window that expands for history and shrinks back when history is collapsed.
- Automatic light and dark theme support, no telemetry, and no network requests.

## Supported clients

- Yapfast
- Discord (including modded clients such as Vencord and BetterDiscord, which run inside Discord)
- Vesktop, Equicord, Legcord, ArmCord
- WebCord, GoofCord
- Abaddon, Ripcord

The clients must run as your user. Sockets hidden by strict sandboxing may not be visible.

## Usage

- **Refresh** updates the view immediately; it also refreshes automatically every 2 seconds.
- **Copy IP** / **Copy port** copy the remote IP and port of the active connection.
- **History** expands the list of recorded connections; collapse it to shrink the window again.
- **Clear history** deletes all recorded connections after confirmation.

Command-line options:

| Command | Description |
| --- | --- |
| `vocip` | Open the window |
| `vocip --test` | Print detected voice connections as JSON |
| `vocip --history` | Print the connection history as JSON |
| `vocip --version` | Print the version |
| `vocip --help` | Show help |

## How it works

VocIP scans `/proc` for supported client processes, then uses `ss -H -unap` to find their established UDP sockets. A socket is shown when its remote port is in the Discord voice UDP ranges (`19294–19344` and `50000–65535`), which Yapfast and the compatible clients use.

## History & privacy

- History is stored locally at `${XDG_DATA_HOME:-~/.local/share}/vocip/history.json`.
- Active connections are tracked while VocIP runs and resumed on the next launch.
- VocIP makes no network requests and collects no telemetry. It runs as your user and needs no root permissions.

## Troubleshooting

- **No connection detected during a call**: make sure the client runs as your user and is not sandboxed, then check `vocip --test` and compare with `ss -H -unap`.
- **Detection error mentioning `ss`**: install `iproute2` and verify `ss -V` works.
- **AppImage does not start**: make sure FUSE 2 is available, or run `./VocIP-0.1.1-x86_64.AppImage --appimage-extract-and-run`. glibc 2.35 or newer is required.

## Uninstall

```sh
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
rm -f ~/.local/bin/vocip \
      "$DATA/applications/vocip.desktop" \
      "$DATA/icons/hicolor/scalable/apps/vocip.svg"
rm -rf "$DATA/vocip" # optional: delete saved history
```

## Project files

- `vocip` — single-file GTK4 app and CLI; run directly with `python3 ./vocip`
- `install.sh` — per-user installer
- `assets/vocip.svg` — app icon
- `docs/screenshot.png` — README screenshot

## License

MIT — see [LICENSE](LICENSE).
