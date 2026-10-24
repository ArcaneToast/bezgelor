# Quest objective coverage: ActivateEntity objectives that name nothing to use

The day-one round of 2026-10-23 (bot6) stopped on two ActivateEntity (type 5) objectives the server could not
complete: "Look to the sky" (They're Back! 3766, objective 4855) and "Leave the Recombination Chamber" (Blinding
Light 6882, objective 12845, `data` 3989). Both belong to a family: type 5 rows that give the server no unit to use.
This page audits every such row in the quests of level 1 to 15 (bez-33ji) and says, class by class, what completes
it.

An ActivateEntity objective normally names its unit: `data` a Creature2, or `targetGroupIdRewardPane` a TargetGroup,
or a map marker (`worldLocationsIdIndicator00-03`) the player goes to (`ObjectiveRules.matches?/3` and
`location_objective?/1`). The rows audited here have none of these, or a `data` that is no Creature2:

* **no `data`, no TargetGroup, no marker** (213 rows in 190 quests);
* **a `data` that is no Creature2 and no TargetGroup** (25 rows in 24 quests). What such a `data` is depends on the
  row: a TargetGroup id read as `data` (30 rows of the whole table, "Into the Wild" 8565), or, like EnterArea's
  `data`, a trigger volume (TriggerVolume2, a server table the client does not have). 12845's 3989 is a TargetGroup
  of type 3 (a faction group, the Ravenous Mordesh) with no unit in it.

## What completes them

Each row falls in the first class of the table whose test it passes. The verdicts:

* **server**: an event the server already handles completes it (a spell effect, an activation, a place);
* **another step**: the quest completes without it, or it completes with the quest's other objectives (hidden
  objectives nothing drives, `Info.undriven?/1`, and optional ones);
* **no rule**: the event exists in the server but no rule links it to the objective, because the row names it only
  in its text;
* **needs retail evidence**: nothing in the client data or in our research says what completed it; retail's
  server script did. These stay open until a recording, a guide or a capture says;
* **stand-in**: a row of the classes above that players met and could not finish, completed by a rule we designed.
  It is our design choice, not retail evidence, and each names the tracker issue that re-evaluates it when evidence
  turns up (below, and docs/design/designed-values.md, Quests).

The 80 untitled rows and the 31 developer or capture quests ("/c sig 19274", "Capture Script", "IMBUEMENT TEST") are
not player content: no giver hands them out.

## The fix in this round

**A type 5 objective whose `data` names no unit, with no marker, is placed by its QuestDirection and done there**
(`ObjectiveRules.volume_data?/1`, `Quest.Info.put_direction/2`). The data-less ActivateEntity objectives without a
marker were already placed at the first entry of their QuestDirection (the client's direction arrow); a `data` that
is a trigger volume now reads the same way, as EnterArea's does. "Leave the Recombination Chamber" (12845, sequential
after activating the Recombination Chamber) is placed at QuestDirection 133's first entry, WorldLocation2 25605 in
the Bio-Mech AH47 Complex, and completes when the player is there. Of the 23 type 5 rows of the whole table with such
a `data`, 12845 is the only one placed: the others have a marker of their own (which may be the unit a script used:
the New Player Experience's mine 21315, credited by the instance's script) or neither marker nor direction. Designed
(docs/design/designed-values.md, Quests).

## Designed stand-ins (2026-10-23)

Three levelling quests stopped players on a step nothing completes. Each now has a stand-in, keyed on its audit
class. **They are our design choice, not retail evidence**: nothing in the client data says what retail's script did,
and each stays open in the tracker until a recording, a guide or a capture says.

* **`sole_step`, They're Back! (3766), bez-8fzv**: "Look to the sky" is the quest's only objective (flags 0x10), with
  no `data`, marker, direction or spell. The receiver's text ("That's Thokov's ship, the Skull's Eye") says a ship
  arrived; nothing says what completed the step. Stand-in: it is done when the quest is accepted, as a hidden
  objective nothing drives (`ObjectiveRules.sole_step_stand_in?/1`, read by `Info.undriven?/1`), so the chain goes on
  to 3770 Finish Him!. **Limited to the audited row**: of the class's 14 rows in levels 1 to 15 the other 13 are a
  puzzle ("Solve the puzzle to unlock the Eldan device", 3156), a taxi ride ("Board a taxi", 7543), holiday gift
  components (9793, 9820 to 9827) and a five-player watch party ("Gather 4 others around ...", 10638, 10639), which
  accepting the quest must not complete. At every level the shape holds 190 rows (most of them untitled, developer
  rows, instance results or level 50 dailies). A player who already holds the quest gets it at their next quest update.
* **`follow_up`, The New Plague (5618), bez-83i0**: "The cure worked!" follows "Use I.V. units to cure prisoners"
  (sequential); it reads as the result of the step before. Stand-in: it completes together with the step before it
  (`ObjectiveRules.follow_up_stand_in?/1`, `QuestLog`, the same mechanism as a CompleteEvent with no event), and the
  quest's hidden optional step follows, so the chain goes on to 5620 Taking Ehlsa Alive. **Limited to the audited
  row**: the class's other rows in levels 1 to 15 wait for steps nothing completes either (Frontal Siege 3132, Combat
  Training 9879) or are holiday content (To the Lofty Outlet 9829, 9830); at every level the shape holds 129 rows,
  among them "Use the Content Finder to complete a Prime Expedition", which the step before must not complete.
* **`store`, Learning to Shop (10510), bez-5n9o**: the objective asks the player to purchase "Title: Smart Shopper"
  with their OmniBit from the Beginner Basics section of the In-Game Store and redeem it to the character inventory.
  The store and the account inventory exist (`BezgelorWorld.Storefront`, `Account.Items`), but nothing linked the
  item to the objective. Stand-in: taking the item the text quotes (Item2 86245, AccountItem 875) from the account inventory into the character completes it
  (`Account.Items.take/2` reports the item, `Zone.PlayerQuests.redeemed/2`, `ObjectiveRules.redeem_matches?/2`). The
  rule reads the text, so it is the whole class, not a list; the two other rows with that text (the optional 21371
  and 21375 of Lots in Store!) have a map marker and are done there. Nothing follows 10510.

## Open

* **A Narrow Escape (6641)**: "Escape the Diluvian Depths" has `data` 3834, which as a TargetGroup is "Q6957 -
  Willife Samples", units of another quest; it is probably a trigger volume. Needs retail evidence of the place.
* **An Ancient Test (9442)**: "Complete the By Eldan Design quest" names the quest only by its title (level 50
  content filed at level 1).

## Collect objectives: every item needs a source (2026-10-24)

The static coverage audit (`BezgelorWorld.Sweep.Audit`, docs/community/test-reports/coverage-audit-*) used to
pass a CollectItem objective as soon as a member of its TargetGroup had a spawn, without asking whether anything
gave the player its item (bez-i6m5). Now every collect objective (CollectItem 4, VirtualCollect 32) of the
levelling scope needs a **source**, one of the server's ways to hand the item out (`Audit.collect_sources/2`):

* a spawned member of its TargetGroup that a player of the quest's factions can kill (`Faction.units_hostile?/2`),
  use (an activate spell or prompt) or pass through (`ObjectiveRules.pass_through_unit?/1`): the CollectItem drop
  of `PlayerQuests.quest_drops/2`, the VirtualCollect kill and activation rules;
* a spawned creature of the designed collect drops (`designed_collect_drops.json`, docs/design/designed-values.md,
  "Collect item drops");
* the item pushed on accept, a spawned vendor that sells it (for VirtualCollect, the twin a vendor of the
  TargetGroup sells), or another quest's item reward (Quest2Reward type 1).

A spell effect that gives an item (GiveItemToPlayer 0x2B) is no source: the server does not run it. An objective
with none is `collect_no_source` (blocked) unless the audit's gap list (`Audit.collect_gaps/0`) names it with the
reason; `BezgelorWorld.Sweep.CollectSourcesTest` fails on any other, and on a listed one that has gained a source.

The result on 2026-10-24 (coverage-audit-2026-10-24.md, "Collect objectives"): 130 collect objectives in 110
quests; 123 have a TargetGroup source, 1 a vendor (Sobering Up 6612), 3 are route-less rows the audit already
reports as `no_rule` (3179 and 6893, optional; 3645, `data` 0), and **3 have no source**: the untitled 3626
(objectives 4652 to 4654), which needs quest 3647 first, and nothing gives 3647 (no giver, no call, no starter
item, no title text): cut content no player can take; its Equipment Crates (11898 to 11900, "Q3626 - Quest
Object") have no spawn anywhere. They are the gap list.

"By Leaps and Bounds" (3777, bez-0pdf) was never short of a source: passing through a Loftite Crystal (13120,
TargetGroup 7534) drops a Pure Loftite Fragment (`activated/4`); the coverage sweep of 2026-10-17 and every
Exile day-one run of 2026-10-23 and 2026-10-24 completed it. The archived Jabbithole pages add the Shoveljaw Boulderback (2409, 5674 of 11551 recorded drops) and the
Shoveljaw Crusher (61554), which now drop it too (designed collect drops). Outside the scope, the level 1 to 15
collect objectives are in quests no player can take (untitled rows, no giver, a giver with no spawn) or in the
tradeskill quests the scope leaves out: the mining, survivalist and relic hunting expeditions (their items come
from harvest nodes, `Harvest.Yields`; each also waits on an `equip` step, above) and "Breaking it Down" (9035,
9044, 9048, 9049), whose Dusty Power Core and Experimental Component come "by salvaging" the pushed prototype
32895, and salvage has no client path yet (`/c tradeskill salvage` only).

## The table

Regenerate with `python3 -I tools/research/type5_objectives.py` (`--check` fails when it is stale, `--list` prints
every row with its class).

<!-- type5-audit:start (generated by tools/research/type5_objectives.py; do not edit by hand) -->

238 objectives in 212 quests of level 1 to 15: 213 with no `data`, no TargetGroup and no marker, 25 whose `data` is no Creature2 (and no TargetGroup). Levelling scope: the quests of `docs/community/test-reports/coverage-audit-2026-10-24.json`.

| Class | What the row looks like | Verdict | Objectives | Quests | Levelling-scope quests |
|---|---|---|---:|---:|---|
| `untitled` | The quest has no title (an internal, cut or test row) | not player content: no giver hands it out | 80 | 68 | 5417 |
| `internal` | A developer or capture quest ("/c sig", "Capture Script", "IMBUEMENT TEST", "zTrack", FX rows) | not player content | 31 | 29 | - |
| `spell` | A QuestAdvanceObjective spell effect names the objective | server: done when that spell hits (`Spell` effect 0x2A) | 1 | 1 | 4955 |
| `hidden` | Hidden (flag 0x08), nothing to drive it | another step: done with the quest's other objectives (`Info.undriven?/1`) | 34 | 31 | 3160, 3170, 3673, 4761, 4947, 4955, 4967, 5573, 5575, 5604, 5627, 5630, 5633, 5868, 5917, 5918, 6296, 6302, 6641, 6671, 6778, 6900, 6986, 7002, 7031, 7357, 9170 |
| `optional` | Optional (flag 0x20) | another step: the quest completes without it (`QuestLog`) | 4 | 4 | 5714, 10540, 10541 |
| `unit_group` | `data` is a TargetGroup of units | server: activating, killing or talking to a member (`ObjectiveRules.matches?/3`) | 9 | 8 | 5633, 7025 |
| `other_quest_group` | `data` reads as a TargetGroup labelled for another quest | needs retail evidence: `data` is probably a trigger volume; the group's units may not stand there | 1 | 1 | 6641 |
| `direction` | No `data`, no marker, a QuestDirection | server: done at the direction's first entry (`Quest.Info` places it, `ObjectiveRules.location_objective?/1`) | 2 | 2 | 9150, 9151 |
| `volume_direction` | `data` is no unit (a trigger volume), no marker, a QuestDirection | server: done at the direction's first entry (`ObjectiveRules.volume_data?/1`, new) | 1 | 1 | 6882 |
| `scripted` | `data` is no unit; an instance definition credits the objective | server: the instance's script (the New Player Experience) | 1 | 1 | - |
| `equip` | The text asks to equip an item ("Equip the $(item=...)") | no rule: the server has the equip event; the objective names the item only in its text | 10 | 10 | - |
| `complete_quest` | The text asks to complete another quest by name | no rule: the server has quest completion; the objective names the quest only in its text | 2 | 2 | 9442 |
| `instance_result` | The text asks for an adventure, dungeon, expedition, battleground, warplot or challenge result | no rule: which result counts is in the text only (needs retail evidence of the counting) | 37 | 37 | - |
| `store` | The text asks for an In-Game Store action | stand-in (our design choice, not retail evidence): done when the item the text quotes is taken from the account inventory into the character (`ObjectiveRules.redeem_matches?/2`, bez-5n9o) | 1 | 1 | 10510 |
| `reputation` | The text asks for a reputation standing | no rule: no faction in the row | 1 | 1 | - |
| `follow_up` | A visible sequential step after another required one, no data ("The cure worked!") | stand-in for 13062 only (our design choice, not retail evidence): done with the step before it (`ObjectiveRules.follow_up_stand_in?/1`, bez-83i0); the others need retail evidence | 6 | 5 | 5618 |
| `sole_step` | The quest's only required objective, visible, no data ("Look to the sky") | stand-in for 4855 only (our design choice, not retail evidence): done when the quest is accepted (`ObjectiveRules.sole_step_stand_in?/1`, bez-8fzv); the others need retail evidence | 14 | 14 | 3766 |
| `other` | Anything else | needs retail evidence | 3 | 2 | - |

The quest ids of the classes with no completing event (levels 1 to 15, all of them, not only the levelling scope; rows with a designed stand-in left out):

* `other_quest_group` (1 objective): 6641
* `equip` (10 objectives): 9030, 9031, 9037, 9059, 9060, 9065, 9066, 9076, 9078, 9079
* `complete_quest` (2 objectives): 9299, 9442
* `instance_result` (37 objectives): 9327, 9328, 9330, 9331, 9332, 9333, 9334, 9335, 9336, 9337, 9338, 9339, 9341, 9343, 9355, 9356, 9357, 9358, 9380, 9381, 9382, 9383, 9384, 9385, 9386, 9388, 9389, 9401, 9402, 9403, 9516, 9622, 9624, 9625, 9626, 10636, 10637
* `reputation` (1 objective): 10597
* `follow_up` (5 objectives): 3132, 9829, 9830, 9879
* `sole_step` (13 objectives): 3156, 7543, 9793, 9820, 9821, 9822, 9823, 9824, 9825, 9826, 9827, 10638, 10639
* `other` (3 objectives): 3132, 9879

Objectives completed by a designed stand-in (our design choice, not retail evidence; the tracker issue re-evaluates it):

| Quest | Level | Objective | Class | Stand-in | Issue | Text |
|---|---:|---:|---|---|---|---|
| 3766 They're Back! | 8 | 4855 | `sole_step` | done when the quest is accepted | bez-8fzv | Look to the sky |
| 5618 The New Plague | 15 | 13062 | `follow_up` | done with the step before it | bez-83i0 | The cure worked! |
| 10510 Learning to Shop | 3 | 21267 | `store` | done when the quoted item is redeemed to the character | bez-5n9o | Purchase "Title: Smart Shopper" with your OmniBit from the Beginner Basics section of the  |

Levelling-scope objectives with no completing event, one by one:

| Quest | Level | Objective | Class | Text |
|---|---:|---:|---|---|
| 5417  | 6 | 7952 | `untitled` | (no text) |
| 6641 A Narrow Escape | 13 | 11557 | `other_quest_group` | Escape the <text Link="Location:23448">Diluvian Depths</text> |
| 9442 An Ancient Test | 1 | 18048 | `complete_quest` | Complete the By Eldan Design quest in the <text Link="Location:45097">Forgotten Arena</tex |

<!-- type5-audit:end -->
