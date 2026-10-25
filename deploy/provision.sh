#!/usr/bin/env bash
# Provision a Debian 12 or Ubuntu 24.04 server for Bezgelor (docs/deploy/README.md). Run as root, from a
# copy of this deploy/ directory on the server; `deploy/deploy.sh --host HOST provision` copies
# it there and runs it. Safe to run again: every step checks before it changes anything, and an
# instance's settings file is written only when it does not exist.
#
#   DOMAIN=bezgelor.com ACME_EMAIL=you@example.com ./provision.sh
#
# Settings (environment):
#   DOMAIN       the website's host name (default bezgelor.com), for the first instance;
#                www.DOMAIN redirects to it
#   INSTANCE     the first instance's name (default production); INSTANCE=none provisions the
#                server only, and instances are added later with `bezgelor-instance add`
#   ACME_EMAIL   contact address for the Let's Encrypt account Caddy registers (optional)
#   SWAP_SIZE    swap file to create when the server has none (default 4G; 0 for none). The
#                release is built on the server, and compiling the world app needs memory.
#
# What it does: a service user (bezgelor) and a build user (bezbuild); Postgres 16 and Caddy
# from their official apt repositories; mise and the compilers for the pinned Erlang and Elixir
# (installed by the first `bezgelor-release build`, from the repository's mise.toml); ufw allowing
# only 22, 80 and 443 (each instance opens its game ports); security updates applied automatically
# (no automatic reboot); the systemd template units (one instance each: the server, its nightly
# backup and its health check); the Caddyfile; journald retention; the server-side tools, with
# restic for the off-server copies (bezgelor-offsite); and the first instance (settings with fresh
# secrets, database, web host name, game ports in the firewall).
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOMAIN="${DOMAIN:-bezgelor.com}"
INSTANCE="${INSTANCE:-production}"
ACME_EMAIL="${ACME_EMAIL:-}"
SWAP_SIZE="${SWAP_SIZE:-4G}"

APP_USER=bezgelor
BUILD_USER=bezbuild
APP_HOME=/var/lib/bezgelor
BUILD_HOME=/var/lib/bezbuild
RELEASES_ROOT=/opt/bezgelor
CONF_DIR=/etc/bezgelor
BACKUP_DIR=/var/backups/bezgelor

log() { printf '==> %s\n' "$*"; }

if [ "$(id -u)" -ne 0 ]; then
  echo "provision: run as root" >&2
  exit 1
fi
. /etc/os-release
case "${ID:-}:${VERSION_ID:-}" in
  debian:12 | ubuntu:24.04) ;;
  *)
    echo "provision: written for Debian 12 and Ubuntu 24.04, this is ${PRETTY_NAME:-unknown}" >&2
    [ "${FORCE:-0}" = 1 ] || exit 1
    ;;
esac
codename="${VERSION_CODENAME:-noble}"
arch="$(dpkg --print-architecture)"

export DEBIAN_FRONTEND=noninteractive

# --- Packages ---------------------------------------------------------------------------------

log "base packages"
apt-get update -q
apt-get install -y -q ca-certificates curl gnupg ufw rsync git jq openssl unzip \
  build-essential autoconf m4 libncurses-dev libssl-dev zlib1g-dev locales \
  unattended-upgrades restic

# Security updates install themselves. A reboot they need waits for an operator: no automatic
# reboot, because a reboot stops the game (docs/deploy/production-go-live.md, "Day two").
install -d -m 0755 /etc/apt/apt.conf.d
if [ ! -f /etc/apt/apt.conf.d/20auto-upgrades ]; then
  printf '%s\n' 'APT::Periodic::Update-Package-Lists "1";' 'APT::Periodic::Unattended-Upgrade "1";' \
    'APT::Periodic::AutocleanInterval "7";' >/etc/apt/apt.conf.d/20auto-upgrades
fi
if [ ! -f /etc/apt/apt.conf.d/52bezgelor-unattended ]; then
  printf '%s\n' 'Unattended-Upgrade::Automatic-Reboot "false";' \
    'Unattended-Upgrade::Remove-Unused-Dependencies "true";' >/etc/apt/apt.conf.d/52bezgelor-unattended
fi
systemctl enable --now unattended-upgrades >/dev/null 2>&1 || true

install -d -m 0755 /etc/apt/keyrings

add_repo() { # name key-url list-line
  local name="$1" key_url="$2" line="$3"
  local key="/etc/apt/keyrings/$name.gpg" list="/etc/apt/sources.list.d/$name.list"
  if [ ! -s "$key" ]; then
    curl -fsSL "$key_url" | gpg --dearmor --yes -o "$key"
    chmod 0644 "$key"
  fi
  if [ ! -f "$list" ] || [ "$(cat "$list")" != "$line" ]; then
    printf '%s\n' "$line" >"$list"
  fi
}

log "apt repositories: PostgreSQL (PGDG), Caddy, mise"
add_repo pgdg https://www.postgresql.org/media/keys/ACCC4CF8.asc \
  "deb [signed-by=/etc/apt/keyrings/pgdg.gpg] https://apt.postgresql.org/pub/repos/apt $codename-pgdg main"
add_repo caddy-stable https://dl.cloudsmith.io/public/caddy/stable/gpg.key \
  "deb [signed-by=/etc/apt/keyrings/caddy-stable.gpg] https://dl.cloudsmith.io/public/caddy/stable/deb/debian any-version main"
add_repo mise https://mise.jdx.dev/gpg-key.pub \
  "deb [signed-by=/etc/apt/keyrings/mise.gpg arch=$arch] https://mise.jdx.dev/deb stable main"

apt-get update -q
apt-get install -y -q postgresql-16 postgresql-client-16 caddy mise

# A UTF-8 locale: Elixir warns without one and Postgres takes the cluster's encoding from it.
if ! locale -a 2>/dev/null | grep -qi '^c\.utf-\?8$'; then
  locale-gen C.UTF-8 >/dev/null || true
fi

# --- Swap -------------------------------------------------------------------------------------

if [ "$SWAP_SIZE" != 0 ] && ! swapon --show --noheadings | grep -q .; then
  log "swap file /swapfile ($SWAP_SIZE)"
  if [ ! -f /swapfile ]; then
    fallocate -l "$SWAP_SIZE" /swapfile
    chmod 0600 /swapfile
    mkswap /swapfile >/dev/null
  fi
  swapon /swapfile
  grep -q '^/swapfile ' /etc/fstab || echo '/swapfile none swap sw 0 0' >>/etc/fstab
fi

# --- Users and directories -------------------------------------------------------------------

log "users $APP_USER and $BUILD_USER"
id "$APP_USER" >/dev/null 2>&1 ||
  useradd --system --home-dir "$APP_HOME" --create-home --shell /usr/sbin/nologin "$APP_USER"
id "$BUILD_USER" >/dev/null 2>&1 ||
  useradd --system --home-dir "$BUILD_HOME" --create-home --shell /bin/bash "$BUILD_USER"

# Per-instance directories (/opt/bezgelor/<instance>, /var/lib/bezgelor/<instance>) are made by
# `bezgelor-instance add`.
install -d -o "$APP_USER" -g "$APP_USER" -m 0750 "$APP_HOME"
install -d -o "$BUILD_USER" -g "$BUILD_USER" -m 0755 "$BUILD_HOME"
install -d -o root -g root -m 0755 "$RELEASES_ROOT"
install -d -o root -g "$APP_USER" -m 0750 "$CONF_DIR"
install -d -o postgres -g postgres -m 0750 "$BACKUP_DIR"

# --- Server-side tools and units -------------------------------------------------------------

log "bezgelor-release, bezgelor-instance, bezgelor-backup, bezgelor-offsite, bezgelor-health"
for tool in bezgelor-release bezgelor-instance bezgelor-backup bezgelor-offsite bezgelor-health; do
  install -m 0755 "$here/bin/$tool" "/usr/local/sbin/$tool"
done
# The templates bezgelor-instance renders: the settings file and the Caddy site.
install -d -m 0755 /usr/local/share/bezgelor
install -m 0644 "$here/env.example" "$here/caddy-site.tmpl" /usr/local/share/bezgelor/

log "systemd units"
for unit in "$here"/systemd/*.service "$here"/systemd/*.timer; do
  install -m 0644 "$unit" "/etc/systemd/system/$(basename "$unit")"
done
install -d -m 0755 /etc/systemd/journald.conf.d
install -m 0644 "$here/journald-bezgelor.conf" /etc/systemd/journald.conf.d/bezgelor.conf
systemctl daemon-reload
systemctl restart systemd-journald

# --- Postgres ---------------------------------------------------------------------------------

log "postgres 16"
systemctl enable --now postgresql >/dev/null

# --- Caddy ------------------------------------------------------------------------------------

log "Caddyfile (each instance's host name is a file in /etc/caddy/sites)"
if [ -n "$ACME_EMAIL" ]; then
  acme_line="email $ACME_EMAIL"
else
  acme_line="# email (set ACME_EMAIL when provisioning)"
fi
install -d -o caddy -g caddy -m 0755 /var/log/caddy
install -d -m 0755 /etc/caddy/sites
sed -e "s|@ACME_EMAIL_LINE@|$acme_line|" "$here/Caddyfile" >/etc/caddy/Caddyfile.new
# Validated as the caddy user, so a log file it opens belongs to caddy.
runuser -u caddy -- caddy validate --adapter caddyfile --config /etc/caddy/Caddyfile.new >/dev/null
mv /etc/caddy/Caddyfile.new /etc/caddy/Caddyfile
systemctl enable caddy >/dev/null
systemctl reload-or-restart caddy

# --- Firewall ---------------------------------------------------------------------------------

log "ufw: 22, 80, 443 (each instance opens its own game ports)"
ufw default deny incoming >/dev/null
ufw default allow outgoing >/dev/null
ufw limit 22/tcp >/dev/null
ufw allow 80/tcp >/dev/null # Let's Encrypt's HTTP-01 challenge, and the redirect to HTTPS
ufw allow 443/tcp >/dev/null
ufw --force enable >/dev/null

# --- The first instance -----------------------------------------------------------------------

if [ "$INSTANCE" = none ]; then
  log "done. No instance created; add one with: bezgelor-instance add NAME --host HOST (docs/deploy/README.md)"
  exit 0
fi

log "first instance: $INSTANCE ($DOMAIN)"
/usr/local/sbin/bezgelor-instance add "$INSTANCE" --host "$DOMAIN" --www --auth

log "done. Next: edit /etc/bezgelor/$INSTANCE.env (RESEND_API_KEY, check WORLD_PUBLIC_ADDRESS), then deploy (docs/deploy/README.md)"
