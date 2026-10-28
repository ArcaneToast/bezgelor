# Bezgelor

Bezgelor is a community server for WildStar, the MMORPG that NCSOFT shut down in November 2018. It is written in
[Elixir](docs/community/why-elixir.md) and runs on the Erlang virtual machine (OTP). The goal is to be as close to
retail WildStar as the surviving evidence allows. Where that evidence runs out, the code and the docs say so and
label the guess.

Bezgelor is built on the work of the [NexusForever](https://github.com/NexusForever/NexusForever) project (C#).
Its message models, names and captured world data are the foundation of this server. We are grateful to its
authors and contributors, and we offer what we find back in the same spirit.

> ## Read this first: game files and legal notice
>
> * **This repository does not contain WildStar's game client, its files, or game data extracted from them.** The
>   public repository must never contain them. Tables extracted from the client are generated on your own machine and
>   are not distributed with the public repository.
> * **You need your own copy of the WildStar client**, the final live build (16042), obtained legitimately. Nothing in
>   this project downloads it. The server needs data extracted from that copy to run.
> * Data in the repository falls into three kinds: tables extracted from a client you own (not in the public
>   repository), captured world data from the NexusForever project, and data we designed or derived. Each generated
>   record is labelled *reference*, *derived* or *guess*, with its basis ([provenance](docs/design/provenance.md)).
> * **Bezgelor is an unofficial fan project.** It is not affiliated with or endorsed by NCSOFT or Carbine Studios.
>   WildStar is a trademark of NCSOFT.

## Where it stands

Bezgelor is a work in progress. Automated test characters have played all six classes on both factions from level 3
to level 15, and a confirming run of up to eight hours reached level 15 on each of the twelve routes. The new player
experience (levels 1 and 2) is covered by short runs of a new level 1 character of every class and faction.

Release 1.0 covers levels 1 to 15 for both factions, every class and every path. It has not been declared yet,
because some of its conditions are not yet recorded. Nothing beyond level 15 has been tested.

The numbers change with every published round, so they live on the pages that are rebuilt from the test reports:

* [Testing status](docs/community/testing-status.md): the release bar, the test rounds and the platform status.
* [Where Bezgelor stands](docs/community/status.md): what the data check and the play-through found, zone by zone.
* [Fidelity map](docs/community/fidelity-map.md): every system and zone rated on one scale, with the evidence.
* [Roadmap](docs/community/roadmap.md).

## What is in the repository

The umbrella apps, under `apps/`:

| App | What it is |
|---|---|
| `bezgelor_core` | Game logic as pure functions: entities, spells, combat, AI, experience, loot |
| `bezgelor_crypto` | SRP6 authentication and packet encryption |
| `bezgelor_protocol` | The binary protocol: packets, framing, handlers and the TCP listeners |
| `bezgelor_db` | Ecto schemas, migrations and the context modules, which are the database API |
| `bezgelor_data` | Static game data, loaded into ETS tables when the server starts |
| `bezgelor_auth` | The auth server (STS), port 6600 |
| `bezgelor_realm` | The realm server, where characters are selected, port 23115 |
| `bezgelor_world` | The world server, port 24000: zones, creatures, players, quests and combat |
| `bezgelor_api` | The REST and health API |
| `bezgelor_portal` | The website: player pages, the admin console and the community docs (Phoenix LiveView) |
| `bezgelor_events` | The game event stream that the admin event pages read |
| `bezgelor_dev` | Packet capture for development. It is not part of the release |

Other parts of the repository:

* `addons/BezgelorFieldKit`: the Field Kit, a client add-on for bug reports, quest help and a testers' panel.
  See the [Field Kit guide](docs/players/field-kit.md).
* `tools/botkit`: a Python library for bots that play through the real protocol (MIT licence, see its `LICENSE`).
* `tools/day_one`, `tools/community`: generators for the levelling, coverage and fidelity pages and the protocol and
  Lua API references. Most have a `--check` mode that fails when their output is stale.
* `tools/extract`, `tools/tbl_extractor`, `tools/terrain`, `tools/ground_truth`: tools that read data from your own
  client and from archived sources. See [tools/extract](tools/extract/README.md).
* `deploy/` and [docs/deploy](docs/deploy/README.md): the deployment scripts. A server is rebuilt from scripts, and
  logic-only changes can be [hot-deployed](docs/deploy/hot-deploy.md) into a running server without a restart.
* `docs/community`: the community pages, including the protocol reference, the Lua API reference, the test reports
  and the [Architecture walkthrough](docs/community/architecture/README.md).

## Play on the community server

1. Install your own WildStar client, build 16042.
2. Follow the platform steps on the [download page](https://bezgelor.com/download). It has the launchers and the
   Field Kit download.
3. Log in with your Bezgelor account, choose the realm and create a character.

Platform status, as recorded on the [testing status](docs/community/testing-status.md) page:

| Platform | Status | Guide |
|---|---|---|
| Windows | Supported | [download page](https://bezgelor.com/download) |
| Linux (Proton) | In testing: tested on Arch Linux with Intel graphics | [Linux client guide](docs/community/linux-client.md) |
| Steam Deck | Untested | [Steam Deck guide](docs/community/steam-deck.md) |
| macOS (Wine) | Untested | [macOS guide](docs/community/macos.md) |

*Supported* means fully tested. *In testing* means the platform works on the configurations listed and more reports
are wanted. *Untested* means it has not yet been run.

## Run your own server

### What you need

* **Your own WildStar client**, build 16042, to extract the game data. See the legal notice above.
* **Erlang 28 and Elixir 1.19**, with the exact versions pinned in [`mise.toml`](mise.toml). `mise install` sets them up.
* **PostgreSQL 16.** [`docker-compose.yml`](docker-compose.yml) starts one on port 5433. Any other PostgreSQL 16 works
  through the `POSTGRES_*` variables.
* **Python 3** (standard library only) for the extractor.
* **Memory:** the server uses about 1.8 GB idle with the open-world zones started. A public server should have 8 GB or more.

### Quick Start

1. **Get the code and the toolchain.**

   ```bash
   git clone https://github.com/jrimmer/bezgelor.git
   cd bezgelor
   mise install
   eval "$(mise env -s bash)"
   ```

2. **Extract the game data from your client.** This takes a few minutes. Point `--client-dir` at the `Patch` folder
   of your install. The tool's options are in [tools/extract](tools/extract/README.md).

   ```bash
   python3 -I tools/extract/extract_all.py --client-dir "/path/to/WildStar/Patch" --out ~/.local/share/bezgelor/data
   ```

   The server reads that folder by default. Set `BEZGELOR_DATA_DIR` to use another one. The output is the game's own
   data, so keep it as you keep the client.

3. **Set up the database and the dependencies.** If game clients will connect from another machine, set
   `WORLD_PUBLIC_ADDRESS` to this machine's IPv4 address first. The realm list is seeded with it.

   ```bash
   ./scripts/setup.sh
   ```

   The script starts PostgreSQL in Docker, runs `mix deps.get`, and creates and migrates the database.

4. **Start the servers** and create an account at http://localhost:4000/register.

   ```bash
   ./scripts/start.sh
   ```

5. **Connect a client.** On Windows, see the [download page](https://bezgelor.com/download). On Linux, Steam Deck or
   macOS, follow the guide for that platform (see [Play on the community server](#play-on-the-community-server)).
   To make an account an administrator, see the [self-hosting guide](docs/community/self-hosting/README.md) and its
   [admin commands](docs/community/self-hosting/admin-commands.md).

The [self-hosting guide](docs/community/self-hosting/README.md) has the full steps and the settings.

### Running the Server

The servers come up together, in one release:

| Service | Port | What it does |
|---|---|---|
| Portal (website) | 4000 | Player pages, admin console and community docs |
| Auth server (STS) | 6600 | Client login |
| Realm server | 23115 | Character selection |
| World server | 24000 | The game world |
| PostgreSQL (development) | 5433 | The database, from `docker-compose.yml` |

Scripts in `scripts/`:

| Script | What it does |
|---|---|
| `setup.sh` | First-time setup: the database, dependencies and migrations |
| `start.sh` | Start the database if needed and the servers, interactively |
| `start-bg.sh` / `stop.sh` | Start the servers in the background / stop them |
| `db-up.sh` / `reset-db.sh` | Start only the database / drop, create, migrate and seed it again |

The main settings are environment variables. The full list is in the [self-hosting guide](docs/community/self-hosting/README.md).

| Variable | Default | What it sets |
|---|---|---|
| `WORLD_PUBLIC_ADDRESS` | `127.0.0.1` | The address clients are told to reach the world server on |
| `BEZGELOR_DATA_DIR` | `~/.local/share/bezgelor/data` | The data you extracted from your client |
| `POSTGRES_HOST`, `POSTGRES_PORT` | `localhost`, `5433` | Where the database is |
| `DISCORD_INVITE_URL` | unset | A Discord invite on the website; unset hides the Discord links |

## Build and test

```bash
mix deps.get
mix compile                             # the umbrella, from the repository root
scripts/test_all.sh                     # every app, in order, with a summary table
scripts/test_all.sh --no-oracle         # without the client-oracle tests
scripts/test_all.sh --no-db             # skip the database tests
scripts/test_all.sh --only protocol,world
cd apps/bezgelor_world && mix test      # one app
mix test apps/bezgelor_world/test/quest/zone_quest_test.exs         # one file, from the repository root
mix test apps/bezgelor_world/test/quest/zone_quest_test.exs:174    # one test, by line
```

* Tests run in `MIX_ENV=test` against their own database, `bezgelor_test`. They never touch the development database.
  Each app with a database has a `test` alias that creates and migrates it first.
* Database tests run when PostgreSQL answers. Set `REQUIRE_DATABASE=1` to make a missing database an error, as CI
  should. `--exclude database` opts out.
* Tests that need your client are skipped, with a notice, when it is absent. The client-oracle tests need your own
  client and a reverse-engineering workspace. The client-data tests need the tables you extracted.
  `scripts/test_all.sh --no-client-data` runs only the tests that need neither.
* **The suites are large.** Every app except `bezgelor_world` finishes in about a minute. The world suite takes
  minutes, more with the oracle. Give it time rather than shortening its timeouts.
* Before you finish a change to the portal, run `mix precommit` in `apps/bezgelor_portal`. Run `mix format` on the
  code you touched.

Full rules are in [AGENTS.md](AGENTS.md), which also lists the machine-local variables (`WILDSTAR_CLIENT_EXE`,
`BEZGELOR_TERRAIN_DIR` and others).

## How it is built and verified

The server is one OTP application made of many small processes: one for each connected player and each active zone.
Processes talk by message passing, and a failing process is restarted by its supervisor. This is why the server is
written in Elixir. [Why Elixir and OTP](docs/community/why-elixir.md) explains the choice for readers who have not
used it.

The protocol is bit-packed. The client-oracle tests run the client's own message reader on the server's packet
bytes, and the automated levelling runs check every server message the same way. Behaviour is checked against the
surviving evidence: the client's tables and code, captured world data, archived community pages and the test runs.
The rules for doing this are in:

* [How we work](docs/community/how-we-work.md): how a change moves from a report to a published result.
* [Architecture walkthrough](docs/community/architecture/README.md): how the server fits together.
* [Fidelity map](docs/community/fidelity-map.md): how close each part is to WildStar, and the evidence for each rating.
* [Testing status](docs/community/testing-status.md): what has and has not been tested for release 1.0.
* [Ground truth](docs/community/ground-truth.md) and the [WildStar delta](docs/community/wildstar-delta.md): what
  survives of the original game, and where Bezgelor differs from it and how sure we are of each difference.
* [Roadmap](docs/community/roadmap.md).

## Report a bug

* **In the game:** type `/c bug` in chat and answer the questions. The [Field Kit](docs/players/field-kit.md) has a
  report window that does the same.
* **On the website:** the [reporting page](https://bezgelor.com/help/reporting-bugs) explains what to include.
* **On GitHub:** open an [issue](https://github.com/jrimmer/bezgelor/issues) with what you did, what you expected
  and what happened. Name the character, zone or quest if you can.

## Contribute

Read [CONTRIBUTING.md](CONTRIBUTING.md) first. It covers the tests, the conventions, release notes and how to
describe the evidence for a change. [AGENTS.md](AGENTS.md) has the build, test and layout details for tools and
scripts. If you played WildStar, your memories of how the game behaved are useful, and the
[ground truth](docs/community/ground-truth.md) page says how to share them.

## Licence

The code is licensed under the [GNU Affero General Public License v3.0](LICENSE). If you run a modified version of
the server for other people, the licence requires you to make its source available to them. The
[`tools/botkit`](tools/botkit/LICENSE) library is licensed under the MIT licence.

WildStar is a trademark of NCSOFT. Bezgelor is not affiliated with or endorsed by NCSOFT or Carbine Studios.
