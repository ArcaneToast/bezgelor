# Fidelity map: how close each part of Bezgelor is to WildStar

> **What this page is.** A mechanical evaluation, made from the evidence in this repository: headless test runs, the client's own code, our audits and registries, and the retail facts we have harvested. It is meant to guide testing and to show where further work is best spent. Actual results in play may differ, and finding out where they do is exactly what testing is for. Each row links its client test as a way to help.

This page rates every game system and every zone of Bezgelor on one scale, and says what each rating rests on. It is for players who want to know what to expect, for contributors looking for the gap worth closing next, and for people who played the live game and can tell us whether we got something right.

The scale is the one [the instance page](instance-testing.md) uses for dungeons and bosses, widened to the whole game:

* **Level 1, playable.** You can do it start to finish without getting stuck: a zone's quests can be completed, a holdout won, a craft made.
* **Level 2, faithful.** Every documented rule is in, the guesses are labelled, and there are no per-case patches where a general rule exists.
* **Level 3, checked.** Checked against retail evidence: the client's own code agrees with ours (the [oracle](oracle/README.md) or a differential), and archived captures or harvested facts match ([ground truth](ground-truth.md)). Where the client holds no code for a rule (behaviour only the server ran, such as creature health), the retail captures of the server's own output are the check. For an instance, Level 3 means the [encounter simulator](instance-testing.md) has tuned it against the guides and archived boss numbers.

**1+** or **2+** means partway to the next level. **0** means not built. **0+** means built (the creatures and quests are there) but nobody has shown it can be played through yet.

Two rules keep the ratings honest:

* A rating is earned by evidence, never by impression. Where the evidence is thin, the lower level stands and the row says what is missing.
* Every level rests on what a machine can check: headless clients that play over the real protocol with every packet checked by the WildStar client's own message parser, differentials that run the client's own functions against ours, and comparisons with the client's tables, archived retail pages and retail captures. Playing in the client tests the result; what testers find moves ratings like any other evidence, but no level waits for it.

Where our data differs from retail, and how sure we are of each piece, is in [Bezgelor and WildStar: where we differ](wildstar-delta.md).

## At a glance

* **Systems:** creature health and level are 3 (a general rule that reproduces 99% of the retail captures). Quest prerequisites are 2 (the client's own evaluator agrees with ours on every sampled case). Quest objectives and rewards, and the shared combat rules, are 1+. Nearly everything else is 1: built, and played over the wire by a headless client, but not yet checked against retail. Warplots are 0.
* **Zones:** the Exile path from level 3 to about 15 is the only part a character has played through: the Northern Wilds, Algoroc and Celestion (1+). Every other zone with creatures is 0+. Farside and the level 50 zones have no creature data (0).
* **Instances:** Stormtalon's Lair and Kraggar are at Level 3 (simulator-tuned); most dungeons, adventures, raids and world bosses are at Level 2.
* **The weakest evidence:** nobody, bot or person, has played a Dominion or Aurin start or gone past level 15; creature drops are designed rather than retail, and so is the stock of the 108 merchants with no archived vendor page (the 228 with a page sell the archived list); holdout waves and most public event details are guesses.

## Systems

"Evidence" links to the test reports, audits and registries a rating rests on. Client tests are the GitHub issues with the steps to follow in the client; they are listed as a way to help, not as a condition for any level.

### Combat

| System | Level | Why | Evidence | What it takes to reach the next level |
|---|---|---|---|---|
| Combat rules (every class) | 1+ | A retail audit of 68 combat behaviours: 26 matched, 20 were fixed, 9 are filed, 13 have no retail evidence. The client's own damage and heal formula runs against ours on 13,080 sampled spell rows (5 formula bugs found and fixed). 82% of the 131,010 spell effect rows are handled by general rules, with 2 per-spell code paths. | [combat audit](test-reports/combat-audit-2026-10-11.md), [spell effects](semantic-registry.md#spell-effects), [#110](https://github.com/jrimmer/bezgelor/issues/110) | Documented rules that are missing: Reloaded secondary stats ([#97](https://github.com/jrimmer/bezgelor/issues/97)), crowd-control breakout ([#98](https://github.com/jrimmer/bezgelor/issues/98)), sprint rules ([#99](https://github.com/jrimmer/bezgelor/issues/99)), interrupt armor per row ([#234](https://github.com/jrimmer/bezgelor/issues/234)), apply prerequisites ([#235](https://github.com/jrimmer/bezgelor/issues/235)), the 13 behaviours with no evidence ([#111](https://github.com/jrimmer/bezgelor/issues/111)). |
| Warrior (levels 1 to 15) | 1 | The headless day-one run reached level 13 in two hours (142 quests; 186 deaths). Its whole level 1 to 15 kit is cast in a test. | [day one](test-reports/day-one-warrior-strict-2026-10-13-waveb-strict-2h.md), [combat loop](../../apps/bezgelor_world/test/e2e/combat_loop_session_test.exs) | Abilities past level 15 ([#311](https://github.com/jrimmer/bezgelor/issues/311)) and the shared combat rules above. How to help: [#68](https://github.com/jrimmer/bezgelor/issues/68), [#75](https://github.com/jrimmer/bezgelor/issues/75), [#81](https://github.com/jrimmer/bezgelor/issues/81). |
| Engineer (levels 1 to 15) | 1 | Day one reached level 14 (159 quests; 248 deaths). Kit cast in a test. | [day one](test-reports/day-one-engineer-strict-2026-10-13-waveb-strict-2h.md), [class abilities](../../apps/bezgelor_world/test/e2e/class_abilities_test.exs) | As for the Warrior. |
| Esper (levels 1 to 15) | 1 | Day one reached level 15 in 110 minutes (158 quests; 84 deaths). Kit cast in a test. | [day one](test-reports/day-one-esper-strict-2026-10-13-waveb-strict-2h.md), [class abilities](../../apps/bezgelor_world/test/e2e/class_abilities_test.exs) | As for the Warrior. |
| Medic (levels 1 to 15) | 1 | Day one reached level 15 in 100 minutes (161 quests; 54 deaths). Kit cast in a test. | [day one](test-reports/day-one-medic-strict-2026-10-13-waveb-strict-2h.md), [class abilities](../../apps/bezgelor_world/test/e2e/class_abilities_test.exs) | As for the Warrior. |
| Spellslinger (levels 1 to 15) | 1 | Day one reached level 12 in two hours (120 quests; 147 deaths). Kit cast in a test. | [day one](test-reports/day-one-spellslinger-strict-2026-10-13-waveb-strict-2h.md), [class abilities](../../apps/bezgelor_world/test/e2e/class_abilities_test.exs) | As for the Warrior. |
| Stalker (levels 1 to 15) | 1 | Day one reached level 15 in 113 minutes (158 quests; 168 deaths). Kit cast in a test. | [day one](test-reports/day-one-stalker-strict-2026-10-13-waveb-strict-2h.md), [class abilities](../../apps/bezgelor_world/test/e2e/class_abilities_test.exs) | As for the Warrior. |
| Creature health and level | 3 | One general rule (BaseHealth + 14 x Stamina, with the client's per-creature overrides) gives 8,616 of 8,734 retail captures exactly, with no special cases; 2,351 creature levels agree with archived pages and 94 do not. | [ground truth](ground-truth-reconciliation.md), [registry](semantic-registry.md#creature-default-properties-max-health), [research](../research/2026-10-13-creature-health.md) At the top. Still open: the 118 captures (1%) the rule does not give, and the other per-creature properties such as interrupt armor and speed ([#240](https://github.com/jrimmer/bezgelor/issues/240)). |
| Creature AI | 1 | Creatures aggro, chase, leash, evade and respawn by rules from the combat audit. Open-world creatures use only their family's auto-attack, not the abilities archived for them. | [combat audit](test-reports/combat-audit-2026-10-11.md), [#110](https://github.com/jrimmer/bezgelor/issues/110) | Archived ability lists for open-world creatures ([#232](https://github.com/jrimmer/bezgelor/issues/232)); aware stage, evade on timeout, regeneration ([#101](https://github.com/jrimmer/bezgelor/issues/101), [#255](https://github.com/jrimmer/bezgelor/issues/255)); developer statements on aggro and leash ([#218](https://github.com/jrimmer/bezgelor/issues/218)). |
| Death and resurrection | 1 | Die, become a ghost, resurrect and pay durability, over the wire. Wake Here is free and has no cooldown; there is no Holocrypt, countdown or token choice. | [client session](../../apps/bezgelor_world/test/e2e/client_session_test.exs), [#78](https://github.com/jrimmer/bezgelor/issues/78) | [#100](https://github.com/jrimmer/bezgelor/issues/100). |

### Questing and the open world

| System | Level | Why | Evidence | What it takes to reach the next level |
|---|---|---|---|---|
| Quests (objectives and rewards) | 1+ | The day-one runs complete 120 to 161 quests each; 77% of the 10,031 objective rows are handled by general rules (one per-id list); a 75-behaviour audit (38 matched, 18 fixed, 8 filed); 652 of 654 archived quest pages agree on level and 653 on experience. | [quest audit](test-reports/quest-audit-2026-10-12.md), [registry](semantic-registry.md#quest-objective-types), [ground truth](ground-truth-reconciliation.md#quests), [#185](https://github.com/jrimmer/bezgelor/issues/185), [#228](https://github.com/jrimmer/bezgelor/issues/228) | The objective rows not yet handled by a general rule, type 46 ([#222](https://github.com/jrimmer/bezgelor/issues/222)), ignored Quest2 columns ([#156](https://github.com/jrimmer/bezgelor/issues/156)), kill credit ([#157](https://github.com/jrimmer/bezgelor/issues/157)), missing experience sources ([#159](https://github.com/jrimmer/bezgelor/issues/159)), the quests that stop ([#178](https://github.com/jrimmer/bezgelor/issues/178)) and 64 reward lists that differ ([#239](https://github.com/jrimmer/bezgelor/issues/239)). |
| Quest prerequisites | 2 | The client's own prerequisite evaluator, run under emulation, agrees with ours on 6,000 sampled real cases (it found 6 evaluation bugs, all fixed). Every established or probable type goes through the one evaluator except TrueLevel (177), which a second code path reads directly. 652 of 654 archived quest pages agree on the minimum level. 52% of the 49,184 conditions use types whose meaning is known; the rest are open questions. | [registry](semantic-registry.md#prerequisites), [#228](https://github.com/jrimmer/bezgelor/issues/228) | TrueLevel through the evaluator ([#221](https://github.com/jrimmer/bezgelor/issues/221)); then the differential extended beyond the 12 types it models, and the open types read from the client's per-type functions. |
| Paths | 1 | Each path's mission kinds play over the wire: a Soldier holdout won, an Explorer vista, a Scientist scan, a Settler build. 235 of the 342 mission target records are guesses (mostly holdout wave contents). | [path missions](../../apps/bezgelor_world/test/e2e/path_missions_session_test.exs), [research](../research/2026-10-11-path-missions.md), [guesses](wildstar-delta.md#path-missions), [#85](https://github.com/jrimmer/bezgelor/issues/85) | Retail evidence for wave contents; path missions in the day-one runs (they try few). How to help: [#65](https://github.com/jrimmer/bezgelor/issues/65), [#85](https://github.com/jrimmer/bezgelor/issues/85). |
| Holdouts | 1 | 97 holdouts placed, with their beacons and wave counts from the client; which creatures come in each wave is a guess. | [path missions](../../apps/bezgelor_world/test/e2e/path_missions_session_test.exs), [guesses](wildstar-delta.md#path-missions) | Wave contents from captures, guides or video. How to help: [#85](https://github.com/jrimmer/bezgelor/issues/85). |
| Public events | 1 | The events the server runs can be joined, completed and rewarded over the wire. But it runs only 18 of the 115 open-world events the client places in these zones (9 of the 18 are world bosses), and a third of the client's event objective rows are handled by general rules; instance scripts name 156 objective ids. | [event session](../../apps/bezgelor_world/test/e2e/event_session_test.exs), [registry](semantic-registry.md#public-event-objectives), [guesses](wildstar-delta.md#public-events), [#82](https://github.com/jrimmer/bezgelor/issues/82) | The other open-world events ([#310](https://github.com/jrimmer/bezgelor/issues/310)); objective types without a rule ([#244](https://github.com/jrimmer/bezgelor/issues/244), [#245](https://github.com/jrimmer/bezgelor/issues/245)); ids in scripts ([#242](https://github.com/jrimmer/bezgelor/issues/242), [#243](https://github.com/jrimmer/bezgelor/issues/243)). |
| Challenges | 1 | Challenges unlock, start from the client and pay bronze, silver and gold, over the wire, from the client's 643 challenge rows. | [event session](../../apps/bezgelor_world/test/e2e/event_session_test.exs), [#82](https://github.com/jrimmer/bezgelor/issues/82) | A rules audit against the retail record, as for quests and combat; the instance challenges still unbuilt (see each instance). How to help: [#82](https://github.com/jrimmer/bezgelor/issues/82). |
| Achievements | 1 | Reaching level 10 earns its achievement and title, kept across a relog, over the wire. | [progression](../../apps/bezgelor_world/test/e2e/progression_session_test.exs), [#73](https://github.com/jrimmer/bezgelor/issues/73) | Tradeskill achievement types ([#165](https://github.com/jrimmer/bezgelor/issues/165)); a rules audit. How to help: [#73](https://github.com/jrimmer/bezgelor/issues/73). |
| Reputation | 1 | Reputation is earned and kept over the wire; quest thresholds follow standing. | [progression](../../apps/bezgelor_world/test/e2e/progression_session_test.exs), [#73](https://github.com/jrimmer/bezgelor/issues/73) | Reputation requirements in the quest log ([#156](https://github.com/jrimmer/bezgelor/issues/156)); a rules audit. How to help: [#73](https://github.com/jrimmer/bezgelor/issues/73). |
| Travel | 1 | Taxi flights, bind and recall (with the cooldown kept across a relog) and teleports, over the wire. | [client session](../../apps/bezgelor_world/test/e2e/client_session_test.exs), [services](../../apps/bezgelor_world/test/e2e/services_session_test.exs), [research](../research/2026-10-10-taxis.md) | A rules audit (taxi routes and costs, recall rules) against the retail record. How to help: [#64](https://github.com/jrimmer/bezgelor/issues/64), [#78](https://github.com/jrimmer/bezgelor/issues/78). |
| New player experience | 1 (Exile) | The server-driven tutorial and the Exile arkship play over the wire. The Dominion arkship is not built. | [NPE session](../../apps/bezgelor_world/test/e2e/npe_session_test.exs), [research](../research/2026-10-11-npe.md), [#104](https://github.com/jrimmer/bezgelor/issues/104) | The Dominion arkship ([#118](https://github.com/jrimmer/bezgelor/issues/118)). |

### Items and the economy

| System | Level | Why | Evidence | What it takes to reach the next level |
|---|---|---|---|---|
| Loot | 1 | Pinatas, vacuum, tagging and group rules work over the wire. What drops is designed: of 769 creatures with archived drop records, 21 have pools that hold what they dropped, and junk is 70% of our minor drops against 37% of the recorded ones. | [ground truth: drops](ground-truth-reconciliation.md#drops), [research](../research/2026-10-11-loot.md), [#80](https://github.com/jrimmer/bezgelor/issues/80) | Drop pools from the archive ([#233](https://github.com/jrimmer/bezgelor/issues/233), [#217](https://github.com/jrimmer/bezgelor/issues/217)); creatures with no model ([#200](https://github.com/jrimmer/bezgelor/issues/200)). |
| Vendors and economy | 1 | Buying, selling, repair and the bank work over the wire. Vendor stock is the archived retail list for the 228 vendors with an archived page (2014-2017 pages; prices are the client's, not the archive's); the 108 merchants with no page open an empty shop. Quest money follows the client's table, which is 20 to 50% above the launch-era wiki (a build difference, not settled). | [ground truth: vendors](ground-truth-reconciliation.md#vendors), [services](../../apps/bezgelor_world/test/e2e/services_session_test.exs), [#78](https://github.com/jrimmer/bezgelor/issues/78) | Pages for the 108 merchants with none (the archive lacks them; a screenshot of the vendor window would settle each), and the 13 merchants the archive lists that our data does not flag as vendors. |
| Crafting and gathering | 1 | Learn a tradeskill, gather, fill the satchel and craft, over the wire; grid crafting, circuits, salvage, runes and work orders are built. Nothing is compared with retail yet; 12 of the 70 chosen values are guesses. | [crafting session](../../apps/bezgelor_world/test/e2e/crafting_session_test.exs), [research](../research/2026-10-11-crafting.md), [#114](https://github.com/jrimmer/bezgelor/issues/114), [#183](https://github.com/jrimmer/bezgelor/issues/183) | [#161](https://github.com/jrimmer/bezgelor/issues/161) to [#165](https://github.com/jrimmer/bezgelor/issues/165). |
| Marketplace and storefront | 1 | Commodity exchange, auction house, the store (2,073 offers from the client's tables, paid or free), reward tracks and daily login, over the wire. | [store session](../../apps/bezgelor_world/test/e2e/store_session_test.exs), [marketplace](../research/2026-10-12-marketplace.md), [storefront](../research/2026-10-12-storefront.md), [#140](https://github.com/jrimmer/bezgelor/issues/140), [#141](https://github.com/jrimmer/bezgelor/issues/141) | [#130](https://github.com/jrimmer/bezgelor/issues/130) to [#137](https://github.com/jrimmer/bezgelor/issues/137). |
| Player-to-player trade | 1 | All 13 trade messages, an atomic exchange, over the wire. | [trade session](../../apps/bezgelor_world/test/e2e/trade_session_test.exs), [research](../research/2026-10-11-trade.md) | A rules audit against the retail record. How to help: [#121](https://github.com/jrimmer/bezgelor/issues/121). |

### Housing, collections and social

| System | Level | Why | Evidence | What it takes to reach the next level |
|---|---|---|---|---|
| Housing | 1 | The main house placed, decor moved, a neighbour invited who visits, a harvest plug gathered and decor buffs, over the wire. | [housing](../../apps/bezgelor_world/test/e2e/housing_session_test.exs), [plugs](../../apps/bezgelor_world/test/e2e/housing_plugs_session_test.exs), [research](../research/2026-10-11-housing.md), [#113](https://github.com/jrimmer/bezgelor/issues/113), [#160](https://github.com/jrimmer/bezgelor/issues/160) | Community plots and warplot plugs ([#154](https://github.com/jrimmer/bezgelor/issues/154)), challenge and expedition plugs ([#152](https://github.com/jrimmer/bezgelor/issues/152)), mannequins ([#153](https://github.com/jrimmer/bezgelor/issues/153)). |
| Mounts | 1 | Unlock, summon from the ability slot, ride and dismount, over the wire. Riding spells are a per-id list. | [client session](../../apps/bezgelor_world/test/e2e/client_session_test.exs), [research](../research/2026-10-10-mounts.md) | A general rule for riding spells ([#238](https://github.com/jrimmer/bezgelor/issues/238)). How to help: [#67](https://github.com/jrimmer/bezgelor/issues/67). |
| Pets and costumes | 1 | Costumes, dyes, vanity pets, flair and account items, over the wire. | [appearance session](../../apps/bezgelor_world/test/e2e/appearance_session_test.exs), [#83](https://github.com/jrimmer/bezgelor/issues/83) | A rules audit against the retail record; mannequins ([#153](https://github.com/jrimmer/bezgelor/issues/153)). How to help: [#83](https://github.com/jrimmer/bezgelor/issues/83). |
| Social, groups and guilds | 1 | Friends, ignore, whispers, channels, /who, groups, guilds, circles and the guild bank, over the wire. | [social](../../apps/bezgelor_world/test/e2e/social_session_test.exs), [groups](../../apps/bezgelor_world/test/e2e/group_session_test.exs), [guilds](../../apps/bezgelor_world/test/e2e/guild_session_test.exs), [research](../research/2026-10-11-social.md) | The Report Player window ([#252](https://github.com/jrimmer/bezgelor/issues/252)); a rules audit. How to help: [#34](https://github.com/jrimmer/bezgelor/issues/34), [#74](https://github.com/jrimmer/bezgelor/issues/74), [#87](https://github.com/jrimmer/bezgelor/issues/87). |
| Mail | 1 | Two players mail items, credits and a cash-on-delivery, then return and delete, with atomic transfers, over the wire. | [mail session](../../apps/bezgelor_world/test/e2e/mail_session_test.exs), [research](../research/2026-10-11-mail.md) | A rules audit (postage, expiry, limits) against the retail record. How to help: [#72](https://github.com/jrimmer/bezgelor/issues/72). |
| Group finder | 1 | A group and two solo players are matched into one Evil from the Ether, play a phase and leave, over the wire; every MatchingGame message is built. | [matching session](../../apps/bezgelor_world/test/e2e/matching_session_test.exs), [research](../research/2026-10-11-matching.md) | A rules audit (role checks, penalties, queue rules) against the retail record. How to help: [#112](https://github.com/jrimmer/bezgelor/issues/112). |

### PvP

| System | Level | Why | Evidence | What it takes to reach the next level |
|---|---|---|---|---|
| Duels | 1 | Challenge, accept, fight to 1 health, forfeit by leaving, and refusals, over the wire, with rules read from the client. | [duel session](../../apps/bezgelor_world/test/e2e/duel_session_test.exs), [research](../research/2026-10-11-duels.md) | A rules audit against the retail record. How to help: [#71](https://github.com/jrimmer/bezgelor/issues/71). |
| Battlegrounds | 1 | A GM-started one-against-one match of Walatiki Temple and of Halls of the Bloodsworn plays from preparation to result and reward over the wire; full teams through the queue have not been run headless. 22 of their 45 chosen values are guesses. | [battleground](../../apps/bezgelor_world/test/e2e/battleground_session_test.exs), [Halls](../../apps/bezgelor_world/test/e2e/halls_session_test.exs), [#138](https://github.com/jrimmer/bezgelor/issues/138), [#155](https://github.com/jrimmer/bezgelor/issues/155) | Values to confirm ([#126](https://github.com/jrimmer/bezgelor/issues/126)), Walatiki details ([#124](https://github.com/jrimmer/bezgelor/issues/124)), Halls positions and ejectors ([#144](https://github.com/jrimmer/bezgelor/issues/144), [#145](https://github.com/jrimmer/bezgelor/issues/145)), rated play ([#123](https://github.com/jrimmer/bezgelor/issues/123)). |
| Arenas | 1 | The Slaughterdome plays as the final client's team deathmatch over the wire, from the queue through respawns and elimination to the result. The second arena and rated arena teams are not built. | [Slaughterdome](../../apps/bezgelor_world/test/e2e/slaughterdome_session_test.exs), [#191](https://github.com/jrimmer/bezgelor/issues/191) | The Cryo-Plex ([#186](https://github.com/jrimmer/bezgelor/issues/186)), arena teams and ratings ([#187](https://github.com/jrimmer/bezgelor/issues/187)), [#188](https://github.com/jrimmer/bezgelor/issues/188) to [#190](https://github.com/jrimmer/bezgelor/issues/190). |
| Warplots | 0 | Not built; only a hand-written plug list exists. | [master plan](../plans/2026-10-10-master-plan.md), [guesses](wildstar-delta.md#warplots-and-arenas) | Built after the levelling and group content (master plan, Tier 5). |

## Zones

A zone's rating says whether a character can level through it. The numbers below are measured, not judged: each zone's quests, creatures, headless runs and agreement with retail sources, regenerated by `python3 -I tools/community/fidelity_map.py`. Instances inside a zone are rated separately (next section).

The client also has quests in places this table leaves out: about 1,600 Quest2 rows name no zone, and others belong to instances, housing, test areas and Murkmire (178 quests; we have not found evidence that it was open in the final game). Tell us if it was.

<!-- zones:begin (generated by tools/community/fidelity_map.py) -->

This section is generated by `python3 -I tools/community/fidelity_map.py` from the data files, the [ground-truth reconciliation](ground-truth-reconciliation.md) and the newest day-one reports in [test-reports](test-reports/README.md). The level and the text of each row are kept by hand in the script; the script refuses a level that differs from the one the numbers give (see "How ratings change").

Day-one runs used (2026-10-13): [engineer](test-reports/day-one-engineer-strict-2026-10-13-waveb-strict-2h.md), [esper](test-reports/day-one-esper-strict-2026-10-13-waveb-strict-2h.md), [medic](test-reports/day-one-medic-strict-2026-10-13-waveb-strict-2h.md), [spellslinger](test-reports/day-one-spellslinger-strict-2026-10-13-waveb-strict-2h.md), [stalker](test-reports/day-one-stalker-strict-2026-10-13-waveb-strict-2h.md), [warrior](test-reports/day-one-warrior-strict-2026-10-13-waveb-strict-2h.md).

### Zone ratings

| Zone | Level | Why | Evidence | What it takes to reach the next level |
|---|---|---|---|---|
| **Northern Wilds** (starting zone, 3 to 5, Exile) | 1+ | Six headless characters played it start to finish over the real protocol; one quest (Shellshock!) still stops. Quest facts agree with the archive, creature health with the retail captures, vendors with an archived page sell that list. | [numbers](#zone-measurements), [day one](test-reports/day-one-engineer-strict-2026-10-13-waveb-strict-2h.md), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | Shellshock! fixed ([#178](https://github.com/jrimmer/bezgelor/issues/178)); quest rewards from the archive ([#239](https://github.com/jrimmer/bezgelor/issues/239)). How to help: the client tests [#109](https://github.com/jrimmer/bezgelor/issues/109) and [#142](https://github.com/jrimmer/bezgelor/issues/142). |
| **Algoroc** (levelling zone, 6 to 12, Exile) | 1+ | The day-one runs levelled through it from 6 to 13 on its quests (55 completed); 10 quests they took still stop. Quest facts agree with the archive, creature health with the retail captures, vendors with an archived page sell that list. | [numbers](#zone-measurements), [day one](test-reports/day-one-engineer-strict-2026-10-13-waveb-strict-2h.md), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | The stopped quests fixed ([#178](https://github.com/jrimmer/bezgelor/issues/178)); then reward lists ([#239](https://github.com/jrimmer/bezgelor/issues/239)) and drops ([#233](https://github.com/jrimmer/bezgelor/issues/233)) from the archive. |
| **Celestion** (levelling zone, 6 to 12, Exile) | 1+ | The day-one runs levelled through it from 6 to 13 on its quests (50 completed); 7 quests they took still stop. Quest facts agree with the archive, creature health with the retail captures, vendors with an archived page sell that list. | [numbers](#zone-measurements), [day one](test-reports/day-one-engineer-strict-2026-10-13-waveb-strict-2h.md), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | The stopped quests and the Support Training rooms ([#178](https://github.com/jrimmer/bezgelor/issues/178), [#158](https://github.com/jrimmer/bezgelor/issues/158)); then reward lists ([#239](https://github.com/jrimmer/bezgelor/issues/239)) and drops ([#233](https://github.com/jrimmer/bezgelor/issues/233)) from the archive. |
| **Everstar Grove** (starting zone, 3 to 5, Exile) | 0+ | Creatures and quests are in (retail captures); no headless or human playthrough yet. | [numbers](#zone-measurements), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | A day-one run that starts as an Aurin ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Crimson Isle** (starting zone, 3 to 5, Dominion) | 0+ | Creatures and quests are in (retail captures); the day-one bot only plays Exile so far. | [numbers](#zone-measurements), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | A Dominion day-one run ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Levian Bay** (starting zone, 3 to 5, Dominion) | 0+ | Creatures and quests are in (retail captures); the day-one bot only plays Exile so far. | [numbers](#zone-measurements), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | A Dominion day-one run ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Deradune** (levelling zone, 6 to 13, Dominion) | 0+ | Creatures are captured and two public events run here; no Dominion playthrough yet. | [numbers](#zone-measurements), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | A Dominion day-one run ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Ellevar** (levelling zone, 6 to 12, Dominion) | 0+ | Creatures are captured and one public event runs here; no Dominion playthrough yet. | [numbers](#zone-measurements), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | A Dominion day-one run ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Galeras** (levelling zone, 14 to 21, Exile) | 0+ | Partly played: the runs that reached level 14 completed 32 of its quests, up to level 18, and 5 stopped. Creature health agrees with the retail captures. | [numbers](#zone-measurements), [day one](test-reports/day-one-engineer-strict-2026-10-13-waveb-strict-2h.md), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | A levelling run through to 21 ([#308](https://github.com/jrimmer/bezgelor/issues/308)) and the stopped quests ([#178](https://github.com/jrimmer/bezgelor/issues/178)). |
| **Auroria** (levelling zone, 15 to 21, Dominion) | 0+ | Creatures and quests are in; no character has levelled this far in a test. | [numbers](#zone-measurements), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | A levelling run past 15 ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Whitevale** (levelling zone, 15 to 28, both) | 0+ | Creatures and quests are in; no character has levelled this far in a test. | [numbers](#zone-measurements), [day one](test-reports/day-one-engineer-strict-2026-10-13-waveb-strict-2h.md), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | A levelling run past 15 ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Farside** (levelling zone, 25 to 34, both) | 0 | The client has its 270 quests, but there is no spawn data: only the Mechathorn world boss is placed. | [numbers](#zone-measurements), [events](wildstar-delta.md#public-events) | Spawns for Farside: no retail capture survives, so they would have to be derived from the client tables ([#309](https://github.com/jrimmer/bezgelor/issues/309)). |
| **Wilderrun** (levelling zone, 25 to 40, both) | 0+ | Creatures and quests are in; no character has levelled this far in a test. | [numbers](#zone-measurements), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | A levelling run past 15 ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Malgrave** (levelling zone, 35 to 45, both) | 0+ | Creatures and quests are in; no character has levelled this far in a test. | [numbers](#zone-measurements), [archive](ground-truth-reconciliation.md) | A levelling run past 15 ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Grimvault** (levelling zone: Western and Southern Grimvault, Blighthaven, the Defile, 45 to 50, both) | 0+ | Creatures and quests are in; no character has levelled this far in a test. | [numbers](#zone-measurements), [archive](ground-truth-reconciliation.md), [events](wildstar-delta.md#public-events) | A levelling run past 15 ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Northern Wastes** (level 50 zone, level 50, both) | 0 | The client has its quests (under its own branch of the zone tree); there is no spawn data. | [numbers](#zone-measurements) | Spawns derived from the client tables ([#309](https://github.com/jrimmer/bezgelor/issues/309)). |
| **Crimson Badlands** (level 50 zone, level 50, both) | 0 | The client has its quests (under its own branch of the zone tree); there is no spawn data. | [numbers](#zone-measurements) | Spawns derived from the client tables ([#309](https://github.com/jrimmer/bezgelor/issues/309)). |
| **Star-Comm Basin** (level 50 zone, level 50, both) | 0 | The client has its quests; there is no spawn data. | [numbers](#zone-measurements) | Spawns derived from the client tables ([#309](https://github.com/jrimmer/bezgelor/issues/309)). |
| **Arcterra** (level 50 zone, level 50, both) | 0 | The client has its quests and public events; there is no spawn data. | [numbers](#zone-measurements), [events](wildstar-delta.md#public-events) | Spawns derived from the client tables ([#309](https://github.com/jrimmer/bezgelor/issues/309)). |
| **Thayd** (Exile capital, 10 to 50, Exile) | 0+ | Captured vendors, trainers and services stand where they did; the runs completed 7 capital quests, most were not tried. | [numbers](#zone-measurements), [day one](test-reports/day-one-engineer-strict-2026-10-13-waveb-strict-2h.md), [archive](ground-truth-reconciliation.md) | A run through the capital quests ([#308](https://github.com/jrimmer/bezgelor/issues/308)). |
| **Illium** (Dominion capital, 10 to 50, Dominion) | 0+ | Captured vendors, trainers and services stand where they did; the capital quests have not been played through. | [numbers](#zone-measurements), [archive](ground-truth-reconciliation.md) | A run through the capital quests. |

### Zone measurements

* **Quests**: rows of the client's Quest2 table in the zone (every faction and type).
* **Creatures**: spawns from the retail captures of the NexusForever world database, plus the creatures we place ourselves for quests whose targets were never captured (designed).
* **Day one**: quests the newest headless runs completed, quests they took and could not finish, and the level of the highest quest completed (the zone's level range is in the first table: the 10th to 90th percentile of its quest levels).
* **Quest facts**: quests whose level, minimum level, giver, experience and credits agree with the archived quest page, of those with a page; **rewards** is the same for the reward items.
* **Health**: creatures whose maximum health equals the retail capture (within 1.5%).
* **Vendors**: vendors whose stock matches the archived vendor page, of those with a page.
* **Events**: open-world public events the server runs, of the client's open-world event rows in the zone.

| Zone | Quests | Creatures (designed) | Day one: done / stuck (top level) | Quest facts | Rewards | Health | Vendors | Events | Level |
|---|---:|---|---|---|---|---|---|---|---|
| Northern Wilds | 33 | 701 (7) | 18 / 1 (5) | 21 of 21 (100%) | 3 of 8 (38%) | 103 of 104 (99%) | 1 of 1 (100%) | 1 of 1 | 1+ |
| Algoroc | 168 | 3358 (45) | 55 / 10 (13) | 136 of 139 (98%) | 18 of 35 (51%) | 497 of 501 (99%) | 14 of 14 (100%) | 2 of 6 | 1+ |
| Celestion | 179 | 5383 (45) | 50 / 7 (13) | 144 of 147 (98%) | 18 of 32 (56%) | 552 of 557 (99%) | 17 of 17 (100%) | 1 of 5 | 1+ |
| Everstar Grove | 31 | 1207 (0) | 0 / 0 (—) | 23 of 23 (100%) | 3 of 8 (38%) | 144 of 146 (99%) | 2 of 2 (100%) | 1 of 1 | 0+ |
| Crimson Isle | 37 | 1001 (0) | 0 / 0 (—) | 26 of 26 (100%) | 3 of 10 (30%) | 98 of 98 (100%) | 1 of 1 (100%) | 1 of 1 | 0+ |
| Levian Bay | 37 | 1383 (0) | 0 / 0 (—) | 28 of 28 (100%) | 3 of 9 (33%) | 117 of 117 (100%) | 3 of 3 (100%) | 1 of 1 | 0+ |
| Deradune | 190 | 4442 (0) | 0 / 0 (—) | — | — | 518 of 519 (100%) | 12 of 12 (100%) | 4 of 7 | 0+ |
| Ellevar | 168 | 4373 (0) | 0 / 0 (—) | — | — | 358 of 361 (99%) | 13 of 13 (100%) | 2 of 7 | 0+ |
| Galeras | 168 | 5134 (22) | 32 / 5 (18) | — | — | 601 of 616 (98%) | 10 of 10 (100%) | 1 of 6 | 0+ |
| Auroria | 198 | 5502 (0) | 0 / 0 (—) | — | — | 641 of 648 (99%) | 20 of 20 (100%) | 1 of 7 | 0+ |
| Whitevale | 314 | 7262 (0) | 0 / 1 (—) | 270 of 270 (100%) | 44 of 54 (81%) | 730 of 733 (100%) | 30 of 30 (100%) | 1 of 7 | 0+ |
| Farside | 270 | 0 (0) | 0 / 0 (—) | — | — | — | — | 1 of 4 | 0 |
| Wilderrun | 223 | 4861 (0) | 0 / 0 (—) | — | — | 534 of 553 (97%) | 16 of 16 (100%) | 1 of 4 | 0+ |
| Malgrave | 218 | 7819 (0) | 0 / 0 (—) | — | — | 611 of 620 (99%) | 17 of 17 (100%) | 0 of 14 | 0+ |
| Grimvault | 366 | 11630 (0) | 0 / 0 (—) | — | — | 1050 of 1075 (98%) | 3 of 3 (100%) | 2 of 20 | 0+ |
| Northern Wastes | 42 | 0 (0) | 0 / 0 (—) | — | — | — | — | 0 of 0 | 0 |
| Crimson Badlands | 44 | 0 (0) | 0 / 0 (—) | — | — | — | — | 0 of 1 | 0 |
| Star-Comm Basin | 19 | 0 (0) | 0 / 0 (—) | — | — | — | — | 0 of 3 | 0 |
| Arcterra | 63 | 0 (0) | 0 / 0 (—) | — | — | — | — | 1 of 16 | 0 |
| Thayd | 145 | 1768 (20) | 7 / 1 (14) | — | — | 383 of 384 (100%) | 43 of 43 (100%) | 0 of 2 | 0+ |
| Illium | 144 | 1211 (0) | 0 / 0 (—) | — | — | 310 of 313 (99%) | 44 of 44 (100%) | 0 of 2 | 0+ |

"Level" is the level these numbers give by the rules in "How ratings change"; the rating in the first table must equal it.

<!-- zones:end -->

## Instances

<!-- instances:begin (generated by tools/community/fidelity_map.py) -->

These are the levels of [the instance page](instance-testing.md), copied by `tools/community/fidelity_map.py` from `tools/community/instance_results.py`; they are not re-rated here. For an instance, Level 3 means **tuned**: timings, health and damage balanced with the encounter simulator and checked against the guides and archived boss numbers. The client tests are how you can help check them in play.

| Instance | Level (instance page) | Client test |
|---|---|---|
| Protogames Academy (dungeon, level 10) | 2 | [#223](https://github.com/jrimmer/bezgelor/issues/223) |
| Ruins of Kel Voreth (dungeon, level 25) | 2 | [#177](https://github.com/jrimmer/bezgelor/issues/177) |
| Sanctuary of the Swordmaiden (dungeon, level 40) | 2 | [#201](https://github.com/jrimmer/bezgelor/issues/201) |
| Skullcano (dungeon, level 35) | 2 | [#202](https://github.com/jrimmer/bezgelor/issues/202) |
| Stormtalon's Lair (dungeon, level 20) | 3 | [#179](https://github.com/jrimmer/bezgelor/issues/179) |
| Ultimate Protogames (dungeon, level 50) | 2 | [#246](https://github.com/jrimmer/bezgelor/issues/246) |
| Crimelords of Whitevale (adventure, level 40) | 2 | [#262](https://github.com/jrimmer/bezgelor/issues/262) |
| The Bay of Betrayal (adventure, level 50) | 2 | [#339](https://github.com/jrimmer/bezgelor/issues/339) |
| The Hycrest Insurrection (adventure, level 15, Exile) | 2 | [#268](https://github.com/jrimmer/bezgelor/issues/268) |
| The Malgrave Trail (adventure, level 45) | 2 | [#281](https://github.com/jrimmer/bezgelor/issues/281) |
| The Siege of Tempest Refuge (adventure, level 30) | 2 | [#295](https://github.com/jrimmer/bezgelor/issues/295) |
| War of the Wilds (adventure, level 25) | 2 | [#319](https://github.com/jrimmer/bezgelor/issues/319) |
| Deep Space Exploration (expedition, level 33) | 1 | [#362](https://github.com/jrimmer/bezgelor/issues/362) |
| Evil from the Ether (expedition, level 20 to 26) | 1 to 2 | [#167](https://github.com/jrimmer/bezgelor/issues/167) |
| Infestation (expedition, level 19) | 2 | [#362](https://github.com/jrimmer/bezgelor/issues/362) |
| Outpost M-13 (expedition, level 12 and up) | 1 to 2 | [#167](https://github.com/jrimmer/bezgelor/issues/167) |
| Rage Logic (expedition, level 27) | 1 | [#362](https://github.com/jrimmer/bezgelor/issues/362) |
| Space Madness (expedition, level 31) | 1+ | [#362](https://github.com/jrimmer/bezgelor/issues/362) |
| The Gauntlet (expedition, level 41) | 1 | [#362](https://github.com/jrimmer/bezgelor/issues/362) |
| They Came from Fragment Zero! (expedition, level 6) | 2 | [#362](https://github.com/jrimmer/bezgelor/issues/362) |
| Datascape (raid, level 50, 20 players) | 2 | [#261](https://github.com/jrimmer/bezgelor/issues/261) |
| Genetic Archives (raid, level 50, 20 players) | 2 | [#241](https://github.com/jrimmer/bezgelor/issues/241) |
| Initialization Core Y-83 (raid, level 50, 20 players) | 3 | [#352](https://github.com/jrimmer/bezgelor/issues/352) |
| Redmoon Terror (raid, level 50, 20 players) | 2 | [#333](https://github.com/jrimmer/bezgelor/issues/333) |
| Dreamspore (world boss, level 50) | 2 | [#279](https://github.com/jrimmer/bezgelor/issues/279) |
| Gargantua (world boss, level 50) | 2 | [#288](https://github.com/jrimmer/bezgelor/issues/288) |
| Grendelus the Guardian (world boss, level 50) | 2 | [#288](https://github.com/jrimmer/bezgelor/issues/288) |
| King Honeygrave (world boss, level 50) | 2 | [#288](https://github.com/jrimmer/bezgelor/issues/288) |
| King Plush (world boss, level 50) | 2 | [#304](https://github.com/jrimmer/bezgelor/issues/304) |
| Kraggar the Earth-Render (world boss, level 50) | 3 | [#184](https://github.com/jrimmer/bezgelor/issues/184) |
| Mechathorn (world boss, level 50) | 2 | [#288](https://github.com/jrimmer/bezgelor/issues/288) |
| Metal Maw (world boss, level 50) | 2 | [#279](https://github.com/jrimmer/bezgelor/issues/279) |
| Metal Maw Prime (world boss, level 50) | 2 | [#279](https://github.com/jrimmer/bezgelor/issues/279) |
| Scorchwing (world boss, level 50) | 2 | [#279](https://github.com/jrimmer/bezgelor/issues/279) |
| Sulak the Xenophage (world boss, level 50) | 2 | [#304](https://github.com/jrimmer/bezgelor/issues/304) |
| Tower-Engineer Renhakul (world boss, level 50) | 2 | [#304](https://github.com/jrimmer/bezgelor/issues/304) |
| Zoetic (world boss, level 50) | 2 | [#304](https://github.com/jrimmer/bezgelor/issues/304) |

<!-- instances:end -->

The instance page does not list everything yet. From the [master plan](../plans/2026-10-10-master-plan.md): the Genetic Archives raid is Level 1 throughout, with all six bosses at Level 2 and four at Level 3 ([#241](https://github.com/jrimmer/bezgelor/issues/241)); Gargantua, Grendelus, King Honeygrave and Mechathorn are Level 2 ([#288](https://github.com/jrimmer/bezgelor/issues/288)); King Plush, Zoetic, Tower-Engineer Renhakul and Sulak the Xenophage have a Level 2 client test open ([#304](https://github.com/jrimmer/bezgelor/issues/304)) and are listed on the instance page as researched only.

## How ratings change

* **Only evidence moves a rating.** A new headless run, a fix with its test, a differential against the client's code, a harvested retail fact, or a finding from a client test. A rating that turns out too high is lowered, and the row says why.
* **Zone ratings are checked by the script.** It works out the level each zone's numbers give, and refuses any other rating:
  * no creature spawns: **0**;
  * no headless or human run that completed quests up to the zone's top level band, or one that finished fewer than 80% of the quests it took: **0+**;
  * otherwise **1**, and **1+** when 95% of its archived quest pages and of its creatures' retail captures agree with our data;
  * **2** needs, in addition, vendor stock that matches the archive (80% of the vendors with a page) and no quest that stops;
  * **2+** when, in addition, its quest rewards agree with the archive (95%) or the headless runs had every packet checked by the client's parser, and **3** when both hold.
* **System ratings are kept by hand.** They are reviewed when a feature merges or an audit, registry or ground-truth report changes; the master plan's status section links here.
* **Regenerating.** `python3 -I tools/community/fidelity_map.py` rewrites the generated sections; `--check` exits with an error when the page is stale or a rating differs from what its numbers give.

**How to help.** If you played WildStar, the most useful thing you can do is play a zone or a system on our server and tell us what is different: the `client-test` issue for it has the exact steps. If you remember or recorded how something was (a vendor's stock, a holdout's waves, a creature's abilities), [the ground truth page](ground-truth.md) says what we can use. A screenshot, a video timestamp or a patch note is enough.
