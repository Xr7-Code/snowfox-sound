#!/usr/bin/env bash
# ============================================================
#  snowfox-sound — install.sh (for SnowFox stash & standalone)
# ============================================================
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${SNOWFOX_BIN_DIR:-/usr/local/bin}"
UNIT_DIR="/usr/local/lib/systemd/user"

if [[ $EUID -ne 0 ]]; then
    echo "Please run as root: sudo ./install.sh" >&2
    exit 1
fi

# 1. Dependencies (all from Debian, usually already present on SnowFoxOS)
missing=()
command -v python3  >/dev/null 2>&1 || missing+=(python3)
command -v pipewire >/dev/null 2>&1 || missing+=(pipewire pipewire-pulse wireplumber)
command -v pactl    >/dev/null 2>&1 || missing+=(pulseaudio-utils)
if (( ${#missing[@]} )); then
    if ! command -v apt-get >/dev/null 2>&1; then
        echo "Please install first: ${missing[*]}" >&2
        exit 1
    fi
    apt-get install -y "${missing[@]}"
fi

# 2. Program -> `snowfox sound`
mkdir -p "$BIN_DIR" "$UNIT_DIR"
install -m 0755 "$SRC_DIR/snowfox-sound" "$BIN_DIR/snowfox-sound"

# 3. systemd user service (enabled by the user via `snowfox sound on`)
sed "s|@BIN_DIR@|$BIN_DIR|" "$SRC_DIR/snowfox-sound.service" > "$UNIT_DIR/snowfox-sound.service"
chmod 0644 "$UNIT_DIR/snowfox-sound.service"

echo
echo "Installed. Start as your normal user (without sudo):"
echo "  snowfox sound halle"
