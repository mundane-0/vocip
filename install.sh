#!/bin/sh
# Install VocIP for the current user.
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BIN_DIR="${HOME}/.local/bin"
APP_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
DESKTOP_FILE="${APP_DIR}/vocip.desktop"

mkdir -p "$BIN_DIR" "$APP_DIR"
install -m 755 "${SCRIPT_DIR}/vocip" "${BIN_DIR}/vocip"

cat > "$DESKTOP_FILE" <<EOF
[Desktop Entry]
Type=Application
Name=VocIP
GenericName=Voice connection monitor
Comment=Show the current voice connection and history for Yapfast, Discord, and compatible clients
Exec=${BIN_DIR}/vocip
Icon=audio-input-microphone
Terminal=false
Categories=Network;
Keywords=Yapfast;Discord;voice;UDP;IP;port;history;
StartupNotify=true
StartupWMClass=io.github.vocip.VocIP
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APP_DIR" >/dev/null 2>&1 || true
fi

printf 'Installed VocIP to %s\n' "${BIN_DIR}/vocip"
printf 'Desktop entry: %s\n' "$DESKTOP_FILE"
