# Coverage audit: quests, path missions and quest items (levels 1-15)

Static audit, generated 2026-10-16 (schema `bezgelor.coverage_audit.v1`). Nothing here ran a server: every quest
objective, path mission and quest item in scope was checked against the server's code paths and the
game data. A quest is **blocked** when a player cannot complete it through this server as it stands,
**at risk** when the mechanism exists but something it relies on is missing or unproven (a spell effect
type with no handler), and **ok** otherwise. This is a worklist, not a verdict: the dynamic sweep
(`coverage-sweep-*`) plays the quests that pass.

Scope: 13 zones, quests up to level 15 (no tradeskill,
repeatable or contract quests), both factions. Zones are listed in
`BezgelorWorld.Sweep.Scope.zones/0`.

## Headline

| | Count |
|---|---|
| Quests in scope | 810 (1392 objectives) |
| Blocked | 161 (20%) |
| At risk | 92 (11%) |
| Ok | 557 (69%) |
| Path missions | 464, 11 blocked |
| Quest items | 14 (11 with a use spell), 0 blocked, 1 at risk |

## Top reasons

Ranked by the number of quests (plus missions, items) they affect; blocking reasons first.

| Reason | Severity | Quests | Missions | Items | Example |
|---|---|---|---|---|---|
| `giver_no_spawn` | blocked | 71 | 0 | 0 | givers 46505 (Avra Darkos) have no spawn |
| `accept_prereq_unhandled` | blocked | 40 | 0 | 0 | quest accept prerequisite 1960 uses prerequisite types 26 that the evaluator cannot evaluate |
| `receiver_no_spawn` | blocked | 29 | 0 | 0 | receivers 71088 (Explorer Wennie) have no spawn |
| `item_start_unhandled` | blocked | 28 | 0 | 0 | the quest is started by item 7099 (Frostbite's Frozen Skull) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| `target_no_spawn: activate` | blocked | 18 | 0 | 0 | activate targets 74759 (Dominion Enemies: Aurin), 74760 (Dominion Enemies: Humans), 74761 (Dominion Enemies: Granok) and 5 more have no spawn |
| `accept_prereq_unsatisfiable` | blocked | 15 | 0 | 0 | quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired |
| `no_giver` | blocked | 12 | 0 | 0 | no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it |
| `path_no_spawn` | blocked | 0 | 11 | 0 | targets 53484 (Dead Explorer), 53504 (Dead Explorer), 53505 (Dead Explorer) and 1 more have no spawn |
| `activate_prereq_unhandled` | blocked | 8 | 0 | 0 | activation prerequisites of 24298 (Exile Anti-Air Cannon) use unhandled prerequisite types 102 |
| `target_no_spawn: talk` | blocked | 7 | 0 | 0 | talk targets 47749 (Commander Durek) have no spawn |
| `no_rule: ActivateEntity` | blocked | 5 | 0 | 0 | no ObjectiveRules / handler rule for ActivateEntity (type 5), data 0, TargetGroup 0; location objective without a map marker |
| `no_rule: KillTargetGroups` | blocked | 2 | 0 | 0 | no ObjectiveRules / handler rule for KillTargetGroups (type 8), data 7804, TargetGroup 2278; it names no creature (no data, empty TargetGroup) |
| `no_rule: VirtualCollect` | blocked | 2 | 0 | 0 | no ObjectiveRules / handler rule for VirtualCollect (type 32), data 907, TargetGroup 0; objective type 32, data 907, TargetGroup 0 |
| `target_no_spawn: kill` | blocked | 2 | 0 | 0 | kill targets 9799 (Firewalker Jarrok) have no spawn |
| `no_rule: ActivateTargetGroup` | blocked | 1 | 0 | 0 | no ObjectiveRules / handler rule for ActivateTargetGroup (type 23), data 0, TargetGroup 0; it names no creature (no data, empty TargetGroup) |
| `no_rule: CollectItem` | blocked | 1 | 0 | 0 | no ObjectiveRules / handler rule for CollectItem (type 4), data 0, TargetGroup 0; CollectItem 0 without a TargetGroup (gathering, salvage or crafting) |
| `no_rule: SucceedCSI` | blocked | 1 | 0 | 0 | no ObjectiveRules / handler rule for SucceedCSI (type 12), data 0, TargetGroup 0; objective type 12, data 0, TargetGroup 0 |
| `activate_spell_unhandled_effect: SetBusy 0x6B` | at_risk | 37 | 0 | 0 | activate spells of 14124 (Imprisoned Survivor) have effect types no handler runs: SetBusy 0x6B |
| `target_too_few_spawns: activate` | at_risk | 34 | 0 | 0 | objective 21342 needs 11 activations of distinct units, but 73677 (Exile Allies: Aurin), 73678 (Exile Allies: Humans), 73679 (Exile Allies: Granok) and 5 more h |
| `activate_spell_unhandled_effect: RavelSignal 0x51` | at_risk | 27 | 0 | 0 | activate spells of 74772 (Departures Terminal: Crimson Isle), 74773 (Departures Terminal: Levian Bay) have effect types no handler runs: RavelSignal 0x51 |
| `activate_spell_unhandled_effect: DespawnUnit 0x61` | at_risk | 14 | 0 | 0 | activate spells of 45535 (Infected Alchemist), 45537 (Infected Alchemist) have effect types no handler runs: DespawnUnit 0x61, SetBusy 0x6B |
| `quest_ability_unhandled_effect: RavelSignal 0x51` | at_risk | 10 | 0 | 0 | quest ability spell 34448 (objective 10349) has effect types no handler runs: RavelSignal 0x51 |
| `activate_spell_unhandled_effect: FullScreenEffect 0x5F` | at_risk | 6 | 0 | 0 | activate spells of 73745 (Cryo Projector) have effect types no handler runs: FullScreenEffect 0x5F |
| `activate_spell_unhandled_effect: Disguise 0x1F` | at_risk | 2 | 0 | 0 | activate spells of 30920 (Aurin Transmorph Shroom) have effect types no handler runs: Disguise 0x1F |
| `quest_ability_unhandled_effect: DespawnUnit 0x61` | at_risk | 2 | 0 | 0 | quest ability spell 45764 (objective 15851) has effect types no handler runs: RavelSignal 0x51, DespawnUnit 0x61 |

## By zone

| Zone | Quests | Ok | At risk | Blocked | Path missions | Missions blocked |
|---|---|---|---|---|---|---|
| Tutorial (New Player Experience) | 10 | 3 | 7 | 0 | 0 | 0 |
| Northern Wilds | 36 | 20 | 2 | 14 | 13 | 0 |
| Everstar Grove | 36 | 19 | 4 | 13 | 13 | 0 |
| Crimson Isle | 37 | 22 | 3 | 12 | 14 | 0 |
| Levian Bay | 36 | 20 | 0 | 16 | 13 | 0 |
| Algoroc | 118 | 96 | 9 | 13 | 60 | 2 |
| Celestion | 130 | 87 | 26 | 17 | 59 | 0 |
| Deradune | 146 | 101 | 13 | 32 | 59 | 1 |
| Ellevar | 116 | 88 | 15 | 13 | 59 | 4 |
| Galeras (to level 15) | 56 | 41 | 6 | 9 | 79 | 1 |
| Auroria (to level 15) | 48 | 36 | 5 | 7 | 79 | 2 |
| Thayd | 23 | 14 | 1 | 8 | 8 | 1 |
| Illium | 18 | 10 | 1 | 7 | 8 | 0 |

## Per-quest table

| Quest | Title | Level | Zone | Faction | Objectives | Status | Reasons |
|---|---|---|---|---|---|---|---|
| 10519 | Servicing Circuitry | 2 | tutorial | E | 3 | ok | |
| 10520 | Deconstruct the Construct | 2 | tutorial | E | 5 | at_risk |activate spells of 73745 (Cryo Projector) have effect types no handler runs: FullScreenEffect 0x5F |
| 10522 | Servicing Circuitry | 2 | tutorial | D | 3 | ok | |
| 10523 | Deconstruct the Construct | 2 | tutorial | D | 5 | at_risk |activate spells of 73745 (Cryo Projector) have effect types no handler runs: FullScreenEffect 0x5F |
| 10525 | A Claim to Stake | 2 | tutorial | E | 6 | at_risk |activate spells of 73741 (Housing Projector) have effect types no handler runs: FullScreenEffect 0x5F |
| 10526 | A Claim to Stake | 2 | tutorial | D | 6 | at_risk |activate spells of 73741 (Housing Projector) have effect types no handler runs: FullScreenEffect 0x5F |
| 10540 | Lots in Store! | 2 | tutorial | E | 3 | at_risk |activate spells of 73743 (Mission Projector) have effect types no handler runs: FullScreenEffect 0x5F |
| 10541 | Lots in Store! | 2 | tutorial | D | 3 | at_risk |activate spells of 73743 (Mission Projector) have effect types no handler runs: FullScreenEffect 0x5F |
| 10528 | Bon Voyage | 3 | tutorial | E | 5 | ok |objective 21342 needs 11 activations of distinct units, but 73677 (Exile Allies: Aurin), 73678 (Exile Allies: Humans), 73679 (Exile Allies: Granok) and 5 more h |
| 10530 | Bon Voyage | 3 | tutorial | D | 5 | at_risk |activate spells of 74772 (Departures Terminal: Crimson Isle), 74773 (Departures Terminal: Levian Bay) have effect types no handler runs: RavelSignal 0x51; activ |
| 3479 | From the Wreckage | 3 | northern_wilds | E | 2 | blocked |quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired |
| 3480 | Reporting for Duty | 3 | northern_wilds | E | 2 | ok | |
| 3486 | Empowered Tower | 3 | northern_wilds | E | 2 | ok | |
| 3667 | The Tower | 3 | northern_wilds | E | 1 | ok | |
| 3689 | Body in the Snow | 3 | northern_wilds | E | 0 | ok | |
| 3895 | Frozen Trophy | 3 | northern_wilds | E | 0 | blocked |the quest is started by item 7099 (Frostbite's Frozen Skull) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 6759 | Base Drop | 3 | northern_wilds | E | 3 | blocked |givers 46505 (Avra Darkos) have no spawn; quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired; t |
| 6760 | Nexus, Ho! | 3 | northern_wilds | E | 4 | blocked |givers 47748 (Queen Myala Everstar) have no spawn; talk targets 62232 (Professor Rhoda Wellspring) have no spawn; activate targets 33710 (Departures Terminal: T |
| 8961 | Wreckage Refuge | 3 | northern_wilds | E | 0 | ok | |
| 9071 | Welcome to Northern Wilds | 3 | northern_wilds | E | 0 | blocked |quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired |
| 9112 | Welcome to Northern Wilds | 3 | northern_wilds | E | 0 | ok | |
| 9116 | Welcome to Northern Wilds | 3 | northern_wilds | E | 0 | ok | |
| 9125 | Welcome to Northern Wilds | 3 | northern_wilds | E | 0 | blocked |quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired |
| 10065 | Explorers Union | 3 | northern_wilds | E | 0 | blocked |givers 71088 (Explorer Wennie) have no spawn; receivers 71088 (Explorer Wennie) have no spawn; quest accept prerequisite 1960 uses prerequisite types 26 that th |
| 10066 | Exile Academy of Science | 3 | northern_wilds | E | 0 | blocked |givers 71086 (Scientist Mikael) have no spawn; receivers 71086 (Scientist Mikael) have no spawn; quest accept prerequisite 1960 uses prerequisite types 26 that  |
| 10067 | The Pioneering League | 3 | northern_wilds | E | 0 | blocked |givers 71085 (Settler Vales) have no spawn; receivers 71085 (Settler Vales) have no spawn; quest accept prerequisite 1960 uses prerequisite types 26 that the ev |
| 10068 | Free Companies of Nexus | 3 | northern_wilds | E | 0 | blocked |quest accept prerequisite 1960 uses prerequisite types 26 that the evaluator cannot evaluate |
| 10100 | Treasures within Treasures | 3 | northern_wilds | E | 0 | blocked |quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired |
| 10101 | Treasures within Treasures | 3 | northern_wilds | E | 0 | blocked |quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired |
| 10138 | Stormy Weather | 3 | northern_wilds | E | 0 | ok | |
| 3668 | Indigenous Intelligence | 4 | northern_wilds | E | 3 | at_risk |pushed item 6912 (Datachron Tracking Program) has count 0 in Quest2; Quest.ItemRewards gives nothing for a count below 1; objective 4745 needs 5 activations of  |
| 3671 | Setting Up Camp | 4 | northern_wilds | E | 0 | ok | |
| 3673 | Contact with Thayd | 4 | northern_wilds | E | 5 | ok | |
| 3712 | Final Farewell | 4 | northern_wilds | E | 0 | ok | |
| 3741 | Scattered Supplies | 4 | northern_wilds | E | 1 | ok | |
| 3783 | Off with Her Head! | 4 | northern_wilds | E | 0 | blocked |the quest is started by item 6954 (Xenobreeder's Head) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 3797 | Securing the Area | 4 | northern_wilds | E | 1 | ok | |
| 3886 | Fiery Distraction | 4 | northern_wilds | E | 2 | ok | |
| 4526 | Spatial Anomaly | 4 | northern_wilds | E | 2 | ok | |
| 8944 | Ability Training 101 | 4 | northern_wilds | E | 0 | blocked |givers 54658 (M.A.C.) have no spawn; receivers 54658 (M.A.C.), 54659 (M.A.C.) have no spawn; quest accept prerequisite 6232 is made of level conditions that no  |
| 8960 | Finding the Primal Disruptor | 4 | northern_wilds | E | 0 | ok | |
| 3487 | Shellshock! | 5 | northern_wilds | E | 3 | ok | |
| 3670 | Calm Before the Storm | 5 | northern_wilds | E | 0 | ok | |
| 3781 | Captives of the Dominion | 5 | northern_wilds | E | 1 | at_risk |activate spells of 12537 (Captive Exile Soldier), 21015 (Captive Exile Soldier), 21016 (Captive Exile Soldier) have effect types no handler runs: SetBusy 0x6B |
| 3963 | More Important Than Revenge | 5 | northern_wilds | E | 1 | ok | |
| 8962 | A Banner Day | 5 | northern_wilds | E | 0 | ok | |
| 6296 | Nature's Uprising | 3 | everstar_grove | E | 3 | at_risk |activate spells of 27768 (Bramble Trap) have effect types no handler runs: SetBusy 0x6B |
| 6297 | Combating the Contagion | 3 | everstar_grove | E | 2 | blocked |quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired; objective 9666 needs 4 activations of disti |
| 6298 | Living Batteries | 3 | everstar_grove | E | 1 | ok | |
| 6301 | Root Resuscitation | 3 | everstar_grove | E | 2 | ok | |
| 6302 | Waking Elderoot | 3 | everstar_grove | E | 2 | ok | |
| 6438 | The Serum is the Life | 3 | everstar_grove | E | 3 | blocked |quest accept prerequisite 14313 uses prerequisite types 26 that the evaluator cannot evaluate |
| 6761 | Everstar Grove | 3 | everstar_grove | E | 3 | blocked |givers 46505 (Avra Darkos) have no spawn; quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired; t |
| 6762 | The Ravenous Grove | 3 | everstar_grove | E | 3 | blocked |givers 46505 (Avra Darkos) have no spawn; quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired; t |
| 7499 | The Arboretum | 3 | everstar_grove | E | 4 | ok | |
| 8804 | The Arboretum | 3 | everstar_grove | E | 4 | ok | |
| 8970 | Perils of Alchemy | 3 | everstar_grove | E | 0 | ok | |
| 8978 | Trampled Under Hoof | 3 | everstar_grove | E | 0 | ok | |
| 9072 | Welcome to Everstar Grove | 3 | everstar_grove | E | 0 | blocked |quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired |
| 9113 | Welcome to Everstar Grove | 3 | everstar_grove | E | 0 | ok | |
| 9115 | Welcome to Everstar Grove | 3 | everstar_grove | E | 0 | blocked |quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired |
| 9124 | Welcome to Everstar Grove | 3 | everstar_grove | E | 0 | blocked |quest accept prerequisite 4106 is made of level conditions that no level 1-15 character meets: the quest is retired |
| 10075 | Explorers Union | 3 | everstar_grove | E | 0 | blocked |givers 71088 (Explorer Wennie) have no spawn; receivers 71088 (Explorer Wennie) have no spawn; quest accept prerequisite 15514 uses prerequisite types 26 that t |
| 10076 | Exile Academy of Science | 3 | everstar_grove | E | 0 | blocked |givers 71086 (Scientist Mikael) have no spawn; receivers 71086 (Scientist Mikael) have no spawn; quest accept prerequisite 15514 uses prerequisite types 26 that |
| 10077 | The Pioneering League | 3 | everstar_grove | E | 0 | blocked |givers 71085 (Settler Vales) have no spawn; receivers 71085 (Settler Vales) have no spawn; quest accept prerequisite 15514 uses prerequisite types 26 that the e |
| 10078 | Free Companies of Nexus | 3 | everstar_grove | E | 0 | blocked |quest accept prerequisite 15514 uses prerequisite types 26 that the evaluator cannot evaluate |
| 10137 | Crazy Experiments | 3 | everstar_grove | E | 0 | ok | |
| 6303 | A Plagued Forest | 4 | everstar_grove | E | 1 | ok | |
| 6304 | Save the Keepers | 4 | everstar_grove | E | 1 | at_risk |activate spells of 28092 (Livingroot Keeper) have effect types no handler runs: DespawnUnit 0x61, SetBusy 0x6B |
| 6305 | Queen of the Blight | 4 | everstar_grove | E | 2 | ok | |
| 6306 | Mender Bender | 4 | everstar_grove | E | 3 | at_risk |activate spells of 36125 (Livingroot Mender) have effect types no handler runs: RavelSignal 0x51; activate spells of 36124 (Livingroot Mender) have effect types |
| 6308 | Replanting Campaign | 4 | everstar_grove | E | 1 | blocked |activate targets 46004 (Fertile Ground) have no spawn |
| 6309 | A Lurking Threat | 4 | everstar_grove | E | 0 | blocked |the quest is started by item 15961 (Barkblight Horror's Skull) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 7540 | Elderoot's Request | 4 | everstar_grove | E | 2 | ok | |
| 8784 | Everything You Ever Wanted to Know | 4 | everstar_grove | E | 1 | ok | |
| 6310 | Arwick's Revenge | 5 | everstar_grove | E | 1 | ok | |
| 6311 | No Escape | 5 | everstar_grove | E | 1 | ok | |
| 6312 | Dominion's Demise | 5 | everstar_grove | E | 1 | ok | |
| 6335 | Taking the Offensive | 5 | everstar_grove | E | 0 | ok | |
| 7539 | By the Throat | 5 | everstar_grove | E | 2 | at_risk |activate spells of 36248 (Firestorm Assault Deforester) have effect types no handler runs: RavelSignal 0x51 |
| 8977 | For the Glory of the Dominion | 5 | everstar_grove | E | 0 | ok | |
| 6844 | The Path to Celestion | 6 | everstar_grove | E | 1 | ok | |
| 5573 | Powering Down | 3 | crimson_isle | D | 3 | ok | |
| 5575 | Seizing Power | 3 | crimson_isle | D | 3 | ok | |
| 5584 | Venomous Intent | 3 | crimson_isle | D | 2 | at_risk |activate spells of 24215 (Trapped Assistant) have effect types no handler runs: DespawnUnit 0x61, SetBusy 0x6B |
| 5593 | Mind the Mines, Scrap the Scrab | 3 | crimson_isle | D | 2 | at_risk |activate spells of 24251 (Exile Mine) have effect types no handler runs: SetBusy 0x6B |
| 5595 | Blood in the Sand | 3 | crimson_isle | D | 2 | at_risk |activate spells of 24251 (Exile Mine) have effect types no handler runs: SetBusy 0x6B |
| 5596 | Ordnance Recovery | 3 | crimson_isle | D | 2 | ok | |
| 5684 | Spatial Anomaly  | 3 | crimson_isle | D | 1 | ok | |
| 5814 | Forward March | 3 | crimson_isle | D | 0 | ok | |
| 7036 | Introduction to the Zax | 3 | crimson_isle | D | 0 | ok | |
| 8117 | Supply Drop | 3 | crimson_isle | D | 0 | blocked |givers 25202 (Air Drop Crate) have no spawn; receivers 25202 (Air Drop Crate) have no spawn |
| 8855 | Stasis, Interrupted | 3 | crimson_isle | D | 2 | ok | |
| 8856 | Stasis, Interrupted | 3 | crimson_isle | D | 2 | ok | |
| 8973 | Look What the Eldan Dregged In | 3 | crimson_isle | D | 0 | ok | |
| 8976 | Death Before Dishonor | 3 | crimson_isle | D | 0 | ok | |
| 8980 | Don't Anger the Zax | 3 | crimson_isle | D | 0 | ok | |
| 9127 | Welcome to Crimson Isle | 3 | crimson_isle | D | 0 | ok | |
| 9131 | Welcome to Crimson Isle | 3 | crimson_isle | D | 0 | blocked |givers 53656 (Agent Infivan) have no spawn |
| 9132 | Welcome to Crimson Isle | 3 | crimson_isle | D | 0 | blocked |givers 53715 (Engineer Zric) have no spawn |
| 9134 | Welcome to Crimson Isle | 3 | crimson_isle | D | 0 | blocked |givers 53725 (Scout Naharra) have no spawn |
| 10083 | The Dominion Legions | 3 | crimson_isle | D | 0 | blocked |quest accept prerequisite 8035 uses prerequisite types 26 that the evaluator cannot evaluate |
| 10084 | The Royal Collegium | 3 | crimson_isle | D | 0 | blocked |givers 71137 (Scientist Trinix) have no spawn; receivers 71137 (Scientist Trinix) have no spawn; quest accept prerequisite 8035 uses prerequisite types 26 that  |
| 10085 | The Exploration Society | 3 | crimson_isle | D | 0 | blocked |givers 71138 (Explorer Grubozz) have no spawn; receivers 71138 (Explorer Grubozz) have no spawn; quest accept prerequisite 8035 uses prerequisite types 26 that  |
| 10086 | The Settlement Authority | 3 | crimson_isle | D | 0 | blocked |givers 71139 (Settler Decima) have no spawn; receivers 71139 (Settler Decima) have no spawn; quest accept prerequisite 8035 uses prerequisite types 26 that the  |
| 10139 | The Eldan Enigma | 3 | crimson_isle | D | 0 | ok | |
| 5582 | Data Grab | 4 | crimson_isle | D | 1 | ok | |
| 5597 | Dregs and Thieves | 4 | crimson_isle | D | 1 | ok | |
| 5604 | Tactical Demolitions  | 4 | crimson_isle | D | 2 | blocked |activation prerequisites of 24298 (Exile Anti-Air Cannon) use unhandled prerequisite types 102; activate spells of 24298 (Exile Anti-Air Cannon) have effect typ |
| 5609 | Fire and Brimstone | 4 | crimson_isle | D | 2 | ok | |
| 5610 | Dreg Mutations | 4 | crimson_isle | D | 0 | blocked |the quest is started by item 14007 (Abomination's Skull) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 5713 | Search and Seizure | 4 | crimson_isle | D | 1 | ok | |
| 5728 | The Royal Maw | 4 | crimson_isle | D | 0 | blocked |the quest is started by item 14241 (Spider Queen's Mandibles{p:Spider Queen's Mandibles}) (Quest2.preq_item); no creature gives it and no code starts a quest fr |
| 6232 | It Smells Worse on the Inside | 4 | crimson_isle | D | 0 | ok | |
| 9166 | Ability Training 101 | 4 | crimson_isle | D | 0 | blocked |givers 54661 (M.A.C.) have no spawn; receivers 29068 (M.A.C.), 54661 (M.A.C.) have no spawn; quest accept prerequisite 6232 is made of level conditions that no  |
| 5580 | Enforced Radio Silence | 5 | crimson_isle | D | 1 | ok | |
| 5583 | Heavy Armor | 5 | crimson_isle | D | 2 | ok | |
| 5594 | Last Resistance | 5 | crimson_isle | D | 3 | ok | |
| 5623 | Moving Up | 5 | crimson_isle | D | 0 | ok | |
| 5855 | Lighting the Way | 3 | levian_bay | D | 2 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it |
| 5856 | Find Artemis Zin | 3 | levian_bay | D | 3 | ok | |
| 5857 | Eldan Insecurity | 3 | levian_bay | D | 2 | ok | |
| 5858 | Eldan Excavation | 3 | levian_bay | D | 1 | ok | |
| 5867 | Rerouting Power | 3 | levian_bay | D | 3 | ok | |
| 5868 | Enter the Station | 3 | levian_bay | D | 3 | ok | |
| 6142 | What Is Dead May Never Spy | 3 | levian_bay | D | 0 | ok | |
| 6171 | Stand and Deliver | 3 | levian_bay | D | 0 | ok | |
| 6780 | Lighting the Way | 3 | levian_bay | D | 2 | ok | |
| 6789 | Introduction to the Caretaker | 3 | levian_bay | D | 0 | ok | |
| 7057 | Ready for the Big Time | 3 | levian_bay | D | 6 | blocked |givers 52557 (Axis Pheydra) have no spawn; talk targets 51117 (Artemis Zin) have no spawn; talk targets 62234 (Chancellor Juro Takigurian) have no spawn; activa |
| 8963 | Eldan Transmitter  | 3 | levian_bay | D | 0 | ok | |
| 8967 | The Wealthy Bones | 3 | levian_bay | D | 0 | ok | |
| 9126 | Welcome to Levian Bay | 3 | levian_bay | D | 0 | ok | |
| 9130 | Welcome to Levian Bay | 3 | levian_bay | D | 0 | blocked |givers 53655 (Agent Infivan) have no spawn |
| 9133 | Welcome to Levian Bay | 3 | levian_bay | D | 0 | blocked |givers 53716 (Engineer Zric) have no spawn |
| 9135 | Welcome to Levian Bay | 3 | levian_bay | D | 0 | blocked |givers 53726 (Scout Naharra) have no spawn |
| 10087 | The Dominion Legions | 3 | levian_bay | D | 0 | blocked |quest accept prerequisite 15516 uses prerequisite types 26 that the evaluator cannot evaluate |
| 10088 | The Royal Collegium | 3 | levian_bay | D | 0 | blocked |givers 71137 (Scientist Trinix) have no spawn; receivers 71137 (Scientist Trinix) have no spawn; quest accept prerequisite 15516 uses prerequisite types 26 that |
| 10089 | The Exploration Society | 3 | levian_bay | D | 0 | blocked |givers 71138 (Explorer Grubozz) have no spawn; receivers 71138 (Explorer Grubozz) have no spawn; quest accept prerequisite 15516 uses prerequisite types 26 that |
| 10090 | The Settlement Authority | 3 | levian_bay | D | 0 | blocked |givers 71139 (Settler Decima) have no spawn; receivers 71139 (Settler Decima) have no spawn; quest accept prerequisite 15516 uses prerequisite types 26 that the |
| 10140 | The Cube of Knowledge | 3 | levian_bay | D | 0 | ok | |
| 10510 | Learning to Shop | 3 | levian_bay | D | 1 | blocked |no ObjectiveRules / handler rule for ActivateEntity (type 5), data 0, TargetGroup 0; location objective without a map marker |
| 5859 | Seizing Control | 4 | levian_bay | D | 6 | ok | |
| 5860 | Automated Repairs | 4 | levian_bay | D | 5 | blocked |activation prerequisites of 26173 (Eldan Control Panel) use unhandled prerequisite types 102; activation prerequisites of 51051 (Eldan Control Panel) use unhand |
| 5861 | Unlocking Knowledge | 4 | levian_bay | D | 0 | ok | |
| 5863 | Getting a Head | 4 | levian_bay | D | 0 | blocked |the quest is started by item 15028 (Skeech Hag's Head) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 5959 | The Key to Power | 4 | levian_bay | D | 4 | ok | |
| 5960 | Skeech Incursion  | 4 | levian_bay | D | 2 | blocked |quest accept prerequisite 9138 uses prerequisite types 68 that the evaluator cannot evaluate; objective 9032 needs 5 activations of distinct units, but 26640 (S |
| 5967 | The Mysterious Construct | 4 | levian_bay | D | 0 | blocked |the quest is started by item 15031 (Eldan AI Core) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 8826 | The Elder Cube | 4 | levian_bay | D | 1 | ok | |
| 9034 | Ability Training 101 | 4 | levian_bay | D | 0 | blocked |givers 54662 (M.A.C.) have no spawn; receivers 54662 (M.A.C.) have no spawn; quest accept prerequisite 6232 is made of level conditions that no level 1-15 chara |
| 5864 | Unwelcome Guests | 5 | levian_bay | D | 1 | ok | |
| 5865 | Lost in the Fog | 5 | levian_bay | D | 2 | ok | |
| 5866 | A Daring Escape | 5 | levian_bay | D | 2 | blocked |givers 50949 (Artemis Zin) have no spawn |
| 8964 | Girrok Ate My Status Report | 5 | levian_bay | D | 0 | ok | |
| 3777 | By Leaps and Bounds | 6 | algoroc | E | 3 | ok | |
| 3780 | Deadstar Annihilation | 6 | algoroc | E | 3 | ok | |
| 4520 | Tremor Ridge Kidnappings | 6 | algoroc | E | 4 | ok | |
| 4523 | Local Loftite Discoveries | 6 | algoroc | E | 1 | at_risk |activate spells of 16663 (Minor Loftite Eruption) have effect types no handler runs: DespawnUnit 0x61, SetBusy 0x6B |
| 4541 | Troublesome Tremors | 6 | algoroc | E | 3 | ok | |
| 4544 | Sweep and Clear | 6 | algoroc | E | 1 | ok | |
| 4609 | The Loftite Hunt Begins | 6 | algoroc | E | 0 | ok | |
| 4948 | Release the Hounds  | 6 | algoroc | E | 1 | ok | |
| 4949 | Tree Hugger | 6 | algoroc | E | 1 | ok | |
| 4968 | A Heart of Stone  | 6 | algoroc | E | 0 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it |
| 4969 | A Hidden Threat | 6 | algoroc | E | 1 | blocked |quest accept prerequisite 6792 uses prerequisite types 26 that the evaluator cannot evaluate |
| 5317 | An Eye for the Color | 6 | algoroc | E | 0 | ok | |
| 5410 | Serve and Protect | 6 | algoroc | E | 0 | ok | |
| 7361 | SETTLER: Building Infrastructure | 6 | algoroc | E | 2 | ok | |
| 7620 | The Soul of Gloomstone | 6 | algoroc | E | 0 | blocked |the quest is started by item 20848 (The Soul Stone of Gloomstone) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 8953 | The Algoroc Accord | 6 | algoroc | E | 1 | ok | |
| 9164 | Touring Tremor Ridge | 6 | algoroc | E | 5 | ok | |
| 9452 | Venture into Algoroc! | 6 | algoroc | E | 0 | ok | |
| 9838 | Expedition: Lost in the Ring | 6 | algoroc | E | 1 | blocked |quest accept prerequisite 30122 uses prerequisite types 26 that the evaluator cannot evaluate |
| 10043 | Support Training: Healing | 6 | algoroc | E | 2 | at_risk |objective 19143 needs 4 activations of distinct units, but 70967 (M.A.C.) have only 1 spawn(s) |
| 10070 | Support Training: Tanking | 6 | algoroc | E | 3 | at_risk |objective 19170 needs 3 activations of distinct units, but 70975 (Holo-Assailant) have only 2 spawn(s); objective 19307 needs 3 activations of distinct units, b |
| 3792 | Trapped | 7 | algoroc | E | 1 | ok | |
| 4519 | Protostar SOS | 7 | algoroc | E | 0 | ok | |
| 4525 | Repairing the Core | 7 | algoroc | E | 3 | ok | |
| 4527 | Irradiated Creatures | 7 | algoroc | E | 1 | ok | |
| 4528 | Bots Can't Swim | 7 | algoroc | E | 1 | at_risk |activate spells of 16649 (Protostar Minebot) have effect types no handler runs: SetBusy 0x6B |
| 4530 | Protostar Pure Loftite Survey | 7 | algoroc | E | 1 | at_risk |objective 6170 needs 4 activations of distinct units, but 16655 (Pure Loftite Vein) have only 1 spawn(s) |
| 4536 | Yeti Extermination | 7 | algoroc | E | 2 | ok | |
| 4946 | Dragged Off.... | 7 | algoroc | E | 1 | ok | |
| 4951 | Weapons of War | 7 | algoroc | E | 1 | ok | |
| 3765 | He's the Brains | 8 | algoroc | E | 2 | ok | |
| 3766 | They're Back! | 8 | algoroc | E | 1 | blocked |no ObjectiveRules / handler rule for ActivateEntity (type 5), data 0, TargetGroup 0; location objective without a map marker |
| 3769 | Up, Up, and Away | 8 | algoroc | E | 1 | ok | |
| 3770 | Finish Him! | 8 | algoroc | E | 4 | ok | |
| 3771 | Disturbing Data | 8 | algoroc | E | 1 | ok | |
| 3782 | Dead Silence | 8 | algoroc | E | 1 | ok | |
| 3785 | Unwelcome Guests | 8 | algoroc | E | 1 | ok | |
| 3786 | Technical Difficulties | 8 | algoroc | E | 1 | at_risk |activate spells of 16680 (Dominion Research Equipment) have effect types no handler runs: SetBusy 0x6B |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | algoroc | E | 1 | ok | |
| 4538 | Expensive Diet | 8 | algoroc | E | 1 | ok | |
| 4539 | Carcass Discovery | 8 | algoroc | E | 1 | ok | |
| 4540 | Trouble in Tremor Ridge | 8 | algoroc | E | 0 | ok | |
| 4952 | DRED Reckoning | 8 | algoroc | E | 2 | ok | |
| 4970 | A Miner's Trophy | 8 | algoroc | E | 0 | blocked |the quest is started by item 20847 (Chunk of Stalagmight{p:Chunks of Stalagmight}) (Quest2.preq_item); no creature gives it and no code starts a quest from an i |
| 4971 | Marooned | 8 | algoroc | E | 1 | ok | |
| 5284 | Mining Opportunity | 8 | algoroc | E | 0 | ok | |
| 3912 | Roan Killers | 9 | algoroc | E | 2 | ok | |
| 4023 | Gallow's Departed | 9 | algoroc | E | 1 | ok | |
| 4109 | Stop the Drilling | 9 | algoroc | E | 4 | ok | |
| 4703 | Gallow's Strife | 9 | algoroc | E | 0 | ok | |
| 4705 | Vigilante Justice | 9 | algoroc | E | 1 | ok | |
| 4707 | An Emergency of Granok Proportions | 9 | algoroc | E | 0 | blocked |givers 17635 (Justice Graybank) have no spawn |
| 4713 | Medical Mishap | 9 | algoroc | E | 1 | ok | |
| 4714 | Miner Savior | 9 | algoroc | E | 2 | ok | |
| 4764 | A Noble Deed | 9 | algoroc | E | 1 | ok | |
| 4780 | Sizing Up the Situation | 9 | algoroc | E | 0 | ok | |
| 4784 | The Justice Assembly | 9 | algoroc | E | 3 | blocked |givers 21348 (Judge Kain) have no spawn; receivers 34932 (Judge Kain's Arm) have no spawn; activate targets 17559 (Cartel Butcher), 17560 (Cartel Grifter), 1755 |
| 4786 | An Explosive Disruption | 9 | algoroc | E | 4 | ok | |
| 4789 | The Next Steps | 9 | algoroc | E | 0 | blocked |givers 34932 (Judge Kain's Arm) have no spawn |
| 5021 | Fire and Forget | 9 | algoroc | E | 1 | ok | |
| 5024 | Rotten Roan | 9 | algoroc | E | 1 | ok | |
| 5234 | Alerting the Judge | 9 | algoroc | E | 0 | ok | |
| 3915 | A Freebot Puzzle | 10 | algoroc | E | 4 | ok | |
| 3925 | Slushed Away | 10 | algoroc | E | 3 | ok | |
| 3927 | The War On Slush | 10 | algoroc | E | 1 | ok | |
| 4711 | Prohibition | 10 | algoroc | E | 1 | ok | |
| 4718 | Rummage for Clues | 10 | algoroc | E | 1 | ok | |
| 4719 | Beyond the Realm of Medicine | 10 | algoroc | E | 2 | ok | |
| 4723 | Thieving Skeech | 10 | algoroc | E | 2 | ok | |
| 4785 | Emergency Extraction | 10 | algoroc | E | 3 | ok | |
| 5034 | The Lurking Terror | 10 | algoroc | E | 1 | ok | |
| 8857 | Crushing the Crowes | 10 | algoroc | E | 0 | ok | |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | algoroc | E | 1 | ok | |
| 3918 | Too Many Girrok! | 11 | algoroc | E | 1 | ok | |
| 3930 | The Final Showdown | 11 | algoroc | E | 4 | blocked |givers 17635 (Justice Graybank) have no spawn; activate spells of 17463 (Strange Lever) have effect types no handler runs: RavelSignal 0x51 |
| 3939 | Alpha Strike | 11 | algoroc | E | 4 | ok | |
| 4029 | Choppin' Down Stumpkins | 11 | algoroc | E | 1 | ok | |
| 4294 | A Call to Arm | 11 | algoroc | E | 1 | ok | |
| 4727 | Seeking Forster | 11 | algoroc | E | 2 | ok | |
| 4737 | Freedom at Any Cost | 11 | algoroc | E | 1 | ok | |
| 4741 | Breakout | 11 | algoroc | E | 3 | at_risk |activate spells of 17371 (Grim Slave Pen Generator) have effect types no handler runs: RavelSignal 0x51; activate spells of 17383 (Grim Slave Pen Generator) hav |
| 4743 | Fiery Vengeance | 11 | algoroc | E | 4 | ok | |
| 4771 | Automated Demolition | 11 | algoroc | E | 1 | ok | |
| 5407 | Tracking the Trapper | 11 | algoroc | E | 2 | ok | |
| 5408 | A Grim Inquisition | 11 | algoroc | E | 2 | ok | |
| 5425 | Gallow's Savior | 11 | algoroc | E | 0 | ok | |
| 7616 | Corrupted Reconnaissance | 11 | algoroc | E | 4 | ok | |
| 7617 | Rockridge Rascals | 11 | algoroc | E | 1 | ok | |
| 7618 | Small But Effective | 11 | algoroc | E | 1 | ok | |
| 7627 | Cat Burglary | 11 | algoroc | E | 1 | ok | |
| 4825 | Closing the Circuit | 12 | algoroc | E | 4 | ok | |
| 4826 | Power Struggle  | 12 | algoroc | E | 0 | ok | |
| 4830 | Dangerous Science | 12 | algoroc | E | 0 | ok | |
| 4832 | Unconventional Technology | 12 | algoroc | E | 2 | blocked |no ObjectiveRules / handler rule for KillTargetGroups (type 8), data 7804, TargetGroup 2278; it names no creature (no data, empty TargetGroup) |
| 4842 | Power Surge | 12 | algoroc | E | 3 | ok | |
| 4856 | The Best Offense | 12 | algoroc | E | 1 | ok | |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | algoroc | E | 1 | ok | |
| 4978 | Coming in Hot! | 12 | algoroc | E | 2 | ok | |
| 4982 | Following Orders | 12 | algoroc | E | 1 | ok | |
| 4983 | Stone Compatriot Rescue | 12 | algoroc | E | 1 | ok | |
| 4984 | Death from Above | 12 | algoroc | E | 3 | ok | |
| 4987 | Spawned Out | 12 | algoroc | E | 5 | ok | |
| 4989 | Clear a Path to Belle | 12 | algoroc | E | 1 | ok | |
| 5318 | Grafted Gronyx | 12 | algoroc | E | 2 | ok | |
| 5465 | Shields Up | 12 | algoroc | E | 1 | ok | |
| 5469 | Scientific Sampling | 12 | algoroc | E | 1 | ok | |
| 7635 | Augmentation Case Study | 12 | algoroc | E | 6 | ok | |
| 4828 | Breaching Security | 13 | algoroc | E | 3 | ok | |
| 4829 | Precision Strike | 13 | algoroc | E | 4 | ok | |
| 4834 | Trouble at the Excavation | 13 | algoroc | E | 0 | ok | |
| 4853 | Last One In, Shut the Door  | 13 | algoroc | E | 5 | ok | |
| 4899 | Confronting the Caretaker | 13 | algoroc | E | 0 | ok | |
| 4988 | The Core of Stonemore | 13 | algoroc | E | 0 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it |
| 5261 | Caged Science | 13 | algoroc | E | 1 | at_risk |objective 7647 needs 4 activations of distinct units, but 35249 (Cage Panel) have only 1 spawn(s); activate spells of 35249 (Cage Panel) have effect types no ha |
| 7574 | Expedition: The Steady Traveler | 13 | algoroc | E | 1 | ok | |
| 8986 | A Dangerous Discovery | 13 | algoroc | E | 2 | at_risk |objective 16186 needs 5 activations of distinct units, but 51673 (Captured Scientist Egg Sac) have only 2 spawn(s); activate spells of 51673 (Captured Scientist |
| 9136 | Loftite Crystal Skull | 13 | algoroc | E | 1 | ok | |
| 5272 | Travel to Thayd | 14 | algoroc | E | 1 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it |
| 6670 | Reclaiming Greenbough | 6 | celestion | E | 1 | ok | |
| 6671 | A Fiery Escape | 6 | celestion | E | 6 | ok | |
| 6672 | Greenbough Guardian | 6 | celestion | E | 1 | ok | |
| 6673 | Firefighting | 6 | celestion | E | 4 | ok | |
| 6674 | Catch and Release | 6 | celestion | E | 3 | at_risk |activate spells of 30654 (Singed Jabbit), 30664 (Singed Splorg), 30666 (Singed Vind) have effect types no handler runs: DespawnUnit 0x61; quest ability spell 34 |
| 6675 | From the Ashes of Greenbough | 6 | celestion | E | 2 | ok | |
| 6677 | Restoring the Balance | 6 | celestion | E | 6 | ok | |
| 6678 | Dear to My Heart | 6 | celestion | E | 1 | ok | |
| 6679 | Flower Brigade | 6 | celestion | E | 1 | ok | |
| 6680 | Nature's Nightlight | 6 | celestion | E | 1 | ok | |
| 6805 | Journey to Woodhaven | 6 | celestion | E | 3 | at_risk |quest ability spell 35424 (objective 11577) has effect types no handler runs: RavelSignal 0x51; activate spells of 31734 (Greenbough Guardian) have effect types |
| 6834 | SETTLER: Project Tutorial- Woodhaven | 6 | celestion | E | 2 | ok | |
| 6840 | SETTLER: Pioneering League | 6 | celestion | E | 0 | ok | |
| 8860 | The Protectors of Celestion | 6 | celestion | E | 2 | ok | |
| 9087 | Touring Woodhaven | 6 | celestion | E | 6 | ok | |
| 9422 | Venture into Celestion | 6 | celestion | E | 0 | ok | |
| 9873 | Expedition: Lost in the Ring | 6 | celestion | E | 1 | blocked |quest accept prerequisite 799 uses prerequisite types 26 that the evaluator cannot evaluate |
| 10071 | Support Training: Tanking | 6 | celestion | E | 3 | at_risk |objective 19172 needs 3 activations of distinct units, but 70975 (Holo-Assailant) have only 2 spawn(s); objective 19308 needs 3 activations of distinct units, b |
| 10072 | Support Training: Healing | 6 | celestion | E | 2 | at_risk |objective 19174 needs 4 activations of distinct units, but 70967 (M.A.C.) have only 1 spawn(s) |
| 6618 | Sanctuary Enshrined | 7 | celestion | E | 4 | ok | |
| 6619 | The Watcher's Way | 7 | celestion | E | 2 | ok | |
| 6620 | Predators and Prey | 7 | celestion | E | 5 | at_risk |activate spells of 30762 (Bonerazer Cage) have effect types no handler runs: SetBusy 0x6B |
| 6621 | Tools of the Trade | 7 | celestion | E | 1 | ok | |
| 6623 | Stitched Together | 7 | celestion | E | 3 | at_risk |activate spells of 31604 (Recombinator) have effect types no handler runs: RavelSignal 0x51 |
| 6624 | Composing a Toxoid | 7 | celestion | E | 2 | blocked |quest accept prerequisite 13632 uses prerequisite types 68 that the evaluator cannot evaluate |
| 6625 | Flush the Ambush | 7 | celestion | E | 2 | blocked |quest accept prerequisite 13632 uses prerequisite types 68 that the evaluator cannot evaluate; quest ability spell 34684 (objective 12521) has effect types no h |
| 6628 | A Heralded Horn | 7 | celestion | E | 3 | ok | |
| 6629 | Watcher's Warning | 7 | celestion | E | 2 | ok | |
| 6630 | Doom's Sting | 7 | celestion | E | 0 | blocked |the quest is started by item 17621 (Doomsting Stinger) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 6676 | A Failed Experiment | 7 | celestion | E | 0 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it |
| 6819 | Making Amends | 7 | celestion | E | 0 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it; quest accept prerequisite 11664 uses prerequisite types 6 |
| 9025 | An Explorer's Delicacy | 7 | celestion | E | 0 | ok | |
| 6622 | Preyfinder's Demise | 8 | celestion | E | 1 | ok | |
| 6626 | End of the Elders | 8 | celestion | E | 2 | ok | |
| 6627 | Back to Woodhaven | 8 | celestion | E | 0 | blocked |givers 31534 (Arwick Redleaf) have no spawn; quest accept prerequisite 19943 uses prerequisite types 26 that the evaluator cannot evaluate |
| 6659 | A Visit to the Doctor | 8 | celestion | E | 0 | ok | |
| 6660 | Information Extraction | 8 | celestion | E | 4 | at_risk |quest ability spell 34463 (objective 10369) has effect types no handler runs: RavelSignal 0x51; quest ability spell 34470 (objective 10370) has effect types no  |
| 6661 | Moodie Necropsy | 8 | celestion | E | 1 | ok | |
| 6662 | Grave Robbery | 8 | celestion | E | 2 | at_risk |activate spells of 30871 (Darkloam Grave) have effect types no handler runs: DespawnUnit 0x61, SetBusy 0x6B |
| 6663 | Relic Calling | 8 | celestion | E | 2 | ok | |
| 6665 | Vegging Out | 8 | celestion | E | 4 | at_risk |activate spells of 30920 (Aurin Transmorph Shroom) have effect types no handler runs: Disguise 0x1F |
| 6666 | Bad Vibes | 8 | celestion | E | 4 | at_risk |activate spells of 30940 (Life Force Anomaly) have effect types no handler runs: RavelSignal 0x51, SetBusy 0x6B; activate spells of 31220 (Life Force Anomaly) h |
| 6667 | Moodoo Voodoo | 8 | celestion | E | 4 | ok | |
| 6668 | Science Lesson | 8 | celestion | E | 4 | at_risk |activate spells of 31016 (Ozliam's Tissue Sample) have effect types no handler runs: RavelSignal 0x51; activate spells of 31018 (Ozliam's Cloner Console) have e |
| 6669 | Dance, Moodie, Dance | 8 | celestion | E | 1 | ok | |
| 6797 | Tampered Signals | 8 | celestion | E | 1 | ok | |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | celestion | E | 1 | ok | |
| 6997 | Wayfarer's Passage | 9 | celestion | E | 2 | ok | |
| 6998 | Gargantuan Tale | 9 | celestion | E | 3 | ok | |
| 6999 | Hijunga Defenses | 9 | celestion | E | 2 | at_risk |activate spells of 33024 (Hijunga Trap) have effect types no handler runs: RavelSignal 0x51 |
| 7000 | Rowsdower at Stake | 9 | celestion | E | 3 | ok | |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | celestion | E | 1 | ok | |
| 7002 | Breaking Free | 9 | celestion | E | 3 | at_risk |objective 12801 needs 5 activations of distinct units, but 33127 (Bone Trap), 33255 (Bone Trap) have only 3 spawn(s); activate spells of 33127 (Bone Trap) have  |
| 7003 | Swapping Troubles | 9 | celestion | E | 2 | at_risk |objective 12729 needs 5 activations of distinct units, but 33159 (Burgaska Nest) have only 1 spawn(s) |
| 7004 | Biting Back | 9 | celestion | E | 1 | ok | |
| 7005 | Risky Riches | 9 | celestion | E | 1 | blocked |givers 33363 (Treasure Hunter Tuwawi) have no spawn; receivers 33363 (Treasure Hunter Tuwawi) have no spawn; objective 12793 needs 8 activations of distinct uni |
| 7006 | On to Sylvan Glade | 9 | celestion | E | 2 | ok | |
| 7022 | Herbal Remedy | 9 | celestion | E | 1 | ok | |
| 7023 | Sylvan Test of Spirit | 9 | celestion | E | 6 | at_risk |quest ability spell 36715 (objective 12879) has effect types no handler runs: SummonCreature 0x15, RavelSignal 0x51 |
| 7024 | Sylvan Test of Courage | 9 | celestion | E | 4 | ok | |
| 7025 | Sylvan Test of Heart | 9 | celestion | E | 5 | ok | |
| 7055 | Wayfarer's Passage | 9 | celestion | E | 2 | ok | |
| 7357 | Trials of a Matria | 9 | celestion | E | 2 | ok | |
| 8759 | Crowning Ceremony | 9 | celestion | E | 2 | blocked |givers 45267 (Consort Yaenna) have no spawn; receivers 45255 (Matria Yaenna) have no spawn |
| 6968 | Gather the Crew | 10 | celestion | E | 4 | ok | |
| 6969 | Making Contact | 10 | celestion | E | 6 | ok | |
| 6970 | Follow the Data | 10 | celestion | E | 6 | at_risk |activate spells of 33081 (Nanite Release Controller) have effect types no handler runs: RavelSignal 0x51 |
| 6971 | A Taste of Augmentation | 10 | celestion | E | 5 | ok | |
| 6972 | Caretaker Showdown | 10 | celestion | E | 6 | ok | |
| 6973 | Careful Pickings | 10 | celestion | E | 1 | ok | |
| 6974 | Of Augmentation and Aggression | 10 | celestion | E | 1 | ok | |
| 6975 | GOOPed! | 10 | celestion | E | 2 | at_risk |quest ability spell 69964 (objective 12855) has effect types no handler runs: RavelSignal 0x51 |
| 7590 | Meet the Explorers Union | 10 | celestion | E | 0 | blocked |givers 45267 (Consort Yaenna), 53243 (Matria Yaenna) have no spawn |
| 8813 | In Memory | 10 | celestion | E | 3 | blocked |activate targets 46633 (Fern Moonleaf) have no spawn; activate targets 46634 (Saefar Moonleaf) have no spawn |
| 9763 | [Dungeon] Protogames Preparations | 10 | celestion | E | 0 | ok | |
| 9798 | [Dungeon] Academic Excellence | 10 | celestion | E | 1 | ok | |
| 6981 | Ghost Intel | 11 | celestion | E | 4 | at_risk |activate spells of 32906 (Thayd Courier) have effect types no handler runs: RavelSignal 0x51 |
| 6982 | Reprogramming Interrogation | 11 | celestion | E | 1 | at_risk |activate spells of 32974 (Deactivated Zeta Agent) have effect types no handler runs: FacilityModification 0x47, RavelSignal 0x51, SetBusy 0x6B |
| 6983 | Sum Zero Aggressor | 11 | celestion | E | 3 | ok | |
| 6984 | Divert Attention | 11 | celestion | E | 2 | blocked |quest accept prerequisite 29876 uses prerequisite types 68 that the evaluator cannot evaluate |
| 6985 | Going Out with a Blast | 11 | celestion | E | 3 | ok | |
| 6986 | Shoot for the Stars | 11 | celestion | E | 2 | at_risk |activate spells of 33063 (Eldan Defense Laser) have effect types no handler runs: RavelSignal 0x51 |
| 6987 | Invasive Intelligence | 11 | celestion | E | 4 | at_risk |activate spells of 33126 (ICI Aegis Interface) have effect types no handler runs: RavelSignal 0x51; activate spells of 33088 (Decryption Device) have effect typ |
| 6989 | Listen Like Shadows | 11 | celestion | E | 1 | blocked |quest accept prerequisite 12506 uses prerequisite types 68 that the evaluator cannot evaluate |
| 6990 | Research and Development | 11 | celestion | E | 2 | ok | |
| 7051 | Covert Communications | 11 | celestion | E | 0 | ok | |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | celestion | E | 1 | ok | |
| 7385 | Mechanisms of War | 11 | celestion | E | 0 | blocked |the quest is started by item 20476 (Death Mechanism) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 8816 | Unwinding Webs | 11 | celestion | E | 2 | ok | |
| 8825 | Popping Spiders | 11 | celestion | E | 1 | at_risk |quest ability spell 45764 (objective 15851) has effect types no handler runs: RavelSignal 0x51, DespawnUnit 0x61 |
| 8842 | Invading Arachnids | 11 | celestion | E | 2 | ok | |
| 8853 | Silk Prison | 11 | celestion | E | 1 | ok | |
| 6909 | Botched Negotiations | 12 | celestion | E | 2 | ok | |
| 6952 | Primal Blades | 12 | celestion | E | 3 | ok | |
| 6953 | Trespasser | 12 | celestion | E | 1 | ok | |
| 6954 | Alchemy Hunt | 12 | celestion | E | 3 | ok | |
| 6955 | Seeking the Source | 12 | celestion | E | 2 | ok | |
| 6956 | The Lifeblood Pool | 12 | celestion | E | 3 | ok | |
| 6957 | Further Analysis | 12 | celestion | E | 2 | ok | |
| 6958 | An Ancient Sword | 12 | celestion | E | 0 | blocked |the quest is started by item 18667 (Cordemia's Sword) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 6959 | Horizon | 12 | celestion | E | 5 | ok | |
| 6960 | Revealing the Source | 12 | celestion | E | 2 | ok | |
| 6961 | A Meeting of Minds | 12 | celestion | E | 1 | ok | |
| 6962 | A Caring Nurturer | 12 | celestion | E | 1 | ok | |
| 6963 | Indigenous Mapping | 12 | celestion | E | 4 | ok | |
| 6964 | Spilling Lifeblood | 12 | celestion | E | 1 | ok | |
| 6966 | Sapwork | 12 | celestion | E | 2 | ok | |
| 6978 | Auger Enhancements | 12 | celestion | E | 2 | ok | |
| 6979 | Godwood Ascension | 12 | celestion | E | 4 | at_risk |objective 16354 needs 2 activations of distinct units, but 52872 (Alchemist's Fire) have only 1 spawn(s) |
| 6995 | Primal Extraction | 12 | celestion | E | 6 | ok | |
| 7027 | Data Mining | 12 | celestion | E | 3 | ok | |
| 7028 | Surf's Way Up | 12 | celestion | E | 5 | ok | |
| 9073 | Protective Weaves | 12 | celestion | E | 1 | ok | |
| 6897 | Decontamination | 13 | celestion | E | 2 | ok | |
| 6898 | On Chernobog's Trail | 13 | celestion | E | 2 | at_risk |activate spells of 33736 (Datachron) have effect types no handler runs: SetBusy 0x6B |
| 6899 | Ring of Fire | 13 | celestion | E | 5 | ok | |
| 6900 | Ravenous Dusk | 13 | celestion | E | 3 | ok | |
| 6901 | The Reaper's Harvest | 13 | celestion | E | 2 | at_risk |activate spells of 32821 (Lukov's Speeder) have effect types no handler runs: RavelSignal 0x51 |
| 6902 | Ravenous Reaping | 13 | celestion | E | 4 | ok | |
| 6903 | Sparks | 13 | celestion | E | 2 | ok | |
| 6904 | Tinder | 13 | celestion | E | 2 | ok | |
| 6905 | Vital Recovery | 13 | celestion | E | 1 | ok | |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | celestion | E | 1 | ok | |
| 6907 | Grim Reality | 13 | celestion | E | 0 | blocked |the quest is started by item 18064 (Vosmara Family Heirloom) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 7064 | Desperate Times | 13 | celestion | E | 6 | at_risk |activate spells of 34044 (Doctor Petrich) have effect types no handler runs: RavelSignal 0x51 |
| 7065 | The Reaper Beckons | 13 | celestion | E | 0 | ok | |
| 7118 | Helping Hamhorn | 13 | celestion | E | 1 | ok | |
| 8991 | Expedition: The Steady Traveler | 13 | celestion | E | 1 | ok | |
| 9033 | A Captain in Need | 13 | celestion | E | 0 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it |
| 9137 | Eldan Prismatic Lens | 13 | celestion | E | 1 | ok | |
| 7226 | SETTLER: Settlement Authority | 5 | deradune | D | 0 | ok | |
| 3165 | Bloodrush | 6 | deradune | D | 2 | ok | |
| 3167 | Scent of Blood | 6 | deradune | D | 6 | ok | |
| 3170 | Blood for Blood | 6 | deradune | D | 5 | ok | |
| 3177 | Garr Wrestler | 6 | deradune | D | 1 | ok | |
| 3295 | Survival of the Fittest | 6 | deradune | D | 1 | ok | |
| 3300 | Artificial Selection | 6 | deradune | D | 0 | ok | |
| 3301 | Natural Selection | 6 | deradune | D | 0 | ok | |
| 3320 | The Bloodfeast | 6 | deradune | D | 1 | ok | |
| 3395 | A Skull Without a Home | 6 | deradune | D | 0 | ok | |
| 5417 |  | 6 | deradune | D | 1 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it; no ObjectiveRules / handler rule for ActivateEntity (type |
| 5420 | Fights of Passage | 6 | deradune | D | 1 | ok | |
| 5504 | Vezaar's Sword | 6 | deradune | D | 0 | blocked |quest accept prerequisite 8984 uses prerequisite types 26 that the evaluator cannot evaluate |
| 5505 | Vezaar's Shield | 6 | deradune | D | 0 | blocked |quest accept prerequisite 8984 uses prerequisite types 26 that the evaluator cannot evaluate |
| 5506 | Vezaar's Datachron | 6 | deradune | D | 0 | blocked |quest accept prerequisite 8984 uses prerequisite types 26 that the evaluator cannot evaluate |
| 5507 | Vezaar's Fate | 6 | deradune | D | 0 | blocked |quest accept prerequisite 8984 uses prerequisite types 26 that the evaluator cannot evaluate |
| 5600 | The Watchers of Deradune | 6 | deradune | D | 2 | ok | |
| 5601 | Tracking Genetic Performance | 6 | deradune | D | 0 | blocked |the quest is started by item 16109 (Genetic Performance Tracker) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 5796 | Enhanced Interrogation | 6 | deradune | D | 1 | ok | |
| 6489 | Sanguine Sanctity | 6 | deradune | D | 0 | ok | |
| 6549 | Prelude to the Hunt | 6 | deradune | D | 0 | ok | |
| 7227 | SETTLER: Project Tutorial - Bloodfire Village | 6 | deradune | D | 2 | ok | |
| 9170 | Touring Bloodfire Village | 6 | deradune | D | 5 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it; activate targets 54707 (Demydra) have no spawn |
| 9453 | Venture into Deradune! | 6 | deradune | D | 0 | ok | |
| 9837 | Expedition: Lost in the Ring | 6 | deradune | D | 1 | blocked |quest accept prerequisite 30124 uses prerequisite types 26 that the evaluator cannot evaluate |
| 9875 | Bloodfire Village Amenities | 6 | deradune | D | 5 | ok | |
| 10037 | Support Training: Tanking | 6 | deradune | D | 3 | at_risk |objective 19138 needs 3 activations of distinct units, but 70968 (Holo-Assailant) have only 1 spawn(s); objective 19304 needs 3 activations of distinct units, b |
| 10069 | Support Training: Tanking | 6 | deradune | D | 3 | at_risk |objective 19168 needs 3 activations of distinct units, but 70968 (Holo-Assailant) have only 1 spawn(s); objective 19306 needs 3 activations of distinct units, b |
| 10073 | Support Training: Healing | 6 | deradune | D | 2 | at_risk |objective 19176 needs 4 activations of distinct units, but 70966 (M.A.C.) have only 1 spawn(s) |
| 3171 | The Aurin Enclave | 7 | deradune | D | 1 | ok | |
| 3179 | Totem Raider | 7 | deradune | D | 2 | ok |no ObjectiveRules / handler rule for VirtualCollect (type 32), data 907, TargetGroup 0; objective type 32, data 907, TargetGroup 0 |
| 3297 | Eaten! | 7 | deradune | D | 2 | blocked |givers 10278 (Scout Furlo) have no spawn; receivers 10278 (Scout Furlo), 23103 (Scout Furlo) have no spawn |
| 3302 | Mojo Moodies | 7 | deradune | D | 2 | ok | |
| 3304 | Tamolo's Necromojo | 7 | deradune | D | 1 | blocked |quest accept prerequisite 10659 uses prerequisite types 68 that the evaluator cannot evaluate |
| 3316 | Blasphemous Moodies | 7 | deradune | D | 0 | ok | |
| 5421 | Yihwa's Demise | 7 | deradune | D | 0 | blocked |the quest is started by item 13230 (Yihwa's Head) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 5444 | Explosive Mammodin | 7 | deradune | D | 3 | ok | |
| 5799 | The Staff and the Shaman | 7 | deradune | D | 0 | ok | |
| 6334 | Surface-to-Air | 7 | deradune | D | 2 | ok | |
| 6485 | Unstable Accelerite | 7 | deradune | D | 2 | blocked |givers 29576 (Unstable Accelerite) have no spawn; quest accept prerequisite 10316 uses prerequisite types 68 that the evaluator cannot evaluate; activate target |
| 6572 | Ability Training 101 [DEPRECATED] | 7 | deradune | D | 0 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it |
| 3160 | Cornered Prey | 8 | deradune | D | 6 | at_risk |objective 4114 needs 2 activations of distinct units, but 9768 (Ship Engine) have only 1 spawn(s) |
| 3162 | Communications Blackout | 8 | deradune | D | 1 | ok | |
| 3163 | A Captive Audience | 8 | deradune | D | 2 | ok | |
| 3166 | Maintaining One's Honor | 8 | deradune | D | 2 | blocked |the quest is started by item 42365 (Jagged Rock Cage Key) (Quest2.preq_item); no creature gives it and no code starts a quest from an item; kill targets 9799 (F |
| 3347 | Arrival of the Luminai | 8 | deradune | D | 0 | ok | |
| 3369 | Clanlord Makaza | 8 | deradune | D | 0 | ok | |
| 3370 | Clanlord Makaza | 8 | deradune | D | 0 | ok | |
| 5422 | Fuzzy Beheaded Ook | 8 | deradune | D | 0 | blocked |the quest is started by item 13231 (Head of Ook) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 5423 | Fine Kelfa Rug | 8 | deradune | D | 0 | blocked |the quest is started by item 13232 (Kelfa's Pelt) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | deradune | D | 1 | ok | |
| 5477 | Chompy the Devourer | 8 | deradune | D | 0 | ok | |
| 5501 | Dark Moodie Magic | 8 | deradune | D | 2 | ok | |
| 5606 | Soften Them Up | 8 | deradune | D | 1 | ok | |
| 5607 | Capture the Mercenary | 8 | deradune | D | 2 | ok | |
| 5608 | What's Mine is Mine | 8 | deradune | D | 1 | ok | |
| 5943 | Scout Jagged Rock | 8 | deradune | D | 0 | ok | |
| 6519 | Polished Mursu Tusks | 8 | deradune | D | 0 | blocked |the quest is started by item 16126 (Mursu's Tusks{p:Mursu's Tusks}) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 3506 | Feralplain Collective | 9 | deradune | D | 0 | blocked |givers 11285 (Overseer Tongo) have no spawn |
| 3507 | Chua Troubles | 9 | deradune | D | 0 | ok | |
| 5625 | Small Modifications | 9 | deradune | D | 2 | at_risk |quest ability spell 30849 (objective 16486) has effect types no handler runs: RavelSignal 0x51 |
| 5626 | The Carnivorizor | 9 | deradune | D | 1 | at_risk |quest ability spell 30873 (objective 8389) has effect types no handler runs: RavelSignal 0x51, ChangeDisplayName 0x52 |
| 5627 | Rogue Razortails | 9 | deradune | D | 5 | at_risk |activate spells of 25061 (Razortail Cage), 69641 (Razortail Cage), 69642 (Razortail Cage) have effect types no handler runs: RavelSignal 0x51 |
| 5628 | Huge Success! | 9 | deradune | D | 2 | ok | |
| 5692 | Terminite Containment | 9 | deradune | D | 0 | ok | |
| 5693 | Into the Lab Below | 9 | deradune | D | 1 | ok | |
| 5694 | Fragments of the Past | 9 | deradune | D | 3 | at_risk |objective 8491 needs 6 activations of distinct units, but 25248 (Eldan Datacube Fragment) have only 1 spawn(s) |
| 5695 | Powering the Fail-Safe | 9 | deradune | D | 3 | ok | |
| 5696 | Terminated! | 9 | deradune | D | 3 | at_risk |activate spells of 24931 (Eldan Power Controller) have effect types no handler runs: RavelSignal 0x51 |
| 5697 | When the Gooing Gets Tough | 9 | deradune | D | 1 | at_risk |activate spells of 25036 (Trapped Scanbot) have effect types no handler runs: RavelSignal 0x51, ChangeDisplayName 0x52 |
| 5698 | Terminite Tissue Trial | 9 | deradune | D | 1 | ok | |
| 5714 | Turn Up the Heat | 9 | deradune | D | 4 | ok | |
| 5751 | Venom Sacs | 9 | deradune | D | 1 | ok | |
| 5752 | Breaking Eggs | 9 | deradune | D | 1 | at_risk |activate spells of 24388 (Terminite Egg) have effect types no handler runs: SetBusy 0x6B |
| 5758 | Mitey Infestation | 9 | deradune | D | 3 | ok | |
| 5766 | Caught in a Web | 9 | deradune | D | 1 | ok | |
| 7016 |  | 9 | deradune | D | 0 | blocked |givers 24627 (Agent Lex) have no spawn |
| 5509 | Hearts and Minds and Wings | 10 | deradune | D | 1 | blocked |givers 23998 (Lord Voricus) have no spawn |
| 5510 | Diplomatic Preparations | 10 | deradune | D | 3 | ok | |
| 5511 | Hostile Negotiations | 10 | deradune | D | 2 | ok | |
| 5512 | Rescue the Emissaries | 10 | deradune | D | 0 | ok | |
| 5513 | Challenge the Strongest | 10 | deradune | D | 3 | ok | |
| 5514 | Innovative Methods | 10 | deradune | D | 1 | at_risk |activate spells of 24005 (Falkrin Hut) have effect types no handler runs: RavelSignal 0x51 |
| 5515 | Secrets of the Falkrin | 10 | deradune | D | 3 | ok | |
| 5517 | Autarka's Response | 10 | deradune | D | 1 | ok | |
| 5519 | Picking up the Pieces  | 10 | deradune | D | 3 | ok | |
| 5632 | Cause and Defect | 10 | deradune | D | 6 | ok | |
| 5688 | Zamm in a Jam | 10 | deradune | D | 2 | ok | |
| 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | deradune | D | 1 | ok | |
| 5822 | Calling All Testers | 10 | deradune | D | 0 | blocked |givers 25811 (Mondo Zax) have no spawn |
| 7026 | The Hillscourge Horror | 10 | deradune | D | 0 | ok | |
| 3509 | An Aurin Infestation | 11 | deradune | D | 1 | ok | |
| 3644 |  | 11 | deradune | D | 1 | blocked |givers 12042 (Risen Draken Warrior) have no spawn |
| 3645 |  | 11 | deradune | D | 2 | blocked |givers 12210 (Nerid Egg Cluster) have no spawn; no ObjectiveRules / handler rule for CollectItem (type 4), data 0, TargetGroup 0; CollectItem 0 without a Target |
| 3646 |  | 11 | deradune | D | 2 | blocked |givers 11921 (Agent Lex) have no spawn |
| 5520 | Demoralize Them | 11 | deradune | D | 1 | ok | |
| 5521 | Primal Air Energies | 11 | deradune | D | 1 | ok | |
| 5633 | Into the Wild | 11 | deradune | D | 3 | ok | |
| 5634 | Wildwood Terraformer | 11 | deradune | D | 4 | ok | |
| 5650 | The Guardian of the Grove | 11 | deradune | D | 2 | ok | |
| 7015 | Your Service is Required | 11 | deradune | D | 0 | blocked |givers 24627 (Agent Lex) have no spawn |
| 3620 |  | 12 | deradune | D | 1 | ok | |
| 3624 |  | 12 | deradune | D | 3 | blocked |givers 11904 (Fobo Gim) have no spawn; kill targets 12065 (Boneshiv Deathfist) have no spawn; kill targets 12064 (Boneshiv Techsmith) have no spawn; kill target |
| 3626 |  | 12 | deradune | D | 3 | blocked |givers 11904 (Fobo Gim) have no spawn |
| 5881 | Conservation Efforts | 12 | deradune | D | 3 | ok | |
| 5911 | Lost Mammodin | 12 | deradune | D | 2 | ok | |
| 5914 | Delivering the Bad News | 12 | deradune | D | 5 | ok | |
| 5915 | Poacher Hunt | 12 | deradune | D | 1 | ok | |
| 5921 | Hunters Become Hunted | 12 | deradune | D | 2 | ok | |
| 5922 | What Must Be Done | 12 | deradune | D | 1 | ok | |
| 5924 | A Shocking Solution | 12 | deradune | D | 2 | ok | |
| 5937 | WANTED: Razorhorn [GROUP 2+]  | 12 | deradune | D | 1 | ok | |
| 5939 | Razorhorn's Demise | 12 | deradune | D | 0 | blocked |the quest is started by item 14770 (Razorhorn's Horn) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 6037 | Firewalker SOS | 12 | deradune | D | 2 | blocked |givers 33776 (Firewalker Captain) have no spawn; objective 9195 needs 7 activations of distinct units, but 26910 (Councilor Vaelen), 26932 (Vaelen's Holoproject |
| 6045 | Hunting the Mercenary | 12 | deradune | D | 4 | ok | |
| 6047 | The Root of Treachery | 12 | deradune | D | 2 | ok | |
| 6052 | Up in Flames | 12 | deradune | D | 1 | at_risk |activate spells of 26525 (Fuel Drum) have effect types no handler runs: SetBusy 0x6B |
| 6072 | Leave No Leaf Unturned | 12 | deradune | D | 1 | ok | |
| 6146 | The Wildvine Chronicle | 12 | deradune | D | 0 | ok | |
| 9067 | Conservation in the Basin | 12 | deradune | D | 0 | ok | |
| 3622 | A Grave Threat | 13 | deradune | D | 0 | ok | |
| 3651 | Stick It to Them! | 13 | deradune | D | 1 | ok | |
| 3655 | Collecting Bones | 13 | deradune | D | 2 | ok | |
| 5883 | Honor the Dead | 13 | deradune | D | 2 | ok | |
| 5905 | Organic Dismemberment | 13 | deradune | D | 3 | ok | |
| 5907 | The Icing on the Cake | 13 | deradune | D | 1 | ok | |
| 5908 | Cleaning Up the Lab | 13 | deradune | D | 1 | ok | |
| 5916 | Emergency Support | 13 | deradune | D | 1 | blocked |givers 12015 (Scientist Gim) have no spawn |
| 5917 | Getting the Band Back Together | 13 | deradune | D | 3 | ok | |
| 5918 | Eldan Decryption | 13 | deradune | D | 3 | ok | |
| 5919 | Hostile Acquisitions | 13 | deradune | D | 1 | ok | |
| 5920 | Unlocking the Gate | 13 | deradune | D | 4 | blocked |quest accept prerequisite 8939 uses prerequisite types 68 that the evaluator cannot evaluate |
| 5925 | A Meeting in Darkness | 13 | deradune | D | 4 | ok | |
| 5926 | Righteous Fury | 13 | deradune | D | 3 | ok | |
| 5927 | A Violent End | 13 | deradune | D | 2 | ok | |
| 5940 | Trespassers Will Be Violated | 13 | deradune | D | 1 | ok | |
| 5941 | No Good Deed... | 13 | deradune | D | 0 | ok | |
| 5952 | Lost to the Tar Pits | 13 | deradune | D | 0 | ok | |
| 5958 | Ticket to Ride | 13 | deradune | D | 0 | ok | |
| 5972 | Find Lady Zin | 13 | deradune | D | 0 | ok | |
| 5988 | Swallowed Supplies | 13 | deradune | D | 1 | ok | |
| 5992 | Security Sync | 13 | deradune | D | 3 | ok | |
| 5993 | Fragmented Memory | 13 | deradune | D | 4 | ok | |
| 6033 | Meet Me Inside | 13 | deradune | D | 0 | blocked |givers 26470 (Artemis Zin) have no spawn |
| 6426 | Expedition: The Steady Traveler | 13 | deradune | D | 1 | ok | |
| 9129 | The Leg Bone of Shala-Boog | 13 | deradune | D | 1 | ok | |
| 9165 | The Amenities of Lightreach | 5 | ellevar | D | 5 | ok | |
| 6602 | First Impressions | 6 | ellevar | D | 0 | ok | |
| 6603 | Lightreach Mission | 6 | ellevar | D | 3 | ok | |
| 6604 | Vigilance | 6 | ellevar | D | 6 | ok | |
| 6605 | Against All Odds | 6 | ellevar | D | 2 | ok | |
| 6606 | Recognition of Faith | 6 | ellevar | D | 3 | ok |activate spells of 30662 (Provisions) have effect types no handler runs: SetBusy 0x6B |
| 6607 | Heightened Security | 6 | ellevar | D | 2 | at_risk |activate spells of 30470 (Lightreach Defense Turret) have effect types no handler runs: SetBusy 0x6B |
| 6608 | Building Up the Mission | 6 | ellevar | D | 3 | ok | |
| 6609 | Mysteries from the Lake | 6 | ellevar | D | 1 | ok | |
| 6610 | Glitterfur Assistance | 6 | ellevar | D | 2 | ok | |
| 6611 | Hunter and Shiny Gatherer | 6 | ellevar | D | 1 | ok | |
| 6785 | Boon of Hydris | 6 | ellevar | D | 1 | ok | |
| 6798 | Forgotten History | 6 | ellevar | D | 0 | blocked |the quest is started by item 17620 (Eldan Relic) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 6811 | First Impressions | 6 | ellevar | D | 0 | ok | |
| 8824 | SETTLER: Project TUTORIAL- Lightreach | 6 | ellevar | D | 2 | ok | |
| 9454 | Venture into Ellevar! | 6 | ellevar | D | 0 | ok | |
| 9874 | Expedition: Lost in the Ring | 6 | ellevar | D | 1 | blocked |quest accept prerequisite 11766 uses prerequisite types 26 that the evaluator cannot evaluate |
| 10074 | Support Training: Healing | 6 | ellevar | D | 2 | at_risk |objective 19178 needs 4 activations of distinct units, but 70966 (M.A.C.) have only 1 spawn(s) |
| 6587 | All In Good Faith | 7 | ellevar | D | 6 | at_risk |objective 11564 needs 3 activations of distinct units, but 30307 (Dominion Supplies) have only 1 spawn(s); objective 16235 needs 3 activations of distinct units |
| 6588 | Fair Trade | 7 | ellevar | D | 3 | ok | |
| 6589 | Treacherous Territory | 7 | ellevar | D | 1 | ok | |
| 6590 | The Cruel and the Credulous | 7 | ellevar | D | 1 | ok | |
| 6591 | The Face of Justice | 7 | ellevar | D | 4 | ok | |
| 6592 | Mouths To Feed  | 7 | ellevar | D | 1 | ok | |
| 6593 | Spirits To Tend | 7 | ellevar | D | 1 | at_risk |activate spells of 30493 (Primal Water Vessel) have effect types no handler runs: DespawnUnit 0x61, SetBusy 0x6B |
| 6594 | Hearts To Grow | 7 | ellevar | D | 5 | at_risk |activate spells of 30493 (Primal Water Vessel) have effect types no handler runs: DespawnUnit 0x61, SetBusy 0x6B |
| 6600 | The Weight of Victory | 7 | ellevar | D | 0 | ok | |
| 6601 | Veggie Launcher | 7 | ellevar | D | 5 | ok | |
| 6779 | No Refunds | 7 | ellevar | D | 5 | ok | |
| 6807 | Before the Storm | 7 | ellevar | D | 0 | ok | |
| 6575 | A Healing Hand | 8 | ellevar | D | 2 | blocked |givers 31918 (Guardian Zelcon) have no spawn; objective 10358 needs 6 activations of distinct units, but 34519 (Vigilant Treasure Digger), 30616 (Injured Radian |
| 6576 | The Storm's Power | 8 | ellevar | D | 1 | at_risk |objective 10373 needs 13 activations of distinct units, but 30817 (Primal Storm Emitter), 30818 (Primal Storm Emitter), 30819 (Primal Storm Emitter) and 2 more  |
| 6577 | Unfortunate Force | 8 | ellevar | D | 1 | blocked |no ObjectiveRules / handler rule for KillTargetGroups (type 8), data 3513, TargetGroup 0; it names no creature (no data, empty TargetGroup) |
| 6578 | The Wrath of the High Priest | 8 | ellevar | D | 1 | ok | |
| 6579 | Fragments are Better than Nothing | 8 | ellevar | D | 1 | ok | |
| 6580 | More than Clay Jars | 8 | ellevar | D | 1 | at_risk |activate spells of 30839 (Primal Phylax Jar) have effect types no handler runs: Disguise 0x1F, DespawnUnit 0x61, SetBusy 0x6B |
| 6581 | Better Than This | 8 | ellevar | D | 1 | ok | |
| 6582 | Dangerous Highlands | 8 | ellevar | D | 1 | ok | |
| 6583 | The Tooth that Bites Last  | 8 | ellevar | D | 1 | ok | |
| 6584 | Tracking Mistclaw | 8 | ellevar | D | 2 | ok | |
| 6599 | Shrine of the Masters | 8 | ellevar | D | 0 | ok | |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | ellevar | D | 1 | ok | |
| 6597 | Raving Ravenok | 9 | ellevar | D | 2 | ok | |
| 6598 | A Bad Snog | 9 | ellevar | D | 1 | blocked |givers 33773 (Agent Varac) have no spawn; receivers 33773 (Agent Varac) have no spawn |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | ellevar | D | 6 | ok | |
| 6887 | Out For Lunch | 9 | ellevar | D | 1 | ok | |
| 6888 | Kill Them All... for Science | 9 | ellevar | D | 1 | ok | |
| 6889 | Better, Faster, Stronger | 9 | ellevar | D | 2 | ok | |
| 6890 | Lost In The Woods | 9 | ellevar | D | 3 | ok | |
| 6891 | Bug Zapper | 9 | ellevar | D | 2 | ok | |
| 6892 | Pincer Business | 9 | ellevar | D | 1 | ok | |
| 6893 | Egg-Septional Coordination | 9 | ellevar | D | 2 | blocked |givers 32532 (Webwood Taskmaster) have no spawn; receivers 32532 (Webwood Taskmaster) have no spawn; activate targets 32560 (Webwood Larva) have no spawn; no Ob |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | ellevar | D | 1 | ok | |
| 7110 | Priority One Distress Call | 9 | ellevar | D | 2 | ok | |
| 6908 | Exciting Discoveries | 10 | ellevar | D | 0 | ok | |
| 6910 | The Datacube Tells All | 10 | ellevar | D | 2 | ok | |
| 6911 | Creepy Origins | 10 | ellevar | D | 3 | ok | |
| 6912 | Lost in Translation | 10 | ellevar | D | 4 | ok | |
| 6913 | Seeing is Believing | 10 | ellevar | D | 3 | ok | |
| 6914 | Security Protocol | 10 | ellevar | D | 1 | ok | |
| 6915 | Antiquities Below the Soil | 10 | ellevar | D | 1 | at_risk |objective 12741 needs 7 activations of distinct units, but 33043 (Irradiated Bio-Mech Minerals) have only 2 spawn(s) |
| 6916 | Ultrasonic Barriers | 10 | ellevar | D | 1 | ok | |
| 6917 | Power It Up | 10 | ellevar | D | 1 | ok | |
| 6918 | Unnatural Selection | 10 | ellevar | D | 6 | at_risk |objective 13074 needs 10 activations of distinct units, but 34235 (Spotted Splorg{p:Spotted Splorg}) have only 3 spawn(s); quest ability spell 38224 (objective  |
| 7037 | Logical Conclusion | 10 | ellevar | D | 0 | blocked |the quest is started by item 18075 (Logic Core) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 9764 | [Dungeon] Protogames Preparations | 10 | ellevar | D | 0 | ok | |
| 6878 | Deciphering the Unknown | 11 | ellevar | D | 3 | ok | |
| 6879 | Blackout | 11 | ellevar | D | 3 | ok | |
| 6880 | Fade from Black | 11 | ellevar | D | 4 | blocked |activation prerequisites of 32827 (Holding Cell Monitor) use unhandled prerequisite types 68 |
| 6881 | An Eerie Eldan Glow | 11 | ellevar | D | 5 | at_risk |quest ability spell 36212 (objective 12612) has effect types no handler runs: FactionSet 0x9, RavelSignal 0x51, SetBusy 0x6B |
| 6882 | Blinding Light | 11 | ellevar | D | 4 | ok | |
| 6883 | Shimmer of Hope | 11 | ellevar | D | 0 | ok | |
| 6884 | Keep Them Separated | 11 | ellevar | D | 2 | ok | |
| 6885 | Language of the Gods | 11 | ellevar | D | 6 | at_risk |activate spells of 33104 (Decrepit Console) have effect types no handler runs: RavelSignal 0x51; activate spells of 33106 (Decrepit Console) have effect types n |
| 6886 | Original Survivor | 11 | ellevar | D | 0 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it |
| 7031 | Augmentations for Analysis | 11 | ellevar | D | 2 | ok | |
| 7047 | Mine Control | 11 | ellevar | D | 1 | blocked |activation prerequisites of 33548 (Eldan Security Mine) use unhandled prerequisite types 69, 160 |
| 7066 | Path to Ascension | 11 | ellevar | D | 0 | ok | |
| 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | ellevar | D | 1 | ok | |
| 6612 | Sobering Up | 12 | ellevar | D | 5 | ok | |
| 6613 | Locating the Crash Site | 12 | ellevar | D | 6 | ok | |
| 6615 | Ravenok Menace | 12 | ellevar | D | 1 | ok | |
| 6616 | Scaring the Scavengers | 12 | ellevar | D | 1 | ok | |
| 6617 | Identifying the Deceased | 12 | ellevar | D | 1 | ok | |
| 6632 | Tall Tales | 12 | ellevar | D | 0 | ok | |
| 6634 | Unidentified Flying Object | 12 | ellevar | D | 2 | at_risk |activate spells of 34934 (Ikthian Transport Controls) have effect types no handler runs: SetBusy 0x6B |
| 6635 | Dead End | 12 | ellevar | D | 2 | at_risk |activate spells of 30844 (Ikthian Transport Controls) have effect types no handler runs: SetBusy 0x6B |
| 6636 | Ikthian Insights | 12 | ellevar | D | 3 | ok | |
| 6644 | Copperworth Village | 12 | ellevar | D | 6 | ok | |
| 6648 | A Vigilant Defense | 12 | ellevar | D | 3 | ok | |
| 6649 | Into the Woods | 12 | ellevar | D | 4 | ok | |
| 6650 | Scientific Method | 12 | ellevar | D | 3 | ok | |
| 6652 | Planned Fallout | 12 | ellevar | D | 2 | at_risk |activate spells of 52999 (Darkpool Poison Vent) have effect types no handler runs: RavelSignal 0x51 |
| 6653 | The Antidote | 12 | ellevar | D | 3 | ok | |
| 6654 | Blown Up with Darkfangs | 12 | ellevar | D | 1 | ok | |
| 6656 | Baiting the Giant | 12 | ellevar | D | 2 | ok | |
| 6664 | The Infamous Corrigan Doon | 12 | ellevar | D | 0 | ok | |
| 6681 | Rescue at Tideborn Station | 12 | ellevar | D | 1 | ok | |
| 6734 | Knock Knock | 12 | ellevar | D | 2 | ok | |
| 6737 | An Act of Aggression | 12 | ellevar | D | 1 | ok | |
| 6778 | Prisoner to the Mordesh | 12 | ellevar | D | 4 | blocked |activation prerequisites of 31288 (Security Panel) use unhandled prerequisite types 68 |
| 6806 | Quarantine Enforcement | 12 | ellevar | D | 1 | ok | |
| 6814 | Delayed Delivery | 12 | ellevar | D | 0 | ok | |
| 6637 | Out of Your Depth | 13 | ellevar | D | 3 | ok | |
| 6638 | Know Your Enemy | 13 | ellevar | D | 1 | ok | |
| 6639 | The Collectors | 13 | ellevar | D | 1 | blocked |activate targets 30903 (Dismantled Eldan Component) have no spawn |
| 6640 | Advanced Science | 13 | ellevar | D | 5 | ok | |
| 6641 | A Narrow Escape | 13 | ellevar | D | 3 | ok |activate spells of 31663 (Ikthian Transport Controls) have effect types no handler runs: SetBusy 0x6B |
| 6642 | The Leviathan | 13 | ellevar | D | 0 | ok | |
| 6647 | Restore Default Settings | 13 | ellevar | D | 1 | at_risk |quest ability spell 35436 (objective 11555) has effect types no handler runs: DespawnUnit 0x61 |
| 6658 | Warning Signs | 13 | ellevar | D | 3 | ok | |
| 8858 | The Leviathan [GROUP 2+] | 13 | ellevar | D | 1 | ok | |
| 8989 | Expedition: The Steady Traveler | 13 | ellevar | D | 1 | ok | |
| 9032 | A Captain in Need | 13 | ellevar | D | 0 | blocked |no creature gives this quest (no questIdGiven), it is not communicator-received and no item starts it |
| 9092 | Stormseeker Tech-Tome | 13 | ellevar | D | 1 | ok | |
| 8785 | Undermining Operation | 14 | ellevar | D | 6 | ok | |
| 4759 | Last-Second Support | 14 | galeras | E | 4 | ok | |
| 4760 | The Medical Station | 14 | galeras | E | 1 | at_risk |activate spells of 19718 (Critical Patient), 17589 (Wounded Patient), 56190 (Wounded Patient) and 1 more have effect types no handler runs: RavelSignal 0x51 |
| 4761 | Anti-Air Support | 14 | galeras | E | 2 | blocked |quest accept prerequisite 6256 uses prerequisite types 68 that the evaluator cannot evaluate |
| 4762 | This Little Land of Mines | 14 | galeras | E | 3 | at_risk |objective 6611 needs 5 activations of distinct units, but 17576 (Antitank Mine) have only 1 spawn(s) |
| 4765 | Helping Hand | 14 | galeras | E | 1 | ok | |
| 4766 | Show and Tell | 14 | galeras | E | 5 | ok | |
| 4767 | Pack Your Bags | 14 | galeras | E | 1 | ok | |
| 4814 | Keeping the Lights On | 14 | galeras | E | 1 | ok | |
| 4876 | Migrant Mootation | 14 | galeras | E | 1 | ok | |
| 4925 | Capturing Intel | 14 | galeras | E | 1 | ok | |
| 4944 | Unlikely Heroes | 14 | galeras | E | 6 | ok |objective 6989 needs 3 activations of distinct units, but 18876 (Potential Recruit) have only 1 spawn(s) |
| 4945 | Thorn in Our Side | 14 | galeras | E | 2 | ok | |
| 4947 | Crash Site Chaos | 14 | galeras | E | 6 | ok | |
| 4950 | Change of Plans | 14 | galeras | E | 3 | ok | |
| 4954 | Defend the Gate | 14 | galeras | E | 1 | ok | |
| 4955 | Power Restoration | 14 | galeras | E | 5 | blocked |givers 19102 (Matthias Black) have no spawn; receivers 19102 (Matthias Black) have no spawn; quest accept prerequisite 5836 uses prerequisite types 68 that the  |
| 4964 | Galeras Deployment | 14 | galeras | E | 0 | blocked |givers 19712 (Commander Durek) have no spawn |
| 4967 | Battlefield Promotion | 14 | galeras | E | 2 | ok | |
| 4998 | Cornered! | 14 | galeras | E | 0 | ok | |
| 5014 | The Focus of Air | 14 | galeras | E | 1 | ok | |
| 5101 | A Sticky Situation | 14 | galeras | E | 3 | at_risk |activate spells of 20041 (Sticky Honey) have effect types no handler runs: DespawnUnit 0x61, SetBusy 0x6B |
| 5133 | Next of Kin | 14 | galeras | E | 0 | blocked |givers 20265 (Cordelia Bronson) have no spawn; receivers 20265 (Cordelia Bronson) have no spawn |
| 5182 | Dominion Crash Data | 14 | galeras | E | 1 | ok | |
| 5183 | Out on a Whim | 14 | galeras | E | 1 | ok | |
| 5187 | Ammunition Reloaded! | 14 | galeras | E | 1 | ok | |
| 5204 | Secret Plans: Taking Command | 14 | galeras | E | 0 | ok | |
| 5306 | Breathing Room | 14 | galeras | E | 1 | ok | |
| 9093 | Talon of Osiric | 14 | galeras | E | 1 | ok | |
| 9459 | Venture into Galeras! | 14 | galeras | E | 0 | ok | |
| 4744 | Trouble at Nibben's Ranch | 15 | galeras | E | 0 | ok | |
| 4745 | Chemical Warfare | 15 | galeras | E | 3 | ok |objective 7355 needs 99 activations of distinct units, but 17414 (Poison Gas Canister) have only 17 spawn(s) |
| 4746 | Buzzbing Beatdown | 15 | galeras | E | 1 | ok | |
| 4747 | Honey Haulin' | 15 | galeras | E | 1 | ok | |
| 4748 | Roan, Roan on the Range | 15 | galeras | E | 1 | ok | |
| 4749 | Deliver the Supplies | 15 | galeras | E | 1 | at_risk |activate spells of 17499 (Pack Kurg{p:Pack Kurg}) have effect types no handler runs: SetBusy 0x6B |
| 4753 | Defense Breach | 15 | galeras | E | 3 | ok | |
| 4755 | Aggressive Reconnaissance | 15 | galeras | E | 3 | ok | |
| 4756 | Sabotage | 15 | galeras | E | 2 | ok | |
| 4757 | Fire Brigade | 15 | galeras | E | 1 | at_risk |objective 6619 needs 5 activations of distinct units, but 20404 (Tempest Refuge Citizen), 20405 (Tempest Refuge Citizen) have only 2 spawn(s) |
| 4758 | Target This | 15 | galeras | E | 1 | ok | |
| 4816 | Last Moments | 15 | galeras | E | 0 | ok | |
| 4877 | The Lost Bauble | 15 | galeras | E | 0 | blocked |the quest is started by item 12539 (Foriana's Brooch{p:Foriana's Brooches}) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 4926 | Calling the Arkship | 15 | galeras | E | 2 | ok | |
| 4961 | Double Trouble | 15 | galeras | E | 2 | at_risk |activate spells of 22428 (Drill Configuration Panel) have effect types no handler runs: SetBusy 0x6B |
| 4980 | In Memoriam | 15 | galeras | E | 1 | ok | |
| 4985 | WANTED: The Canimid Problem [GROUP 2+] | 15 | galeras | E | 2 | ok |objective 7121 needs 12 activations of distinct units, but 1922 (?) have only 1 spawn(s) |
| 4990 | Kill Stickypaw [GROUP 2+] | 15 | galeras | E | 0 | blocked |the quest is started by item 12760 (Stickypaw's Paw) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 5124 | Beyond the Barricades | 15 | galeras | E | 2 | ok | |
| 5136 | Check on Windward Notch | 15 | galeras | E | 2 | blocked |quest accept prerequisite 7228 uses prerequisite types 26 that the evaluator cannot evaluate |
| 5159 | Ravenous Ravenok | 15 | galeras | E | 1 | ok | |
| 5205 | Secret Plans: Project Groundswell | 15 | galeras | E | 0 | ok | |
| 5206 | Secret Plans: Potent Pesticide | 15 | galeras | E | 0 | ok | |
| 5207 | Evacuate Tempest Refuge | 15 | galeras | E | 1 | ok | |
| 5259 | Onward! | 15 | galeras | E | 0 | blocked |givers 17946 (Sergeant Kara) have no spawn; receivers 17744 (Sergeant Kara) have no spawn |
| 5307 | Delectable Drumsticks | 15 | galeras | E | 1 | blocked |the quest is started by item 13270 (Ravenok Drumstick) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 7120 | WANTED: Stickypaw [GROUP 2+] | 15 | galeras | E | 1 | ok | |
| 3751 | Citizen Concerns | 14 | auroria | D | 6 | ok | |
| 3753 | The Truth Comes Out | 14 | auroria | D | 3 | at_risk |objective 4822 needs 9 activations of distinct units, but 25337 (Prisoner Rodaeus) have only 1 spawn(s) |
| 5622 | An Uninviting Situation | 14 | auroria | D | 3 | ok | |
| 5630 | Gruesome Secrets | 14 | auroria | D | 4 | ok | |
| 5640 | Deadly Samples | 14 | auroria | D | 4 | ok | |
| 5641 | Trial and Error | 14 | auroria | D | 6 | at_risk |activate spells of 24443 (Plagued Lowborn) have effect types no handler runs: SetBusy 0x6B |
| 5643 | The Savior of Hycrest | 14 | auroria | D | 2 | at_risk |activate spells of 24451 (Infected Highborn), 24459 (Infected Highborn), 24460 (Infected Highborn) and 2 more have effect types no handler runs: RavelSignal 0x5 |
| 5754 | Ashes to Ashes | 14 | auroria | D | 1 | ok | |
| 7597 | A Repugnant Position | 14 | auroria | D | 2 | ok | |
| 9143 | Warhammer of Ugreth Foe-Breaker | 14 | auroria | D | 1 | ok | |
| 9203 | Accidents Happen | 14 | auroria | D | 0 | blocked |givers 56166 (ICI Agent) have no spawn; receivers 56166 (ICI Agent) have no spawn |
| 9455 | Venture into Auroria! | 14 | auroria | D | 0 | ok | |
| 9905 | Auroria Deployment | 14 | auroria | D | 1 | ok | |
| 2581 | Bringing in the Harvest | 15 | auroria | D | 2 | ok | |
| 2599 | Emergency Broadcast | 15 | auroria | D | 3 | ok | |
| 5548 | Research, Interrupted | 15 | auroria | D | 0 | blocked |givers 25088 (Director Kalea) have no spawn |
| 5549 | The Canimid Nuisance | 15 | auroria | D | 1 | ok | |
| 5550 | The Hermit's Rotgut | 15 | auroria | D | 0 | ok | |
| 5551 | Re-Salvage Operation | 15 | auroria | D | 1 | ok | |
| 5552 | An Equivar Named Lucy | 15 | auroria | D | 2 | ok | |
| 5553 | Seismic Instability | 15 | auroria | D | 1 | ok | |
| 5554 | Tools, Not Toys! | 15 | auroria | D | 1 | ok | |
| 5555 | The Alpha Assassination  | 15 | auroria | D | 1 | ok | |
| 5613 | Radio Silence | 15 | auroria | D | 0 | ok | |
| 5614 | Self-Reliance | 15 | auroria | D | 1 | ok | |
| 5615 | Search Party | 15 | auroria | D | 3 | ok | |
| 5616 | The Poxbrew Enclave | 15 | auroria | D | 2 | blocked |activation prerequisites of 24936 (Poxbrew Enclave Entrance) use unhandled prerequisite types 23 |
| 5618 | The New Plague | 15 | auroria | D | 5 | blocked |no ObjectiveRules / handler rule for ActivateEntity (type 5), data 0, TargetGroup 0; location objective without a map marker |
| 5619 | Denial of Resources | 15 | auroria | D | 1 | ok | |
| 5620 | Taking Ehlsa Alive | 15 | auroria | D | 1 | ok | |
| 5621 | Forever Honored | 15 | auroria | D | 1 | ok | |
| 5646 | Quarantine | 15 | auroria | D | 2 | ok | |
| 5647 | Report to the Gates | 15 | auroria | D | 0 | ok | |
| 5648 | Carrier Eradication | 15 | auroria | D | 1 | ok | |
| 5649 | Stopping the Spread | 15 | auroria | D | 3 | ok | |
| 5651 | Redsnout the Ravenous | 15 | auroria | D | 1 | ok | |
| 5652 | Strangling Strangleweed | 15 | auroria | D | 1 | at_risk |activate spells of 13525 (Strangleweed) have effect types no handler runs: DespawnUnit 0x61, SetBusy 0x6B |
| 5653 | Curing the Masses | 15 | auroria | D | 2 | ok | |
| 5658 | Consumer Beware | 15 | auroria | D | 3 | ok | |
| 5662 | Person of Interest | 15 | auroria | D | 3 | ok | |
| 5665 | From the Shadows | 15 | auroria | D | 2 | ok | |
| 5666 | Keeping an Eye Out | 15 | auroria | D | 1 | at_risk |objective 8434 needs 5 activations of distinct units, but 24666 (Captured Farmhand Egg Sac) have only 1 spawn(s); activate spells of 24666 (Captured Farmhand Eg |
| 5671 | The Mother of All Spiders | 15 | auroria | D | 1 | blocked |quest accept prerequisite 12827 uses prerequisite types 68 that the evaluator cannot evaluate |
| 5674 | The Evil Within | 15 | auroria | D | 2 | ok | |
| 5678 | Vandarin Infamy | 15 | auroria | D | 0 | blocked |the quest is started by item 14201 (Vandarin Family Crest) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 5750 | WANTED: Spithra [GROUP 2+] | 15 | auroria | D | 1 | ok | |
| 5787 | The Rightful Owner | 15 | auroria | D | 0 | blocked |the quest is started by item 14398 (Pilfered Valuables{p:Pilfered Valuables}) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 5973 | Top Tier Taste | 15 | auroria | D | 1 | ok | |
| 9442 | An Ancient Test | 1 | thayd | E | 4 | blocked |givers 58486 (The Caretaker) have no spawn; no ObjectiveRules / handler rule for ActivateEntity (type 5), data 0, TargetGroup 0; location objective without a ma |
| 9445 | Legend of Nexus | 1 | thayd | E | 1 | ok | |
| 9153 | A Widow's Closure | 4 | thayd | E | 0 | ok | |
| 9145 | Cryogenically Frozen Squirg | 6 | thayd | E | 1 | blocked |givers 53849 (Cryogenically Frozen Squirg) have no spawn |
| 9147 | Genesis Prime Figurine  | 6 | thayd | E | 1 | blocked |givers 53851 (Genesis Prime Figurine) have no spawn |
| 9717 | Pay Tribute! | 10 | thayd | E | 1 | ok | |
| 9744 | The Scattered Pyre | 10 | thayd | E | 1 | blocked |givers 67347 (Flaming Gourd) have no spawn; receivers 67356 (Memory of the Burned) have no spawn; activate targets 67348 (Burning Doll) have no spawn |
| 9760 | Jack Shade's Comin' | 10 | thayd | E | 0 | blocked |the quest is started by item 49483 (Shade's Eve Gourd) (Quest2.preq_item); no creature gives it and no code starts a quest from an item |
| 5270 | Travelin' to Thayd | 13 | thayd | E | 1 | ok | |
| 8750 | To the City of Thayd | 13 | thayd | E | 1 | ok | |
| 5181 | Exile Express | 14 | thayd | E | 4 | ok | |
| 5312 | Thayd Awaits | 14 | thayd | E | 2 | blocked |givers 69953 (Tour Guide Jakke) have no spawn |
| 9083 | Chromatic Magnificence | 14 | thayd | E | 1 | ok | |
| 9160 | Housing of the Future | 14 | thayd | E | 4 | ok |activation prerequisites of 54143 (Protostar Tram), 54179 (Protostar Tram), 54192 (Protostar Tram) and 1 more use unhandled prerequisite types 68 |
| 9367 | Thayd Tours | 14 | thayd | E | 1 | ok | |
| 9898 | Thayd Tour: Spaceships and Science | 14 | thayd | E | 2 | ok | |
| 9899 | Thayd Tour: Justice and Jungles | 14 | thayd | E | 2 | ok | |
| 9900 | Thayd Tour: Gate to Galeras | 14 | thayd | E | 2 | ok | |
| 8834 | Sim Core: A Remarkable Discovery | 15 | thayd | E | 5 | at_risk |activate spells of 53480 (Transimulator Interface) have effect types no handler runs: SetBusy 0x6B |
| 9151 | Troubleshoot Sim Core H-01 [GROUP 5+] | 15 | thayd | E | 1 | ok | |
| 10096 | Alpha Sanctum Expedition | 15 | thayd | E | 4 | blocked |activate targets 71609 (Mysterious Portal) have no spawn |
| 10610 | Off to the Races | 15 | thayd | E | 0 | blocked |givers 75865 (Race Recruiter Octane) have no spawn |
| 10611 | The Greatest Race | 15 | thayd | E | 6 | ok | |
| 9439 | An Ancient Test | 1 | illium | D | 4 | blocked |givers 58486 (The Caretaker) have no spawn; talk targets 59041 (Artemis Zin) have no spawn; talk targets 58989 (The Caretaker) have no spawn |
| 9443 | Legend of Nexus | 1 | illium | D | 1 | ok | |
| 9737 | Pay Tribute! | 10 | illium | D | 1 | blocked |givers 66258 (Effigy Engineer Barnard) have no spawn; receivers 66258 (Effigy Engineer Barnard) have no spawn |
| 9970 | The Scattered Pyre | 10 | illium | D | 1 | blocked |givers 67347 (Flaming Gourd) have no spawn; receivers 67356 (Memory of the Burned) have no spawn; activate targets 70329 (Burning Doll) have no spawn |
| 9876 | Traveling to Illium | 13 | illium | D | 1 | ok | |
| 9877 | To the City of Illium | 13 | illium | D | 1 | ok | |
| 9102 | Chromatic Magnificence | 14 | illium | D | 1 | ok | |
| 9159 | Housing of the Future | 14 | illium | D | 4 | ok |activation prerequisites of 54251 (Protostar Tram), 54252 (Protostar Tram), 54254 (Protostar Tram) use unhandled prerequisite types 68 |
| 9368 | Illium Tours | 14 | illium | D | 1 | blocked |activate targets 57065 (Illium Tour Holoprojector) have no spawn |
| 9878 | Illium Awaits | 14 | illium | D | 2 | blocked |givers 69954 (Tour Guide Aexa) have no spawn |
| 9902 | Illium Tour: Travel and Trade | 14 | illium | D | 2 | ok | |
| 9903 | Illium Tour: Equipment and Education | 14 | illium | D | 2 | ok | |
| 9904 | Illium Tour: Seat of the Empire | 14 | illium | D | 2 | ok | |
| 8833 | Sim Core: Marvelous Mimicry | 15 | illium | D | 5 | at_risk |activate spells of 53522 (Transimulator Interface) have effect types no handler runs: SetBusy 0x6B |
| 9150 | Troubleshoot Sim Core A-01 [GROUP 5+] | 15 | illium | D | 1 | ok | |
| 10097 | Alpha Sanctum Expedition | 15 | illium | D | 4 | blocked |activate targets 71610 (Mysterious Portal) have no spawn |
| 10612 | Off to the Races | 15 | illium | D | 0 | blocked |givers 75865 (Race Recruiter Octane) have no spawn |
| 10613 | The Greatest Race | 15 | illium | D | 6 | ok | |

## Path missions that are not ok

| Mission | Name | Zone | Path | Type | Status | Reasons |
|---|---|---|---|---|---|---|
| 3180 | OPERATIONS: Rockridge Recovery | algoroc | Explorer | Activate checklist | blocked | targets 53484 (Dead Explorer), 53504 (Dead Explorer), 53505 (Dead Explorer) and 1 more have no spawn |
| 1029 | ASSASSINATION: Kill the Protector | algoroc | Soldier | Soldier assassinate | blocked | targets 23850 (Eldan Protector Mark II) have no spawn |
| 1288 | OPERATIONS: Camera Conundrum | deradune | Explorer | Activate checklist | blocked | targets 26421 (Surveillance Camera Station) have no spawn |
| 1697 | DEMOLITION: Clearing the Air | ellevar | Soldier | Soldier demolition | blocked | targets 30529 (Poisoned Supplies) have no spawn |
| 1699 | RESCUE OP: All Tangled Up | ellevar | Soldier | Soldier rescue | blocked | targets 30881 (Suspicious Cocoon) have no spawn |
| 1732 | ASSASSINATION: The Roboticist | ellevar | Soldier | Soldier assassinate | blocked | targets 31173 (Roboticist Anglefin) have no spawn |
| 1811 | OPERATIONS: Shrine of the Masters | ellevar | Explorer | Activate checklist | blocked | targets 33113 (Logic Console), 33121 (Logic Console), 33122 (Logic Console) and 1 more have no spawn |
| 3205 | OPERATIONS: Eyes on the Osun | galeras | Explorer | Activate checklist | blocked | targets 53771 (Stealthed Base Station) have no spawn |
| 1093 | DEMOLITION: Blow up the Bugs | auroria | Soldier | Soldier demolition | blocked | targets 24701 (Listening Device) have no spawn |
| 1734 | DEMOLITION: Mineral Mayhem | auroria | Soldier | Soldier demolition | blocked | targets 31218 (Load of Ore) have no spawn |
| 3148 | SWAT: Hard to Swallow | thayd | Soldier | Soldier SWAT | blocked | targets 52638 (Mutated Carrot Sprout), 52636 (Mutated Celery Sprout), 52611 (Mutated Radish Sprout) have no spawn |

## Quest items

| Item | Name | Quests | Use spell | Status | Reasons |
|---|---|---|---|---|---|
| 6752 | Eldan Security Shield Generator | 3626 | 23253 | ok |  |
| 6753 | Exo-Lab042 Datacube | 3626 | 23192 | ok |  |
| 6875 | Elemental Matrix | 3626 | 23256 | ok |  |
| 6883 | Glop Gun | 3651 | 23229 | ok |  |
| 6912 | Datachron Tracking Program | 3668 | 24037 | at_risk | ItemSpecial spell 24037 has effect types no handler runs: RavelSignal 0x51 |
| 7117 | Helix's Chest | 3915 | 25306 | ok |  |
| 7118 | Helix's Legs{p: Helix's Legs} | 3915 | 25306 | ok |  |
| 7119 | Helix's Arms{p: Helix's Arms} | 3915 | 25306 | ok |  |
| 7331 | Helix's Head | 3915 | 25306 | ok |  |
| 12052 | Helix's Body Parts{p:Helix's Body Parts} | 3915 | 25306 | ok |  |
| 13385 | Rocket Launcher | 6334 | 30193 | ok |  |

All quests (including the ok ones, with every objective) are in the JSON file next to this one.

To reproduce: `cd apps/bezgelor_world && ../../scripts/limited.sh mix test test/sweep/audit_test.exs --include audit`
(`SWEEP_ZONE=algoroc,celestion` and `SWEEP_QUEST=4023` narrow it; `SWEEP_REPORT` sets the output base name).
