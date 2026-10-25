#!/usr/bin/env bash
# Older entry point, kept so existing links and notes keep working. It starts the client through
# bezgelor-linux.sh (the installer and launcher, which sits next to this file):
#
#   tools/linux/wildstar-proton.sh <server> [extra client arguments]
#
# The environment variables WILDSTAR_CLIENT_DIR, WILDSTAR_PREFIX, PROTONPATH, UMU_RUN, DXVK_HUD and
# WILDSTAR_LOG_DIR work as before. For the guided setup run: tools/linux/bezgelor-linux.sh install
set -euo pipefail
if [ $# -lt 1 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
  sed -n '2,/^set -euo/p' "$0" | sed '$d' | sed 's/^# \{0,1\}//'
  exit 2
fi
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
server=$1
shift
exec "$HERE/bezgelor-linux.sh" play --server "$server" -- "$@"
