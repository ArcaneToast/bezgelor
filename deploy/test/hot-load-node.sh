#!/usr/bin/env bash
# Rehearse a hot load over Erlang distribution with a throwaway node: no database, no game ports,
# nothing outside a scratch directory. It starts a named node on loopback with a small GenServer,
# rewrites the GenServer's .beam as `mix compile` would, then calls BezgelorWorld.HotDeploy.rpc_dev
# with `--rpc-eval`, as deploy/bin/bezgelor-deploy-hot does on the testing server, and checks that
# the process kept its state on the new code, that the build id moved to the deployed commit, and
# that a failed call exits non-zero.
#
#   deploy/test/hot-load-node.sh [BUILD_DIR]     (default _build/test; compile it first)
#
# Needs Elixir and Erlang (mise.toml) and a compiled umbrella in BUILD_DIR. Uses epmd on loopback.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
build="${1:-$repo/_build/test}"
[ -d "$build/lib/bezgelor_world/ebin" ] || {
  echo "hot-load-node: no compiled umbrella in $build (run mix compile or a test first)" >&2
  exit 2
}

T="$(mktemp -d)"
node="hotload$$@127.0.0.1"
cookie="$(head -c 24 /dev/urandom | od -An -tx1 | tr -d ' \n')"
export ERL_EPMD_ADDRESS=127.0.0.1
dist=(--erl "-kernel inet_dist_use_interface {127,0,0,1}")
server_pid=""
cleanup() {
  [ -n "$server_pid" ] && kill "$server_pid" 2>/dev/null || true
  rm -rf "$T"
}
trap cleanup EXIT

failures=0
check() { # name expected actual
  if [ "$2" = "$3" ]; then echo "ok   $1"; else
    echo "FAIL $1: expected '$2', got '$3'"
    failures=$((failures + 1))
  fi
}

paths=()
for ebin in "$build"/lib/*/ebin; do paths+=(-pa "$ebin"); done

# Two versions of one GenServer, compiled apart.
mkdir -p "$T/v1" "$T/v2" "$T/ebin"
for v in 1 2; do
  step=$([ "$v" = 1 ] && echo 1 || echo 100)
  cat >"$T/v$v/demo.ex" <<EOF
defmodule HotLoadDemo do
  use GenServer
  def start(n), do: GenServer.start(__MODULE__, n, name: __MODULE__)
  def bump, do: GenServer.call(__MODULE__, :bump)
  def init(n), do: {:ok, n}
  def handle_call(:bump, _from, n), do: {:reply, n + $step, n + $step}
end
EOF
  (cd "$T/v$v" && elixirc --ignore-module-conflict -o . demo.ex >/dev/null)
done
cp "$T/v1/Elixir.HotLoadDemo.beam" "$T/ebin/"

cat >"$T/server.exs" <<'EOF'
{:ok, _} = HotLoadDemo.start(0)
1 = HotLoadDemo.bump()
IO.puts("ready")
Process.sleep(:infinity)
EOF

elixir --name "$node" --cookie "$cookie" "${dist[@]}" "${paths[@]}" -pa "$T/ebin" "$T/server.exs" >"$T/server.log" 2>&1 &
server_pid=$!
for _ in $(seq 1 100); do grep -q ready "$T/server.log" 2>/dev/null && break; sleep 0.2; done
grep -q ready "$T/server.log" || {
  cat "$T/server.log" >&2
  exit 1
}

rpc() { elixir --name "rpc$$-$RANDOM@127.0.0.1" --cookie "$cookie" --hidden "${dist[@]}" --rpc-eval "$node" "$1"; }

check "rpc over loopback distribution" "pong" "$(rpc 'IO.puts(:pong)')"
# The node's distribution port (from epmd) listens on 127.0.0.1 only.
port="$(rpc "{:port, p, _} = :erl_epmd.port_please(~c\"${node%@*}\", ~c\"127.0.0.1\"); IO.puts(p)")"
if command -v ss >/dev/null; then
  check "distribution listens on loopback only" "127.0.0.1:$port" \
    "$(ss -Hltn "sport = :$port" | awk '{print $4}' | sort -u | tr '\n' ' ' | sed 's/ $//')"
fi

# What mix compile does under a running server: the .beam is rewritten in place.
cp "$T/v2/Elixir.HotLoadDemo.beam" "$T/ebin/"
out="$(rpc 'BezgelorWorld.HotDeploy.rpc_dev("4549587737c72840885ccdfaea8102f1b1082682")')"
echo "$out" | sed 's/^/     /'
check "hot load reports the module" "1" "$(echo "$out" | grep -c '^loaded: .*HotLoadDemo')"
check "the process kept its state, on the new code" "101" "$(rpc 'IO.puts(HotLoadDemo.bump())')"
check "the build id is the deployed commit" "4549587737" "$(rpc 'IO.puts(BezgelorCore.Build.id())')"

# Nothing changed: nothing loaded, still a success.
out="$(rpc 'BezgelorWorld.HotDeploy.rpc_dev("4549587737")')"
check "a second run loads nothing" "0" "$(echo "$out" | grep -c '^loaded:' || true)"

# A failure exits non-zero (a module with no .beam on the code path).
if rpc 'BezgelorWorld.HotDeploy.rpc(BezgelorCore.HotLoad.apply([NoSuchModule]))' >/dev/null 2>&1; then
  check "a failed load exits non-zero" "non-zero" "0"
else
  check "a failed load exits non-zero" "non-zero" "non-zero"
fi
check "the server is still up, same process" "201" "$(rpc 'IO.puts(HotLoadDemo.bump())')"

if [ "$failures" -gt 0 ]; then
  echo "hot-load-node: $failures check(s) failed"
  exit 1
fi
echo "hot-load-node: all checks passed"
