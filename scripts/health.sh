#!/bin/bash
# Print the server's health report (listeners, database, zones, tick lag, alerts).
# Exit status: 0 ok or degraded, 1 down or unreachable.
#
#   ./scripts/health.sh                      # http://localhost:4002/health
#   API_URL=http://host:4002 ./scripts/health.sh
#   ./scripts/health.sh --wait 60            # wait up to 60 s for the server to come up
#
# Wire it into monitoring as an HTTP check on /health (503 = down) or /health/live.
# See docs/observability.md.

API_URL="${API_URL:-http://localhost:${API_PORT:-4002}}"
WAIT=0
if [ "$1" = "--wait" ]; then WAIT="${2:-30}"; fi

deadline=$((SECONDS + WAIT))
while true; do
  body=$(curl -sS --max-time 5 -w '\n%{http_code}' "$API_URL/health" 2>&1)
  code=$(printf '%s' "$body" | tail -n1)
  json=$(printf '%s' "$body" | sed '$d')
  if [ "$code" = "200" ]; then
    printf '%s\n' "$json"
    exit 0
  fi
  if [ "$SECONDS" -ge "$deadline" ]; then
    printf '%s\n' "$json" >&2
    echo "health: HTTP $code" >&2
    exit 1
  fi
  sleep 2
done
