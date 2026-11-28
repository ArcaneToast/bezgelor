#!/usr/bin/env bash
# Smoke test of a Bezgelor server from outside: the website over HTTPS, the download files, the
# game ports, the closed ports, and (when a smoke account is given) one login through the bot kit.
# Run from the operator's machine after go-live, and after every deploy:
#
#   deploy/production/smoke-test.sh --host bezgelor.com
#   SMOKE_EMAIL=smoke@example.com SMOKE_PASSWORD='...' deploy/production/smoke-test.sh --host bezgelor.com
#
# Options:
#   --host HOST      the public host name (default bezgelor.com)
#   --url URL        the website's base address (default https://HOST)
#   --game-host H    the address the game ports are tested on (default HOST)
#   --ssh TARGET     also read the server's own /health through SSH (e.g. operator@203.0.113.7; root@ before the server is hardened)
#   --instance NAME  the instance on the server for --ssh (default production)
#   --botkit DIR     the repository's tools/botkit directory (default: next to this script)
#
# Environment:
#   SMOKE_EMAIL, SMOKE_PASSWORD   a smoke account made on the website (see docs/deploy/production-go-live.md).
#                                 Without them the login step is skipped and says so.
#   SMOKE_CLOSED_PORTS            ports that must NOT answer from outside (default: 5432 4000 4002)
#
# Exit status: 0 when every check passes, 1 otherwise. Every check prints one line.
set -uo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOST=bezgelor.com
URL=""
GAME_HOST=""
SSH_TARGET=""
INSTANCE=production
BOTKIT="$here/../../tools/botkit"
CLOSED_PORTS="${SMOKE_CLOSED_PORTS-5432 4000 4002}"
OPEN_PORTS="6600 23115 24000"
failures=0

usage() {
  sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
  exit 2
}

while [ $# -gt 0 ]; do
  case "$1" in
    --host) HOST="${2:?}"; shift 2 ;;
    --url) URL="${2:?}"; shift 2 ;;
    --game-host) GAME_HOST="${2:?}"; shift 2 ;;
    --ssh) SSH_TARGET="${2:?}"; shift 2 ;;
    --instance) INSTANCE="${2:?}"; shift 2 ;;
    --botkit) BOTKIT="${2:?}"; shift 2 ;;
    -h | --help) usage ;;
    *) echo "smoke-test: unknown option $1" >&2; usage ;;
  esac
done
URL="${URL:-https://$HOST}"
GAME_HOST="${GAME_HOST:-$HOST}"

pass() { printf 'ok    %s\n' "$*"; }
bad() {
  printf 'FAIL  %s\n' "$*"
  failures=$((failures + 1))
}

# HTTP status of a URL (000 when nothing answers), following no redirects.
status_of() { curl -sS -o /dev/null -w '%{http_code}' --max-time 15 "$1" 2>/dev/null || true; }

# --- The website -------------------------------------------------------------------------------

code="$(status_of "$URL/")"
if [ "$code" = 200 ]; then pass "website $URL/ answers 200"; else bad "website $URL/ answers $code (want 200)"; fi

case "$URL" in
  https://*)
    # Plain HTTP must lead to HTTPS, and the certificate must be valid (curl checks it).
    http_code="$(curl -sS -o /dev/null -w '%{http_code} %{redirect_url}' --max-time 15 "http://$HOST/" 2>/dev/null || true)"
    case "$http_code" in
      30[1278]\ https://*) pass "http://$HOST/ redirects to HTTPS" ;;
      *) bad "http://$HOST/ does not redirect to HTTPS (got: ${http_code:-no answer})" ;;
    esac
    ;;
esac

# www redirects to the bare host name. Checked for a bare domain (one dot, such as bezgelor.com).
if [ "$URL" = "https://$HOST" ] && [ "$(printf '%s' "$HOST" | tr -cd '.' | wc -c)" = 1 ]; then
  loc="$(curl -sS -o /dev/null -w '%{http_code} %{redirect_url}' --max-time 15 "https://www.$HOST/" 2>/dev/null || true)"
  case "$loc" in
    30[18]\ https://"$HOST"/*) pass "https://www.$HOST/ redirects to https://$HOST/" ;;
    *) bad "https://www.$HOST/ does not redirect to the bare host ($loc)" ;;
  esac
fi

# The download files: the Field Kit zip and the Linux installer, with the host filled in.
zip="$(mktemp)"
trap 'rm -f "$zip"' EXIT
code="$(curl -sS -o "$zip" -w '%{http_code}' --max-time 60 "$URL/downloads/field-kit.zip" 2>/dev/null || true)"
if [ "$code" = 200 ] && [ "$(head -c 2 "$zip")" = "PK" ]; then
  pass "Field Kit download is a zip ($(wc -c <"$zip") bytes)"
else
  bad "Field Kit download answers ${code:-no answer} (want a zip, 200)"
fi
installer="$(curl -sS --max-time 30 "$URL/downloads/bezgelor-linux.sh" 2>/dev/null || true)"
if grep -qF "BAKED_SERVER=\"$HOST\"" <<<"$installer"; then  # a here-string: a pipe into grep -q breaks under pipefail (SIGPIPE)
  pass "Linux installer names $HOST as its server"
else
  bad "Linux installer does not name $HOST as its server (the download's host handling)"
fi

# --- The game ports ----------------------------------------------------------------------------

# A TCP connection that completes within 5 seconds counts as open.
tcp_open() { timeout 5 bash -c "exec 3<>/dev/tcp/$1/$2" 2>/dev/null; }

for port in $OPEN_PORTS; do
  if tcp_open "$GAME_HOST" "$port"; then pass "game port $port/tcp is open"; else bad "game port $port/tcp is closed or filtered"; fi
done
for port in $CLOSED_PORTS; do
  if tcp_open "$GAME_HOST" "$port"; then bad "port $port/tcp answers from outside (it must not)"; else pass "port $port/tcp is closed from outside"; fi
done

# --- The server's own health report ----------------------------------------------------------

if [ -n "$SSH_TARGET" ]; then
  health="$(ssh -o BatchMode=yes -o ConnectTimeout=10 "$SSH_TARGET" \
    "curl -sf --max-time 5 http://127.0.0.1:4002/health" 2>/dev/null || true)"
  if grep -q '"status"' <<<"$health"; then
    status="$(printf '%s' "$health" | sed -n 's/.*"status" *: *"\([a-z]*\)".*/\1/p' | head -n1)"
    pass "server /health answers (status: ${status:-unknown}); instance $INSTANCE"
    case "${status:-}" in ok | up) ;; *) bad "server /health status is ${status:-unknown}, not ok or up" ;; esac
  else
    bad "server /health on $SSH_TARGET does not answer (is bezgelor@$INSTANCE running?)"
  fi

  # The terrain files come from the client and are copied by hand (RUNBOOK step 8). Without them the
  # server only logs a warning and players meet wrong ground heights and zones, so look for them here.
  terrain_dir="/var/lib/bezgelor/$INSTANCE/terrain"
  terrain_files="$(ssh -o BatchMode=yes -o ConnectTimeout=10 "$SSH_TARGET" \
    "(sudo -n ls '$terrain_dir' 2>/dev/null || ls '$terrain_dir' 2>/dev/null) | wc -l" 2>/dev/null || true)"
  if [ "${terrain_files:-0}" -ge 1 ] 2>/dev/null; then
    pass "terrain: $terrain_files file(s) in $terrain_dir"
  else
    bad "terrain: no files in $terrain_dir (copy them from your machine: RUNBOOK step 8)"
  fi
fi

# --- One login through the bot kit ----------------------------------------------------------

if [ -n "${SMOKE_EMAIL:-}" ] && [ -n "${SMOKE_PASSWORD:-}" ]; then
  if [ ! -f "$BOTKIT/bezgelor_botkit/client.py" ]; then
    bad "login: the bot kit is not at $BOTKIT"
  else
    out="$(PYTHONPATH="$BOTKIT" SMOKE_HOST="$GAME_HOST" timeout 90 python3 -c '
import asyncio, os
from bezgelor_botkit.client import Bot

async def main():
    async with Bot(os.environ["SMOKE_HOST"]) as bot:
        info = await bot.login(os.environ["SMOKE_EMAIL"], os.environ["SMOKE_PASSWORD"])
        realms = await bot.realms()
        print("realms: " + ", ".join(r.name for r in realms))

asyncio.run(main())
' 2>&1)" && rc=0 || rc=$?
    if [ "$rc" = 0 ]; then
      pass "login as the smoke account; $(printf '%s' "$out" | grep '^realms:' | head -n1)"
    else
      bad "login as the smoke account failed (exit $rc): $(printf '%s' "$out" | tail -n2 | tr '\n' ' ')"
    fi
  fi
else
  echo "skip  login: SMOKE_EMAIL and SMOKE_PASSWORD are not set"
fi

echo
if [ "$failures" -eq 0 ]; then
  echo "smoke test: all checks passed"
else
  echo "smoke test: $failures check(s) FAILED"
  exit 1
fi
