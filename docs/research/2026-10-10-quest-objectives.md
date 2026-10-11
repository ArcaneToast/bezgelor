# Quest objectives, communicator and early quest chains (2026-10-10)

Follow-up to `2026-10-10-quests.md` (the NexusForever quest port). The goal
was to make the early zones' quest chains completable: detect the objective
types NexusForever (NF) leaves alone, run communicator calls the way the
client does, and check which early quests now work start to finish.

## What the starting zones need

I surveyed the 843 quests whose `Quest2.worldZoneId` belongs to a starting
zone: Northern Wilds 35, Algoroc 13, Celestion 248, Ellevar 37, Deradune 483,
Everstar Grove 1414, Levian Bay 1304/4593 and Crimson Isle 622. That's 1223
objectives:

| Type | Count | Data | State before | State now |
|---|---|---|---|---|
| SucceedCSI 12 | 225 | creature | done (activation) | done |
| ActivateEntity 5 | 218 | creature, or 0 + TargetGroup, or 0 + map marker | creature only | all three shapes |
| EnterArea 22 | 120 | trigger volume (map files) | no | map marker (design) |
| VirtualCollect 32 | 110 | VirtualItem | no | TargetGroup activate/kill (design) |
| KillTargetGroups 8 | 91 | TargetGroup | type-1 groups only | groups of groups too |
| KillCreature 2 | 75 | creature | done | done |
| ActivateTargetGroupChecklist 14 | 73 | TargetGroup | done | done |
| TalkTo 3 | 65 | creature | done | also by TargetGroup |
| Unknown31 31 | 51 | ? (text empty) | no | no |
| EnterZone 17 | 50 | WorldZone | leaf zone only | zone and its parents |
| SpellSuccess 11/35/36 | 29 | Spell4 | no | Caster execution |
| ObtainSchematic 38, CraftSchematic 33 | 48 | tradeskill | no | no |
| CollectItem 4 | 22 | Item2 | no | bag count, drops (design) |
| CompleteEvent 25 | 21 | public event | no | no |
| ActivateTargetGroup 23 | 13 | TargetGroup | done | done |
| Unknown10 10 | 8 | TargetGroup of objects | no | on activation |
| CompleteQuest 24 | 8 | Quest2 | no | yes |
| TalkToTargetGroup 18 | 7 | TargetGroup | done | done |
| GatheResource 21 | 3 | creature | no | on activation or kill |

There are no timed quests (`maxTimeAllowedMS`) in the starting zones, so quest
timers stay unported.

## Rules and their basis

All of these live in `BezgelorWorld.Quest.ObjectiveRules` (matching) and
`BezgelorWorld.Zone.PlayerQuests` (events).

- **The TargetGroup on the objective (`targetGroupIdRewardPane`) names its
  creatures when `data` doesn't.**
  - In the client's quest-target marker matcher (0x140550c50), every type
    other than the kill/talk/activate-by-data ones matches only "unit in
    targetGroupIdRewardPane", and ignores `data` for ActivateEntity.
  - Of the 89 data-0 ActivateEntity objectives with a TargetGroup, 27 groups
    are activatable objects and 62 are creatures (kill, escort, talk). So
    activation, a kill and an interaction all count.
  - Where the objective text names a creature, it's in the group (42 of 54;
    the others name the quest giver).
  - When `data` equals the TargetGroup (QuestObjective 4880, 4282), it is a
    TargetGroup id: neither 2143 nor 890 is a Creature2.
- **TargetGroup type 11 is a group of groups.** We expand it recursively. NF
  caches only type 1, so for example "Securing the Area" (3797, TargetGroup
  1177) could never progress before.
- **VirtualCollect** progresses when the player activates or kills a creature
  of its TargetGroup.
  - 108 of 110 such objectives have a TargetGroup. 47 groups are activatable
    objects (49 of them use spell 1817 "Generic Quest Spell – Instant
    Activate"), 52 are monsters, 9 are mixed.
  - Virtual items are only a name and an icon (VirtualItem.tbl), so nothing
    goes into the inventory.
  - No spell or table references vitem 206 or 363 beyond that.
- **Map-marker objectives.** EnterArea `data` is a trigger volume id ("TEST
  Trigger Volume Obj Type" is objective 6652's text). Trigger volumes live in
  the map files, which we don't have, and the client sends nothing when it
  enters one. EnterArea and the data-0, no-TargetGroup ActivateEntity
  objectives ("Follow the power cables...", "Investigate ship wreckage") are
  done when the player is inside one of the objective's
  `worldLocationsIdIndicator` WorldLocation2 markers:
  - horizontal distance ≤ max(radius, 15);
  - vertical distance ≤ maxVerticalDistance, or max(radius, 20) when it's 0.

  This is a design choice. Most marker radii are 1, a point on the map. The
  check runs on every move and costs nothing for players with no such
  objective: the list is cached until the quest log changes. Objectives
  without a marker (6 with text, 23 empty or "Invisible") can't be detected.
- **EnterZone** credits the reported zone and its WorldZone parents. Being in a
  sub-zone is being in the parent. NF only ever credits the map grid's zone.
- **SpellSuccess (11/13/35/36)** advances on a cast of `data` that executes
  (Caster now emits `{:spell_success, spell4, hit}`). If the objective has a
  TargetGroup, a unit the cast hit must be in it.
- **QuestAdvanceObjective (spell effect 0x2A)** advances that QuestObjective by
  `dataBits02` (251 rows; NF has no handler).
- **CompleteQuest (24)** advances when the named quest is Completed, or on
  accept if that quest is already Completed.
- **CollectItem (4)** progress is the item's count in the bags. It's recounted
  on accept, on quest drops and rewards, after inventory handler moves and
  deletes, and after `!item add`. It can go down while the quest is Accepted.
  - Only 2 of the 22 starting-zone ones are real quest drops, and both name
    their source in the TargetGroup: Loftite Crystal 13120 for 3777, Chompy
    23428 for 5474. The others are gathering, salvage or tradeskill.
  - **Drop rule (design):** no table or NF data says what drops quest items.
    Each kill of a creature in the objective's TargetGroup drops one item
    (reason Loot) while the objective is short.
  - **Turn-in takes the collected items (design).** NF doesn't.
- **Hidden objectives nothing drives** (hidden flag, data 0, no TargetGroup,
  no marker; e.g. 13391 in "Contact with Thayd") complete with the quest's
  other objectives, like optional ones. Otherwise the quest could never be
  turned in.
- **Prerequisites.** The server now evaluates Prerequisite types QuestState
  (6), Level (1), Race (2), Class (3) and OtherPrerequisite (11), as NF does.
  "The Tower" (3667) carries Prerequisite 3560, "3486 not Completed", and was
  refused before. Still unhandled: TradeSkillProfession 19, InSubZone 26,
  Path 52, QuestObjective 68, and others.

## Communicator (client decomp)

- **The client runs most calls itself.**
  - It plays only rows with **Flags & 1** when the server sends
    ServerCommunicatorMessage (0x0757: id 15 bits, CheckConditions 1 bit;
    handler 0x14043b7b0 drops other rows).
  - It indexes the other rows itself, by WorldZone, level, reputation and
    quests, and re-checks them on zone change, level up and every
    ServerQuestStateChange.
- **When a call delivers a quest:**
  - The client marks the quest Mentioned and sends ClientCommunicatorAction
    (0x0360: QuestId 15, Engaged 1). It sends Engaged 0 later if the offer
    stops being valid.
  - Accepting from the call sends ClientQuestAccept with no item and no quest
    giver nearby.
- **Server side** (`BezgelorWorld.Quest.Communicator`):
  - ClientCommunicatorAction sets Mentioned (sent back as a state change,
    stored) or forgets it.
  - A Mentioned quest, or one a delivering call offers to the player, can be
    accepted without a giver.
  - Abandoning a quest that a call delivers puts it back to Mentioned (NF
    QuestAbandon).
  - Server-started calls (Flags & 1) are sent on ClientZoneChange into the
    row's WorldZone (or a sub-zone), when the row's conditions and the
    delivered quest's prerequisites hold. Example: 7057, "Reporting for Duty"
    in Northern Wilds while the quest is unknown.
  - Only calls that deliver a quest are sent this way. Message-only ones would
    repeat at every zone entry. Rows with no WorldZone (2081, 2082) need
    script events we don't have.
  - The condition check follows the client's (0x14043d3d0). NF's Meets
    compares MinLevel with MaxLevel and treats quest state 0 as a real state;
    neither is copied.
- **Quest giver and turn-in markers** ("!", "?", minimap) are computed entirely
  by the client from Creature2 questIdGiven/questIdReceive and the quest
  states it was sent (0x1405a8d40). No server packet is involved, so they
  follow our ServerQuestInit/StateChange.
- **Objective target markers** (0x1405a92c0) only show for objectives with
  QuestObjective Flags & 0x80.

## Other changes

- CollectableUnit (entity type 8) uses the creature entity model (NF
  CollectableUnitEntityModel; oracle-tested whole and cut short). Object-only
  spawns of that type now spawn with the world. In Northern Wilds that's the
  23 Exile Supply Crates "Scattered Supplies" needs. Before this they didn't
  exist.
- CommunicatorMessages.tbl was extracted to `CommunicatorMessages.json`
  (sparse) and loaded as `:communicator_messages`.
- Quest rows can now be stored as `mentioned` and `ignored` (string column, so
  no migration).

## Tests

- `test/quest/objective_types_test.exs` (zone instance, oracle on every
  packet) covers:
  - Scattered Supplies;
  - The Tower, including its refusal after 3486;
  - Empowered Tower: a kill before the sequential step doesn't count; the
    marker; Crystal Guardian kills;
  - data-0 TargetGroup rescue (3668) and data = TargetGroup (3781);
  - EnterZone parents;
  - server calls, Mentioned/accept/withdraw;
  - CompleteQuest;
  - SpellSuccess with a type-11 TargetGroup;
  - QuestAdvanceObjective;
  - the undriven hidden objective (3673);
  - Securing the Area kills (group of groups).
- `test/quest/collect_item_test.exs` (database): fragments drop from crystals,
  count in the bags, stop at 8, and are taken at turn-in.
- `test/quest/quest_world_data_test.exs`: Northern Wilds spawns its 23 crates.
- Oracle: ServerCommunicatorMessage, QuestStateChange Mentioned, EntityCreate
  CollectableUnit.
- e2e (`test/e2e/client_session_test.exs`, "Scattered Supplies over the wire"):
  ClientZoneChange → call 7057, ClientCommunicatorAction → Mentioned, accept,
  six real crate spawns activated, turn in.
  - World entry now allows 90 s, because every packet is oracle-checked.
  - Under heavy machine load (load average ~25 while other agents ran), the
    older e2e tests timed out waiting behind the oracle. Running alone, the
    new one passes in ~30 s.

## Open questions (need the client)

1. **Do map markers match the real trigger volumes?** "Follow the power cables"
   completes anywhere within 96 units of WorldLocation2 7807. Check that it
   completes about where the cables end.
2. **The quest-giver call.** Does the client show call 7057 on entering a
   Northern Wilds zone, and does accepting from it work? Look for "Reporting
   for Duty" in the Datachron or as a missed call.
3. **ActivateTargetGroupChecklist progress.** We send a count. The client may
   expect a bitmask of the spawns' `quest_checklist_idx`. Watch the "Burn Skeech
   Huts" tracker in Fiery Distraction: 1/3, 2/3, 3/3 is fine.
4. **The Crystal Guardians.** They are tank-difficulty creatures (difficulty 4)
   for a level 3 quest. Frostbite (11924, the other half of the group) has no
   spawns in the NexusForever world data.

## CLIENT TEST CHECKLIST

Restart the server first: a new data file (CommunicatorMessages) is loaded,
and Northern Wilds now spawns the supply crates. Test as Exile Warrior
"Tester" in Northern Wilds. Positions are x y z for
`!tele coordinates x y z`. Report `[Quest]` log lines and any "Unhandled
network message" in the client log.

**1. Scattered Supplies (3741). Giver and receiver: Commander Durek (11066).**

- Go to Durek with `!tele coordinates 4339 -751 -5679`. He offers "Scattered
  Supplies"; accept it.
- Exile Supply Crates are scattered east and north of him: (4327, -735,
  -5504), (4387, -742, -5518), (4437, -744, -5495), (4464, -747, -5492) and
  more. Expect them to be visible and usable: about a 2 s cast, then the
  tracker counts 1/6 ... 6/6. Report whether the crate disappears or stays.
- Back at Durek, turn it in: expect experience and credits, and the quest
  completes.

**2. The Tower (3667) → Empowered Tower (3486). Needs Reporting for Duty
completed.**

- Deadeye Brightland (11063) at (4185.6, -722.7, -5695.5) offers "The Tower".
  Use the Master Control Panel (11194) at (4146.6, -722.0, -5729.9): the
  objective completes. Turn it in at the panel.
- The panel then offers "Empowered Tower". Walk north along the power cables.
  Within about 96 units of (4109, -683, -5881), "Follow the power cables"
  completes. **Note where it triggered.**
- Then kill 5 Crystal Guardians (11925) around (4026–4199, -695, -5830 to
  -5919). Each kill counts 1/5. (Kills before the cables don't count: the
  step is sequential.) Turn in at the panel.

**3. Securing the Area (3797). Needs Empowered Tower completed.**

- From Durek (see 1). Kill 8 Rootbrute Grimspores or yetis near Settler's
  Reach, or the yetis near the crash site. Each kill counts 1/8; this never
  progressed before (group of groups). Turn in at Durek.

**4. Communicator.**

- With a character that doesn't have "Reporting for Duty" yet, cross into
  another Northern Wilds zone (e.g. from the Landing Site to the crash site).
  Expect an incoming call from Commander Durek offering it. Accept from the
  call with no NPC near. Report whether the call shows, and the
  `communicator call 7057` log line.
- Abandon "Reporting for Duty": it should come back as a missed call in the
  Datachron or quest log, where it can be accepted again.

**5. Fiery Distraction (3886), optional.** From Durek. Grab a torch (13630)
near (4560, -731, -5670) and burn 3 Skeech Huts (13623) around (4622–4796,
-725, -5625 to -5738). Report what the checklist tracker shows after each hut
(open question 3).
