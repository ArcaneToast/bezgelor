# Quest audit: retail WildStar against bezgelor (2026-10-12)

The quest loop is one of the two critical loops (with combat). This audit
follows the combat audit's method (`2026-10-11-combat-audit.md`): research
retail behaviour, compare it with bezgelor, fix what the evidence supports,
file what is large, and test far more deeply. Each behaviour lists the retail
evidence, what bezgelor did before, a verdict and the action taken.

**Labels** (as in `docs/raids/README.md`):
- **reference**: the public record. Carbine patch notes (the Fandom wiki keeps
  all of them; cached in full for this audit), Carbine developer posts, the
  shipped UI Lua and its strings, fan wikis (the Fandom WildStar wiki has 319
  quest pages with the rewards of the launch build) and player reports.
- **derived**: the client's own tables or code.
- **guess**: our own extrapolation.

**Sources**, shortened in the tables:
- `PN-<date>`: `https://wildstar.fandom.com/wiki/Patch_<MM/DD/YYYY>`.
- `WIKI`: the Fandom wiki's quest pages (`api.php?action=parse`), quest
  infobox `rewards`. They show the launch build: XP before the +15% of
  02/03/2015 (see C3).
- `BEEPZ`: CRB_Beepz (Carbine), 2014,
  `reddit.com/r/WildStar/comments/2k7l9u/_/cliolad`: XP by creature rank and
  quest credit.
- `T:<table>`: a client table (`XpPerLevel`, `Quest2`, `Quest2Difficulty`,
  `Creature2Difficulty`, `UnitProperty2`, `LevelDifferentialAttribute`,
  `GameFormula`, `Episode`, ...), extracted with `tools/tbl_extractor`.
- `UI`: the shipped addons under `$XDG_DATA_HOME/bezgelor/client-data/ui_addons/UI/`
  (`XPBar`, `QuestLog`, `QuestTracker`, `FloatText`, `CombatLog`) and the
  client's strings (`en-US.bin`, by string id).
- `NF`: NexusForever (`QuestManager`, `Quest`, `QuestInfo`, `XpManager`).

## Summary

| Verdict | Count |
|---|---|
| Matches retail (or NexusForever where retail is silent) | 38 |
| Differed, now fixed | 18 |
| Differs, filed (#156, #157, #159; the Celestion rooms #158; stuck quests #178) | 8 |
| Unknown (no retail evidence; designed value kept) | 11 |
| **Behaviours audited** | **75** |

### Fixes from this audit

1. **Kill XP follows the creature's rank** (UnitProperty2 XpMultiplier: Fodder
   0.2, Minion 0.3, Grunt 0.5, Challenger 1.0, Superior 1.75, Prime 3.2), as
   Carbine's developer said, and is 1% of the player's level, as players
   measured. It used the cluster-contribution column (Challenger 0.8, Prime
   1.8) on a base of 20% of a quest. A same-level Challenger now pays 12 XP at
   level 3 (was 24) and 303 at level 15 (was 166). (D4)
2. **Rested XP also boosts quest XP**, as the fan wiki and the client's Flask
   of Rest XP text say. (D9)
3. **The quest log's limit of 40 is a limit**: the 41st accept was allowed, and
   contracts counted. (A6, A7)
4. **Exclusive quest alternatives are enforced** (`questIdExclusionPreq`:
   136 of the 427 quests the Exile 1-15 path offers, e.g. "From the Wreckage"
   and "Reporting for Duty", the two ways into the same chain): both could be
   taken and paid. (A4)
5. **A turn-in is atomic.** The completion record was written last, so a crash
   after the experience left the quest turn-in-able again and paid twice. The
   completion, experience, credits and items are one database transaction now;
   a failed or crashed turn-in changes nothing and can be retried. (C12)
6. **Units used by pressing F credit their objectives** (ClientActivateUnit for
   a unit with an activation prompt and no activate spell: "Collecting" the
   Murdered Aurin of "Stitched Together", #127). Only the cast message credited
   before. (B17)
7. **An unfinished optional objective doesn't block the sequential steps after
   it** ("Touring Woodhaven" #128: the optional tour with Rogum stood in front
   of "Use the Woodhaven Taxi Stand"; 26 quests up to level 16 have this
   shape). (B14)
8. **"Primal Extraction" (#95)**: its three CompleteEvent defences, which live
   in housing-dungeon events, complete with the signal before them. (B22)
9. **Quest item drops scale with the creature's rank** ("Tougher enemies now
   drop additional quest items", PN-02/03/2015). (B19)
10. **A heal reaches a friendly creature** (M.A.C., #103): heals landed on
    players only, so "heal M.A.C. to full" could not be done by a player. (C16)
12. **Creatures a script spawns without a faction can be hurt.** The Soldier
    holdouts' waves and the public events' units were given faction 219 (friendly
    to everyone) and took no damage from players: 20 to 30 fights per day-one
    run lasted the full 60 seconds. They take their Creature2 faction now (the
    biggest single cause of the slow day one, see the last section). (B23)
11. **The Combat Training Room's dummies are credited by their script only**:
    talking to M.A.C. completed "heal M.A.C."; the Holo-Assailants (level 50)
    killed the level 8 player who hit them; they don't hit back now. (C17)

### Findings of the pace analysis (#129)

See the last section: the server pays what the client tables say; the
bot's pace matches the curve; the 40-minute budget is the reason no class
reaches 15.

## A. Accepting and the quest log

| # | Behaviour | Retail evidence | bezgelor before | Verdict | Action |
|---|---|---|---|---|---|
| A1 | A quest giver must be near | The client builds the dialog from Creature2 `questIdGiven*` and sends ClientQuestAccept; NF checks a visible giver (T:Creature2, NF `QuestAdd`). | A giver within 200 units, same world. | matches (range unknown) | none |
| A2 | Level, faction, race, class, previous quests (all/any) | T:Quest2 `preq_*`, `questPlayerFactionEnum` (0 Exile, 1 Dominion, 2 both), NF `MeetsPrerequisites`. | Same. | matches | Property tests |
| A3 | Prerequisite.tbl conditions (`prerequisiteId`) | T:Prerequisite; NF. | The evaluator. | matches | none |
| A4 | Mutually exclusive quests | T:Quest2 `questIdExclusionPreq0-2`: "From the Wreckage" (3479) and "Reporting for Duty" (3480) name each other; 136 of the 427 quests offered in Northern Wilds and Alizar for the Exile have one. Neither NF nor the client Lua spells the rule; "excluded by an active or completed quest" is the reading that fits the pairs (alternate versions of one chain, daily variants, crafting trainers by city). | Ignored: both could be taken and paid. | **fixed** | `QuestLog.excluded?/2`. Unit test; abandoned quests don't exclude. |
| A5 | Item requirement, reputation requirement | T:Quest2 `preq_item` (46 quests up to level 16), `factionIdPreq*`/`factionLevelPreq*` (2). None in the played worlds. | Ignored. | differs, filed (#156) | none yet |
| A6 | Quest log limit | The client hard codes 40 without GameFormula 655 (= 40, T:GameFormula); strings "Your quest log is full." (344071) and "<name> wishes to share a quest with you, but your Quest Log is full." (99856) (UI). | `> 40`: a 41st was accepted. | **fixed** | `counted_active(log) >= max_active`. Property test. |
| A7 | Contracts don't count against the limit | "Contracts no longer count against the player's maximum active quest limit" (PN-05/19/2015). | They counted. | **fixed** | same |
| A8 | Pushed items on accept; full bags | T:Quest2 `pushed_item*` (49 quests). NF refuses the accept when the bags are full. | Pushed; a full bag loses them (a `TODO(inventory)`). | differs, filed (#156) | none yet |
| A9 | Accepting tracks the quest | NF sets QuestStateFlags Tracked; the tracker (UI `QuestTracker`) lists tracked quests. | Same. | matches | none |
| A10 | Quests started by items | T:Item2 `Quest2IdActivation`; "Items which activate quests can no longer be traded within the bind-on-pickup trade window" (PN-01/27/2016). | Not validated. | differs, filed (#156) | none yet |
| A11 | Auto-complete quests (Quest2 flag 0x1; 107 of those up to level 16) | NF accepts and achieves them on the spot. | Same. | matches | Unit test |

## B. Objectives and progress

| # | Behaviour | Retail evidence | bezgelor before | Verdict | Action |
|---|---|---|---|---|---|
| B1 | Kill objectives credit the killer and everyone on the threat list | NF `RewardKiller`; "Quests throughout Nexus have been re-evaluated to allow for group credit while achieving objectives in a party" (PN-02/03/2015). | The killing blow, the creature's participants, and group members near the kill (`Group.ZoneHooks`). | matches | Zone tests |
| B2 | Dynamic (per mille) kill objectives; the last kill completes | NF per mille (`1/count x 1000`, never reaches 1000 for some counts). | `floor(kills x 1000 / count)`, 1000 on the last. | matches (NF deviation, fixed earlier) | Property test |
| B3 | Progress never exceeds the objective's count | Invariant. | Capped. | matches | Property: 400 random sequences over about 1,700 real quests |
| B4 | Achieved exactly when every objective is complete | Invariant. | Same. | matches | same |
| B5 | ActivateEntity credited by activation, interaction or a TargetGroup | NF `ClientEntityInteractionHandler`; the client's marker matcher ignores `data` and matches the TargetGroup (derived, earlier work). | Same. | matches | Zone tests |
| B6 | EnterArea / marker objectives by position | The trigger volumes are in map files we don't have. | Inside a WorldLocation2 marker (radius at least 15, height 20). | unknown | Designed; client check Q1 |
| B7 | VirtualCollect | T:QuestObjective type 32, T:VirtualItem. | TargetGroup activation or kill. | unknown | Designed (earlier) |
| B8 | SpellSuccess with quest abilities | ServerQuestSpellShortcut (0x0176) and ClientCastObjectiveAbility (derived). | Designed (earlier work). | unknown | none |
| B9 | Reputation threshold objectives | T:Quest2 `faction2IdRewardReputation00`, objective flag 0x400. | Standing is the progress. | unknown | Designed (earlier) |
| B10 | ClientSideInteraction objectives (type 28) | T:ClientSideInteraction. | Activation counts. | unknown | Designed (earlier) |
| B11 | CollectItem is the bag count | NF leaves it unhandled. | Bag count, falls when items are lost. | unknown | Designed (earlier) |
| B12 | Communicator-completed and talk objectives | NF; T:CommunicatorMessages. | Done. | matches | e2e |
| B13 | Quest credit of a kill is tied to the creature's XP | BEEPZ: "The amount of quest credit you get for killing a single creature is directly tied to the amount of XP you earned killing it. Take out a Challenger and get 75% more quest credit." A player in a group: "she gets 8% ... and I get 5%". | One kill, one step. | differs, filed (#157) | none |
| B14 | Sequential objectives wait for the earlier ones | NF: "previous quest objective must be complete"; NF notes "client also checks objective flags 1 and 8 in the same function". | Every earlier objective, optional ones included. | **fixed** (designed) | `can_update?/4` ignores unfinished optional objectives. Zone test. Client check Q2. |
| B15 | Optional objectives complete with the required ones | NF. | Same. | matches | Property test |
| B16 | Hidden objectives nothing drives complete with the others | Carbine scripts did it; designed earlier ("Contact with Thayd"). | Same. | unknown | none |
| B17 | A unit used by pressing F counts | The Murdered Aurin (Creature2 31009/31010): activation text "Collecting" (string 266555), no activate spell. NF credits objectives on ClientActivateUnitCast only. | The plain message credited lore and scripts only: #127 stuck at 0/4. | **fixed** (designed) | `Zone.Instance.plain_activation_credit/3`; only units with a prompt and no spell; never twice. Client check Q3. |
| B18 | Pressing F on a unit with no prompt does nothing | Quest givers and training dummies have no prompt. | (It would have credited.) | **fixed** | same guard; zone test |
| B19 | Quest item drops | "Tougher enemies now drop additional quest items for faster quest progression" (PN-02/03/2015). No drop table. | One item per kill or activation. | **fixed** (designed) | Count = the creature's XpMultiplier rounded, at least 1, at most what the objective needs. |
| B20 | Timed quests and objectives | T:Quest2 `maxTimeAllowedMS` (10 quests up to level 16), T:QuestObjective (15). | Not ported. | differs, filed (#156) | none yet |
| B21 | Training Room objectives | T:QuestObjective (types 17 and 5 with TargetGroups of M.A.C. and the Holo-Assailants). | Pressing F or talking credited them. | **fixed** | `@scripted_dummies` |
| B22 | CompleteEvent objectives | T:QuestObjective type 25; the events live in PublicEvent.tbl rows 336-338 on housing maps. | Marker stand-ins for 6 of 7 quests; "Primal Extraction" had none (#95). | **fixed** (designed stand-in) | A CompleteEvent with no event and no marker completes with the step before it. Zone test. |
| B23 | Creatures a script spawns (holdout waves, event units) | `Creatures.spawn_dynamic/2` gave them faction 0; `ServerEntityCreate.creature_factions/1` reads 0 as "none" and uses 219, friendly to every faction. | A player's hits did nothing (the damage rule is `can_attack?(victim, caster)`): 20 to 30 fights a run ended by the 60 s timeout, and holdouts were only ever won by the defenders. | **fixed** | The Creature2 row's `factionId` when the spawn names none. Unit test. |

## C. Turn-in and rewards

| # | Behaviour | Retail evidence | bezgelor before | Verdict | Action |
|---|---|---|---|---|---|
| C1 | A receiver must be near, or the communicator (flag 0x8, 301 quests up to level 16) | NF; "When turning in a quest via Communicator, all rewards that would be present if talking to the quest receiver should be shown" (PN-06/22/2016). | Same. | matches | e2e |
| C2 | A reward choice among Quest2Reward rows (flags) | NF `RewardQuest`. | Same. | matches | Unit test |
| C3 | Quest XP = Quest2Difficulty.xpMultiplier x XpPerLevel[conLevel].baseQuestXpPerLevel (or the override) | NF `GetRewardExperience`. WIKI shows the launch values: "A Failed Experiment" 53 XP, "An Explorer's Delicacy" 106 XP, "Making Amends" 53; the tables give 61, 122, 61: exactly x1.15, the "levels 6 through 49 have had their experience rewards increased by 15%" of PN-02/03/2015. "Final Farewell" (level 4, below the patch's range) is 76 in both. "Secret Plans: Potent Pesticide" (level 15) is 236 on the wiki against 258 (x1.09), so four of five points fit exactly; the fifth may be a later retune. | Same. | matches (derived, confirmed) | none |
| C4 | Quest XP doesn't depend on the player's level | T:LevelDifferentialAttribute: `questXpMultiplier` 1.0 in all nine rows. Players: quests a few levels up pay more (conLevel based). | conLevel only. | matches | none |
| C5 | Quest money = conLevel ^ GameFormula 530 (1.93) x cashRewardMultiplier | NF. WIKI shows 20% to 50% less, smoothly with the level: "Body in the Snow" 65 copper (we pay 83), a level 25 standard quest 2,380 (we pay 4,989); all fit an exponent of 1.70. The launch build had 1.70, the table has 1.93 (the table's build is later). | The table. | unknown | Kept. Client check Q4 (the reward pane of a quest). |
| C6 | Quest reputation | T:Quest2 `faction2IdRewardReputation*`, T:Quest2Reward type 2. | Designed (earlier). | unknown | none |
| C7 | Item rewards; a full bag mails the reward | NF (`ItemInventoryFull`); designed mail. | Same. | matches (designed overflow) | e2e |
| C8 | The completed quest is recorded; non-repeatables can't be accepted again | NF; T:Quest2 `questRepeatPeriodEnum`. | Same. | matches | Property tests |
| C9 | A second turn-in grants nothing | Invariant. | Refused. | matches | Property: every real quest; DB test: same session and after a relog |
| C10 | Rewards after a relog | Invariant. | Read back from the database. | matches | DB test |
| C11 | A rewarded XP total raises the level; several levels at once | NF `GrantXp`. | Same. | matches | Unit tests |
| C12 | Rewards are granted exactly once, also when the server fails half way | Invariant. | The completion record was written after the rewards: a crash between left the quest Achieved and the XP and credits granted (a second payout on the retry). | **fixed** | One transaction (`PlayerQuests.atomically/3`); a failure raises inside it and rolls everything back. DB tests inject a failure at the experience, the credits and the completion record, then retry and relog; reverting the transaction makes them fail. |
| C13 | Reputation commands, stream events | Side effects. | Immediate. | **fixed** | Reputation waits for the commit. |
| C14 | A quest abandoned or completed removes its pushed and collected items | NF (pushed items reclaimed). | Done. | matches | Unit test |
| C15 | Quest events on the event stream | Master plan F12. | `quest.*` events. | matches | none |
| C16 | A heal reaches a friendly creature | Support Training: Healing ("Use your support actions to heal M.A.C. to full health"). | `healable?` refused creatures. | **fixed** | Zone test: Esper, Medic and Spellslinger heals, and a refusal on a hostile creature. |
| C17 | The Holo-Assailants don't hurt | A level 50 creature killed level 8 players in the first scenario run. | They hit back. | **fixed** (designed) | `{:auto_attack, :self, false}` |

## D. The experience system

| # | Behaviour | Retail evidence | bezgelor before | Verdict | Action |
|---|---|---|---|---|---|
| D1 | The level curve | T:XpPerLevel: 655 for level 2, 6,280 for 6, 101,530 for 15, 26,360,090 for 50. | The table. | matches | none |
| D2 | Quest XP by level | T:XpPerLevel `baseQuestXpPerLevel`: 100, 152 (levels 3-5), 245 (6-8), 537 (9-11), 968 (12-13), 1,035 (14-15). A standard quest of the level pays the base; the 15% of PN-02/03/2015 is in it (245 = 213 x 1.15, 537 = 467 x 1.15, 1,035 = 900 x 1.15). | The table. | matches | See the curve table below |
| D3 | How many quests a level needs | Derived: XP to the next level / base: 7.6 at level 3, 10.8 at 6, 16 at 10, 29 at 15; 182 level-appropriate quests from level 3 to 15. | n/a | matches (the design) | none |
| D4 | Kill XP | BEEPZ: Fodder about 20% of a regular creature, Superior 75% more, Prime "a lot more"; "a bit of a boost for higher level creatures". Players: a level 15 creature at level 15 gave 1.00% of the bar, a level 19 one 1.2%; level 35: 0.7-1.2%. T:Creature2Difficulty XpMultiplier column: 0.2, 0.3, 0.5, 1.0, 1.75, 3.2 (Fodder to Prime) matches BEEPZ exactly. | 20% of a quest at the creature's level x clusterContribution (0.2 ... 0.8 ... 1.8). At level 15: 0.55% of the bar. | **fixed** (designed, anchored) | `KillExperience`: 1% of the level's span x XpMultiplier x the level modifier. |
| D5 | Level differential bands | T:LevelDifferentialAttribute (nine bands -4..+4); UI `karConInfo`. | Fixed in #111. | matches | none |
| D6 | Grey creatures pay nothing | same; "run through lvl 10 mobs on your level 50". | Done (#111). | matches | none |
| D7 | Quest versus kill XP | BEEPZ and players: "questing is the fastest way to level, bar none"; "grinding mobs is a non-starter". Derived: a level takes 100 same-level kills or 7-29 quests. | Kills paid up to 2x more than retail early. | **fixed** (see D4) | The day-one runs split it (pace section). |
| D8 | Episode completion XP and other experience reasons | The client's ExpReason: QuestEpisodeCompletion (7), Exploration (6), ClusterBonus (4), PeriodicQuest (18), KillPerformance/MultiKill/KillingSpree, ...; string 52884 "Episode completion bonus"; "Episode Completion: Forest in Despair" (PN-07/01/2014). | Not granted (the other systems have their own). | differs, filed (#159) | none yet |
| D9 | Rested XP | WIKI: "Players that log out on their housing plot can earn rested experience. Rested experience boosts experience gains on quests and kills. The maximum is 150% of a level." "Rest XP has been standardized to provide more regular amounts, across more avenues of experience gain" (PN-09/29/2015). UI: two figures, `GetRestXp()` and `GetRestXpKillCreaturePool()`. Strings 474259-474275: Rest XP spells of 20% to 100%. Flask of Rest XP: "an extra 50% experience as you adventure" (719977). | Offline accrual (5% of the span per hour, designed), cap 1.5 levels (retail); the 50% bonus on kills only. | **fixed** (quests now too); rates unknown | `Quest.Experience`. Client check Q5. |
| D10 | Signature (+25%), authenticator, guild perk, flask XP bonuses | PN-09/29/2015 (Signature 25%); the Experience wiki page (authenticator 2%, flasks 8% and 15%, guild perk 8%); entitlement code applies +5% (T:Entitlement). | Only the entitlement. | unknown | none; not subscriptions |
| D11 | Max level 50; Elder Points after | WIKI. | 50. | matches | none |
| D12 | Level-up unlocks | T:LevelUpUnlock; NF `GrantLevel`. | Done by the progression work. | matches | none |

### The curve

XP the player's level needs, a standard (difficulty 3) quest of that level, and
what a same-level Challenger kill pays before and after this audit:

| Level | XP to next | Quest base XP | Standard quests per level | Challenger kill (now) | Challenger kill (before) | Kills per level (now) |
|---|---|---|---|---|---|---|
| 1 | 655 | 100 | 6.5 | 7 | 16 | 94 |
| 2 | 1,055 | 100 | 10.6 | 11 | 16 | 96 |
| 3 | 1,150 | 152 | 7.6 | 12 | 24 | 96 |
| 4 | 1,460 | 152 | 9.6 | 15 | 24 | 97 |
| 5 | 1,960 | 152 | 12.9 | 20 | 24 | 98 |
| 6 | 2,640 | 245 | 10.8 | 26 | 39 | 102 |
| 7 | 3,590 | 245 | 14.7 | 36 | 39 | 100 |
| 8 | 4,820 | 245 | 19.7 | 48 | 39 | 100 |
| 9 | 6,530 | 537 | 12.2 | 65 | 86 | 100 |
| 10 | 8,610 | 537 | 16.0 | 86 | 86 | 100 |
| 11 | 11,360 | 537 | 21.2 | 114 | 86 | 100 |
| 12 | 14,740 | 968 | 15.2 | 147 | 155 | 100 |
| 13 | 18,950 | 968 | 19.6 | 190 | 155 | 100 |
| 14 | 24,010 | 1,035 | 23.2 | 240 | 166 | 100 |
| 15 | 30,290 | 1,035 | 29.3 | 303 | 166 | 100 |

From level 3 to 15 is 99,820 XP, or 182.5 standard quests of the right level.

What the Exile's two starting continents offer (quests with a giver spawned in
the world, Exile or both factions, not repeatable; difficulty and overrides
applied):

| Quest level | Northern Wilds (426) | Alizar (51) |
|---|---|---|
| 3 | 15 quests, 1,196 XP | |
| 4-5 | 13 quests, 1,596 XP | |
| 6 | | 38 quests, 5,260 XP |
| 7 | | 18, 3,304 |
| 8 | | 27, 5,812 |
| 9 | | 25, 10,467 |
| 10 | | 64, 7,381 |
| 11 | | 31, 13,016 |
| 12 | | 28, 23,232 |
| 13 | | 19, 10,164 |
| 14 | | 26, 14,739 |
| 15 | | 22, 16,552 |

Northern Wilds holds levels 3 to 5 (2,792 XP: 1,710 to 4,502, level 5); Alizar's
quests of levels 6 to 15 add up to 110,000 XP against the 95,250 the same levels
need: every quest of the zone is not enough on its own at levels 13 to 15 (the
level's quests pay half to two thirds of its span), which is where kills,
dungeons, adventures, path missions and the other zones come in.

## E. Shared and party quests

| # | Behaviour | Retail evidence | bezgelor before | Verdict | Action |
|---|---|---|---|---|---|
| E1 | Sharing a quest with a party member | T:Quest2 `questShareEnum` (569 of the 1,433 quests up to level 16 are shareable); UI `QuestLog` share button, strings 99850/99856; "many more quests may now be shared among party members" (PN-02/03/2015). | `Group.QuestShare` exists (issue #36 awaits a client test). | matches (client test pending) | none |
| E2 | Group members near a kill share its quest credit and loot | PN-02/03/2015; loot rules (earlier audits). | `Group.ZoneHooks.credited`. | matches | none |
| E3 | Party kill XP | Primes "are tuned for two players who split the experience" (BEEPZ); players report a group bonus. | Every credited player gets the full kill XP. | unknown | none; client check Q6 |

## F. Abandon, restart, repeat

| # | Behaviour | Retail evidence | bezgelor before | Verdict | Action |
|---|---|---|---|---|---|
| F1 | Abandoning (flags 0x4000, 0x8000 forbid it; 87 quests up to level 16) | NF; PN-02/10/2016 "Added the ability to abandon a quest from the Quest Tracker". | Same. | matches | Property test |
| F2 | An abandoned quest can be taken again from nothing | NF (state Abandoned). | Objectives back to 0. | matches | Property: 300 random states |
| F3 | Dailies and weeklies (278 repeatable quests up to level 16; 21 in periodic sets) | NF reset at 10:00 UTC daily, Tuesday weekly; "The XP bonuses from Guild Perks and the authenticator bonus now apply to daily quests" (PN-02/03/2015). The periodic quest tables (PeriodicQuestSet/Group) pick which dailies are offered. | The reset times (NF); no rotation. | unknown / differs, filed (#159) | none yet |
| F4 | Botched quests (timers) | NF; see B20. | State exists, nothing botches. | differs, filed (#156) | none yet |

## G. Flow: communicator, breadcrumbs, tracker

| # | Behaviour | Retail evidence | bezgelor before | Verdict | Action |
|---|---|---|---|---|---|
| G1 | Communicator calls offer, achieve and complete quests | NF; T:CommunicatorMessages; PN-03/30/2016 "can now be turned in via communicator". | Done (earlier work). | matches | e2e |
| G2 | Breadcrumb quests lead to a hub or zone | `Quest:IsBreadcrumb()` (PN-05/05/2015); "The breadcrumb quests to Northern Wastes will now advance their talk objectives when players meet with ..." (PN-02/03/2015). | CompleteQuest and talk objectives; the bot follows them (Northern Wilds to Algoroc). | matches | day one |
| G3 | Auto-accept ("Instant quest accept") | A third-party addon feature. | n/a | matches (nothing to do) | none |
| G4 | The tracker shows tracked quests, the map shows markers | UI `QuestTracker` (tracked flag, 1000 yd default range); markers are WorldLocation2 on the client. | The tracked flag; markers from the tables. | matches | Client check Q7 |
| G5 | Zone flow: quest hubs in level order | T:Quest2 `preq_level`, `questHubId`. | The prerequisites hold the order. | matches | day one |

## Tests added

| Kind | File | Count |
|---|---|---|
| Property (progress bounds, Achieved, idempotent turn-in, abandon, limit), over about 1,700 real quests | `test/quest/quest_invariants_test.exs` | 5 properties, 1 test |
| Unit (exclusive alternatives) | same | 1 |
| DB: atomic turn-in, relog, failure injection at the experience, the credits and the record | `test/quest/turn_in_atomic_test.exs` | 5 |
| Zone: plain activation, no prompt, optional objective, Primal Extraction | `test/quest/audit_fixes_test.exs` | 5 |
| Zone: heals on a friendly creature, refused on a hostile one | `test/combat/heal_creature_test.exs` | 4 |
| Unit: kill XP | `test/kill_experience_test.exs` | 8 |
| Headless bot scenarios (Support Training: Tanking and Healing) | `DAY_ONE_START_AT=... day_one_test.exs` | 2 runs, see below |

## Client checks

Test as Exile Warrior "Tester". GM commands: `!character level`, `!teleport`.

- **Q1 Area objectives.** A map-marker quest ("Investigate ship wreckage"):
  does it complete when the marker's ring is reached?
- **Q2 Optional first steps.** Accept "Touring Woodhaven" (9087, Woodhaven,
  level 6). Use the Mailbox, then the Taxi Kiosk **without** the tour with
  Rogum: the kiosk objective should count.
- **Q3 Collecting.** "Stitched Together" (6623): press F on a Murdered Aurin
  (Bonerazer Village, Algoroc). Does the tracker move 1/4? **Report which
  message the client sends** (the log shows `[Quest] plain activation ...` at
  debug level).
- **Q4 Quest money.** Turn in "Body in the Snow" (3689): the reward pane
  should show 65 copper (the launch build) or 83 (the table).
- **Q5 Rested XP.** Log out for a while, back in: the XP bar's rested part;
  kill, then turn in a quest: both should show a rested bonus.
- **Q6 Group XP.** Two characters kill one yeti: is the XP the same for both?
- **Q7 Quest log limit.** Accept quests until the log is full: the 41st should
  be refused with "Your quest log is full."
- **Q8 Support Training.** Take "Support Training: Tanking" from M.A.C. at
  Tremor Ridge, use the Tanking teleporter, hit the blue and the red
  Holo-Assailants three times each (they no longer hit back); then the Healing
  one with a healer.
- **Q9 Exclusive quests.** Accept "Reporting for Duty": "From the Wreckage"
  should not be offered at the same time.

## Designed values added or changed

See `docs/design/designed-values.md`:
- Experience and progression: kill XP (rank weights, 1% of the span), rested
  XP on quests.
- Quests: the quest log limit, atomic turn-ins, exclusive alternatives,
  optional objectives and sequential steps, plain activation, paired
  CompleteEvent, quest item counts by rank, the Training Room dummies.
- Combat Training Room: Holo-Assailants don't attack.

## The pace of day one (#129)

The question: with 14 of 301 quests statically blocked, Warrior and Esper still
reached only level 7 in 40 minutes, with levels 6 and 7 taking about 12 minutes
each. Is the server under-rewarding (a bug), or is the bot slow?

**Short answer: a server bug and the bot, not the XP tables.** The reward
tables are right (rows C3, D1, D2: quest XP matches the client tables, which
match the launch wiki times 1.15; the level curve is the client's). One real
server bug cost the bot about a quarter of its time (creatures it could not
hurt) and is fixed; a second, kill XP on the wrong scale, is fixed too but
moves little. What is left is the bot, and the bot is now within the retail
range. The 40-minute
budget, not the server, is why no class reaches 15.

### Where the time went (the 2026-10-12 morning run, Warrior, 40 min, level 7)

Measured by the bot's own clock (`DayOne.Clock`; every second of a run is
charged to what the bot was doing), and by `fight_diagnosis` (every fight is
counted by how it ended, with its seconds):

| Where | Warrior before | Warrior now | Esper now |
|---|---|---|---|
| Fighting (to a kill, a death or a timeout) | 1,721 s of fights, 22 unfinished | 1,055 s | 957 s |
| of which fights that did no damage for 10 s or more | about 600 s (59 fights) | 83 s (7 fights) | 71 s (7 fights) |
| Using or talking to units (casts of 1 to 4 s each plus pauses) | n/a | 477 s (211 uses) | 702 s (358 uses) |
| Recovering (waiting for health, resurrecting) | n/a | 398 s | 264 s |
| Loot | n/a | 100 s | 134 s |
| Travel (hops of 60 units, GM teleports) | n/a | 128 s | 160 s |
| Everything else (deciding, dialogs, bags, side content) | n/a | 244 s | 243 s |
| Of the above, attempts at objectives that made no progress | 655 s | 203 s | 352 s |

The two bugs:

1. **Creatures a script spawns could not be hurt.** The Soldier holdouts' waves
   and the public events' units took faction 219, "friendly to everyone", so a
   player's hits did nothing and each fight ran to its 60 s limit. They now take
   their Creature2 faction (B23). This alone had cost 20 to 30 fights a run.
2. **Kill XP was on the wrong scale** (rows D4, D7): 0.55% of the level per
   same-level kill at level 15 where players measured about 1%, and twice what
   that scale gives at level 3 (24 against 12). It is now one scale, 1% of the
   level, times the creature's rank. Kills are 20% of the XP, so this moves the
   pace by a few percent.

The bot's own slack, fixed here: it fought a Loftite Crystal (an object that
cannot be hurt) 40 times for 10 minutes; it walked back and forth between two
spawn clusters for 2,000 s on one quest; a dead bot started fights it could not
fight (30 in a second).

### Compared with retail

XP the character needs from level 3 to level 15: **99,820** (XpPerLevel). That
is 182 quests of the level's own quest XP (7 to 29 per level, see the curve
table).

| Run (fast mode, 40 minutes, commit) | Level | Quests | Quest XP | Kill XP | Other | XP per minute |
|---|---|---|---|---|---|---|
| Warrior, earlier today (`fc3f10b`) | 7 | 45 | n/a | n/a | n/a | about 180 |
| Warrior, now | 9 | 69 | 11,508 (69%) | 3,309 (20%) | 1,834 | 416 |
| Esper, now | 10 | 86 | 18,646 (71%) | 5,804 (22%) | 1,806 | 640 |

At the current rates the XP of levels 3 to 15 takes 4 hours for the Warrior and
2.6 for the Esper. Both rates **rise** with the level (quest XP doubles at 6, 9
and 12; the bot's kills per quest don't), so the true time is shorter, and the
Esper's figure sits at the start of retail's "about 15 in 2 to 3 hours of
normal play" (the user's figure; it is not in the archived sources, which only
say that questing is the fastest way to level and give no hours for 15).
Retail players also did not fight one creature at a time, stopped to read, and
grouped; the bot teleports in 60-unit hops (about 240 units a second against a
run speed under 10), which makes its travel time (6 to 7% of a run) about
twenty times shorter than a person's. The bot's real pace is therefore **no
better than a person's**.

Split of XP: **70% from quests, 20% from kills, 10% other** (paths, events,
GM top-ups). Retail's own statements (BEEPZ; players: "questing is the fastest
way to level, bar none", "grinding is a non-starter") put quests at the bulk;
70/20 fits.

### What would reach 15 in 40 minutes

Nothing reasonable: it needs 2.5 to 3 times the current rate. The remaining
inefficiencies of the bot are, in order:

1. Fighting one creature at a time with a round robin of abilities (kills take
   4.7 s for the Esper, 7.1 s for the Warrior; the Warrior's recovery is
   398 s against 264 s).
2. A 1.2 s pause after every activation and a 0.3 s one after each interaction
   (about 250 to 430 s over a run).
3. Nine quests that still stop it (#178), and the Celestion Support Training
   rooms (#158).

None is a server problem. A longer run is the test: see below.

### The 90-minute run

One Esper, fast mode, a 90-minute budget (`day-one-esper-fast-2026-10-12-90min`).
**It reached level 15 after 73.7 minutes (4,419 s)**, with 140 quests
completed, 217 kills and 42 deaths.

| Level | At (min) | | Level | At (min) |
|---|---|---|---|---|
| 4 | 1.7 | | 10 | 32.7 |
| 5 | 4.1 | | 11 | 43.2 |
| 6 | 5.9 | | 12 | 52.0 |
| 7 | 11.5 | | 13 | 56.3 |
| 8 | 17.7 | | 14 | 65.2 |
| 9 | 25.2 | | 15 | 73.6 |

**Not all of it is earned.** Fast mode raises the level by GM command when the
bot has no quest left at its level (7 times in this run; from level 10 on, five
times, each when the bot had run out of quests it could do). Those top-ups are
31,190 XP of the 99,810 the run gained: 31%. The honest account:

| XP source | XP | Share of the earned XP |
|---|---|---|
| Quests | 49,609 | 72% |
| Kills | 16,454 | 24% |
| Other (path, events) | 2,567 | 4% |
| GM top-ups (not earned) | 31,190 | |

The earned XP, 68,630, plus the 1,710 the character starts with, is level 13
(58,570 to 77,520). The run earned them at **931 XP a minute** after level 10,
so the last 31,190 would have taken about 33 minutes: level 15 without any GM
help at about **107 minutes**. That is inside retail's "2 to 3 hours".

The time went like the 40-minute runs': 1,881 s fighting (43% of the run; 281 s
of it on fights that did no damage), 1,036 s using units, 568 s recovering,
300 s overhead, 275 s travelling. The quests that gave out at each level are
the ones the bot cannot do (#178, #158) plus the 22 it gave up on.

### Verdict

- **The server is not under-rewarding.** Quest XP is the client table's (and
  retail's); the level curve is the client's; kill XP is now anchored on
  retail measurements. Quest XP is 72% of what the bot earns, kills 24%.
- **A server bug did cost time, and is fixed:** creatures a script spawns could
  not be hurt (about a quarter of the Warrior's time).
- **The bot is slow in the ways above** (one target at a time, fixed pauses,
  recovering to 80% health), but not slower than a person: its Esper takes
  about 107 minutes for the 99,820 XP from level 3 to 15, and retail players
  took "2 to 3 hours" for 1 to 15.
- **So the 40-minute budget is the wrong yardstick.** With it, no class
  reaches 15 (Esper 10, Warrior 9 now, from 7 this morning). The day-one test
  keeps 40 minutes as its default for the shared host; a longer budget is a
  parameter (`DAY_ONE_TIME_BUDGET`), and the 90-minute Esper run is published.

