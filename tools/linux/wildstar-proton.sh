#!/usr/bin/env bash
# Run the WildStar client under Proton (Proton-GE through umu-launcher) against a Bezgelor server.
#
#   tools/linux/wildstar-proton.sh <server> [extra client arguments]
#
# <server>  host name or address of the Bezgelor server (the auth, auth-NC and patcher
#           addresses are all the same host).
#
# Environment (all optional):
#   WILDSTAR_CLIENT_DIR  the folder that holds Client64/ (your own installed client)
#                        default: $HOME/.local/share/bezgelor/client
#   WILDSTAR_PREFIX      the Wine prefix (created on first run)
#                        default: $HOME/.local/share/bezgelor/prefix
#   PROTONPATH           the Proton to use; default GE-Proton (umu downloads and keeps the newest)
#   UMU_RUN              path to umu-run; default: umu-run on PATH, else $HOME/.local/bin/umu-run
#                        (where the umu-launcher zipapp goes on a Steam Deck, see docs/community/steam-deck.md)
#   DXVK_HUD             set to "fps,devinfo" to show the frame rate; default off
#   WILDSTAR_LOG_DIR     where the Proton log goes; default $HOME/.local/share/bezgelor/logs
#
# The client itself is not part of this repository and is not downloaded by this script.
set -euo pipefail

if [ $# -lt 1 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
  sed -n '2,/^set -euo/p' "$0" | sed '$d' | sed 's/^# \{0,1\}//'
  exit 2
fi
SERVER=$1
shift

CLIENT_DIR=${WILDSTAR_CLIENT_DIR:-$HOME/.local/share/bezgelor/client}
UMU=${UMU_RUN:-$(command -v umu-run || true)}
if [ -z "$UMU" ] && [ -x "$HOME/.local/bin/umu-run" ]; then UMU=$HOME/.local/bin/umu-run; fi
[ -n "$UMU" ] || { echo "umu-run not found: install umu-launcher (see docs/community/linux-client.md)" >&2; exit 1; }
EXE=$CLIENT_DIR/Client64/WildStar64.exe
[ -f "$EXE" ] || { echo "not found: $EXE (set WILDSTAR_CLIENT_DIR to the folder that holds Client64/)" >&2; exit 1; }

# The game itself (Wildstar.exe) is a 32-bit program, so Proton needs the 32-bit system libraries
# and a 32-bit Vulkan driver on the host. Without them the launcher window still draws, then the
# client dies right after the user agreement ("Fatal error (6): Logging threads").
if [ ! -e /lib/ld-linux.so.2 ] && [ ! -e /lib32/ld-linux.so.2 ] && [ -z "${WILDSTAR_SKIP_32BIT_CHECK:-}" ]; then
  echo "warning: no 32-bit loader (ld-linux.so.2) on this system; the game is 32-bit and will crash" >&2
  echo "after the user agreement. Install the 32-bit libraries and Vulkan driver (see" >&2
  echo "docs/community/linux-client.md, 'The 32-bit libraries'). Set WILDSTAR_SKIP_32BIT_CHECK=1 to go on." >&2
  exit 1
fi

export WINEPREFIX=${WILDSTAR_PREFIX:-$HOME/.local/share/bezgelor/prefix}
LOG_DIR=${WILDSTAR_LOG_DIR:-$HOME/.local/share/bezgelor/logs}
mkdir -p "$WINEPREFIX" "$LOG_DIR"   # umu fills the prefix on first run

export GAMEID=${GAMEID:-umu-default}
export PROTONPATH=${PROTONPATH:-GE-Proton}
export PROTON_LOG=${PROTON_LOG:-0} PROTON_LOG_DIR=$LOG_DIR
[ -z "${DXVK_HUD:-}" ] || export DXVK_HUD

# Two things the client needs that Windows gives it and Wine does not:
#
# 1. It runs from C:\Program Files (x86)\NCSOFT\WildStar. Started from any other folder it hands
#    over to the 32-bit launcher (Wildstar.exe), which copies the whole client (about 14 GB) into
#    that folder, shows a web view that talks to the original service, and starts the game with the
#    original service's addresses instead of yours. So that folder is made a symlink to your client.
# 2. Its command line must START with "/auth": the retail launcher starts it with no program name in
#    front. Anything else as first word and WildStar64.exe starts the launcher instead (the same
#    thing as in 1), and the launcher's own game start then dies at "Auth: Using NCPlatform address
#    0.0.0.0:6600" because it cannot resolve the original service. Windows' start and Wine's start
#    both put the program name first, so a tiny helper program (tools/linux/mkstart.py writes it, no
#    compiler needed) calls CreateProcess with the exact command line.
INSTALL_PARENT="$WINEPREFIX/drive_c/Program Files (x86)/NCSOFT"
INSTALL_DIR="$INSTALL_PARENT/WildStar"
REAL_CLIENT=$(cd "$CLIENT_DIR" && pwd -P)
mkdir -p "$INSTALL_PARENT"
if [ -L "$INSTALL_DIR" ]; then
  [ "$(readlink -f "$INSTALL_DIR")" = "$REAL_CLIENT" ] || ln -sfn "$REAL_CLIENT" "$INSTALL_DIR"
elif [ -e "$INSTALL_DIR" ]; then
  echo "warning: $INSTALL_DIR is a real folder, not a link to your client; remove it (it is a copy)" >&2
else
  ln -s "$REAL_CLIENT" "$INSTALL_DIR"
fi

HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
STATE=${WILDSTAR_STATE_DIR:-$HOME/.local/share/bezgelor}
mkdir -p "$STATE"
CMDLINE="/auth $SERVER /authNc $SERVER /lang en /patcher $SERVER /SettingsKey WildStar /realmDataCenterId 9"
[ $# -eq 0 ] || CMDLINE="$CMDLINE $*"
python3 -I "$HERE/mkstart.py" "$STATE/wildstar-start.exe" \
  'C:\Program Files (x86)\NCSOFT\WildStar\Client64\WildStar64.exe' "$CMDLINE"

cd "$CLIENT_DIR/Client64"
exec "$UMU" "$STATE/wildstar-start.exe"
