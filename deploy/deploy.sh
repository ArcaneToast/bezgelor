#!/usr/bin/env bash
# Deploy Bezgelor to a server provisioned by deploy/provision.sh. Runs on the operator's
# machine, from a checkout of this repository, and talks to the server as root over SSH;
# the server side is bezgelor-release (deploy/bin/). docs/deploy/README.md has the procedure.
#
#   deploy/deploy.sh --host HOST provision     copy deploy/ to the server and run provision.sh
#                                              (passes DOMAIN, ACME_EMAIL and SWAP_SIZE on)
#   deploy/deploy.sh --host HOST deploy [REF]  build REF (default HEAD) and make it current
#   deploy/deploy.sh --host HOST rollback      switch back to the previous release
#   deploy/deploy.sh --host HOST status        releases, service state and /health
#
# Options:
#   --host HOST   the server (or BEZGELOR_HOST); SSH as root unless --user says otherwise
#   --user USER   the SSH user (default root)
#   --local       build the release on this machine and upload it, instead of building on the
#                 server. Only for a build machine whose OS matches the server (Ubuntu 24.04):
#                 a release carries its Erlang runtime, linked against the build machine's glibc.
#
# The release is built from the committed tree at REF (`git archive`), never from uncommitted
# changes. The server keeps the last 5 releases (bezgelor-release prune).
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
host="${BEZGELOR_HOST:-}"
user=root
local_build=0

usage() {
  sed -n '2,24p' "$0" | sed 's/^# \{0,1\}//'
  exit 2
}

while [ $# -gt 0 ]; do
  case "$1" in
    --host)
      host="${2:-}"
      shift 2
      ;;
    --user)
      user="${2:-}"
      shift 2
      ;;
    --local)
      local_build=1
      shift
      ;;
    -h | --help) usage ;;
    -*) usage ;;
    *) break ;;
  esac
done

command="${1:-}"
[ -n "$command" ] || usage
shift
[ -n "$host" ] || {
  echo "deploy: no server; pass --host HOST or set BEZGELOR_HOST" >&2
  exit 2
}

target="$user@$host"
ssh_opts=(-o BatchMode=yes -o ServerAliveInterval=30)
# The remote command is built here on purpose (ids and settings expand locally).
# shellcheck disable=SC2029
remote() { ssh "${ssh_opts[@]}" "$target" "$@"; }

if [ "$user" = root ]; then
  sudo_prefix=""
else
  sudo_prefix="sudo "
fi

provision() {
  echo "==> copying deploy/ to $host:/root/bezgelor-deploy and provisioning"
  tar -C "$repo/deploy" -cf - . |
    remote "${sudo_prefix}rm -rf /root/bezgelor-deploy && ${sudo_prefix}mkdir -p /root/bezgelor-deploy && ${sudo_prefix}tar -x -C /root/bezgelor-deploy"
  remote "${sudo_prefix}env DOMAIN='${DOMAIN:-bezgelor.com}' ACME_EMAIL='${ACME_EMAIL:-}' SWAP_SIZE='${SWAP_SIZE:-4G}' /root/bezgelor-deploy/provision.sh"
}

deploy() {
  local ref="${1:-HEAD}" sha id
  sha="$(git -C "$repo" rev-parse --verify "$ref^{commit}")"
  id="$(date -u +%Y%m%dT%H%M%SZ)-${sha:0:10}"
  if [ "$ref" = HEAD ] && [ -n "$(git -C "$repo" status --porcelain --untracked-files=no)" ]; then
    echo "deploy: note: uncommitted changes are not deployed (building $sha)" >&2
  fi

  # The server-side tool from this checkout, so it matches the release being deployed.
  echo "==> updating bezgelor-release on $host"
  remote "${sudo_prefix}tee /usr/local/sbin/bezgelor-release >/dev/null && ${sudo_prefix}chmod 0755 /usr/local/sbin/bezgelor-release" \
    <"$repo/deploy/bin/bezgelor-release"

  if [ "$local_build" = 1 ]; then
    local tmp tarball
    tmp="$(mktemp -d)"
    trap 'rm -rf "$tmp"' EXIT
    echo "==> building $sha locally in $tmp"
    git -C "$repo" archive --format=tar "$sha" | tar -x -C "$tmp"
    tarball="$("$tmp/deploy/build-release.sh" | tail -n1)"
    echo "==> uploading $(du -h "$tarball" | cut -f1) release as $id"
    remote "${sudo_prefix}bezgelor-release receive-tarball $id" <"$tarball"
  else
    echo "==> sending source $sha to $host as $id"
    git -C "$repo" archive --format=tar "$sha" | remote "${sudo_prefix}bezgelor-release receive-source $id"
    echo "==> building on $host"
    remote "${sudo_prefix}bezgelor-release build $id"
  fi

  echo "==> activating $id"
  remote "${sudo_prefix}bezgelor-release activate $id"
  remote "${sudo_prefix}bezgelor-release prune" || true
  echo "==> deployed $id"
}

case "$command" in
  provision) provision ;;
  deploy) deploy "${1:-HEAD}" ;;
  rollback) remote "${sudo_prefix}bezgelor-release rollback" ;;
  status) remote "${sudo_prefix}bezgelor-release status" ;;
  *) usage ;;
esac
