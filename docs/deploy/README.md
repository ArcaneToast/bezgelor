# Deploying Bezgelor

How bezgelor.com (the website and the game servers) is deployed: one server, rebuilt from scripts, with
nothing done by hand that is not written down here. The files are in [`deploy/`](../../deploy).

| Piece | What |
|---|---|
| The release | `mix release` of the whole umbrella (root `mix.exs`, `releases:`): the website (portal), the auth server (6600), the realm server (23115), the world server (24000) and the health API, in one Erlang VM |
| Server | Ubuntu 24.04 (a Hetzner cloud server), provisioned by [`deploy/provision.sh`](../../deploy/provision.sh) |
| Web | Caddy in front of the portal, with automatic TLS for bezgelor.com; www.bezgelor.com redirects to it |
| Database | Postgres 16 on the same server, dumped nightly |
| Mail | Resend, through Swoosh (`Swoosh.Adapters.Resend`) |
| Settings | `/etc/bezgelor/env`, from [`deploy/env.example`](../../deploy/env.example); nothing secret is in the repository |

On the server:

| Path | What |
|---|---|
| `/opt/bezgelor/releases/<id>/` | installed releases, `<id>` = UTC build time and commit, e.g. `20261019T120000Z-1a2b3c4d5e`; owned by root, read-only to the service |
| `/opt/bezgelor/current`, `/opt/bezgelor/previous` | symlinks to the running release and the one before it |
| `/etc/bezgelor/env` | the release's settings and secrets (root:bezgelor, 0640) |
| `/var/lib/bezgelor/` | the service user's home: `tmp/` (the release's scratch directory), `data/` and `terrain/` (see [Game data](#game-data)) |
| `/var/lib/bezbuild/` | the build user's home: the toolchain and the working tree releases are built in |
| `/var/backups/bezgelor/` | database dumps |
| `/usr/local/sbin/bezgelor-{release,backup,health}` | the server-side tools ([`deploy/bin/`](../../deploy/bin)) |
| units | `bezgelor.service`, `bezgelor-backup.timer`, `bezgelor-health.timer` ([`deploy/systemd/`](../../deploy/systemd)) |

## 1. Provision the server

You need: a fresh Ubuntu 24.04 server you can reach as root over SSH with a key, and its public IPv4
(and IPv6) address. The release uses about 1.8 GB of memory idle, with the open-world zones started
(measured 2026-10-19); players and dungeon instances add to that, so take 8 GB or more. Building on the
server compiles the umbrella (and Erlang, the first time), so provisioning adds a 4 GB swap file when the
server has none.

From a checkout of this repository:

```bash
DOMAIN=bezgelor.com ACME_EMAIL=you@example.com deploy/deploy.sh --host <server address> provision
```

This copies `deploy/` to `/root/bezgelor-deploy` and runs `provision.sh` there. Running it again is safe:
each step checks before it changes anything. It:

* installs Postgres 16 (from apt.postgresql.org), Caddy (from Caddy's repository) and mise (for the Erlang
  and Elixir versions pinned in `mise.toml`), plus the compilers Erlang needs;
* creates the users `bezgelor` (runs the release, no login shell) and `bezbuild` (builds releases);
* turns on ufw with only 22 (rate-limited), 80, 443 (TCP, and UDP for HTTP/3), 6600, 23115 and 24000 open.
  The portal (4000), the health API (4002), Postgres and Erlang distribution listen on loopback only;
* installs the systemd units and enables `bezgelor.service` (it starts on the first deploy), the nightly
  backup timer and the health-check timer;
* keeps journald logs on disk for 30 days, at most 4 GB (log lines can carry players' IP addresses);
* renders `/etc/caddy/Caddyfile` for `DOMAIN` and reloads Caddy;
* creates the Postgres role and database `bezgelor`;
* the first time only, writes `/etc/bezgelor/env` with a fresh database password, `SECRET_KEY_BASE` and
  `CLOAK_KEY`, `PHX_HOST=DOMAIN`, and `WORLD_PUBLIC_ADDRESS` set to the address of the interface the
  default route uses.

Then, on the server, edit `/etc/bezgelor/env`:

* set `RESEND_API_KEY` (the release refuses to start without it);
* check `WORLD_PUBLIC_ADDRESS` is the server's public IPv4 address;
* optionally set `DISCORD_INVITE_URL` and the others listed in `env.example`.

## 2. DNS

At the domain's DNS provider:

| Name | Type | Value |
|---|---|---|
| `bezgelor.com` | A | the server's IPv4 address |
| `bezgelor.com` | AAAA | the server's IPv6 address (optional; the game itself is IPv4 only) |
| `www.bezgelor.com` | A / AAAA | the same addresses (or a CNAME to `bezgelor.com`) |
| Resend's records | TXT / MX / CNAME | in Resend's dashboard (Domains, bezgelor.com): the DKIM key, the SPF and MX records of the `send` subdomain used as the return path, and optionally DMARC. Copy them exactly as Resend shows them, then press Verify there |

Caddy obtains the certificates by itself once the A/AAAA records point at the server; until then it
retries, and the website is not reachable over HTTPS. Mail is sent from `noreply@bezgelor.com`
(`BezgelorPortal.Notifier`), so the domain must be verified in Resend before sign-up emails go out.

The game client reaches the login server by name (`bezgelor.com`, port 6600) and is then sent to the world
server by address (`WORLD_PUBLIC_ADDRESS`, port 24000), so the A record and that variable must agree.

## 3. Deploy

```bash
deploy/deploy.sh --host <server address> deploy          # the current commit (HEAD)
deploy/deploy.sh --host <server address> deploy v0.2.0   # or any ref
```

What happens:

1. The committed tree at the ref is sent to the server (`git archive`; uncommitted changes are never
   deployed), along with the current `bezgelor-release`.
2. `bezgelor-release build` copies it into the build user's working tree (dependencies and `_build` are
   kept between deploys, so only what changed compiles again), installs Erlang and Elixir with mise if
   needed (the first time takes a while: Erlang is compiled), and runs
   [`deploy/build-release.sh`](../../deploy/build-release.sh): prod dependencies, the portal's minified and
   digested assets, and the release. The release is unpacked into `/opt/bezgelor/releases/<id>`.
   The build's output is kept in `/var/lib/bezbuild/build-<id>.log`.
3. `bezgelor-release activate` runs the new release's migrations (`BezgelorDb.Release.migrate/0`) and seeds
   (`BezgelorDb.Release.seed/0`: permissions, roles and this server's realm row from `WORLD_PUBLIC_ADDRESS`,
   `WORLD_PORT`, `REALM_ID` and `REALM_NAME`), points `current` at it and `previous` at the old one,
   restarts `bezgelor.service` and waits up to five minutes for `/health` to answer.
4. All but the five newest releases are deleted (never `current` or `previous`).

The website and the game are down for the restart, and players are disconnected. Migrations run while the old release is still serving, so write them to be safe for the old code
(add columns before using them, drop them a release later).

`--local` builds on your own machine and uploads the release instead. Use it only from a machine running
the same OS as the server: a release contains an Erlang runtime linked against the build machine's
system libraries, so a release built on another distribution may not start on Ubuntu 24.04.

### The first deploy

After the first deploy, sign up on the website, then make your account an administrator:

```bash
ssh root@<server> bezgelor-release eval 'BezgelorDb.Release.grant_role("you@example.com", "Super Admin")'
```

### Game data

The release carries `apps/bezgelor_data/priv/data` as it is in the checkout it was built from. Tables
extracted from a client ([tools/extract/README.md](../../tools/extract/README.md)) are not in the public
repository; when the build checkout lacks them, copy your extracted tables to the server, and the terrain
heights if you have them:

```bash
rsync -a --chown=bezgelor:bezgelor <your data dir>/ root@<server>:/var/lib/bezgelor/data/
rsync -a --chown=bezgelor:bezgelor <your terrain dir>/ root@<server>:/var/lib/bezgelor/terrain/
ssh root@<server> systemctl restart bezgelor
```

(`BEZGELOR_DATA_DIR` and `BEZGELOR_TERRAIN_DIR` in the env file point there.) These files and the releases
built with them stay on the server; they are never published or offered for download.

## 4. Update, status and rollback

* **Update:** `deploy/deploy.sh --host <server> deploy` again.
* **Status:** `deploy/deploy.sh --host <server> status` lists the releases (current and previous marked),
  the service state and the health report.
* **Settings only:** edit `/etc/bezgelor/env`, then `systemctl restart bezgelor`.
* **Stop and restart** only with `systemctl stop|restart bezgelor`, never `kill -9`: a clean stop logs players
  out and saves the queued player progress first, and can take up to the unit's `TimeoutStopSec` (three
  minutes) on a slow disk. What a crash costs, and the settings:
  [Stopping the server](../community/self-hosting/README.md#stopping-the-server-and-what-a-crash-costs).
* **Logs:** `journalctl -u bezgelor -f` (Caddy's access log: `/var/log/caddy/`).
* **A shell in the running server:** `bezgelor-release remote` (on the server; IEx attached to the node).
* **Rollback:** `deploy/deploy.sh --host <server> rollback` makes `previous` current again and restarts.
  It does not undo migrations. When the newer release added a migration the older one cannot live with,
  undo it with the newer release *before* rolling back, then roll back:

  ```bash
  ssh root@<server> bezgelor-release eval 'BezgelorDb.Release.rollback(BezgelorDb.Repo, <version to return to>)'
  deploy/deploy.sh --host <server> rollback
  ```

  If that is not possible, restore the dump taken before the deploy (below).

## 5. Backups and restore

`bezgelor-backup.timer` runs `bezgelor-backup dump` every night at about 03:30: a `pg_dump` in custom
format to `/var/backups/bezgelor/bezgelor-<time>.dump`, checked by reading its table of contents. After a
good dump, dumps older than 14 days are deleted (`BACKUP_KEEP_DAYS`).

**Off-server copies are not set up yet.** A dump on the server's own disk does not survive losing the
server. Set `BACKUP_COPY_COMMAND` in `/etc/bezgelor/backup.env` to a command that copies the file it is
given somewhere else (a Hetzner Storage Box over rsync/SSH, or an object store with rclone); it runs after
every good dump. Turning on Hetzner's own server backups as well costs little.

```bash
bezgelor-backup dump                 # a dump now (also: before anything risky)
bezgelor-backup list
bezgelor-backup verify               # restore the newest dump into a scratch database, count rows, drop it
bezgelor-backup verify /var/backups/bezgelor/bezgelor-20261019T033012Z.dump
```

Run `verify` after setting the server up and from time to time, so the backups are known to restore.

**Restore** (replaces the live database; a dump of the current one is taken first):

```bash
systemctl stop bezgelor
bezgelor-backup restore /var/backups/bezgelor/bezgelor-20261019T033012Z.dump --yes
systemctl start bezgelor
```

Restoring onto a new server: provision it, copy the dump over, and restore it as above. The 2-Step
Verification secrets in the dump are encrypted with the old server's `CLOAK_KEY`: put that key in the new
env file to read them, and rotate it as described in
[portal_production_checklist.md](../portal_production_checklist.md). A new `SECRET_KEY_BASE` signs everyone
out, which is intended.

## 6. Health and alerts

The health API answers `GET http://127.0.0.1:4002/health` on the server ([observability.md](../observability.md#health)):
the auth, realm and world listeners, the database, zone ticks, saving player progress (`write_behind`) and
the active alert rules; HTTP 503 when down. It is not exposed to the internet. A lag in saving player progress
or a dropped save is an alert, so the report is "degraded".

`bezgelor-health.timer` runs `bezgelor-health` every minute. It checks `/health` and the website's front
page, writes the result to the journal (`journalctl -u bezgelor-health`), and on a change of state (ok,
degraded, down) logs a warning or error. A failure counts as down only when the next check fails too, so a
deploy's restart is not reported, and nothing is reported while the service is stopped or stopping on purpose.
Crashes are restarted by systemd (`Restart=on-failure`); after five failed starts in ten minutes it stops
trying (`systemctl reset-failed bezgelor` after the fix).

**Where alerts go: not set up yet.** Put the notifier in `/etc/bezgelor/alert.env`:

```bash
ALERT_COMMAND=/usr/local/sbin/bezgelor-notify   # called as: bezgelor-notify <state> <previous state> <summary>
```

For example a small script that posts the summary to a Discord webhook or ntfy.sh, or mails it through
Resend's API. Until it is set, the journal is the only record.

## 7. Players: connecting a client

We distribute no client files. Players use their own WildStar client (build 16042) and point it at the
server with command-line arguments, from the client's `Client64` folder:

```
WildStar64.exe /auth bezgelor.com /authNc bezgelor.com /lang en /patcher bezgelor.com /SettingsKey WildStar /realmDataCenterId 9
```

[`tools/Wildstar - Bezgelor.bat`](../../tools/Wildstar%20-%20Bezgelor.bat), linked from the website's
Get Started page, does exactly this for a client in the default folder. They log in with the email and
password of the account they made on the website and pick the realm (`REALM_NAME`). The firewall must let
them reach 6600, 23115 and 24000 over TCP.

## Environment variables

[`deploy/env.example`](../../deploy/env.example) lists every variable the release reads at runtime
(`config/runtime.exs` and the apps), with what each does. Required: `DATABASE_URL`, `SECRET_KEY_BASE`,
`CLOAK_KEY`, `PHX_HOST`, `WORLD_PUBLIC_ADDRESS` (an IPv4 address) and `RESEND_API_KEY`; the release refuses
to start without them.

## Building and running a release elsewhere

```bash
deploy/build-release.sh                       # prints the tarball: _build/prod/bezgelor-<version>.tar.gz
mkdir /tmp/bez && tar -xzf _build/prod/bezgelor-*.tar.gz -C /tmp/bez
set -a; . ./my.env; set +a                    # the variables above
/tmp/bez/bin/bezgelor eval "BezgelorDb.Release.migrate()"
/tmp/bez/bin/bezgelor start                   # PHX_SERVER=true starts the website too
```
