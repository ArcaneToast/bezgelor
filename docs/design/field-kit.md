# The Bezgelor Field Kit

An add-on for the stock client that makes testing and bug reporting part of the game: a bug report
wizard for every player; "why isn't this working?" for a quest, a step of it or the target, from
the stock quest tracker and target menus; the known issues of your quests; fixes you reported to
check ("reported, fixed, confirmed"); and a quest setup and quick action panel for testers. Our own Lua and XML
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
* what the add-on needed that chat could not do yet was added to chat too: `/c quest info`,
  `/c quest setup`, `/c why quest`, `/c known`, `/c bug list|confirm|reopen|retest`
  (`BezgelorWorld.Why.Chat.quest_answer/4`, `BugReport.KnownIssues`, `BugReport.Retest`).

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
| `hello` | `version`, `protocols` | `protocol`, `versions`, `character`, `gm`, `ops`, `bug`, `retest_waiting`, `limits` | (none) | anyone |
| `bug.context` | | `quests`, `abilities`, `target` (what `/c bug` would offer) | `/c bug` | anyone |
| `bug.submit` | `area`, `issue`?, `quest_id`?, `unit_id`?, `ability_id`?, `objective`?, `origin`?, `description` | `report_id`, `status`, `status_text` | `/c bug` | anyone |
| `bug.status` | | `reports` (each with `quest_id` and `retest`) | `/c bug status` | anyone |
| `bug.retest` | | `entries` (`kind` report or bead, `report_id`, `bead_id`, `quest_id`, `about`, `state`, `status_text`, `note`, `setup`, `setup_plan`), `tester`, `teleport` | `/c bug retest` | anyone; beads and setups: quests.modify |
| `bug.confirm` | `report_id` | `report_id`, `retest` | `/c bug confirm <n>` | anyone, own reports |
| `bug.reopen` | `report_id`, `note` | `report_id`, `retest` | `/c bug reopen <n> <words>` | anyone, own reports |
| `why` | `about` | | `/c why <about>` | anyone |
| `why.target` | | `target`, `details` (testers) | `/c why` with a target | anyone |
| `why.quest` | `quest_id`? (none: the tracked quest), `objective`?, `details`? | `quest_id`, `title`, `state`, `answer`, `quest_lines`, `objectives` (`index`, `text`, `progress`, `max`, `done`, `optional`, `counts`, `waiting`, `units`, `blocked`), `known`, `where`, `details` | `/c why quest [id] [step] [details]` | anyone; details: characters.view |
| `known.quests` | `quest_ids` (at most 40) | `issues` (`quest_id`, `objectives`, `summary`, `workaround`, `gm_workaround`) | `/c known [id]` | anyone; GM workaround: quests.modify |
| `quest.where` | `quest_id`, `objective`? | `kind` (giver or objective), `index`, `world_id`, `zone_id`, `map_zone_id`, `position`, `label`, `here`, `teleport`, `teleport_op` | the "Where to go" line of `/c why quest` | anyone; `teleport` true only with characters.teleport |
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
* `bug.status`: one of the player's reports changed status (`report_id`, `status`, `status_text`,
  `retest`, `quest_id`), from the tracker sync (`BezgelorWorld.BugReport.Sync`), to a player who
  has the channel open. `retest` `check` is a fix in this server waiting for the player. The reply
  mail still follows, as before.

`objective` is a step of a quest as the client's tracker counts it (0-based, `nIndex` of
`Quest:GetVisibleObjectiveData`, the server's objective index). `origin` (`tracker`, `wizard`,
`target`, `why`) says where a report was started; with `tracker` or `why` the server files its
own why answer for that quest and step in the report's context, never text from the add-on.

"Teleport there" is never a new door: it is `tp.quest` or `tp.next` (`teleport_op`), behind
characters.teleport like the typed command. `quest.where` only says whether to offer it; a
modified add-on that sends the teleport anyway is refused and audited.

Nothing is stored on the server for the add-on: a setup lives only in its request. The add-on keeps
its recent setups, the window position and its hotkey in the client's own saved settings.

### Robustness

* **Server down, or older than the Field Kit:** no answer to the join within 8 seconds, three times, and
  the add-on says it is not connected and offers Retry. The bug wizard then sends the client's own
  ClientReportBug (`GameLib.ReportBug`), which the server files too (its area from the client
  subcategory, the issue and ability appended to the words); the tester page is off.
* **When it joins:** once the character is in the world: on `CharacterCreated` (listened for from
  `OnLoad`), when `GameLib.IsCharacterLoaded()` or a player unit says so, or on a one-second check
  until then. After a `/reloadui` the client still has the channel open and sends no second join
  (docs/research/2026-10-22-addon-channel.md), so a channel that `IsReady()` gets the hello at once.
* **What the link did** shows under the status in the footer (*Joining channel ...*, *Join sent*,
  *Join result 5 (Join)*, *Hello sent*, ...), the last eight steps in its tooltip, for a report
  when it does not connect.
* **Another protocol version:** `outdated`, with a note to update the add-on.
* **Timeouts:** 12 seconds per request (45 for a setup); a timed-out request is answered locally.
* **Sizes:** the client's text rule for SendMessage allows printable text and line breaks up to 50000
  characters; the message's length field carries 32767 bytes. The server reads 8 KiB at most and never
  sends more than 32767 bytes.

## The add-on

`addons/BezgelorFieldKit/`: `toc.xml`, `Config.lua` (names, channel, timeouts: the one place to rename
it, with the folder and the toc), `Json.lua`, `Link.lua` (the channel), `Tester.lua`, `Wizard.lua`,
`Quests.lua` (the Quests page, Take me there), `Retest.lua` (fixes to check), `Tracker.lua` (the
entries in the stock tracker and target menu, known issues), `FieldKit.lua` (the window, the tabs,
the badge, opening, saved settings), `FieldKit.xml`, `FieldKitSprites.xml` and `FieldKitLogo.tga`
(the badge). APIVersion 16, the client's own (`Apollo.GetAPIVersion`), and no `NoDefaultLoad`: the client
loads an addon it has no setting for, so there is nothing to tick (the Addons entry of the options menu is
greyed out until the player is in the world; docs/research/2026-10-22-addon-channel.md). Opened from the Interface
Menu, `/fk` (`/fk bug`, `/fk quests`, `/fk why`, `/fk test`, `/fk retry`, `/fk key <letter>`) and
Ctrl+Shift+F. The tabs are Tester (testers only), Quests and Report a bug.

```
+--------------------------------------------------------------+
|                    Bezgelor Field Kit                     [x] |
|  [    Tester    ][    Quests    ][    Report a bug    ]      |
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
tester permissions see the Quests page and this one; the Tester tab is hidden.

### The Quests page: why isn't this working?

Your quests from the client's own log (tracked first, `QuestLib.GetAllEpisodes`), each marked
when it has a known issue. Clicking one asks `why.quest`; the answer is shown per step (what it
counts, what it waits for, its units and where they are, in orange what blocks it), then where
to go and the known issues with their workaround. Under each step: *Report a problem* (the wizard
with the quest, the step, the answer and the current target filled in, straight to *What
happened?*; it sends `origin` `tracker` and `objective`), *Take me there* and, when the server
allows it, *Teleport there*. *Why? (my target)* asks `why.target`, *Known issues* `known.quests`;
testers have a *Details* box (ids, types, creature counts).

**Take me there** is the client's own navigation point: `quest.where` gives the place (the
nearest spawn of the quest's giver, or the step's map marker or the nearest spawn of its target),
then `GameLib.SetNavPoint({x, y, z}, map_zone_id)`, `GameLib.ShowNavPointHintArrow()` and the map
opened at it (`ContentFinder_OpenMapToNavPoint`), the calls the shipped MatchMaker, ChatLog and
ZoneMap make (`docs/community/lua-api/addons/ChatLog.md`, GameLib `SetNavPoint`,
`ShowNavPointHintArrow`). It replaces a pin the player set; a pin is only set when the player
presses the button.

### The quest tracker

Carbine's tracker is not replaced or copied. What the shipped add-ons offer, read from the
client's UI scripts and our reference (`docs/community/lua-api/`):

| Way in | Evidence | Verdict |
|---|---|---|
| The quest's right-click menu: `QuestTracker:ShowQuestRightClick(queQuest)` builds the menu `QuestTrackerRightClick` afresh each time (a right-click on a quest row, `OnQuestHintArrow`, or its gear button) and keeps it in `wndQuestRightClick` | QuestTracker.lua `ShowQuestRightClick`; `Apollo.GetAddon("QuestTracker")` returns the instance, whose methods are looked up on its class, so one can be wrapped on the instance | **Used.** One method with a stable argument, called through `self:`; our form goes below the menu's own buttons and the menu grows by its height. Nothing of Carbine's is redirected. |
| The objective tracker's add-on sections: `ObjectiveTracker_RequestParent`, `ObjectiveTrackerLoaded(wndForm)`, `ObjectiveTracker_NewAddOn` / `_UpdateAddOn` with `strAddon`, `strIcon`, `strDefaultSort`, `bNoBtn`, `bShow`, `strText`; sections sorted by their window's `GetData()` | `docs/community/lua-api/events/O.md` (ObjectiveTracker_NewAddOn), `addons/ObjectiveTracker.md`; used by ContractTracker, PublicEventTracker, ChallengeTracker, PathTracker, Navpoints and QuestTracker itself | **Used** for the known issues of the tracked quests, a section of its own shown only when there are any. It is the supported way, but adds a section, not entries on a quest's row. |
| An event the tracker raises when it draws a quest or objective | QuestTracker fires only `ObjectiveTracker_*`, `ZoneMap_OpenMapToQuest`, `GenericEvent_QuestLink`, `ShowQuestLog`, `Tutorial_ShowCallout` | None exists. |
| Objectives' own menu | `OnQuestObjectiveHintArrow` ignores the mouse button; objective rows (`QuestObjectiveItem`) have no menu | None: each unfinished step gets a "Why?" entry in its quest's menu instead, and the Quests page has per-step buttons. |
| Wrapping `DrawQuest` / `DrawObjective` to add a badge to a row | rows are rebuilt constantly; their containers sort and resize every child by `GetData().nSort` and would error on a foreign window | Not used: fragile. |
| An overlay found with `FindChild` | every row reuses the same names (and ContractTracker reuses `QuestObjectiveItem`); `FindChild` returns the first | Not used. |

The target: the target frame opens `ContextMenuPlayer` for any unit, NPCs included
(`GenericEvent_NewContextMenuPlayerDetailed`, `docs/community/lua-api/events/G.md`,
`addons/TargetFrame.md`). Its `RedrawAll` is wrapped to add one button with its own
`HelperBuildRegularButton(list, key, text)` and `ResizeAndRedraw()` for a creature or object (not
another player, `Unit:IsACharacter`), and `ProcessContextClick(key)` to answer our key.

Every hook checks that the add-on and its methods are there, runs our part under `pcall`, and is
made once (at load, on `CharacterCreated` and when the channel opens, since the stock add-ons may
load after us). With QuestTracker or ContextMenuPlayer missing or replaced, nothing is hooked and
the same entries remain on the Quests page and `/fk why`.

### Fixes to check (the retest queue)

`hello` says how many of the account's fixed reports wait for its check (`retest_waiting`): an
orange line on the bug page and a quiet alert on the Interface Menu entry; a `bug.status` push
with `retest` `check` raises it while playing. *My reports* lists the reports, then `bug.retest`:
each report to check with *Take me there*, *Works now* (`bug.confirm`) and *Still broken* (a box
for the player's words, then `bug.reopen`); for testers also the retest beads with *Set it up*
(the server's `setup_plan`, sent as `quest.setup`) and, when allowed, *Teleport there*
(`tp.quest`). See docs/design/bug-reports.md ("The retest queue") for when a report counts as
fixed.

### The badge

Our logo (`apps/bezgelor_portal/priv/static/images/bezgelor_logotype_b_squash.png`, our own art)
on the window's top-left corner like a sticker: turned 30 degrees counter-clockwise (the art
already rises about 5), a third of it past the frame, with a soft shadow; it lands like a stamp
when the window opens and wobbles once under the mouse. From the client's add-ons and binary
(the shipped Carbine UI, `WildStar64.exe`):

* **An add-on's own texture** goes through a sprite file: `Apollo.LoadSprites("FieldKitSprites.xml")`
  in `OnLoad`, before the form (as the shipped NonCombatCastBar, Dialog and FloatText do; no
  shipped toc uses `SpriteXMLFile`). Its frame names `FieldKitLogo.tga`; textures in an add-on's
  folder load as `.tga` or `.bmp` (the archive's own are `.tex`). There is no way to load an
  image by path at run time.
* **Drawing outside the parent:** a child with `NoClip="1"` draws past its parent's rectangle, the
  way the shipped ChatLog, Contracts and Datachron frames hang decorations off an edge;
  `IgnoreMouse="1"` lets every click and drag through to the window (the title bar, the tabs
  under it; the close button is top-right). So the badge is a child of the main form, last, so
  it draws on top: no second top-level window to keep in place.
* **Rotation:** the client has `Window:SetRotation` and a form `Rotation` attribute, but no shipped
  add-on turns an image with them (one `Rotation="90"` on a plain window). Rather than rest the
  look on an unproven path, the turn is baked into the texture: `tools/field_kit/logo.py` trims the
  art, turns it (supersampled), adds the shadow and writes the 256 x 256 32-bit TGA (standard
  library only; `--check` fails on a stale texture; `--preview out.png` to look at it).
* **The stamp:** `SetOpacity(0)` then `SetOpacity(1, rate)` (as the shipped ChatLog fades), and the
  anchor offsets eased from 115% to 100% about the badge's middle on a 0.03 s `ApolloTimer` (the
  pivot of `SetScale` is not known). **The wobble:** the sprite's own frames turn 4 degrees either
  way and back (`StartOrientation`/`EndOrientation`, which the shipped spinners use); an
  `IgnoreMouse` window gets no mouse events, so hovering is read from `GetMouse()` every 0.1 s.
* Without our sprites (`Apollo.IsSpriteLoaded`), the badge is hidden and nothing else changes.

### Tooltips

Every control's help in the Field Kit is its tooltip (`Tooltip="..."` in `FieldKit.xml`; the
footer's details line sets its own). The owner saw them over the chat window instead of at the
control. A window's tooltip type is NavText unless its form says otherwise: a window starts with
type 1 (0x1400c5e2e), and the form's `TooltipType` picks from `OnCursor`, `NavText`, `UserDraw`,
`DynamicFloater` (0x1400f77de, the table at 0x140a33380). NavText tooltips are drawn at the anchor
`Apollo.SetNavTextAnchor` last set, and the stock ToolTips add-on sets it to 10 px from the left and
332 px above the bottom of the screen for unit tooltips (`ToolTips.lua`, `UnitTooltipGen`), which is
above the chat window. The shipped forms name `TooltipType="OnCursor"` 9501 times. Every control of
ours with a tooltip now does too, on every page (Tester, Quests, Report a bug, the step and retest
rows, the footer), so the help shows at the control, in the client's own tooltip style. The Quests
page's own explanation stays where it was, the line under its title (`QuestsHint`).

## Tests

* `apps/bezgelor_protocol/test/client_oracle/ic_comm_packets_test.exs`: every server ICComm message
  through the client's parser; `test/packets/world/ic_comm_packets_test.exs`: the readers.
* `apps/bezgelor_world/test/field_kit/`: the protocol, each request type, permission refusals and their
  audit entries, malformed input, the channel handler (join, other names, throttling, NotJoined) and
  pushes; `test/quest_setup_test.exs`: `/c quest setup` and `/c quest info`;
  `test/e2e/field_kit_session_test.exs`: a headless client over the real protocol (a Game Master sets
  a quest up, asks why and where about it with a teleport offered, and files a bug from the tracker
  with the server's why answer, with nothing in chat; a player gets why and the giver's place, no
  teleport offer, and a refused teleport).
* `requests_test.exs` also: why.target, why.quest and quest.where outside the world, known issues
  without bead ids and with the GM workaround only for quests.modify, the retest queue for a player
  and a tester (setup plan, teleport flag), confirm and reopen on the player's own reports only,
  the teleport behind *Take me there* refused to a player.
* `test/why/objective_test.exs` and `test/why/quest_chat_test.exs`: the per-step answer (counts,
  waiting, each place of a unit, hidden units, sequential steps, known issues per step, details
  only for testers); `test/bug_report/retest_test.exs` and `sync_test.exs`: the retest states and
  the deploy rule, confirm and reopen, the chat commands, the verdicts taken to a real `br`, the
  known-issue and retest beads read into `tracker_issues` with only their player text.
* `apps/bezgelor_portal/test/bezgelor_portal/field_kit_test.exs`: the zip, the toc, the forms and Lua
  agree (every `FindChild` name is in the XML, every event handler is a method), the sprite file and
  its texture ship and every sprite name used is defined, and, with `lua5.1` installed,
  `addons/test/field_kit_test.lua`: the add-on's logic against stand-ins for the client (the Quests
  page, the hooks against stand-ins of QuestTracker and ContextMenuPlayer, the retest queue, the
  badge).
* `tools/field_kit/test_logo.py`: the badge texture (size, format, the lettering rising to the right,
  the shadow below, the committed file current).

What no test here can show is the add-on in the real client: that the window looks right and that
the client calls the add-on back as the binary suggests. The checklist below is for that.

## In-game checklist

As a Game Master account and a plain player account, on a server with this change:

1. Install: download `/downloads/field-kit.zip`, unzip into `%APPDATA%\NCSOFT\WildStar\Addons`; with no
   other step, log in. In the world, Esc, Addons lists BezgelorFieldKit as running, not out of date. (Before
   login the Addons entry is greyed out: the stock options screen enables it only in the world.)
2. Log in. The Interface Menu has *Bezgelor Field Kit*; `/fk` and Ctrl+Shift+F open and close it. No
   Lua error window appears.
3. The footer says *Connected as <name>* within a few seconds. Nothing appears in any chat tab, for you
   or a second character standing next to you. The small line under the status says *The server
   answered the hello.*; `/reloadui` and it connects again (*The channel was already open; saying
   hello.*). If it does not connect, hover that line and note every step its tooltip lists, and
   whether the server log has `Recv: ClientICCommChannelJoin`.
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

The badge, the quest tracker, why, known issues and fixes to check:

12. **The badge.** Open the window: the logo sits on the top-left corner, turned, about a third of
    it past the frame, with a soft shadow below and right, and lands with a quick fade and shrink.
    Check: the lettering reads well; nothing is cut off at the frame; the window can still be
    dragged by its title next to the badge and over it; the close button and the Tester tab under
    it click. Move the mouse onto the badge: it wobbles once. (If it shows as a white or pink
    square, or not at all, the TGA did not load: note it.)
12a. **Tooltips.** Hover a button on each page (the Quests tab, *Why? (my target)* and *Known
    issues* on Quests, *Pick in the world* on Report a bug, *Look up* on Tester, *Take me there* on a
    step) and the small status line in the footer: each tooltip opens at the mouse pointer, by the
    control, in the game's own tooltip style, not over the chat window.
13. **The tabs.** A player sees Quests and Report a bug side by side; a Game Master sees Tester,
    Quests, Report a bug. (The left and right tab ends use the stock left/right art; note if the
    middle art looks wrong at either end.)
14. **The tracker menu.** Track Reporting for Duty (3480), add it with `/c quest add 3480`. Right-click
    it in the quest tracker: under the game's own entries there are *Why isn't this working?*,
    *Report a problem* and *Why? <step>* for each unfinished step, and the menu is tall enough for
    them. Each opens the Field Kit: why on the Quests page, the bug report straight at your words
    with the quest and step on the review page. The game's own entries (Hide, Abandon, Share)
    still work.
15. **Why, step by step.** On the Quests page, click the quest: each step says what it counts, how
    many are left and where its creatures are; *Take me there* sets the map pin, the arrow points to
    it and the map opens at it. As a player there is no *Teleport there*; as a Game Master there is,
    and it moves you. Typed `/c why quest` and `/c why quest 2` give the same in chat.
16. **The target.** Target a creature, right-click its portrait: *Why isn't this working?* is in the
    menu (not for another player's portrait) and answers on the Quests page. `/fk why` does the same.
17. **Known issues.** On the server, label a bead `known-issue` and `quest-3480`, add
    `Known issue: Test note.` and `Workaround: Test workaround.`, and sync (`mix bezgelor.bugs.sync`).
    `/reloadui`: the quest tracker has a "Known issues" section with the note (only while 3480 is
    tracked), the tracker menu ends with *Known issue: Test note.*, the Quests list marks the quest,
    and `/c known` says the same. Take the label off and sync: all of it goes.
18. **Fixes to check.** File a report on 3480, sync, close its bead with
    `br close <id> --reason "Fixed: test"`, sync, restart the server, log in: a chat line says it is
    fixed; the bug page shows the orange line; *My reports* lists it as *fixed, please check it*
    with *Take me there* (pin and arrow), *Works now* and *Still broken*. *Still broken* opens a box;
    send words: after a sync the bead is open with your words and without the `fixed` label. Another
    report: *Works now*, sync: a "Thank you for checking" mail arrives once. Typed:
    `/c bug list`, `/c bug confirm <n>`, `/c bug reopen <n> <words>`.
19. **Retest beads (Game Master).** Label a bead `retest` and `quest-5960` with a `Retest:` comment;
    sync. *My reports* lists it with its note, *Set it up* (the quest reset, given, you at its giver)
    and *Teleport there*. A player account does not see it. `/c bug retest` lists the same with the
    typed setup.
