#!/usr/bin/env bash
# Provision an Ubuntu 24.04 server for Bezgelor (docs/deploy/README.md). Run as root, from a
# copy of this deploy/ directory on the server; `deploy/deploy.sh --host HOST provision` copies
# it there and runs it. Safe to run again: every step checks before it changes anything, and
# /etc/bezgelor/env is written only when it does not exist.
#
#   DOMAIN=bezgelor.com ACME_EMAIL=you@example.com ./provision.sh
#
# Settings (environment):
#   DOMAIN       the website's domain (default bezgelor.com); www.DOMAIN redirects to it
#   ACME_EMAIL   contact address for the Let's Encrypt account Caddy registers (optional)
#   SWAP_SIZE    swap file to create when the server has none (default 4G; 0 for none). The
#                release is built on the server, and compiling the world app needs memory.
#
# What it does: a service user (bezgelor) and a build user (bezbuild); Postgres 16 and Caddy
# from their official apt repositories; mise and the compilers for the pinned Erlang and Elixir
# (installed by the first `bezgelor-release build`, from the repository's mise.toml); ufw allowing
# only 22, 80, 443 and the game ports 6600, 23115 and 24000; the systemd units for the
# release, the nightly backup and the health check; the Caddyfile; journald retention; and
# /etc/bezgelor/env with fresh secrets.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOMAIN="${DOMAIN:-bezgelor.com}"
ACME_EMAIL="${ACME_EMAIL:-}"
SWAP_SIZE="${SWAP_SIZE:-4G}"

APP_USER=bezgelor
BUILD_USER=bezbuild
APP_HOME=/var/lib/bezgelor
BUILD_HOME=/var/lib/bezbuild
RELEASES_ROOT=/opt/bezgelor
CONF_DIR=/etc/bezgelor
ENV_FILE="$CONF_DIR/env"
BACKUP_DIR=/var/backups/bezgelor

log() { printf '==> %s\n' "$*"; }

if [ "$(id -u)" -ne 0 ]; then
  echo "provision: run as root" >&2
  exit 1
fi
. /etc/os-release
if [ "${ID:-}" != ubuntu ] || [ "${VERSION_ID:-}" != 24.04 ]; then
  echo "provision: written for Ubuntu 24.04, this is ${PRETTY_NAME:-unknown}" >&2
  [ "${FORCE:-0}" = 1 ] || exit 1
fi
codename="${VERSION_CODENAME:-noble}"
arch="$(dpkg --print-architecture)"

export DEBIAN_FRONTEND=noninteractive

# --- Packages ---------------------------------------------------------------------------------

log "base packages"
apt-get update -q
apt-get install -y -q ca-certificates curl gnupg ufw rsync git jq openssl unzip \
  build-essential autoconf m4 libncurses-dev libssl-dev zlib1g-dev locales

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

install -d -o "$APP_USER" -g "$APP_USER" -m 0750 "$APP_HOME" "$APP_HOME/tmp" "$APP_HOME/data" \
  "$APP_HOME/terrain"
install -d -o "$BUILD_USER" -g "$BUILD_USER" -m 0755 "$BUILD_HOME"
install -d -o root -g root -m 0755 "$RELEASES_ROOT" "$RELEASES_ROOT/releases"
install -d -o root -g "$APP_USER" -m 0750 "$CONF_DIR"
install -d -o postgres -g postgres -m 0750 "$BACKUP_DIR"

# --- Server-side tools and units -------------------------------------------------------------

log "bezgelor-release, bezgelor-backup, bezgelor-health"
install -m 0755 "$here/bin/bezgelor-release" /usr/local/sbin/bezgelor-release
install -m 0755 "$here/bin/bezgelor-backup" /usr/local/sbin/bezgelor-backup
install -m 0755 "$here/bin/bezgelor-health" /usr/local/sbin/bezgelor-health

log "systemd units"
for unit in "$here"/systemd/*.service "$here"/systemd/*.timer; do
  install -m 0644 "$unit" "/etc/systemd/system/$(basename "$unit")"
done
install -d -m 0755 /etc/systemd/journald.conf.d
install -m 0644 "$here/journald-bezgelor.conf" /etc/systemd/journald.conf.d/bezgelor.conf
systemctl daemon-reload
systemctl restart systemd-journald
# The release starts on its first deploy (bezgelor-release activate); enabled here so it comes
# back after a reboot.
systemctl enable bezgelor.service >/dev/null
systemctl enable --now bezgelor-backup.timer bezgelor-health.timer >/dev/null

# --- Postgres ---------------------------------------------------------------------------------

log "postgres 16"
systemctl enable --now postgresql >/dev/null

# --- The environment file ---------------------------------------------------------------------

if [ ! -f "$ENV_FILE" ]; then
  log "writing $ENV_FILE (fresh secrets)"
  public_ipv4="$(ip -4 route get 1.1.1.1 2>/dev/null | sed -n 's/.* src \([0-9.]*\).*/\1/p' | head -n1)"
  db_password="$(openssl rand -hex 24)"
  secret_key_base="$(openssl rand -base64 48 | tr -d '\n')"
  cloak_key="$(openssl rand -base64 32 | tr -d '\n')"
  umask 027
  sed -e "s|@DB_PASSWORD@|$db_password|" \
    -e "s|@SECRET_KEY_BASE@|$secret_key_base|" \
    -e "s|@CLOAK_KEY@|$cloak_key|" \
    -e "s|@DOMAIN@|$DOMAIN|" \
    -e "s|@PUBLIC_IPV4@|${public_ipv4:-REPLACE_ME}|" \
    "$here/env.example" >"$ENV_FILE.new"
  umask 022
  chown root:"$APP_USER" "$ENV_FILE.new"
  chmod 0640 "$ENV_FILE.new"
  mv "$ENV_FILE.new" "$ENV_FILE"
else
  log "$ENV_FILE exists; left as it is"
fi

# The database role and database, with the password the environment file names (so this step
# also repairs a role whose password drifted).
db_url="$(sed -n 's/^DATABASE_URL=//p' "$ENV_FILE" | tail -n1)"
db_password="$(printf '%s' "$db_url" | sed -n 's|^ecto://[^:]*:\([^@]*\)@.*|\1|p')"
if [ -z "$db_password" ]; then
  echo "provision: DATABASE_URL in $ENV_FILE has no password; fix it and run again" >&2
  exit 1
fi
log "database role and database bezgelor"
runuser -u postgres -- psql -v ON_ERROR_STOP=1 -q -v pw="$db_password" <<'SQL'
SELECT format('CREATE ROLE bezgelor LOGIN PASSWORD %L', :'pw')
WHERE NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'bezgelor') \gexec
SELECT format('ALTER ROLE bezgelor LOGIN PASSWORD %L', :'pw') \gexec
SELECT 'CREATE DATABASE bezgelor OWNER bezgelor ENCODING ''UTF8'' TEMPLATE template0'
WHERE NOT EXISTS (SELECT 1 FROM pg_database WHERE datname = 'bezgelor') \gexec
SQL

# --- Caddy ------------------------------------------------------------------------------------

log "Caddyfile for $DOMAIN"
if [ -n "$ACME_EMAIL" ]; then
  acme_line="email $ACME_EMAIL"
else
  acme_line="# email (set ACME_EMAIL when provisioning)"
fi
install -d -o caddy -g caddy -m 0755 /var/log/caddy
sed -e "s|@DOMAIN@|$DOMAIN|g" -e "s|@ACME_EMAIL_LINE@|$acme_line|" "$here/Caddyfile" >/etc/caddy/Caddyfile.new
# Validated as the caddy user, so a log file it opens belongs to caddy.
runuser -u caddy -- caddy validate --adapter caddyfile --config /etc/caddy/Caddyfile.new >/dev/null
mv /etc/caddy/Caddyfile.new /etc/caddy/Caddyfile
systemctl enable caddy >/dev/null
systemctl reload-or-restart caddy

# --- Firewall ---------------------------------------------------------------------------------

log "ufw: 22, 80, 443 and the game ports"
ufw default deny incoming >/dev/null
ufw default allow outgoing >/dev/null
ufw limit 22/tcp >/dev/null
ufw allow 80/tcp >/dev/null
ufw allow 443/tcp >/dev/null
ufw allow 443/udp >/dev/null # HTTP/3
for port in 6600 23115 24000; do
  ufw allow "$port/tcp" >/dev/null
done
ufw --force enable >/dev/null

log "done. Next: edit $ENV_FILE (RESEND_API_KEY, check WORLD_PUBLIC_ADDRESS), then deploy (docs/deploy/README.md)"
