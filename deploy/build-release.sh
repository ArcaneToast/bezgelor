#!/usr/bin/env bash
# Build the production release from this checkout: prod dependencies, the portal's assets
# (minified and digested) and the `bezgelor` release (root mix.exs). Prints the tarball's path.
#
#   deploy/build-release.sh
#
# deploy/deploy.sh runs it on the server (the default) or on the operator's machine (--local).
# Needs Elixir and Erlang (mise.toml) and the network for the first deps.get and the
# tailwind/esbuild downloads. The portal renders docs/community and docs/players at compile
# time, so they must be in the checkout.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

for dir in docs/community docs/players apps/bezgelor_portal/assets; do
  if [ ! -d "$dir" ]; then
    echo "build-release: $dir is missing; build from a full checkout" >&2
    exit 1
  fi
done

export MIX_ENV=prod

# What the release is built from, for the server's "is this fix in me" check. deploy/deploy.sh
# ships the file inside the source archive; from a checkout it is made here. The build time is
# stamped now.
if [ -e .git ] || [ ! -f release_info.json ]; then
  # In a checkout git is the authority (a file left by an earlier build is stale).
  deploy/release-info.sh --out release_info.json
fi
tmp="$(mktemp)"
# mktemp makes the file 0600; mix release copies that mode into the release, and the service
# (another user) could not read it: the server would report no build id.
chmod 0644 "$tmp"
jq --arg built "$(date -u +%Y-%m-%dT%H:%M:%SZ)" '.build_time = $built' release_info.json >"$tmp"
mv "$tmp" release_info.json
if [ "$(jq -r '.commit // empty' release_info.json)" = "" ]; then
  echo "build-release: warning: no commit recorded (not a git checkout, and no release_info.json in the source)" >&2
fi

mix local.hex --if-missing --force >/dev/null
mix local.rebar --if-missing --force >/dev/null
mix deps.get --only prod
mix compile
# SKIP_ASSETS=1 leaves the portal's assets unbuilt. It exists for a rehearsal on a machine with no
# network access (the tailwind and esbuild downloads fail there); a release for players must not
# be built with it. deploy/test/rehearse-release.sh sets it, and says so.
if [ "${SKIP_ASSETS:-0}" = 1 ]; then
  echo "build-release: warning: SKIP_ASSETS=1, the portal's assets are not built; not for players" >&2
else
  (
    cd apps/bezgelor_portal
    mix assets.setup
    mix assets.deploy
  )
fi
# The compiled game data (priv/compiled of bezgelor_data, with a manifest of the source digests) goes
# into the release, so the server reads it and never writes into the read-only release
# (docs/deploy/README.md, "Game data"). Before mix release, which copies priv/.
(cd apps/bezgelor_data && mix bezgelor_data.compile)
mix release bezgelor --overwrite

version="$(sed -n 's/^ *version: "\(.*\)",$/\1/p' mix.exs | head -n1)"
tarball="$root/_build/prod/bezgelor-$version.tar.gz"
if [ ! -f "$tarball" ]; then
  echo "build-release: expected $tarball after mix release" >&2
  exit 1
fi
echo "$tarball"
