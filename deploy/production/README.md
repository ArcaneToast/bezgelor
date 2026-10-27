# Production deployment: what is here and what has been run

**Nothing in this directory, and none of the deployment tools around it, has been run against a real host.**
No server has been created, no domain or DNS record changed, no certificate issued, no backup written to a real
object store. The first run on a real server is the real test; [RUNBOOK.md](RUNBOOK.md) says how to do it in
steps that stop at the first failure.

The deployment is one set of scripts for any number of instances on a server. It is not Docker Compose: a
`mix release` run by systemd keeps one Erlang VM per instance, uses the host's Postgres and Caddy, and needs no
container layer for a single machine. The compose file at the repository root is for development only.

## Where things are

| Need | File |
|---|---|
| Release build and config | root `mix.exs` (`releases:`), `config/runtime.exs`, `rel/env.sh.eex`, `rel/vm.args.eex`, [`deploy/build-release.sh`](../build-release.sh), [`deploy/release-info.sh`](../release-info.sh) |
| Host bootstrap (idempotent, `--dry-run`) | [`deploy/provision.sh`](../provision.sh), [`deploy/production/cloud-init.yaml`](cloud-init.yaml) for the first boot |
| Systemd units | [`deploy/systemd/`](../systemd): `bezgelor@`, `bezgelor-backup@`, `bezgelor-backup-verify@` (weekly restore test), `bezgelor-health@`, `bezgelor-failure@` (alert on a failed unit) |
| Caddy (TLS) | [`deploy/Caddyfile`](../Caddyfile), [`deploy/caddy-site.tmpl`](../caddy-site.tmpl) (one site per instance) |
| Firewall | ufw, set by `provision.sh` (22, 80, 443) and `bezgelor-instance add` (6600, 23115, 24000); table in [production-go-live.md](../../docs/deploy/production-go-live.md#2-ports-and-firewall) |
| Backups and restore test | [`deploy/bin/bezgelor-backup`](../bin/bezgelor-backup) (nightly dump, `verify`, `restore`), [`deploy/bin/bezgelor-offsite`](../bin/bezgelor-offsite), [`backup.env.example`](backup.env.example), [`offsite.env.example`](offsite.env.example) |
| Update and rollback | [`deploy/deploy.sh`](../deploy.sh) (operator side), [`deploy/bin/bezgelor-release`](../bin/bezgelor-release) (server side: migrate, switch the `current` link, health check, automatic rollback) |
| Health and alerts | [`deploy/bin/bezgelor-health`](../bin/bezgelor-health), [`deploy/bin/bezgelor-notify`](../bin/bezgelor-notify), [`notify.env.example`](notify.env.example) |
| Settings | [`.env.example`](.env.example) (a finished file, placeholders only), [`deploy/env.example`](../env.example) (the template with every variable explained) |
| Checks | [`smoke-test.sh`](smoke-test.sh), [`verify-dns.sh`](verify-dns.sh), [`deploy/test/run.sh`](../test/run.sh), [`deploy/test/rehearse-release.sh`](../test/rehearse-release.sh) |
| Procedures | [RUNBOOK.md](RUNBOOK.md) (short, in the order you need it), [production-go-live.md](../../docs/deploy/production-go-live.md) (the full go-live), [docs/deploy/README.md](../../docs/deploy/README.md) (reference) |

## Sizing

One instance uses about 1.8 GB of memory idle (measured 2026-10-19) and more with players and dungeons. A
Hetzner CPX32 (4 vCPU, 8 GB) runs one instance with Postgres and Caddy. Three instances on one server need a
16 GB plan. Only one instance on a host runs the login servers (6600 and 23115); the others have their own
accounts and realm lists, and a stock client reaches them only through their own host or login ports
([README: several instances](../../docs/deploy/README.md#add-an-instance)).

## What has been verified, and how

| Check | Result | Notes |
|---|---|---|
| `deploy/provision.sh --dry-run` | Run on a development machine | Prints every package, repository, file, user, unit, Caddy and ufw step and the first instance's own dry run. Changes nothing and makes no network call. |
| `deploy/test/run.sh` (151 checks) | Passes | Runs the release, instance, backup, off-server copy, health, notify and provision scripts against a scratch directory with stand-ins for systemctl, curl, psql, ufw, restic and dig. |
| `bash -n` on every script | Passes | |
| `systemd-analyze verify` on every unit | No syntax or directive errors | The only messages are for things that exist on the server and not on the checking machine: the installed tools under `/usr/local/sbin`, the release under `/opt/bezgelor`, and `postgresql.service`. |
| `shellcheck` | Not run | It was not installed on the machine. Run `shellcheck deploy/bin/* deploy/*.sh deploy/production/*.sh deploy/test/*.sh` before the first deploy. |
| `mix release` | Not rebuilt for this change | No release file was changed. A release was built and run with production settings on 2026-10-25 by `deploy/test/rehearse-release.sh` (recorded in [production-go-live.md, section 8](../../docs/deploy/production-go-live.md#8-rehearsal-record)). |
| `caddy validate` | Not run | Caddy was not installed on the checking machine; `provision.sh` runs it on the server before it reloads. |

Not verified, because it needs a real server, account or client:

* Provisioning Debian 12 (apt repositories, Postgres 16, Caddy, ufw, the units) and the first Erlang build there.
* Certificate issue by Let's Encrypt and the DNS records.
* The off-server copy to the object store, and a restore from it onto a different server.
* Mail through Resend, alert delivery to ntfy or Discord, and Hetzner's firewall and backups.
* A rollback after a failed health check on a real release, and a restore of the production database.
* A connection by the real game client (the `/patcher` question in production-go-live.md, section 11).

## Rules

* Secrets live only in `/etc/bezgelor/*.env` on the server (root:bezgelor, 0640 or root 0600). No file here holds a
  real one; every value in the examples is a placeholder (`example.com`, `192.0.2.x`, `REPLACE_ME`).
* Nothing here may name private infrastructure: the public tree is generated from the private repository and a gate
  rejects private names (`tools/publish/README.md`).
