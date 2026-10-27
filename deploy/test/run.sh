#!/usr/bin/env bash
# Headless tests of the deploy tools: release-info.sh, bezgelor-release, bezgelor-instance,
# bezgelor-backup and bezgelor-health, run against a scratch directory with stand-ins for
# systemctl, curl, psql and ufw. Nothing is installed and no server is contacted. Needs bash,
# git, jq and tar.
#
#   deploy/test/run.sh
#
# What this cannot show: real systemd units, Postgres, Caddy and a mix release. docs/deploy/README.md
# says what was and was not run.
set -uo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
failures=0
checks=0

ok() { checks=$((checks + 1)); }
fail() {
  checks=$((checks + 1))
  failures=$((failures + 1))
  echo "FAIL: $*"
}
assert_eq() { # name expected actual
  if [ "$2" = "$3" ]; then ok; else fail "$1: expected '$2', got '$3'"; fi
}
assert_contains() { # name text needle
  if printf '%s' "$2" | grep -qF -- "$3"; then ok; else fail "$1: no '$3' in: $2"; fi
}
assert_not_contains() { # name text needle
  if printf '%s' "$2" | grep -qF -- "$3"; then fail "$1: unexpected '$3' in: $2"; else ok; fi
}
assert_fails() { # name command...
  local name="$1"
  shift
  if "$@" >/dev/null 2>&1; then fail "$name: should have failed"; else ok; fi
}
section() { echo "== $*"; }

# --- Stand-ins -------------------------------------------------------------------------------

mkdir -p "$T/bin"
cat >"$T/bin/systemctl" <<'EOF'
#!/bin/sh
echo "systemctl $*" >>"$FAKE_LOG"
case "$1" in
  is-failed) exit 1 ;;
  is-active) [ -f "$FAKE_DIR/active" ] && exit 0 || exit 3 ;;
  show) cat "$FAKE_DIR/activestate" 2>/dev/null || echo active ;;
esac
exit 0
EOF
# The health answer depends on the instance's current release: a release whose id starts with
# "bad" never answers.
cat >"$T/bin/curl" <<'EOF'
#!/bin/sh
case "$*" in
  *"-o /dev/null"*)
    if [ -f "$FAKE_DIR/api_down" ]; then printf '000'; exit 7; fi
    printf '200'
    ;;
  *%{http_code}*)
    if [ -n "$FAKE_CURRENT" ] && [ -L "$FAKE_CURRENT" ]; then
      case "$(basename "$(readlink "$FAKE_CURRENT")")" in
        *bad*) printf '\n000'; exit 7 ;;
      esac
    fi
    if [ -f "$FAKE_DIR/api_down" ]; then printf '\n000'; exit 7; fi
    printf '{"status":"ok"}\n200'
    ;;
  *) printf '' ;;
esac
EOF
cat >"$T/bin/psql" <<'EOF'
#!/bin/sh
echo "psql $*" >>"$FAKE_LOG"
cat >>"$FAKE_LOG"
EOF
cat >"$T/bin/ufw" <<'EOF'
#!/bin/sh
echo "ufw $*" >>"$FAKE_LOG"
EOF
chmod +x "$T"/bin/*
export PATH="$T/bin:$PATH"
export FAKE_DIR="$T/fake" FAKE_LOG="$T/fake/log"
mkdir -p "$FAKE_DIR"
: >"$FAKE_LOG"

# --- release-info.sh -------------------------------------------------------------------------

section "release-info.sh"
R="$T/repo"
mkdir -p "$R/deploy"
cp "$repo/deploy/release-info.sh" "$R/deploy/"
printf 'defmodule X do\n  def project do\n    [\n      version: "1.2.3",\n    ]\n  end\nend\n' >"$R/mix.exs"
(
  cd "$R" || exit 1
  git init -q -b main .
  git config user.email t@example.invalid
  git config user.name t
  for i in 1 2 3 4 5; do
    echo "$i" >"f$i"
    git add .
    git commit -q -m "c$i"
    [ "$i" = 2 ] && git tag v1.0.0
    [ "$i" = 4 ] && git tag v1.1.0
  done
)
head_sha="$(git -C "$R" rev-parse HEAD)"
v110_sha="$(git -C "$R" rev-parse v1.1.0)"
info="$("$R/deploy/release-info.sh" --out -)"
assert_eq "untagged head: tag" null "$(jq -r .tag <<<"$info")"
assert_eq "untagged head: commit" "$head_sha" "$(jq -r .commit <<<"$info")"
assert_eq "previous tag" v1.1.0 "$(jq -r .previous_tag <<<"$info")"
assert_eq "commits since previous tag" 1 "$(jq -r .commits_since_previous_tag <<<"$info")"
assert_eq "version from mix.exs" 1.2.3 "$(jq -r .version <<<"$info")"
assert_eq "whole history listed" 5 "$(jq '.commits | length' <<<"$info")"
assert_eq "not truncated" false "$(jq -r .truncated <<<"$info")"
assert_eq "newest first" "$head_sha" "$(jq -r '.commits[0]' <<<"$info")"
info="$("$R/deploy/release-info.sh" --commit v1.1.0 --out -)"
assert_eq "tagged commit: tag" v1.1.0 "$(jq -r .tag <<<"$info")"
assert_eq "tagged commit: previous tag" v1.0.0 "$(jq -r .previous_tag <<<"$info")"
assert_eq "tagged commit: since" 2 "$(jq -r .commits_since_previous_tag <<<"$info")"
assert_eq "tagged commit: commit" "$v110_sha" "$(jq -r .commit <<<"$info")"
assert_eq "tagged commit: ancestors only" 4 "$(jq '.commits | length' <<<"$info")"
info="$("$R/deploy/release-info.sh" --window 3 --out -)"
assert_eq "window: length" 3 "$(jq '.commits | length' <<<"$info")"
assert_eq "window: truncated" true "$(jq -r .truncated <<<"$info")"
"$R/deploy/release-info.sh" --out "$T/info.json" && assert_eq "writes a file" 1.2.3 "$(jq -r .version "$T/info.json")"
assert_fails "bad window" "$R/deploy/release-info.sh" --window x
# A source archive: no history, so no commit.
mkdir -p "$T/plain/deploy"
cp "$repo/deploy/release-info.sh" "$T/plain/deploy/"
cp "$R/mix.exs" "$T/plain/"
info="$("$T/plain/deploy/release-info.sh" --out -)"
assert_eq "no history: commit null" null "$(jq -r .commit <<<"$info")"
assert_eq "no history: no commits" 0 "$(jq '.commits | length' <<<"$info")"
# The file travels inside the archive deploy.sh sends.
cp "$T/info.json" "$T/release_info.json"
git -C "$R" archive --format=tar --add-file="$T/release_info.json" HEAD >"$T/src.tar"
assert_contains "archive holds release_info.json" "$(tar -tf "$T/src.tar")" release_info.json

# --- bezgelor-release ------------------------------------------------------------------------

section "bezgelor-release"
export INSTALL_ROOT="$T/opt" CONF_DIR="$T/etc" APP_HOME_BASE="$T/var" BUILD_HOME="$T/build"
export APP_USER="$(id -un)" BUILD_USER="$(id -un)" SYSTEMCTL="$T/bin/systemctl" HEALTH_WAIT=2
export FAKE_CURRENT="$INSTALL_ROOT/alpha/current"
mkdir -p "$CONF_DIR" "$APP_HOME_BASE/alpha" "$BUILD_HOME"
cat >"$CONF_DIR/alpha.env" <<'EOF'
DATABASE_URL=ecto://u:p@127.0.0.1:5432/db
SECRET_KEY_BASE=x
CLOAK_KEY=y
PHX_HOST=alpha.example
WORLD_PUBLIC_ADDRESS=192.0.2.1
RESEND_API_KEY=re_test
API_PORT=4999
REALM_NAME="Alpha Realm"
EOF
REL="$repo/deploy/bin/bezgelor-release"

make_tarball() { # id
  local d="$T/tb/$1"
  mkdir -p "$d/bin" "$d/releases/0.1.0"
  printf '#!/bin/sh\necho "%s $*" >>"$FAKE_LOG"\n' "$1" >"$d/bin/bezgelor"
  chmod +x "$d/bin/bezgelor"
  printf '{"tag":"%s","commit":"abcdef1234567890","build_time":"2026-10-23T00:00:00Z"}\n' "$1" >"$d/releases/0.1.0/release_info.json"
  tar -czf "$T/tb/$1.tar.gz" -C "$d" .
}
install_release() { "$REL" --instance alpha receive-tarball "$1" <"$T/tb/$1.tar.gz" >/dev/null; }
link() { basename "$(readlink "$INSTALL_ROOT/alpha/$1" 2>/dev/null)" 2>/dev/null; }

for id in 20260101T000000Z-v1 20260102T000000Z-v2 20260103T000000Z-bad3 20260104T000000Z-v4; do make_tarball "$id"; done
assert_fails "an invalid instance name" "$REL" --instance "Bad Name" status
assert_fails "an invalid release id" "$REL" --instance alpha activate "../x"

install_release 20260101T000000Z-v1
assert_eq "installed" 1 "$([ -x "$INSTALL_ROOT/alpha/releases/20260101T000000Z-v1/bin/bezgelor" ] && echo 1)"
assert_eq "release id recorded" 20260101T000000Z-v1 "$(cat "$INSTALL_ROOT/alpha/releases/20260101T000000Z-v1/BEZGELOR_RELEASE_ID")"
assert_fails "installing an id twice" "$REL" --instance alpha receive-tarball 20260101T000000Z-v1 </dev/null

out="$("$REL" --instance alpha --dry-run activate 20260101T000000Z-v1 2>&1)"
assert_contains "dry run prints the link" "$out" "[dry-run] $INSTALL_ROOT/alpha/current -> releases/20260101T000000Z-v1"
assert_contains "dry run prints the restart" "$out" "[dry-run] $T/bin/systemctl restart bezgelor@alpha"
assert_eq "dry run changes no link" "" "$(link current)"

: >"$FAKE_LOG"
out="$("$REL" --instance alpha activate 20260101T000000Z-v1 2>&1)" && ok || fail "first activate: $out"
assert_eq "first activate: current" 20260101T000000Z-v1 "$(link current)"
assert_contains "migrations ran with the new release" "$(cat "$FAKE_LOG")" "20260101T000000Z-v1 eval BezgelorDb.Release.migrate()"
assert_contains "seed ran" "$(cat "$FAKE_LOG")" "BezgelorDb.Release.seed()"
assert_contains "the unit was restarted" "$(cat "$FAKE_LOG")" "systemctl restart bezgelor@alpha"

install_release 20260102T000000Z-v2
"$REL" --instance alpha activate 20260102T000000Z-v2 >/dev/null 2>&1 && ok || fail "second activate"
assert_eq "second activate: current" 20260102T000000Z-v2 "$(link current)"
assert_eq "second activate: previous" 20260101T000000Z-v1 "$(link previous)"

install_release 20260103T000000Z-bad3
out="$("$REL" --instance alpha activate 20260103T000000Z-bad3 2>&1)"
status=$?
assert_eq "an unhealthy release fails the command" 1 "$status"
assert_contains "says it rolled back" "$out" "rolled back"
assert_eq "rolled back: current" 20260102T000000Z-v2 "$(link current)"
assert_eq "rolled back: previous" 20260101T000000Z-v1 "$(link previous)"

out="$("$REL" --instance alpha status 2>&1)"
assert_contains "status marks the current release" "$out" "* 20260102T000000Z-v2"
assert_contains "status shows the release's tag" "$out" "abcdef1234 built 2026-10-23"

"$REL" --instance alpha rollback >/dev/null 2>&1 && ok || fail "rollback"
assert_eq "rollback: current" 20260101T000000Z-v1 "$(link current)"
assert_eq "rollback: previous" 20260102T000000Z-v2 "$(link previous)"

install_release 20260104T000000Z-v4
"$REL" --instance alpha prune 1 >/dev/null 2>&1
assert_eq "prune keeps the current release" 1 "$([ -d "$INSTALL_ROOT/alpha/releases/20260101T000000Z-v1" ] && echo 1)"
assert_eq "prune keeps the previous release" 1 "$([ -d "$INSTALL_ROOT/alpha/releases/20260102T000000Z-v2" ] && echo 1)"
assert_eq "prune keeps the newest" 1 "$([ -d "$INSTALL_ROOT/alpha/releases/20260104T000000Z-v4" ] && echo 1)"
assert_eq "prune deletes the rest" "" "$([ -d "$INSTALL_ROOT/alpha/releases/20260103T000000Z-bad3" ] && echo 1)"

# A first release that is unhealthy has nothing to go back to.
mkdir -p "$APP_HOME_BASE/beta"
sed 's/alpha/beta/g' "$CONF_DIR/alpha.env" >"$CONF_DIR/beta.env"
export FAKE_CURRENT="$INSTALL_ROOT/beta/current"
"$REL" --instance beta receive-tarball 20260103T000000Z-bad3 <"$T/tb/20260103T000000Z-bad3.tar.gz" >/dev/null
out="$("$REL" --instance beta activate 20260103T000000Z-bad3 2>&1)"
assert_contains "no earlier release" "$out" "no earlier release to go back to"
assert_eq "instances are separate" 20260101T000000Z-v1 "$(link current)"
sed -i 's/^RESEND_API_KEY=.*/RESEND_API_KEY=REPLACE_ME/' "$CONF_DIR/beta.env"
assert_fails "a REPLACE_ME setting stops activate" "$REL" --instance beta activate 20260103T000000Z-bad3

# --- bezgelor-instance -----------------------------------------------------------------------

section "bezgelor-instance"
INST="$repo/deploy/bin/bezgelor-instance"
export TEMPLATE_DIR="$repo/deploy" CADDY_SITES_DIR="$T/caddy" SYSTEMD_DIR="$T/systemd" SET_OWNERS=0
export PSQL_CMD="$T/bin/psql"
rm -rf "$CONF_DIR" "$INSTALL_ROOT" "$APP_HOME_BASE"
mkdir -p "$CONF_DIR"
: >"$FAKE_LOG"

out="$("$INST" add production --host prod.example --www --auth --public-address 192.0.2.10 --dry-run 2>&1)"
assert_contains "dry run names the env file" "$out" "write $CONF_DIR/production.env"
assert_contains "dry run names the caddy site" "$out" "$CADDY_SITES_DIR/production.caddy"
assert_contains "dry run enables the unit" "$out" "enable bezgelor@production.service"
assert_contains "dry run opens the ports" "$out" "ufw allow 24000/tcp"
assert_eq "dry run creates nothing" "" "$(ls "$CONF_DIR" 2>/dev/null)$(ls "$T/caddy" 2>/dev/null)"

out="$("$INST" add production --host prod.example --www --auth --public-address 192.0.2.10 2>&1)" && ok || fail "add production: $out"
P="$CONF_DIR/production.env"
for line in PHX_HOST=prod.example PORT=4000 API_PORT=4002 WORLD_PORT=24000 REALM_ID=1 START_AUTH=on START_REALM=on \
  WORLD_PUBLIC_ADDRESS=192.0.2.10 RELEASE_NODE=bezgelor_production 'REALM_NAME="Bezgelor"'; do
  assert_contains "production env: $line" "$(cat "$P")" "$line"
done
assert_eq "no placeholder is left in the env file" "" "$(grep -E '@[A-Z_]+@' "$P")"
assert_eq "env file is private" 640 "$(stat -c %a "$P")"
assert_contains "database url names the instance's database" "$(cat "$P")" "/bezgelor_production"
assert_contains "caddy proxies the portal" "$(cat "$T/caddy/production.caddy")" "reverse_proxy 127.0.0.1:4000"
assert_contains "caddy redirects www" "$(cat "$T/caddy/production.caddy")" "www.prod.example"
assert_contains "the role and database were created" "$(cat "$FAKE_LOG")" "CREATE DATABASE"
assert_contains "timers enabled" "$(cat "$FAKE_LOG")" "enable --now bezgelor-backup@production.timer bezgelor-health@production.timer"
secret1="$(sed -n 's/^SECRET_KEY_BASE=//p' "$P")"

out="$("$INST" add testing --host test.example --public-address 192.0.2.10 --cpu-weight 300 --memory-max 3G 2>&1)" && ok || fail "add testing: $out"
TST="$CONF_DIR/testing.env"
for line in PORT=4010 API_PORT=4012 WORLD_PORT=24001 REALM_ID=2 START_AUTH=off START_REALM=off RELEASE_NODE=bezgelor_testing 'REALM_NAME="Bezgelor testing"'; do
  assert_contains "testing env: $line" "$(cat "$TST")" "$line"
done
assert_not_contains "secrets are per instance" "$(cat "$TST")" "$secret1"
assert_not_contains "no www for testing" "$(cat "$T/caddy/testing.caddy")" "www."
assert_contains "limits drop-in" "$(cat "$SYSTEMD_DIR/bezgelor@testing.service.d/limits.conf")" "MemoryMax=3G"
assert_fails "a second login server on the same ports" "$INST" add other --host o.example --auth --public-address 192.0.2.10
assert_fails "a missing host" "$INST" add nohost --public-address 192.0.2.10
assert_fails "a bad instance name" "$INST" add "Bad_Name" --host x.example
assert_fails "a port in use" "$INST" add dup --host d.example --world-port 24000 --public-address 192.0.2.10
before="$(cat "$P")"
"$INST" add production --host prod.example --www --auth --public-address 192.0.2.10 >/dev/null 2>&1 && ok || fail "add again"
assert_eq "an existing env file is kept" "$before" "$(cat "$P")"
assert_contains "list shows both" "$("$INST" list 2>&1)" "testing"

# --- bezgelor-backup -------------------------------------------------------------------------

section "bezgelor-backup"
BK="$repo/deploy/bin/bezgelor-backup"
mkdir -p "$T/backups"
printf 'BACKUP_DIR=%s\nBACKUP_KEEP_DAYS=7\nBACKUP_KEEP_MIN=3\n' "$T/backups" >"$CONF_DIR/backup.env"
mkdir -p "$T/backups/testing"
for d in 40 35 30 25 20; do
  f="$T/backups/testing/testing-2026090${d%?}T000000Z-$d.dump"
  : >"$f"
  touch -d "$d days ago" "$f"
done
out="$("$BK" --instance testing --dry-run dump 2>&1)"
assert_contains "dumps the instance's database" "$out" "pg_dump --format=custom --compress=6"
assert_contains "database name from DATABASE_URL" "$out" "bezgelor_testing"
assert_contains "dump goes under the instance" "$out" "$T/backups/testing/testing-"
assert_contains "retention deletes the oldest" "$out" "rm -f $T/backups/testing/testing-2026090"
assert_eq "keeps the newest three (two old ones are deleted)" 2 "$(grep -c 'retention: deleting' <<<"$out")"
assert_contains "warns that the copy is local" "$out" "BACKUP_COPY_COMMAND is not set"
assert_fails "an unknown instance" "$BK" --instance nope --dry-run dump
dump20="$(ls "$T"/backups/testing/*-20.dump)"
out="$("$BK" --instance testing --dry-run restore "$dump20" --yes 2>&1)"
assert_contains "restore replaces the instance's database" "$out" "createdb --owner=bezgelor_testing --encoding=UTF8 --template=template0 bezgelor_testing"
out="$("$BK" --instance testing --dry-run verify "$dump20" 2>&1)"
assert_contains "verify uses a scratch database" "$out" "bezgelor_testing_restore_check"

# --- bezgelor-offsite ------------------------------------------------------------------------

section "bezgelor-offsite"
OS="$repo/deploy/bin/bezgelor-offsite"
OSDIR="$T/offsite"
mkdir -p "$OSDIR/conf" "$OSDIR/bin"
cat >"$OSDIR/bin/restic" <<'EOF2'
#!/bin/sh
echo "restic $* repo=$RESTIC_REPOSITORY" >>"$FAKE_LOG"
case "$1" in
  cat) [ -f "$FAKE_DIR/restic-initialized" ] && exit 0 || exit 1 ;;
  init) touch "$FAKE_DIR/restic-initialized" ;;
  restore)
    target=""
    while [ $# -gt 0 ]; do
      [ "$1" = --target ] && target="$2"
      shift
    done
    mkdir -p "$target$OFFSITE_DUMP_DIR"
    cp "$OFFSITE_DUMP_SRC" "$target$OFFSITE_DUMP_DIR/$OFFSITE_DUMP_NAME"
    ;;
esac
exit 0
EOF2
cat >"$OSDIR/bin/bezgelor-backup" <<'EOF2'
#!/bin/sh
echo "bezgelor-backup $*" >>"$FAKE_LOG"
EOF2
chmod +x "$OSDIR/bin/restic" "$OSDIR/bin/bezgelor-backup"
cat >"$OSDIR/conf/offsite.env" <<'EOF2'
OFFSITE_S3_ENDPOINT=https://s3.example.invalid
OFFSITE_S3_BUCKET=bezgelor-backups
AWS_ACCESS_KEY_ID=AKIAEXAMPLE
AWS_SECRET_ACCESS_KEY=secret
EOF2
echo "pw" >"$OSDIR/conf/restic.pass"
echo "dump" >"$OSDIR/dump-src"
export CONF_DIR="$OSDIR/conf" RESTIC="$OSDIR/bin/restic" BEZGELOR_BACKUP="$OSDIR/bin/bezgelor-backup"
export OFFSITE_DUMP_DIR=/var/backups/bezgelor/production OFFSITE_DUMP_NAME=production-20261019T033012Z.dump OFFSITE_DUMP_SRC="$OSDIR/dump-src"
: >"$FAKE_LOG"
dump="$OSDIR/production-20261019T033012Z.dump"
cp "$OSDIR/dump-src" "$dump"

out="$("$OS" put "$dump" 2>&1)"
assert_contains "put copies the dump" "$out" "copied production-20261019T033012Z.dump"
assert_contains "put uses the S3 repository" "$(cat "$FAKE_LOG")" "repo=s3:https://s3.example.invalid/bezgelor-backups/bezgelor"
assert_contains "put tags the instance" "$(cat "$FAKE_LOG")" "--tag instance-production"
assert_fails "put refuses a file that is not a dump" "$OS" put "$OSDIR/notes.txt"
assert_fails "put refuses a dump of an unknown name" "$OS" put "$OSDIR/x.dump"

out="$("$OS" prune 2>&1)"
assert_contains "prune keeps 7 daily and 4 weekly" "$(cat "$FAKE_LOG")" "--keep-daily 7 --keep-weekly 4 --prune"
assert_contains "prune groups by host and tags" "$(cat "$FAKE_LOG")" "--group-by host,tags"

: >"$FAKE_LOG"
rm -f "$FAKE_DIR/restic-initialized"
"$OS" init >/dev/null 2>&1
"$OS" init >/dev/null 2>&1
assert_contains "init creates the repository once" "$(grep -c '^restic init' "$FAKE_LOG")" "1"

: >"$FAKE_LOG"
out="$("$OS" verify production 2>&1)"
assert_contains "verify restores the newest snapshot of the instance" "$(cat "$FAKE_LOG")" "restore latest --tag instance-production"
assert_contains "verify runs the dump check" "$(cat "$FAKE_LOG")" "bezgelor-backup --instance production verify"
assert_contains "verify names the fetched dump" "$out" "fetched production-20261019T033012Z.dump"
assert_fails "verify refuses a bad instance name" "$OS" verify "No Good"
: >"$FAKE_LOG"
out="$("$OS" put "$dump" 2>&1)"
assert_contains "put applies the retention after the copy" "$(cat "$FAKE_LOG")" "forget --group-by host,tags --keep-daily 7"
restore_dir="$OSDIR/restore"
out="$("$OS" fetch production "$restore_dir" 2>&1)"
assert_eq "fetch prints the dump path" "$restore_dir$OFFSITE_DUMP_DIR/$OFFSITE_DUMP_NAME" "$out"
assert_fails "fetch needs a directory" "$OS" fetch production

# Settings: every required value, an https endpoint, a valid bucket, and a readable password file.
for missing in OFFSITE_S3_ENDPOINT OFFSITE_S3_BUCKET AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY; do
  cp "$OSDIR/conf/offsite.env" "$OSDIR/conf/offsite.env.bak"
  grep -v "^$missing=" "$OSDIR/conf/offsite.env.bak" >"$OSDIR/conf/offsite.env"
  assert_fails "a missing $missing is refused" "$OS" put "$dump"
  mv "$OSDIR/conf/offsite.env.bak" "$OSDIR/conf/offsite.env"
done
sed -i 's|^OFFSITE_S3_ENDPOINT=.*|OFFSITE_S3_ENDPOINT=s3.example.invalid|' "$OSDIR/conf/offsite.env"
assert_fails "an endpoint without a scheme is refused" "$OS" put "$dump"
sed -i 's|^OFFSITE_S3_ENDPOINT=.*|OFFSITE_S3_ENDPOINT=https://s3.example.invalid|; s|^OFFSITE_S3_BUCKET=.*|OFFSITE_S3_BUCKET=Bad_Bucket|' "$OSDIR/conf/offsite.env"
assert_fails "a bad bucket name is refused" "$OS" put "$dump"
sed -i 's|^OFFSITE_S3_BUCKET=.*|OFFSITE_S3_BUCKET=bezgelor-backups|' "$OSDIR/conf/offsite.env"
rm -f "$OSDIR/conf/restic.pass"
assert_fails "a missing repository password file is refused" "$OS" put "$dump"
echo "pw" >"$OSDIR/conf/restic.pass"
assert_fails "an unknown command" "$OS" frobnicate

# --- verify-dns.sh --------------------------------------------------------------------------

section "verify-dns.sh"
VD="$repo/deploy/production/verify-dns.sh"
DNSDIR="$T/dns"
mkdir -p "$DNSDIR/bin" "$DNSDIR/zone"
# A dig stand-in: the answer for "NAME TYPE" is the file zone/NAME TYPE (absent: no answer).
cat >"$DNSDIR/bin/dig" <<'EOF2'
#!/bin/sh
name=""; type=""
for a in "$@"; do
  case "$a" in
    @*|+*) ;;
    *) if [ -z "$name" ]; then name="$a"; else type="$a"; fi ;;
  esac
done
f="$DNSDIR_ZONE/$name $type"
[ -f "$f" ] && cat "$f"
exit 0
EOF2
chmod +x "$DNSDIR/bin/dig"
export DNSDIR_ZONE="$DNSDIR/zone"
printf '203.0.113.7\n' >"$DNSDIR/zone/example.test A"
printf '203.0.113.7\n' >"$DNSDIR/zone/www.example.test A"
out="$(PATH="$DNSDIR/bin:$PATH" "$VD" --ipv4 203.0.113.7 --domain example.test 2>&1)"
assert_contains "apex and www pass" "$out" "ok    www.example.test A 203.0.113.7"
assert_contains "no AAAA passes" "$out" "example.test has no AAAA record"
assert_contains "apex A passes" "$out" "ok    example.test A 203.0.113.7"
assert_fails "a wrong address fails the check" \
  env PATH="$DNSDIR/bin:$PATH" "$VD" --ipv4 198.51.100.1 --domain example.test
printf '2001:db8::66\n' >"$DNSDIR/zone/example.test AAAA"
out="$(PATH="$DNSDIR/bin:$PATH" "$VD" --ipv4 203.0.113.7 --domain example.test 2>&1)"
assert_contains "a stale AAAA is reported" "$out" "still has AAAA"
out="$(PATH="$DNSDIR/bin:$PATH" "$VD" --ipv4 203.0.113.7 --ipv6 2001:db8::66 --domain example.test 2>&1)"
assert_contains "a matching AAAA passes" "$out" "ok    example.test AAAA 2001:db8::66"
printf 'v=spf1 include:amazonses.example ~all\n' >"$DNSDIR/zone/send.example.test TXT"
printf '10 feedback.example.test.\n' >"$DNSDIR/zone/send.example.test MX"
out="$(PATH="$DNSDIR/bin:$PATH" "$VD" --ipv4 203.0.113.7 --domain example.test --return-path send.example.test --dkim resend._domainkey.example.test 2>&1)"
assert_contains "return path TXT and MX pass" "$out" "ok    send.example.test MX present"
assert_contains "a missing DKIM record fails" "$out" "resend._domainkey.example.test has no TXT record"
assert_fails "an address that is not IPv4 is refused" "$VD" --ipv4 bezgelor.com
assert_fails "--ipv4 is required" "$VD"

# --- bezgelor-health -------------------------------------------------------------------------

section "bezgelor-health"
HL="$repo/deploy/bin/bezgelor-health"
export STATE_DIRECTORY="$T/hstate"
sed -i 's/^API_PORT=.*/API_PORT=4012/' "$TST"
export FAKE_CURRENT=""
out="$("$HL" --instance testing 2>&1)"
assert_contains "ok on first run" "$out" "bezgelor health (testing): ok"
touch "$FAKE_DIR/api_down"
out="$("$HL" --instance testing 2>&1)"
assert_contains "one failure is not yet down" "$out" "confirming on the next run"
out="$("$HL" --instance testing 2>&1)"
assert_contains "two failures are down" "$out" "down"
rm -f "$FAKE_DIR/api_down"
echo inactive >"$FAKE_DIR/activestate"
out="$("$HL" --instance testing 2>&1)"
assert_contains "a stopped instance is not reported" "$out" "stopped or stopping"
assert_fails "an invalid instance" "$HL" --instance "No Good"

# --- bezgelor-notify -------------------------------------------------------------------------

section "bezgelor-notify"
NT="$repo/deploy/bin/bezgelor-notify"
export NOTIFY_ENV_FILE="$T/notify.env"
rm -f "$NOTIFY_ENV_FILE"
out="$("$NT" down ok "unreachable" 2>&1)" && ok || fail "notify without a destination exits 0: $out"
assert_contains "notify without a destination only logs" "$out" "down (was ok): unreachable"
assert_fails "notify needs three arguments" "$NT" down
printf 'NOTIFY_NTFY_URL=https://ntfy.example.com/alerts\nNOTIFY_PREFIX=test\n' >"$NOTIFY_ENV_FILE"
: >"$FAKE_LOG"
"$NT" degraded ok "queue lag" >/dev/null 2>&1
unset NOTIFY_ENV_FILE

# --- provision.sh --dry-run --------------------------------------------------------------------

section "provision.sh --dry-run"
out="$(env -i PATH="$PATH" HOME="$T" bash "$repo/deploy/provision.sh" --dry-run 2>&1)" && ok || fail "provision dry run: $out"
assert_contains "provision dry run says so" "$out" "DRY RUN"
assert_contains "provision dry run lists ufw" "$out" "ufw allow 443/tcp"
assert_contains "provision dry run installs the notifier" "$out" "/usr/local/sbin/bezgelor-notify"
assert_contains "provision dry run previews the instance" "$out" "ufw allow 23115/tcp"
assert_not_contains "provision dry run changes nothing" "$out" "provision: run as root"
assert_fails "provision rejects unknown arguments" bash "$repo/deploy/provision.sh" --bogus

echo
if [ "$failures" -eq 0 ]; then
  echo "deploy tests: $checks checks, all passed"
else
  echo "deploy tests: $failures of $checks checks FAILED"
  exit 1
fi
