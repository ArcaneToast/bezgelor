# Quest rewards of type 5 and 10, and the six unplaced area objectives (2026-10-14)

Two follow-ups of the account currency reward (#384): the two reward types it left unhandled (#401) and the six
EnterArea objectives without a place (#400).

## 1. Quest2Reward type 5 (GrantTradeskill) and 10 (RotationEssence) (#401)

**Type 5.** One row: quest 6380, `objectId` 21 (Tailor), `objectAmount` 1. The client's Dialog and CommDisplay
addons list the reward by the tradeskill's name ("Tradeskill XP has overloaded fields: objectId is tradeskillId")
and show nothing else; the window is drawn from the client table. Now `Tradeskills.grant/3` teaches it like a
trainer would, free: a `ServerProfessionUpdate` (oracle-tested in `tradeskill_packets_test.exs`) plus the novice tool
of a gathering tradeskill, the `:tradeskill_learned` event, telemetry `[:bezgelor, :tradeskill, :granted]` and
`[:bezgelor, :quest, :tradeskill_reward]`. Both primary slots taken or the tradeskill already known: nothing is
taught, the quest still completes, and the log says why (the quest cannot choose which one to drop).

**Type 10.** 86 rows (`objectId` 0, `objectAmount` 24 for 68 quests, 40 for 16, 240 for 2), all at level 50: the
dailies and weeklies of the capital zones (Frozen Dinners 7068, Icy Enlightenment 7070, ...). The reward names an
amount but no currency. The client's `RewardRotationEssence` table (new in `RewardRotationEssence.json`, extracted
by `extract_game_data.py`) lists 20 rows: AccountCurrencyType 15 to 18 (Crimson, Cobalt, Viridian, Violet Essence),
`minPlayerLevel` 50, `worldDifficultyFlags` 1 or 2. In retail the reward rotation (a server table, not in the
client data) chose which essence a day's content paid. What the data supports, and is built
(`Rewards.RotationEssence`): the day's essence is `rem(quest day, count)` over the distinct currencies the
character's level allows, the day turning over at 10:00 UTC like the dailies' reset, paid to the account exactly like
type 7 (a write of the turn-in, `ServerAccountCurrencyGrant`, oracle-checked in the test with the real packet).

**Missing.** The rotation schedule itself (which content and which reward on which day), the premium
`RotationEssences` property 38 that multiplies the payout for Signature accounts, the group finder's "featured
rewards" list (`ServerRewardRotations`, still empty), and the "received today" marker
(`ServerRewardRotationLockedAdd`). The designed rotation is listed in `docs/design/designed-values.md` (Quests).

Tests: `apps/bezgelor_world/test/quest/tradeskill_essence_reward_test.exs` (all 86 type 10 quests list their amount;
6380 teaches Tailor; slots full; the pure rotation; a level 50 turn-in of 7068 gives 24 of the day's essence and the
grant packet decodes; a level 49 character gets nothing).

## 2. The six EnterArea objectives without a place (#400)

Of 43 EnterArea objectives with no `worldLocationsIdIndicator`, 34 have a QuestDirection. The six real quests left:

| Objective | Quest | Flags | Place | Evidence |
|---|---|---|---|---|
| 10202 | 3302 Mojo Moodies | hidden, optional | WorldLocation2 7045 Deadwind Hollow | the sibling kill objective 4300 has that marker; the quest text links it |
| 13714 | 6897 Decontamination | hidden, optional | WorldLocation2 26357 Belabog Containment Camp | the quest text links it; the cages (QuestDirection 318) and the giver stand inside |
| 18773 | 9690 Goldenhand's Cut | hidden, optional | markers 49029, 49030 (Anu Ani Village) | the twin objective 18571 has the same text and these markers; the text links Anu Ani (Location:37400, midway) |
| 14979 | 8183 From the One, Many | sequential | WorldZone 2221 Observation Exo-Lab XC1 | see below |
| 15096 | 8185 Who We Shaped You To Be | none | WorldZone 2221 | see below |
| 15016 | 8259 | none | WorldZone 2335 Bloodwater Cavern | QuestDirection 490's entries are the zone 2335 |

The first three are hidden and optional, so they never blocked a turn-in; the retail trigger volume (`data`, a
TriggerVolume2 id) is a server table, so a marker stands in for it, as for the 34 placed by direction.

**The Coralus family.** 8183, 8184, 8185, 8186, 8182, 8187, 8189 and 8254 to 8263 (14 quests) are one piece of
content: Observation Exo-Lab XC1 and Bloodwater Bay in Coralus (WorldZone 2186; worlds 1605 and 3181 `Map\Coralus`;
`allow_access` false). The text links (Location:33698, 33731, 33293) are WorldLocation2 ids the table does not have,
no quest of the family has a giver or a receiver, none of its creatures ("Holographic Dreg", "Bloodwater Raider", ...)
has a spawn in the NexusForever data, and our creature spawns hold no Coralus world. There is no position to find;
the client's WorldZone table does name the places, so those three objectives complete when the player enters the
zone (`PlayerQuests.zone_entered/4`, parents counted). Limits: the altar of 8185 is not a zone of its own, and a
player already in zone 2221 gets no entry event. The quests cannot be started today.

Mechanism: `designed_quest_areas.json` (one record per objective, `provenance` and `basis`, registered in
`provenance.json`), read by `Quest.DesignedAreas`, applied by `Quest.Info.put_designed_area/1` after the QuestDirection
placement. The remaining unplaced EnterArea objectives are 6652, 6656 and 13975 (test or unused rows no quest holds);
a test pins that list.

Tests: `apps/bezgelor_world/test/quest/designed_area_objectives_test.exs` (the file, each placement, standing in the
place and outside it, zone entry, a real Deradune zone instance for Mojo Moodies; every update packet through the
client's parser). The semantic registry's coverage for EnterArea moved from 502 to 508 of 511 rows handled.

### Client check

Nothing to see for the three hidden objectives. Mojo Moodies: kill the Deadwind Moodies; the quest completes with
the kills as before (the new area objective is optional).
