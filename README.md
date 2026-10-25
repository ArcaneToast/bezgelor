# Bezgelor

A WildStar MMORPG server emulator written in Elixir, ported from [NexusForever](https://github.com/NexusForever/NexusForever) (C#).

## Overview

Bezgelor is an Elixir umbrella application that emulates WildStar game servers using OTP for concurrency and fault tolerance. The project implements the full server stack including authentication, realm selection, and world gameplay. A Phoenix LiveView account portal provides players with a web dashboard for managing characters, inventory, and guilds, while administrators get a real-time console for server monitoring, user management, and event control. The project also includes tools such as a packet capture system enabling efficient reverse engineering of unknown protocol packets.

## Features

- **Authentication** - SRP6 zero-knowledge authentication with packet encryption
- **Character Management** - Creation, customization, selection, and deletion
- **Combat System** - Spells, damage, healing, creature AI with threat tables
- **Progression** - XP, leveling, achievements, paths, reputation
- **Social** - Chat, friends, guilds, mail system
- **Housing** - Player plots, decor placement, fabkits, neighbors
- **Tradeskills** - 6 crafting + 3 gathering professions with coordinate-based crafting
- **Public Events** - World bosses, invasions, territory control
- **Dungeons** - Instance management, boss encounters DSL, group finder, loot distribution
- **Mythic+** - Keystones, affixes, timers, score calculation
- **Account Portal** - Web-based player dashboard and admin console with real-time server management

## Architecture

### Umbrella Apps

| App | Purpose |
|-----|---------|
| `bezgelor_core` | Game logic - entities, spells, combat, AI, XP |
| `bezgelor_crypto` | SRP6 authentication, packet encryption |
| `bezgelor_protocol` | WildStar binary protocol - packets, framing, handlers |
| `bezgelor_db` | Ecto schemas and database operations |
| `bezgelor_data` | Static game data loaded into ETS |
| `bezgelor_auth` | Authentication server (port 6600) |
| `bezgelor_realm` | Realm server (port 23115) |
| `bezgelor_world` | World server (port 24000) |
| `bezgelor_api` | Phoenix REST API |
| `bezgelor_portal` | Phoenix LiveView account portal - player dashboard & admin console |
| `bezgelor_dev` | Development capture system for reverse engineering |

### Key Patterns

- **Contexts** - Domain modules (`BezgelorDb.Accounts`, `BezgelorDb.Characters`, etc.) provide the public API
- **Packets** - Implement `Readable`/`Writable` behaviours for binary protocol parsing
- **Handlers** - Process incoming packets and dispatch responses
- **Zone Instances** - GenServers managing entities, spawns, and broadcasts per zone
- **Supervision Trees** - OTP supervision for fault tolerance

## Requirements

- Your own copy of the WildStar client (the final live build). Bezgelor ships no game data: you extract it from
  your client.
- Erlang 28 and Elixir 1.19 (exact versions in `mise.toml`; `mise install` sets them up).
- PostgreSQL 14+. `docker compose up -d` starts one on port 5433; any other works through the `POSTGRES_*`
  variables below.
- Python 3.8+ (standard library only) for the extractors.

## Quick Start

Bezgelor is a work in progress: see [where it stands](docs/community/status.md) before you start.

1. **Get the code and the toolchain.**

   ```bash
   git clone https://github.com/jrimmer/bezgelor.git
   cd bezgelor
   mise install
   ```

2. **Extract the game data from your client** (a few minutes; see [tools/extract](tools/extract/README.md)):

   ```bash
   python3 -I tools/extract/extract_all.py --client-dir "/path/to/WildStar/Patch" --out ~/.local/share/bezgelor/data
   ```

   The server reads that folder by default; set `BEZGELOR_DATA_DIR` to use another one.

3. **Set up the database and dependencies.** If the game client will run on another machine, first set
   `WORLD_PUBLIC_ADDRESS` to this machine's address: the realm list the client receives is seeded with it.

   ```bash
   ./scripts/setup.sh        # PostgreSQL in Docker, mix deps.get, create, migrate and seed the database
   ```

   With your own PostgreSQL instead: set the `POSTGRES_*` variables, then `mix deps.get && mix ecto.setup`.

4. **Start the servers** and create an account at **http://localhost:4000/register**:

   ```bash
   ./scripts/start.sh
   ```

5. **Point the client at your server.** On Windows, run this command on the machine with the client, from its
   `Client64` folder (replace `127.0.0.1` with the server's address when it runs elsewhere). On Linux, Steam Deck
   or macOS, follow the [Linux](docs/community/linux-client.md), [Steam Deck](docs/community/steam-deck.md) or
   [macOS](docs/community/macos.md) client guide instead; each starts the same command line through Proton or
   Wine:

   ```
   WildStar64.exe /auth 127.0.0.1 /authNc 127.0.0.1 /lang en /patcher 127.0.0.1 /SettingsKey WildStar /realmDataCenterId 9
   ```

   Log in with the email and password of your account, pick the realm and create a character.

To report a problem, open an [issue](https://github.com/jrimmer/bezgelor/issues) with what you did and what
happened, or type `/c bug` in the game.

## Running the Server

### Services Overview

When you start the server, the following services come online:

| Service | Port | Description |
|---------|------|-------------|
| Portal (Website) | 4000 | Player dashboard & admin console |
| Auth Server (STS) | 6600 | Client authentication |
| Realm Server | 23115 | Character selection |
| World Server | 24000 | Game world |
| PostgreSQL | 5433 | Database (via Docker) |

### Scripts

| Script | Description |
|--------|-------------|
| `./scripts/setup.sh` | First-time setup: database + deps + migrations |
| `./scripts/start.sh` | Start all servers (interactive) |
| `./scripts/start-bg.sh` | Start all servers in background |
| `./scripts/stop.sh` | Stop all services |
| `./scripts/reset-db.sh` | Reset database (drop + create + migrate + seed) |
| `./scripts/db-up.sh` | Start only the database |

### Manual Start Commands

```bash
# Full stack with live reload (recommended for development)
iex -S mix phx.server

# Full stack without interactive shell
mix phx.server

# Servers only (no portal live reload)
mix run --no-halt

# With named node (for distributed/clustering)
iex --sname bezgelor -S mix phx.server
```

### Database Management

```bash
# Start PostgreSQL container
docker compose up -d

# Stop PostgreSQL container
docker compose down

# View container status
docker compose ps

# First-time setup (create, migrate, seed)
mix ecto.setup

# Reset database (drop, create, migrate, seed)
mix ecto.reset

# Run pending migrations only
mix ecto.migrate

# Rollback last migration
mix ecto.rollback
```

### Verifying Services

In the IEx shell, you can verify all applications are running:

```elixir
# List all started applications
Application.started_applications()

# Check specific servers are listening
:gen_tcp.connect(~c"localhost", 6600, [])   # Auth
:gen_tcp.connect(~c"localhost", 23115, [])  # Realm
:gen_tcp.connect(~c"localhost", 24000, [])  # World
```

### Connecting a Game Client

See step 5 of the Quick Start. [`tools/Wildstar - Bezgelor.bat`](tools/Wildstar%20-%20Bezgelor.bat) launches a
client installed in the default folder against `bezgelor.com` instead (Windows). On Linux,
[`tools/linux/wildstar-proton.sh`](tools/linux/wildstar-proton.sh) does the same through Proton (see the
[Linux client guide](docs/community/linux-client.md)). The [Steam Deck](docs/community/steam-deck.md) and
[macOS](docs/community/macos.md) guides describe those platforms; neither configuration has been tested yet.

## Configuration

### Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `POSTGRES_DB` | bezgelor_dev | Database name |
| `POSTGRES_USER` | bezgelor | Database user |
| `POSTGRES_PASSWORD` | bezgelor_dev | Database password |
| `POSTGRES_HOST` | localhost | Database host |
| `POSTGRES_PORT` | 5433 | Database port |
| `AUTH_HOST` | 0.0.0.0 | Auth server bind address |
| `AUTH_PORT` | 6600 | Auth server port |
| `REALM_HOST` | 0.0.0.0 | Realm server bind address |
| `REALM_PORT` | 23115 | Realm server port |
| `WORLD_HOST` | 0.0.0.0 | World server bind address |
| `WORLD_PORT` | 24000 | World server port |
| `WORLD_PUBLIC_ADDRESS` | 127.0.0.1 | Address the client is told to connect to for the world (also seeded into the realm list) |
| `BEZGELOR_DATA_DIR` | `~/.local/share/bezgelor/data` | The data extracted from your client (`tools/extract/`) |
| `DISCORD_INVITE_URL` | unset | Discord invite shown on the website; unset hides every Discord link |

### Config Files

- `config/config.exs` - Base configuration
- `config/dev.exs` - Development overrides
- `config/test.exs` - Test environment
- `config/prod.exs` - Production settings
- `config/runtime.exs` - Runtime configuration (env vars)

## Testing

```bash
scripts/test_all.sh                    # every app, with a summary table
cd apps/bezgelor_world && mix test     # one app
```

Tests that need the database, the extracted client data or a local client (the protocol oracle) run when those
are present and are skipped, with a notice, when they are not. [AGENTS.md](AGENTS.md) has the details.

## Development Capture System

The `bezgelor_dev` app provides zero-overhead infrastructure for reverse engineering unknown WildStar protocol packets. When enabled in development mode:

1. Unknown/unhandled packets are automatically captured with rich context
2. An interactive terminal UI prompts for what action triggered the packet
3. Markdown reports and LLM-ready analysis prompts are generated
4. Prompts can be fed to any LLM for offline packet analysis

Enable in `config/dev.exs`:

```elixir
config :bezgelor_dev,
  mode: :interactive,  # :disabled | :logging | :interactive
  capture_directory: "priv/dev_captures"
```

Compile-time macros ensure zero runtime overhead when disabled. See [dev_capture_system.md](docs/dev_capture_system.md) for full documentation.

## Account Portal

The `bezgelor_portal` app provides a full-featured web interface for players and administrators built with Phoenix LiveView.

### Player Dashboard

- **Character Overview** - View all characters with stats, gear, and progression
- **Inventory Browser** - Browse bags, bank, and equipped items
- **Achievement Tracker** - Track progress across all achievement categories
- **Guild Management** - View guild roster, ranks, and manage applications
- **Mail Center** - Read, compose, and manage in-game mail with attachments
- **Settings** - Update email, password, and account preferences

### Admin Console

- **Server Dashboard** - Real-time monitoring of online players, zones, and server health
- **User Management** - Search accounts, view details, suspend/ban, reset passwords
- **Character Tools** - Grant items/currency, modify stats, teleport, reset lockouts
- **Economy Monitor** - Track currency distribution, transaction history, grant rewards
- **Instance Management** - Monitor active dungeons/raids, teleport players, close instances
- **Event Control** - Start/stop public events, spawn world bosses, manage schedules
- **Analytics** - Player activity trends, economy graphs, content completion rates
- **Audit Logs** - Complete history of all admin actions with filtering

### Access Control

Role-based permissions (Player, GM, Admin, SuperAdmin) control access to features. All admin actions are logged with full audit trails.

## Data Extraction

One command extracts everything the server reads from your own client; see
[tools/extract/README.md](tools/extract/README.md). The individual extractors live in `tools/tbl_extractor/`
and `tools/archive/` (the client's archive format).

## Acknowledgements

Bezgelor stands on the shoulders of [NexusForever](https://github.com/NexusForever/NexusForever). Its authors
and contributors spent years mapping WildStar's protocol and game systems, and their message models, names and
semantics are the foundation this project is built on. Where we publish findings of our own (see
[docs/community/](docs/community/README.md)), they are offered back in the same spirit.

## License

This project is licensed under the [GNU Affero General Public License v3.0](LICENSE). This means if you run a modified version of this server software, you must make your source code available to users who connect to it.

WildStar is a trademark of NCSOFT Corporation. This project is not affiliated with or endorsed by NCSOFT.
