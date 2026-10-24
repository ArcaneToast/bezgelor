#!/bin/bash
# Stop all Bezgelor services
set -e

PORTS="6600,4000,4002,23115,24000"

echo "==> Stopping Bezgelor servers..."

# How long to wait for a clean stop before killing (seconds). A clean stop logs players out and
# saves the queued player progress (BezgelorDb.WriteBehind) before the database connection closes;
# it usually takes a few seconds, and deploy/systemd/bezgelor@.service allows 180.
STOP_TIMEOUT="${STOP_TIMEOUT:-180}"

# Find the server by its ports (not by a name pattern, which would also match other programs).
pids=$(lsof -ti:$PORTS 2>/dev/null | sort -u || true)

if [ -n "$pids" ]; then
  echo "    Stopping PIDs (SIGTERM, a clean stop): $pids"
  echo "$pids" | xargs kill 2>/dev/null || true

  # Wait for the processes themselves to exit: the listeners close early in the stop, while
  # the queued saves are still being written.
  waited=0
  alive="$pids"
  while [ "$waited" -lt "$STOP_TIMEOUT" ]; do
    alive=""
    for pid in $pids; do
      if kill -0 "$pid" 2>/dev/null; then alive="$alive $pid"; fi
    done
    [ -z "$alive" ] && break
    if [ $((waited % 10)) -eq 0 ] && [ "$waited" -gt 0 ]; then
      echo "    Still stopping after ${waited}s:$alive"
    fi
    sleep 1
    waited=$((waited + 1))
  done

  if [ -n "$alive" ]; then
    echo "    Force killing after ${STOP_TIMEOUT}s (queued player progress is lost):$alive"
    echo "$alive" | xargs kill -9 2>/dev/null || true
  fi
else
  echo "    No servers running"
fi

echo ""
echo "==> Stopping PostgreSQL..."
docker compose down 2>/dev/null || true

echo ""
echo "All services stopped."
