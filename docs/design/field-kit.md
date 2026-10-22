# The Bezgelor Field Kit

An add-on for the stock client that makes testing and bug reporting part of the game: a bug report
wizard for every player, and a quest setup and quick action panel for testers. Our own Lua and XML
(`addons/BezgelorFieldKit/`); it uses the client's sprites, templates and fonts by name and copies no
shipped add-on. Players install it from the portal (`/downloads/field-kit.zip`, guide in
[docs/players/field-kit.md](../players/field-kit.md)).

## Two doors, one set of actions

The typed commands stay the full experience: a player, tester or admin can install the Field Kit or
just type. So:

* every request the add-on sends stands for a `/c` command, and the server runs the same function for
  both (`BezgelorWorld.GmActions`, `QuestShortcuts.perform/3`, `TeleportShortcuts.to_quest/to_next/to_npc`,
  `QuestSetup`, `Death.Commands.perform/2`, `Loot.Commands.kill_target/3`, `BugReport.Reports.file/3`);
* every request needs the permission of its command and writes the same admin audit entry
  (`ClientChatHandler.authorize/5` with the command's words, `via: field_kit`);
* what the add-on needed that chat could not do yet was added to chat too: `/c quest info` and
  `/c quest setup`.

The add-on never sends command strings and never reads chat.

## The channel

ICComm, the client's add-on channels (research: [2026-10-22-addon-channel.md](../research/2026-10-22-addon-channel.md)).
The add-on calls `ICCommLib.JoinChannel("BezgelorFieldKit", Global)`; the server
(`BezgelorWorld.Handler.FieldKitHandler`) answers with ServerICCommChannelJoin and a channel id of that
player's own. Requests arrive as ClientICCommMessage; answers and pushes go back as
ServerICCommDirectedMessage on that id, to that player only. The client hands those to the add-on's
registered function and nothing else: no chat tab, no event. A player without the add-on never joins, so
is never sent anything. Other channel names are refused (`BadName`): the server relays nothing between
players.

The connection is registered in `BezgelorWorld.FieldKit` (a `Registry` in the world's supervision tree,
by character id) for pushes; the entry goes with the connection.

## The protocol (version 1)

One JSON object per message, in plain ASCII both ways: every character beyond ASCII is a `\u`
escape, so the client's narrow string and its text check see nothing they could misread.

```
request   {"v":1, "id":7, "op":"quest.setup", "args":{...}}
reply     {"v":1, "re":7, "ok":true,  "data":{...}, "lines":["...", ...]}
          {"v":1, "re":7, "ok":false, "error":{"code":"forbidden", "message":"...", ...}}
push      {"v":1, "push":"bug.status", "data":{...}}
```

* `id` is the add-on's counter; each request gets exactly one reply with `re` = `id` (`re` is null only
  when the request could not be read at all).
* `lines` are the plain-language lines the typed command shows for the same action.
* The add-on sends `hello` first. Its reply carries `versions` (the server's), `gm` and `ops` (which ops
  this account may use, from the same permission check), the bug areas and quest problems, and limits.
* A request in a version the server does not speak is answered `unsupported_version` with
  `supported`. A request the server does not know is `unknown_op` with the list of `ops`.

Error codes: `bad_request` (not JSON, a field missing or of the wrong type), `too_large` (over 8 KiB),
`unsupported_version`, `unknown_op`, `forbidden` (with `permission`), `not_in_world`, `not_found`,
`throttled` (more than 30 requests in 10 seconds), `rate_limited` (bug reports; with `retry_after`),
`too_long` (with `max`), `no_target`, `failed` (with `lines`).

| op | args | data | typed | permission |
|---|---|---|---|---|
| `hello` | `version`, `protocols` | `protocol`, `versions`, `character`, `gm`, `ops`, `bug`, `limits` | (none) | anyone |
| `bug.context` | | `quests`, `abilities`, `target` (what `/c bug` would offer) | `/c bug` | anyone |
| `bug.submit` | `area`, `issue`?, `quest_id`?, `unit_id`?, `ability_id`?, `description` | `report_id`, `status`, `status_text` | `/c bug` | anyone |
| `bug.status` | | `reports` | `/c bug status` | anyone |
| `why` | `about` | | `/c why <about>` | anyone |
| `quest.info` | `quest_id` | `id`, `title`, `level`, `min_level`, `zone`, `world`, `world_id`, `givers`, `state` | `/c quest info <id>` | characters.view |
| `quest.list` | | `quests` | `/c quest list` | characters.view |
| `quest.action` | `quest_id`, `action` (add, prep, complete, finish, reset) | `quest_id`, `result` | `/c quest <action> <id>` | quests.modify |
| `quest.setup` | `quest_id`, `reset`, `level` (n, "min" or null), `prep`, `add`, `travel` (none, giver, next) | `quest_id`, `steps` | `/c quest setup <id> ...` | quests.modify, and each step's own |
| `tp.quest`, `tp.next`, `tp.npc` | `quest_id`, `quest_id`?, `creature_id` | `world_id` | `/c tp quest\|next\|npc` | characters.teleport |
| `character.level`, `character.xp` | `level`, `amount` | | `/c character level\|xp` | characters.modify_level |
| `death.revive`, `death.kill` | | | `/c death revive\|kill` | characters.revive, characters.kill |
| `target.kill` | | | `/c loot pinata kill` | loot.pinata |

Pushes:

* `setup.step`: each step of a `quest.setup` (`step`, `label`, `status` done/failed/skipped, `lines`,
  `data`), sent before its reply.
* `bug.status`: one of the player's reports changed status (`report_id`, `status`, `status_text`), from
  the tracker sync (`BezgelorWorld.BugReport.Sync`), to a player who has the channel open. The reply mail
  still follows, as before.

Nothing is stored on the server for the add-on: a setup lives only in its request. The add-on keeps
its recent setups, the window position and its hotkey in the client's own saved settings.

### Robustness

* **Server down, or older than the Field Kit:** no answer to the join within 8 seconds, three times, and
  the add-on says it is not connected and offers Retry. The bug wizard then sends the client's own
  ClientReportBug (`GameLib.ReportBug`), which the server files too (its area from the client
  subcategory, the issue and ability appended to the words); the tester page is off.
* **Another protocol version:** `outdated`, with a note to update the add-on.
* **Timeouts:** 12 seconds per request (45 for a setup); a timed-out request is answered locally.
* **Sizes:** the client's text rule for SendMessage allows printable text and line breaks up to 50000
  characters; the message's length field carries 32767 bytes. The server reads 8 KiB at most and never
  sends more than 32767 bytes.

## The add-on

`addons/BezgelorFieldKit/`: `toc.xml`, `Config.lua` (names, channel, timeouts: the one place to rename
it, with the folder and the toc), `Json.lua`, `Link.lua` (the channel), `Tester.lua`, `Wizard.lua`,
`FieldKit.lua` (the window, opening, saved settings), `FieldKit.xml`. APIVersion 16, the client's own
(`Apollo.GetAPIVersion`). Opened from the Interface Menu, `/fk` (`/fk bug`, `/fk test`, `/fk retry`,
`/fk key <letter>`) and Ctrl+Shift+F.

```
+--------------------------------------------------------------+
|                    Bezgelor Field Kit                     [x] |
|  [      Tester      ][        Report a bug        ]          |
|                                                              |
|  Quest [ 3480   ] [Look up] [From my log]                    |
|  +--------------------------------------------------------+  |
|  | Reporting for Duty (quest 3480)                         |  |
|  | Level 3, needs level 2 / In Northern Wilds              |  |
|  | Given by Commander Durek / You: not in the quest log    |  |
|  +--------------------------------------------------------+  |
|  Steps, in the order they run     Recent setups              |
|  [x] Reset it first               +------------------------+ |
|  [x] Raise my level to [  ]       | 3480 Reporting for ... | |
|  [ ] Complete the quests before   | 5960 Skeech Incursion  | |
|  [x] Give me the quest            |                        | |
|  ( ) Stay (o) Go to giver ( ) Next|                        | |
|  [ Set it up ]                    +------------------------+ |
|  Quick actions                                               |
|  [Why? (target)] [Kill target] [Revive me] [Next step]       |
|  [12345][Go to NPC]          [12][Set level]                 |
|  What the server said                               [Clear]  |
|  +--------------------------------------------------------+  |
|  | Setting up quest 3480 (/c quest setup 3480 reset ...)  |  |
|  | Reset: Took 'Reporting for Duty' out of your log.       |  |
|  | Level: Raising your level to 2 (it is never lowered).   |  |
|  | Add: Gave you 'Reporting for Duty' (quest 3480).        |  |
|  | Travel: To Commander Durek (Northern Wilds) ...         |  |
|  | Ready: quest 3480.                                      |  |
|  +--------------------------------------------------------+  |
|  Connected as Tester                                         |
+--------------------------------------------------------------+
```

The bug page is a wizard: *Step 1 of 4: What is it about?* (the areas of `/c bug`), *The details* (for a
quest: the tracked quest picked, the rest of the log and what the server says you have, and the
problem; for combat: the abilities you used last and your target; for a creature: your target, or
*Pick in the world* and click it), *What happened?* (your words, with a counter), *Ready to send* (what
will be sent), then the report's number, *My reports* and *Report something else*. Players without
tester permissions see only this page; the Tester tab is hidden.

## Tests

* `apps/bezgelor_protocol/test/client_oracle/ic_comm_packets_test.exs`: every server ICComm message
  through the client's parser; `test/packets/world/ic_comm_packets_test.exs`: the readers.
* `apps/bezgelor_world/test/field_kit/`: the protocol, each request type, permission refusals and their
  audit entries, malformed input, the channel handler (join, other names, throttling, NotJoined) and
  pushes; `test/quest_setup_test.exs`: `/c quest setup` and `/c quest info`;
  `test/e2e/field_kit_session_test.exs`: a headless client over the real protocol (a Game Master sets
  a quest up and files a bug with nothing in chat; a player is refused).
* `apps/bezgelor_portal/test/bezgelor_portal/field_kit_test.exs`: the zip, the toc, the forms and Lua
  agree (every `FindChild` name is in the XML, every event handler is a method), and, with `lua5.1`
  installed, `addons/test/field_kit_test.lua`: the add-on's logic against stand-ins for the client.

What no test here can show is the add-on in the real client: that the window looks right and that
the client calls the add-on back as the binary suggests. The checklist below is for that.

## In-game checklist

As a Game Master account and a plain player account, on a server with this change:

1. Install: download `/downloads/field-kit.zip`, unzip into `%APPDATA%\NCSOFT\WildStar\Addons`; at
   character select, Addons lists BezgelorFieldKit, ticked, not out of date.
2. Log in. The Interface Menu has *Bezgelor Field Kit*; `/fk` and Ctrl+Shift+F open and close it. No
   Lua error window appears.
3. The footer says *Connected as <name>* within a few seconds. Nothing appears in any chat tab, for you
   or a second character standing next to you.
4. Game Master: the Tester tab shows. Type 3480, Look up: the card shows Reporting for Duty, level 3.
   *From my log* lists your quests, tracked first; picking one fills the id.
5. Tick Reset, Raise my level (empty), Give me the quest, Go to giver; Set it up. Each step appears in
   *What the server said*, the quest is in your log, you stand in front of its giver. Recent setups
   lists it; `/reloadui` and it is still there.
6. Quick actions: target a creature, *Why?*; *Revive me* after `/c death kill`; *Next step*; a creature
   id and *Go to NPC*; *Set level*. *Kill target* is greyed out for a Game Master (it needs loot.pinata,
   a Senior GM's permission) and works for a Senior GM.
7. Report a bug: Quest, the details (your tracked quest is picked), a problem, words, Send. The report
   number shows; `/c bug status` lists it with source field_kit in the portal's admin.
8. Report a creature: NPC, *Pick in the world*, click a creature; its name shows; send.
9. Plain player account: no Tester tab; `/fk test` opens the bug page; the bug report works.
10. On a server without this change (an older build), log in: after about 25 seconds the footer says
    not connected, with Retry; the Tester tab is gone; a bug report goes through the game's own Report a
    Bug, and the server answers in chat with its number.
11. With the server back, Retry connects. Typed `/c quest setup 3480 reset add go` does what step 5 did.
