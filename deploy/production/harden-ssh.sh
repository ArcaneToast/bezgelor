#!/usr/bin/env bash
# Creates the operator's account on the server, gives it passwordless sudo and the key root has, proves
# that it can log in and use sudo, and only then switches root logins off (deploy/production/RUNBOOK.md,
# "Hardening SSH"). Run it from the operator's machine, after provision.sh, while root can still log in.
#
#   deploy/production/harden-ssh.sh --host SERVER --user OPERATOR [--dry-run]
#
# Options:
#   --host SERVER   the server's address (or BEZGELOR_HOST)
#   --user NAME     the operator's account name (required)
#   --dry-run, -n   print the steps and send nothing
#
# Running it again changes nothing. The server keeps accepting keys only; who may reach port 22 is the
# Hetzner firewall's setting. Passwordless sudo is deliberate: the account has no password to type, and
# deploy/deploy.sh runs its server steps with sudo over a non-interactive SSH session.
set -euo pipefail

host="${BEZGELOR_HOST:-}"
user=""
dry_run=0
while [ $# -gt 0 ]; do
  case "$1" in
    --host) host="${2:-}"; shift 2 ;;
    --user) user="${2:-}"; shift 2 ;;
    --dry-run | -n) dry_run=1; shift ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done
[ -n "$host" ] || { echo "--host is required" >&2; exit 2; }
printf '%s' "$user" | grep -Eq '^[a-z_][a-z0-9_-]{0,30}$' || { echo "--user must be a plain account name" >&2; exit 2; }
[ "$user" != root ] || { echo "--user must not be root" >&2; exit 2; }

ssh_opts=(-o BatchMode=yes -o ConnectTimeout=10)
step() { printf '==> %s\n' "$*"; }

if [ "$dry_run" = 1 ]; then
  cat <<PLAN
[dry-run] on $host, as root:
  adduser --disabled-password $user (when missing); usermod -aG sudo $user
  copy /root/.ssh/authorized_keys to /home/$user/.ssh/authorized_keys (mode 600)
  /etc/sudoers.d/90-$user: "$user ALL=(ALL) NOPASSWD:ALL" (checked with visudo -cf)
[dry-run] then, as $user: sudo -n true must work
[dry-run] then, as $user with sudo: PermitRootLogin no in /etc/ssh/sshd_config.d/10-bezgelor.conf
  (the old file is kept as /root/10-bezgelor.conf.bak), sshd -t, systemctl reload ssh
PLAN
  exit 0
fi

step "creating $user on $host (as root)"
# shellcheck disable=SC2029
# Root may already be switched off by an earlier run; the account then exists and the checks below decide.
if ! ssh "${ssh_opts[@]}" "root@$host" "USER_NAME='$user' bash -s" <<'REMOTE'
set -euo pipefail
id "$USER_NAME" >/dev/null 2>&1 || adduser --disabled-password --gecos "" "$USER_NAME"
usermod -aG sudo "$USER_NAME"
install -d -m 700 -o "$USER_NAME" -g "$USER_NAME" "/home/$USER_NAME/.ssh"
install -m 600 -o "$USER_NAME" -g "$USER_NAME" /root/.ssh/authorized_keys "/home/$USER_NAME/.ssh/authorized_keys"
printf '%s ALL=(ALL) NOPASSWD:ALL\n' "$USER_NAME" > "/etc/sudoers.d/90-$USER_NAME"
chmod 440 "/etc/sudoers.d/90-$USER_NAME"
visudo -cf "/etc/sudoers.d/90-$USER_NAME"
REMOTE
then
  echo "could not log in as root; assuming an earlier run and checking $user instead"
fi

step "checking that $user can log in and use sudo"
ssh "${ssh_opts[@]}" "$user@$host" 'sudo -n true' || { echo "$user cannot log in or use sudo: root login left on" >&2; exit 1; }

step "switching root logins off"
ssh "${ssh_opts[@]}" "$user@$host" 'sudo bash -s' <<'REMOTE'
set -euo pipefail
f=/etc/ssh/sshd_config.d/10-bezgelor.conf
if grep -q '^PermitRootLogin no$' "$f"; then
  echo "already off"
else
  cp "$f" /root/10-bezgelor.conf.bak
  sed -i 's/^PermitRootLogin .*/PermitRootLogin no/' "$f"
  sshd -t
  systemctl reload ssh
fi
sshd -T | grep -E '^permitrootlogin '
REMOTE
step "done: use $user@$host from now on"
