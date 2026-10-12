# Levelling quests the day-one run could not finish (2026-10-11)

The day-one test (`docs/research/2026-10-11-day-one.md`) found that no class
reaches level 15 mainly because quest content could not be completed. This
doc covers the seven issues fixed from it (#91, #92, #94, #95, #96, #102, #103):
what the evidence says, what was built, what is designed rather than known,
and what to check in the client. Every chosen value is in
`docs/design/designed-values.md` (Quests, Designed spawns, Combat Training
Room).

| Issue | Quests | Fix |
|---|---|---|
| #92 quest abilities | 13 in levels 1-15 | `ServerQuestSpellShortcut` puts the objective's spell on the tracker; `ClientCastObjectiveAbility` casts it |
| #102 no spawn | 61 (the issue counted 53) | `tools/designed_spawns/generate.py` places 132 creatures from receiver locations and objective markers |
| #95 public events | 7 | a successful event credits CompleteEvent; events the server doesn't run are stood in for by their marker |
| #103 Combat Training Room | 4 | World 3406 as a micro instance, the teleporters, designed M.A.C. and Holo-Assailants |
| #91 HarvestUnit | 1+ | the quest-relevant HarvestUnits are spawned (entity type 5) |
| #94 reputation | 3 (1 in range) | a reputation threshold follows the standing |
| #96 type 28 | 1 | activating a TargetGroup member counts |

The static content check (`Knowledge.readiness`, in every day-one report)
went from 85 of 278 quests blocked to **14 of 301** (Northern Wilds and
Alizar, up to level 15, Exile or both factions). None of the remaining 14 is
missing a spawn: 4 are the Support Training quests (playable by hand, not by
the bot), 6 are objectives that name no creature (types 10 and 14 with no
data or group), 4 are location objectives without a map marker (hidden), and
"Primal Extraction" (CompleteEvent without a marker).

## #92 Quest abilities: how the client gets them

**Finding.** None of the 123 SpellSuccess spells (QuestObjectiveType 11, 13,
35, 36) is referenced by a Creature2, Item2, ItemSpecial or Quest2 column or
by a Spell4Effects data word; almost none is in an ActionBarShortcutSet. The
action bar's `ActionBarSet` spell effect (type 23) does open floating bars
(`ActionBarShortcutSet` rows) for a few quest spells ("q7618 ACTION BAR"), but
not for these. The client has a message for the rest: **ServerQuestSpellShortcut
(0x0176)**, which NexusForever defines and never sends.

The client's handler (0x1403b9fb0; unpack at 0x14008dd40) reads `SpellId` 18
bits, `Reason` 3 bits, `SourceId` 32, `AddRemove` 1. It keys a shortcut by
(spell, reason, source) in a map, fires `AddSpellShortcut(spell, reason,
source)` when adding, and by reason looks the source up and refreshes the
right window: **reason 1** a quest (source = quest id, fires `QuestStateChanged`
/ `ContractStateChanged`), **reason 2** a quest objective (source = QuestObjective
id, fires `QuestObjectiveUpdated(quest, index)`), **reason 0** a path mission
(`PlayerPathMissionUpdate`). The quest tracker draws "Use quest ability" with the
`CastObjectiveAbility` key from `Quest:GetSpell()` / `GetSpell(index)`, and the
key sends **ClientCastObjectiveAbility (0x009D)**: `ClientSpellCastUniqueId`
u32, `Spell4Id` 18 bits, `TargetUnitId` u32, a 96-bit position (client pack
0x140093f80).

**Built.**

* `BezgelorWorld.Quest.Abilities` (pure): `wanted(log)` is the set of
  `{spell4_id, objective_id}` of unfinished SpellSuccess objectives of Accepted
  quests (sequential objectives wait for those before them);
  `PlayerQuests` keeps it in step with the log after every change (add and
  remove packets, nothing sent twice; `[Quest]` info line and the
  `quest.ability_granted` event), and `WorldEntryHandler` sends the current
  set at login.
* `QuestHandler.CastObjectiveAbility` → `Zone.Instance.cast_objective_ability/3`
  casts the spell through the normal caster, only if the log calls for it
  (`quest.ability_cast` event, a warning when refused).
* Packets: `ServerQuestSpellShortcut` (oracle-tested), `ClientCastObjectiveAbility`.
* The day-one bot casts through the new message; the static check no longer
  counts SpellSuccess quests as blocked.

**Open (client).** Is the "Use quest ability" button drawn under the objective
(reason 2, source = objective id)? Does the key cast, and does the 2 s cast of
"Q6674 Releasing Critters" complete? ClientItemUse (0x0943) still has no handler
(NexusForever casts `ItemSpecial.Spell4IdOnActivate`; ItemSpecial isn't
extracted); none of these quests needs it.

## #102 Creatures with no spawn

**Finding.** `creature_spawns.json` is the NexusForever world database; the
creatures were never captured (searched: no other file of the database or of
the research workspace has them). The client tables say where they are:
Quest2 `WorldLocation2IdReceiver` for a receiver, the objective's
`worldLocationsIdIndicator00-03` markers for its targets.

**Built.** `tools/designed_spawns/generate.py` (reads the repo's data and the
client's Creature2DisplayGroupEntry) writes
`apps/bezgelor_data/priv/data/designed_spawns.json`: 132 spawns for 61 quests
(69 activate, 30 kill, 18 receiver, 15 talk; 121 at a marker or receiver
location, 11 beside the quest giver as a labelled guess). Each entry has a
`label`. It repeats until nothing new is placed, because a placed giver offers
quests of its own. `BezgelorWorld.DesignedSpawns` loads it; `Zone.Creatures`
spawns the entries with the captured ones. Counts, spreads, rings and
respawns are designed values.

**Open (client).** Do the placed objects look right (Signal Flares, Radar
Dishes) and can they be used? Entity type is NonPlayer (0) for all.

## #95 Public events for quests

**Finding.** Of the seven quests, the events are missing from PublicEvent.tbl
(92, 316), have no objectives (99) or live in housing-dungeon maps (314, 319,
334, 336: `Map/Housing1x1Dungeon...`), while every objective's marker is in
Algoroc. Two gaps: a finished event never credited CompleteEvent (25), and the
events weren't defined.

**Built.** `Zone.PublicEvents` credits `{:quest_objective, player, 25,
event_id, 1}` to each rewarded participant on success (tested with event 163 /
"Here They Come"). Where the server has no event to run,
`ObjectiveRules.event_stand_in?/1` makes the objective a location objective:
being in its marker completes it (6 of 7; "Primal Extraction" has no marker).
This is a stand-in, not the events.

## #103 Combat Training Room

**Finding.** World 3406 (`Map/CombatRolesTraining`, WorldZones 4819 Tanking /
4821 Healing under 4818); the teleporters (Creature2 71123 Healing, 71124
Tanking; InstancePortal 230/231) are already in the world data as entity type 14
beside the M.A.C. givers (70962, 71109), and the exit WorldLocation2 of each
room is the arrival marker (50336, 50337). Nothing says what is in the room.

**Built** on the F4 framework: `instances/combat-training-room.json` (micro, a
start per teleporter, `dialog: false` on the entrances, the room's own
teleporter 70970 as the exit); `BezgelorData.Instances.start/2` and the
`dialog` flag; `BezgelorWorld.Scripts.CombatTrainingRoom` (EnterZone credit on
arrival; M.A.C. hurt and credited when healed to full; Holo-Assailants credit
a taunt or a hit and forget their attackers); `Creatures.heal/3` and the Heal
effect on creature targets. Covered by a script test and an e2e test (portal in,
arrival position, portal out).

**Not done.** The headless bot has no support actions and doesn't use the
teleporter, so it still stops at these four quests.

## #91, #94, #96

* **#91** The Fallen Trees (30796, 30798, 30799) are HarvestUnit objects
  (entity type 5, model = creature id). `Zone.Creatures` spawns HarvestUnits
  that a quest objective is about (`Relations.quest_object?/1`: 293 of Algoroc's
  1,898) and `ServerEntityCreate` writes them (oracle-tested). Activating one
  credits GatherResource.
* **#94** An ActivateEntity objective with no data or group, count 1000 or
  more and flag 0x400 is a reputation threshold for the quest's reward faction
  (`Info.put_reputation_faction`): its progress is the standing, pushed by the
  progression tracker on every change (`{:zone_reputation, ...}`) and requested
  on accept (`{:reputation_sync, faction}`).
* **#96** Type 28's data is a ClientSideInteraction id (217: 5 taps in 3 s;
  218: hold), TargetGroup the Marauder Cages, whose activate spell is the
  generic instant activation. Activating a member counts.

## Client test checklist

Restart the server first; report the `[Quest]` and `[Instance]` lines.

1. **Quest ability (#92).** Exile Warrior or any class, level 6, Algoroc.
   Take "Catch and Release" (6674) from its giver, catch critters (the
   ActivateTargetGroup objective), then look at the quest tracker under "Release
   Saved critters": expected, a "Use quest ability" button with the key. Press
   it (or the key) in the marked area. Expected: a 2 s cast bar, the objective
   counts 1 of 5. If there is no button, say what the tracker shows (the
   server sent ServerQuestSpellShortcut reason 2 with the objective id).
2. **Cages (#96).** "Tremor Ridge Kidnappings" (4520): after the cage key,
   right-click a Marauder Cage in Deadstar Ravine. Expected: the cage counts;
   note whether a tap or hold window appears (the CSI 217/218 of the
   objective).
3. **Fallen Tree (#91).** "A Fiery Escape" (6671): can you target and use the
   Fallen Tree near each Embertree, and does "Destroy the Fallen Tree" count?
4. **Algoroc Accord (#94).** "The Algoroc Accord" (8953): the objective shows
   your standing (0 of 1000) and rises with quests that reward Algoroc Accord
   reputation (`!` commands aren't needed).
5. **Combat Training Room (#103).** Take "Support Training: Healing" from M.A.C.
   at Tremor Ridge; use the Healing teleporter. Expected: you arrive in a
   training room beside a teleporter, "Enter the Combat Training Room" counts,
   M.A.C. stands hurt (about 25%). Heal him to full with a support action:
   the objective counts and he is hurt again. Try the Tanking room (taunt the
   blue Holo-Assailant 3 times, red 3 times). Use the room's teleporter to
   leave. Report anything that looks wrong (model, position, the exit).
6. **Placed creatures (#102).** In Northern Wilds: "Indigenous Intelligence"
   (3668): Scientist Lusk and Bartol Sunward should be there; "Contact with
   Thayd" (3673): three Signal Flares to use.

## Files

* `apps/bezgelor_world/lib/bezgelor_world/quest/abilities.ex`,
  `zone/player_quests.ex`, `handler/quest_handler.ex`
* `apps/bezgelor_protocol/lib/bezgelor_protocol/packets/world/server_quest_spell_shortcut.ex`,
  `client_cast_objective_ability.ex`
* `apps/bezgelor_world/lib/bezgelor_world/designed_spawns.ex`,
  `tools/designed_spawns/generate.py`, `apps/bezgelor_data/priv/data/designed_spawns.json`
* `apps/bezgelor_data/priv/data/instances/combat-training-room.json`,
  `apps/bezgelor_world/lib/bezgelor_world/scripts/combat_training_room.ex`
* tests: `test/quest/{quest_abilities,event_and_reputation,harvest_unit,designed_spawns}_test.exs`,
  `test/bezgelor_world/script/combat_training_room_test.exs`,
  `test/e2e/training_room_session_test.exs`,
  `apps/bezgelor_protocol/test/client_oracle/{quest_packets,harvest_unit_packets}_test.exs`
