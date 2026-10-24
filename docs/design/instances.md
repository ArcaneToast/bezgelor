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
