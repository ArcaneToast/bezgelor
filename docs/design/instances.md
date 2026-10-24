# Server instances

One build of the server can run as several **instances**: production (tagged releases, real players) and testing
(`main`, where every account is a tester). Each instance is its own node with its own database and its own row in
the realm list. In code an instance is a **realm** (`realms` row, `realm_id`), because "instance" already means a
zone or dungeon instance.

## What makes a node an instance

Every value below is read through one module, `BezgelorCore.Realm`, so no other code holds a realm id or an
instance name of its own. A source-scan test (`BezgelorCore.RealmLiteralTest`) fails when a literal realm id 1
appears in library code.

| Setting | Configuration | Environment (releases) | Read by |
|---|---|---|---|
| Realm id | `config :bezgelor_realm, realm_id: 2` | `REALM_ID` (default 1) | `Realm.id/0`: packet identities, character list and creation, the realm list, the release seed |
| Realm name | `config :bezgelor_realm, realm_name: "Bezgelor"` | `REALM_NAME` | `Realm.name/0` |
| Instance label | `config :bezgelor_world, :instance, name: "testing"` | `INSTANCE_NAME` (a release without it is `production`) | `Realm.label/0` |
| Default roles | `config :bezgelor_world, :instance, default_roles: [:tester]` | `INSTANCE_DEFAULT_ROLES` (comma separated) | `Realm.default_roles/0`: the permission checks |

## Where the instance shows

The **label** (`INSTANCE_NAME`, lowercase: `production`, `testing`) is the instance's name. A server without one (the
development server) shows nothing extra.

| Where | What |
|---|---|
| Realm list and login | `Realm.display_name/0`: the configured name with the label after it, `Bezgelor (Testing)`, unless the instance is production or the name already says it. The release seed (`bezgelor-release activate`) writes it to the instance's `realms` row; the realm server sends it at login (`ServerRealmInfo`). The realm note is a client text id, so it cannot carry the label |
| `/c help` | starts with `Server: Testing (realm 2).` |
| The Field Kit | `hello` answers `realm: {id, name, instance}` |
| The admin pages | a badge above every page: the label, the realm id and the name players see; production red, testing amber, no label grey |
| `GET /health` | `realm: {id, name, instance}` |

## Testers and default roles

On the testing instance every account holds the **Tester** role without an assignment; on production nobody does
unless a Super Admin assigns it. The role holds one key, `tester.tools`, which opens the tester forms of the chat
commands and the Field Kit (quest info, list, setup and shortcuts, teleport to a quest, its next step or a creature,
level, experience, revive, die) on the tester's own character, and nothing else. It is not a staff key: a tester
gets no admin panel and no other command. [Roles and permissions](roles-and-permissions.md#testers) has the
details.

The default roles are counted by the permission checks (`BezgelorDb.Authorization`) and never written to
`account_roles`, so switching an instance's configuration, or resetting the testing database, leaves nothing to
clean up. When `INSTANCE_DEFAULT_ROLES` is unset, the testing instance (`INSTANCE_NAME=testing`) gives everyone
Tester and every other instance gives nothing. The development switch `gm_commands_for_all` (on in development,
refused by releases) still lets every account run every command.

## Running two instances

Each instance is a complete server (auth, realm, world, portal and API) with its **own database**: accounts,
characters, items, mail and the market are separate, and nothing earned on testing can reach production. A player
registers on each instance's website and points the client at the instance they want (`/auth <address>`, see
[Running your own](../community/self-hosting/README.md)); each instance's realm list shows its own realm, with its
label. One login for both, and switching with the client's Change Realm button, need the accounts in a shared
database: that is later work, not part of this layout.

| | Production | Testing |
|---|---|---|
| Build | tagged releases | `main` |
| `INSTANCE_NAME` | `production` (the default) | `testing` |
| `INSTANCE_DEFAULT_ROLES` | unset (nobody is a tester) | unset (everyone is a tester), or `Tester` |
| `REALM_ID` | `1` | `2` |
| `REALM_NAME` | `Bezgelor` | `Bezgelor` (shown as `Bezgelor (Testing)`) |
| `DATABASE_URL` | `.../bezgelor` | `.../bezgelor_testing` |
| `AUTH_PORT`, `REALM_PORT` | `6600`, `23115` | `6600`, `23115` on its own address (below) |
| `WORLD_PORT` | `24000` | `24001` (any free port: the realm server tells the client) |
| `PORT`, `API_PORT` (loopback) | `4000`, `4002` | `4010`, `4012` |
| `PHX_HOST` | the production site | the testing site |
| `RELEASE_NODE` | `bezgelor_production` | `bezgelor_testing` |

The client is given only an address for the login server, so as far as we know it always uses port 6600 (not
verified against the client): two instances on one host need two IPv4 addresses (`AUTH_HOST`, `REALM_HOST`,
`WORLD_HOST` and `WORLD_PUBLIC_ADDRESS` set to each instance's own), or the testing instance runs on another host.
Each instance has its own env file and service, and its own release directory, so production keeps its tagged
release while testing follows `main`.

Different realm ids keep the packets of the two instances apart (every identity on the wire carries the realm id),
and make a record copied from one database to the other (a bug report, an audit entry) say where it came from.
