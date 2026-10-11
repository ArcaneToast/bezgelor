#!/usr/bin/env bash
# Run a command (usually `mix test ...`) as a good citizen on a shared machine:
# in a systemd user scope with a memory ceiling and CPU quota, at low CPU and IO
# priority, with fewer Erlang schedulers. Agents and scripts/test_all.sh use it.
#
#   scripts/limited.sh mix test test/foo_test.exs
#
# Tunables (environment):
#   LIMIT_MEM      memory ceiling for the whole run (default 6G; swap is capped too)
#   LIMIT_CPU      CPU quota (default 400% = 4 cores)
#   LIMIT_SCHED    Erlang schedulers (default 4)
#   ORACLE_WORKERS client-oracle batch workers (default 1, ~1.4 GB each)
#   LIMIT_HEAVY=1  a heavy job (full suite, e2e batch, soak): first take the
#                  machine-wide lock shared with other sessions on this host
#                  (<LIMIT_LOCK_PREFIX>.lock), so only one heavy job runs at a time
#   LIMIT_TIMEOUT  heavy jobs are killed after this long (default 60m), so an
#                  orphaned run (its agent gone) can't hold the shared lock forever
set -euo pipefail

if [ "${LIMIT_HEAVY:-0}" = "1" ] && [ -z "${LIMIT_SLOT_HELD:-}" ]; then
  export LIMIT_SLOT_HELD=1
  exec flock "${HOME}/.heavy.lock" timeout --kill-after=60s "${LIMIT_TIMEOUT:-60m}" "$0" "$@"
fi

mem="${LIMIT_MEM:-6G}"
cpu="${LIMIT_CPU:-400%}"
sched="${LIMIT_SCHED:-4}"
export ORACLE_WORKERS="${ORACLE_WORKERS:-1}"
export ELIXIR_ERL_OPTIONS="${ELIXIR_ERL_OPTIONS:-} +S ${sched}:${sched} +SDcpu 2:2 +SDio 2"

if command -v systemd-run >/dev/null 2>&1 && systemctl --user is-system-running >/dev/null 2>&1 || [ "$(systemctl --user is-system-running 2>/dev/null)" = "degraded" ]; then
  exec systemd-run --user --scope --quiet --collect \
    -p MemoryMax="$mem" -p MemorySwapMax=1G -p CPUQuota="$cpu" \
    nice -n 10 ionice -c 3 "$@"
else
  exec nice -n 10 ionice -c 3 "$@"
fi
