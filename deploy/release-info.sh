#!/usr/bin/env bash
# Write release_info.json: what a release is built from, so the server can answer "is this fix
# in me?" without a git checkout (BezgelorWorld.ReleaseInfo, docs/deploy/README.md).
#
#   deploy/release-info.sh [--commit REF] [--out FILE] [--window N] [--version V]
#
#   --commit REF   the commit to describe (default HEAD)
#   --out FILE     where to write it (default release_info.json in the repository root);
#                  "-" writes to standard output
#   --window N     how many commits to list, newest first (default 2000, or
#                  BEZGELOR_RELEASE_WINDOW); the file says when the list was cut short
#   --version V    the application version (default: from the root mix.exs)
#
# The file:
#   version, tag (the tag on the commit, or null), commit (full hash), build_time (UTC),
#   previous_tag (the closest tag before this release, or null),
#   commits_since_previous_tag (a count, or null), truncated (true when the history is longer
#   than the window), commits (full hashes, newest first: the commit and every ancestor within
#   the window).
#
# Outside a git checkout (a source archive) it writes a file with a null commit, which the
# server treats as "unknown". deploy/deploy.sh makes the file where git is available and ships
# it inside the archive; deploy/build-release.sh stamps the build time.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ref=HEAD
out="$root/release_info.json"
window="${BEZGELOR_RELEASE_WINDOW:-2000}"
version=""

usage() {
  sed -n '2,24p' "$0" | sed 's/^# \{0,1\}//'
  exit 2
}

while [ $# -gt 0 ]; do
  case "$1" in
    --commit)
      ref="${2:-}"
      shift 2
      ;;
    --out)
      out="${2:-}"
      shift 2
      ;;
    --window)
      window="${2:-}"
      shift 2
      ;;
    --version)
      version="${2:-}"
      shift 2
      ;;
    -h | --help) usage ;;
    *) usage ;;
  esac
done

case "$window" in
  '' | *[!0-9]*)
    echo "release-info: --window needs a number" >&2
    exit 2
    ;;
esac
if [ "$window" -lt 1 ]; then
  echo "release-info: --window must be at least 1" >&2
  exit 2
fi
command -v jq >/dev/null || {
  echo "release-info: jq is required" >&2
  exit 1
}

if [ -z "$version" ]; then
  version="$(sed -n 's/^ *version: "\(.*\)",$/\1/p' "$root/mix.exs" | head -n1)"
fi

git_in() { git -C "$root" "$@"; }

commit=""
# Only this directory's own history counts: a source archive unpacked inside some other checkout
# is not that checkout.
if [ -e "$root/.git" ] && sha="$(git_in rev-parse --verify --quiet "$ref^{commit}" 2>/dev/null)"; then
  commit="$sha"
fi

tag=""
previous_tag=""
since=""
truncated=false
commits=""
if [ -n "$commit" ]; then
  tag="$(git_in tag --points-at "$commit" --sort=-version:refname | head -n1)"
  if [ -n "$tag" ]; then
    previous_tag="$(git_in describe --tags --abbrev=0 "$commit^" 2>/dev/null || true)"
  else
    previous_tag="$(git_in describe --tags --abbrev=0 "$commit" 2>/dev/null || true)"
  fi
  if [ -n "$previous_tag" ]; then
    since="$(git_in rev-list --count "$previous_tag..$commit")"
  fi
  commits="$(git_in rev-list --max-count="$((window + 1))" "$commit")"
  if [ "$(printf '%s\n' "$commits" | wc -l)" -gt "$window" ]; then
    truncated=true
    commits="$(printf '%s\n' "$commits" | head -n "$window")"
  fi
fi

json="$(printf '%s' "$commits" | jq -R -s \
  --arg version "$version" --arg tag "$tag" --arg commit "$commit" \
  --arg previous_tag "$previous_tag" --arg since "$since" \
  --arg built "$(date -u +%Y-%m-%dT%H:%M:%SZ)" --argjson truncated "$truncated" '
  {
    version: $version,
    tag: (if $tag == "" then null else $tag end),
    commit: (if $commit == "" then null else $commit end),
    build_time: $built,
    previous_tag: (if $previous_tag == "" then null else $previous_tag end),
    commits_since_previous_tag: (if $since == "" then null else ($since | tonumber) end),
    truncated: $truncated,
    commits: (split("\n") | map(select(length > 0)))
  }')"

if [ "$out" = "-" ]; then
  printf '%s\n' "$json"
else
  printf '%s\n' "$json" >"$out.partial"
  mv "$out.partial" "$out"
fi
