#!/usr/bin/env bash
# ============================================================
#  snowfox-sound — uninstall.sh
# ============================================================
set -euo pipefail

BIN_DIR="${SNOWFOX_BIN_DIR:-/usr/local/bin}"
REAL_USER="${SNOWFOX_REAL_USER:-${SUDO_USER:-$(id -un)}}"
REAL_HOME="${SNOWFOX_REAL_HOME:-$(getent passwd "$REAL_USER" | cut -d: -f6)}"
REAL_UID="$(id -u "$REAL_USER")"

# 1. Stop and disable the user service (restores the original output)
runuser -u "$REAL_USER" -- env XDG_RUNTIME_DIR="/run/user/$REAL_UID" \
    systemctl --user disable --now snowfox-sound.service 2>/dev/null || true
rm -f "$REAL_HOME/.config/systemd/user/default.target.wants/snowfox-sound.service"

# 2. Remove program and unit
rm -f "$BIN_DIR/snowfox-sound" /usr/local/lib/systemd/user/snowfox-sound.service

# 3. Settings and generated files of this plugin
rm -rf "$REAL_HOME/.config/snowfox/sound"
echo "snowfox-sound removed"
