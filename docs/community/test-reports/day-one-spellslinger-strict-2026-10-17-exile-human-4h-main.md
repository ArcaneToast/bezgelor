# Day one: spellslinger (Exile), strict mode - 4h

An automated headless client created a fresh Exile Human Spellslinger (veteran start) and
levelled against the strict ruleset. The Exile spellslinger stopped at level 13/15 when the
4h budget ran out, with 242 deaths and a distinctive failure: 14 quest_item_missing blockers
(the bot accepted quests whose quest item was never granted, so their objectives could not be
attempted) - the class's Sign of Fire/gap-closer kit also died hardest yet under the strict
no-rest rule.

| | |
|---|---|
| Commit | 0b5c426d |
| Class / Race | Spellslinger / Human (Exile, veteran start) |
| Start | world 426 (Northern Wilds) at level 3 |
| Result | stopped - level 13/15 at budget (14414.1 s) |
| Quests | 170 completed, 16 accepted but not completed |
| Deaths | 242 |
| Reproduce | `DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one` |


- Result: **stopped** at the 14400 s budget; reached level **13** (target 15)
- Runtime: 14414.1 s (240 min)
- Character: %{id: 1, level: 13, class: 8, deaths: 242, faction: 167, world: 22}
- Quests completed: 170; accepted but not completed: 16
- Blockers: 35 distinct (objective_stuck 16, quest_item_missing 14, teleport_failed 2, spell_not_known 1, no_heal 1, unsupported_objective 1)

## Levels

| Level | At (s) |
|---|---|
| Level | At (s) |
|---|---|
| 3 | 4.0 |
| 4 | 818.0 |
| 5 | 1450.5 |
| 6 | 1831.2 |
| 7 | 2356.9 |
| 8 | 2823.7 |
| 9 | 4210.1 |
| 10 | 5652.1 |
| 11 | 6320.4 |
| 12 | 7043.2 |
| 13 | 11788.3 |
## Worlds

| World | At (s) | Level |
|---|---|---|
| 426 | 4.0 | 3 |
| 426 | 6.0 | 3 |
| 51 | 1622.8 | 5 |
| 22 | 1842.7 | 6 |
| 51 | 1846.9 | 6 |
| 3406 | 2382.7 | 7 |
| 51 | 2388.2 | 7 |
## Quests completed

| Quest | Level | Title | Duration (s) |
|---|---|---|---|
| 3480 | 3 | Reporting for Duty | 304.5 |
| 3667 | 3 | The Tower | 2.0 |
| 3486 | 3 | Empowered Tower | 102.7 |
| 8961 | 3 | Wreckage Refuge | 0.6 |
| 10138 | 3 | Stormy Weather | 0.6 |
| 3689 | 3 | Body in the Snow | 0.6 |
| 3671 | 4 | Setting Up Camp | 0.6 |
| 3668 | 4 | Indigenous Intelligence | 394.7 |
| 3741 | 4 | Scattered Supplies | 8.6 |
| 3886 | 4 | Fiery Distraction | 6.3 |
| 3797 | 4 | Securing the Area | 179.9 |
| 4526 | 4 | Spatial Anomaly | 2.0 |
| 3673 | 4 | Contact with Thayd | 5.0 |
| 8960 | 4 | Finding the Primal Disruptor | 0.6 |
| 3712 | 4 | Final Farewell | 0.6 |
| 9153 | 4 | A Widow's Closure | 0.6 |
| 3487 | 5 | Shellshock! | 506.9 |
| 3963 | 5 | More Important Than Revenge | 2.8 |
| 3781 | 5 | Captives of the Dominion | 23.4 |
| 8962 | 5 | A Banner Day | 19.6 |
| 3670 | 5 | Calm Before the Storm | 1.0 |
| 3780 | 6 | Deadstar Annihilation | 111.8 |
| 4949 | 6 | Tree Hugger | 55.9 |
| 4609 | 6 | The Loftite Hunt Begins | 0.6 |
| 4541 | 6 | Troublesome Tremors | 5.0 |
| 3777 | 6 | By Leaps and Bounds | 32.8 |
| 4544 | 6 | Sweep and Clear | 7.9 |
| 10126 | 6 | Expedition: They Came from Fragment Zero! | 4.7 |
| 6680 | 6 | Nature's Nightlight | 4.4 |
| 9087 | 6 | Touring Woodhaven | 5.7 |
| 8860 | 6 | The Protectors of Celestion | 510.9 |
| 6679 | 6 | Flower Brigade | 334.5 |
| 6674 | 6 | Catch and Release | 20.0 |
| 6675 | 6 | From the Ashes of Greenbough | 6.7 |
| 6671 | 6 | A Fiery Escape | 8.6 |
| 6670 | 6 | Reclaiming Greenbough | 121.3 |
| 6672 | 6 | Greenbough Guardian | 5.3 |
| 6673 | 6 | Firefighting | 5.7 |
| 6805 | 6 | Journey to Woodhaven | 7.4 |
| 6677 | 6 | Restoring the Balance | 28.7 |
| 6678 | 6 | Dear to My Heart | 1.8 |
| 4948 | 6 | Release the Hounds  | 4.7 |
| 8953 | 6 | The Algoroc Accord | 0.6 |
| 4520 | 6 | Tremor Ridge Kidnappings | 32.2 |
| 4523 | 6 | Local Loftite Discoveries | 13.2 |
| 5317 | 6 | An Eye for the Color | 0.8 |
| 9164 | 6 | Touring Tremor Ridge | 4.8 |
| 9452 | 6 | Venture into Algoroc! | 1.2 |
| 4519 | 7 | Protostar SOS | 1.0 |
| 4525 | 7 | Repairing the Core | 5.1 |
| 4528 | 7 | Bots Can't Swim | 22.5 |
| 4527 | 7 | Irradiated Creatures | 101.1 |
| 4530 | 7 | Protostar Pure Loftite Survey | 7.0 |
| 4536 | 7 | Yeti Extermination | 93.4 |
| 4946 | 7 | Dragged Off.... | 6.1 |
| 3792 | 7 | Trapped | 97.2 |
| 4951 | 7 | Weapons of War | 1786.2 |
| 6619 | 7 | The Watcher's Way | 22.6 |
| 6618 | 7 | Sanctuary Enshrined | 12.4 |
| 6620 | 7 | Predators and Prey | 310.0 |
| 6621 | 7 | Tools of the Trade | 6.9 |
| 6625 | 7 | Flush the Ambush | 138.1 |
| 6624 | 7 | Composing a Toxoid | 223.9 |
| 6623 | 7 | Stitched Together | 11.3 |
| 6628 | 7 | A Heralded Horn | 31.6 |
| 6629 | 7 | Watcher's Warning | 177.8 |
| 9025 | 7 | An Explorer's Delicacy | 0.6 |
| 6626 | 8 | End of the Elders | 55.3 |
| 6797 | 8 | Tampered Signals | 4.5 |
| 6622 | 8 | Preyfinder's Demise | 29.3 |
| 6660 | 8 | Information Extraction | 49.3 |
| 6661 | 8 | Moodie Necropsy | 10.0 |
| 6662 | 8 | Grave Robbery | 9.8 |
| 6663 | 8 | Relic Calling | 26.7 |
| 6668 | 8 | Science Lesson | 5.6 |
| 6666 | 8 | Bad Vibes | 23.0 |
| 6669 | 8 | Dance, Moodie, Dance | 2.8 |
| 6665 | 8 | Vegging Out | 35.7 |
| 6659 | 8 | A Visit to the Doctor | 1.2 |
| 4971 | 8 | Marooned | 1.8 |
| 5284 | 8 | Mining Opportunity | 0.6 |
| 4952 | 8 | DRED Reckoning | 51.2 |
| 3785 | 8 | Unwelcome Guests | 88.8 |
| 3765 | 8 | He's the Brains | 157.7 |
| 3771 | 8 | Disturbing Data | 46.1 |
| 4538 | 8 | Expensive Diet | 171.1 |
| 3782 | 8 | Dead Silence | 1.9 |
| 4714 | 9 | Miner Savior | 93.2 |
| 5024 | 9 | Rotten Roan | 4.9 |
| 3912 | 9 | Roan Killers | 250.6 |
| 4764 | 9 | A Noble Deed | 2.1 |
| 4780 | 9 | Sizing Up the Situation | 0.7 |
| 5234 | 9 | Alerting the Judge | 0.8 |
| 4784 | 9 | The Justice Assembly | 3.7 |
| 4789 | 9 | The Next Steps | 0.9 |
| 4786 | 9 | An Explosive Disruption | 5.1 |
| 4705 | 9 | Vigilante Justice | 27.6 |
| 4707 | 9 | An Emergency of Granok Proportions | 0.6 |
| 4713 | 9 | Medical Mishap | 159.1 |
| 5021 | 9 | Fire and Forget | 4.5 |
| 4109 | 9 | Stop the Drilling | 4.8 |
| 7005 | 9 | Risky Riches | 11.6 |
| 6998 | 9 | Gargantuan Tale | 3.1 |
| 6999 | 9 | Hijunga Defenses | 115.4 |
| 7000 | 9 | Rowsdower at Stake | 6.0 |
| 7002 | 9 | Breaking Free | 10.2 |
| 7055 | 9 | Wayfarer's Passage | 2.2 |
| 7003 | 9 | Swapping Troubles | 8.8 |
| 7004 | 9 | Biting Back | 126.8 |
| 7006 | 9 | On to Sylvan Glade | 2.0 |
| 7022 | 9 | Herbal Remedy | 56.7 |
| 7357 | 9 | Trials of a Matria | 1.3 |
| 7023 | 9 | Sylvan Test of Spirit | 13.7 |
| 7024 | 9 | Sylvan Test of Courage | 21.8 |
| 7025 | 9 | Sylvan Test of Heart | 39.3 |
| 8759 | 9 | Crowning Ceremony | 1.7 |
| 4023 | 9 | Gallow's Departed | 1.5 |
| 9763 | 10 | [Dungeon] Protogames Preparations | 0.6 |
| 7590 | 10 | Meet the Explorers Union | 0.8 |
| 6968 | 10 | Gather the Crew | 12.9 |
| 6969 | 10 | Making Contact | 10.0 |
| 6974 | 10 | Of Augmentation and Aggression | 147.4 |
| 6970 | 10 | Follow the Data | 12.5 |
| 6971 | 10 | A Taste of Augmentation | 8.5 |
| 6972 | 10 | Caretaker Showdown | 7.7 |
| 8813 | 10 | In Memory | 5.6 |
| 6975 | 10 | GOOPed! | 155.6 |
| 6973 | 10 | Careful Pickings | 7.1 |
| 5034 | 10 | The Lurking Terror | 43.1 |
| 4719 | 10 | Beyond the Realm of Medicine | 3.0 |
| 4785 | 10 | Emergency Extraction | 151.9 |
| 4723 | 10 | Thieving Skeech | 46.1 |
| 3915 | 10 | A Freebot Puzzle | 106.7 |
| 4711 | 10 | Prohibition | 44.2 |
| 3927 | 10 | The War On Slush | 47.2 |
| 8857 | 10 | Crushing the Crowes | 19.7 |
| 4294 | 11 | A Call to Arm | 22.1 |
| 3939 | 11 | Alpha Strike | 132.1 |
| 3930 | 11 | The Final Showdown | 99.2 |
| 5425 | 11 | Gallow's Savior | 1.1 |
| 4727 | 11 | Seeking Forster | 3.7 |
| 5407 | 11 | Tracking the Trapper | 3.7 |
| 3918 | 11 | Too Many Girrok! | 195.2 |
| 4771 | 11 | Automated Demolition | 2.2 |
| 4029 | 11 | Choppin' Down Stumpkins | 196.5 |
| 4737 | 11 | Freedom at Any Cost | 5.8 |
| 4741 | 11 | Breakout | 31.4 |
| 7616 | 11 | Corrupted Reconnaissance | 239.9 |
| 7617 | 11 | Rockridge Rascals | 51.5 |
| 7618 | 11 | Small But Effective | 3.5 |
| 7627 | 11 | Cat Burglary | 7.4 |
| 8842 | 11 | Invading Arachnids | 440.6 |
| 8853 | 11 | Silk Prison | 8.4 |
| 8825 | 11 | Popping Spiders | 64.7 |
| 8816 | 11 | Unwinding Webs | 64.5 |
| 7051 | 11 | Covert Communications | 19.7 |
| 6981 | 11 | Ghost Intel | 62.8 |
| 6982 | 11 | Reprogramming Interrogation | 40.3 |
| 6983 | 11 | Sum Zero Aggressor | 1292.9 |
| 6989 | 11 | Listen Like Shadows | 45.9 |
| 6987 | 11 | Invasive Intelligence | 133.6 |
| 6990 | 11 | Research and Development | 157.2 |
| 6984 | 11 | Divert Attention | 6.8 |
| 6985 | 11 | Going Out with a Blast | 64.4 |
| 6986 | 11 | Shoot for the Stars | 41.1 |
| 6961 | 12 | A Meeting of Minds | 40.0 |
| 6953 | 12 | Trespasser | 40.1 |
| 6957 | 12 | Further Analysis | 241.2 |
| 6955 | 12 | Seeking the Source | 62.2 |
| 6956 | 12 | The Lifeblood Pool | 40.4 |
## Quests not completed

| Quest | Level | Title |
|---|---|---|
| 10072 | 6 | Support Training: Healing |
| 7613 | 8 | WANTED: Grevitch the Gruesome [GROUP 2+] |
| 6667 | 8 | Moodoo Voodoo |
| 3786 | 8 | Technical Difficulties |
| 3769 | 8 | Up, Up, and Away |
| 3766 | 8 | They're Back! |
| 3889 | 8 | WANTED: Demonclaw [GROUP 2+] |
| 7001 | 9 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] |
| 9798 | 10 | [Dungeon] Academic Excellence |
| 3925 | 10 | Slushed Away |
| 3913 | 11 | WANTED: Blackpaw [GROUP 2+] |
| 5408 | 11 | A Grim Inquisition |
| 4743 | 11 | Fiery Vengeance |
| 7108 | 11 | WANTED: Darkbite [GROUP 2+] |
| 6995 | 12 | Primal Extraction |
| 6964 | 12 | Spilling Lifeblood |
## Blockers

| At (s) | Level | World | Kind | Detail |
|---|---|---|---|---|
| 2383.9 | 7 | 3406 | no_heal | no healing ability in the action set [27638, 20684, 20325, 20718, 30666, 23441] |
| 2386.4 | 7 | 3406 | objective_stuck | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (1 s last) |
| 2862.9 | 8 | 51 | quest_item_missing | the quest's item 12635 is not in the bags, so the unit 20794 cannot be used |
| 2862.9 | 8 | 51 | quest_item_missing | the quest's item 12635 is not in the bags, so the unit 20795 cannot be used |
| 2863.0 | 8 | 51 | quest_item_missing | the quest's item 12635 is not in the bags, so the unit 13636 cannot be used |
| 2863.1 | 8 | 51 | quest_item_missing | the quest's item 12635 is not in the bags, so the unit 20797 cannot be used |
| 2863.2 | 8 | 51 | quest_item_missing | the quest's item 12635 is not in the bags, so the unit 61548 cannot be used |
| 2863.2 | 8 | 51 | quest_item_missing | the quest's item 12635 is not in the bags, so the unit 20798 cannot be used |
| 2902.3 | 8 | 51 | quest_item_missing | the quest's item 12635 is not in the bags, so the unit 20796 cannot be used |
| 2902.5 | 8 | 51 | objective_stuck | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |
| 4130.1 | 8 | 51 | objective_stuck | kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last) |
| 4421.1 | 9 | 51 | spell_not_known | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list |
| 4422.1 | 9 | 51 | objective_stuck | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) |
| 4485.7 | 9 | 51 | objective_stuck | activate [16680]; objective text: "Destroy $(creature=16680)"; progress 3/4 after 3 attempts (4 s last) |
| 4486.5 | 9 | 51 | quest_item_missing | the quest's item 6938 is not in the bags, so the unit 20795 cannot be used |
| 4486.6 | 9 | 51 | quest_item_missing | the quest's item 6938 is not in the bags, so the unit 20794 cannot be used |
| 4486.7 | 9 | 51 | quest_item_missing | the quest's item 6938 is not in the bags, so the unit 20798 cannot be used |
| 4487.9 | 9 | 51 | objective_stuck | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |
| 4789.0 | 9 | 51 | unsupported_objective | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |
| 5003.1 | 9 | 51 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 51 {3202.64, -930.9461, -2923.296}; server said [""] |
| 5041.8 | 9 | 51 | objective_stuck | kill [13639]; objective text: "Find and kill $(creature=13639)"; progress 0/1 after 3 attempts (0 s last) |
| 6030.6 | 10 | 51 | objective_stuck | kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last) |
| 7258.8 | 12 | 51 | objective_stuck | kill [67944]; objective text: "Complete the Protogames Academy"; progress 0/1 after 3 attempts (0 s last) |
| 8397.6 | 12 | 51 | objective_stuck | kill [20952, 20953, 20955, 20960, 61572, 61571, 24301, 37297]; objective text: "Kill Cartel thugs"; progress 333/1000 after 3 attempts (196 s last) |
| 8834.2 | 12 | 51 | objective_stuck | kill [13803]; objective text: "Kill $(creature=13803)"; progress 0/1 after 3 attempts (0 s last) |
| 9318.4 | 12 | 51 | quest_item_missing | the quest's item 12452 is not in the bags, so the unit 17581 cannot be used |
| 10240.4 | 12 | 51 | objective_stuck | kill [20898, 20899, 20900, 20901, 61605, 61577, 19679, 37309]; objective text: "Kill Grim Slavers"; progress 333/1000 after 3 attempts (215 s last) |
| 10403.3 | 12 | 51 | objective_stuck | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |
| 10442.5 | 12 | 51 | quest_item_missing | the quest's item 12444 is not in the bags, so the unit 17397 cannot be used |
| 10442.5 | 12 | 51 | quest_item_missing | the quest's item 12444 is not in the bags, so the unit 17399 cannot be used |
| 10442.5 | 12 | 51 | quest_item_missing | the quest's item 12444 is not in the bags, so the unit 17398 cannot be used |
| 10481.2 | 12 | 51 | objective_stuck | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |
| 11619.1 | 12 | 51 | objective_stuck | kill [33850]; objective text: "Kill $(creature=33850)"; progress 0/1 after 3 attempts (0 s last) |
| 12888.3 | 13 | 51 | objective_stuck | kill [32586, 32587, 32588, 33608, 33609, 33133, 32589, 33437]; objective text: "Kill ICI Zeta Mechari"; progress 500/1000 after 3 attempts (190 s last) |
| 14205.1 | 13 | 51 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 51 {1992.371094, -864.43335, -3206.158936}; server said [""] |
## Notes

created Day9799 (character 1) from CharacterCreation 344; ServerCharacterCreate world 426
[1116 s, level 4] repair: no vendor in world 426
[1245 s, level 4] repair: no vendor in world 426
[1406 s, level 4] repair: no vendor in world 426
[1533 s, level 5] repair: no vendor in world 426
[1665 s, level 5] repair at "Merchant Anderston": :server_repair_completed 
[1845 s, level 6] back to world 51 (the run was taken to world 22)
[2386 s, level 7] back to world 51 (the run was taken to world 3406)
[4021 s, level 8] repair at "Trader Lukadat": :server_repair_completed 
[5003 s, level 9] repair at "Merchant Petroko": :server_generic_error 11
[5082 s, level 9] repair at "Merchant Clara Clearfield": :server_repair_completed 
[6459 s, level 11] repair at "Armorer Rogall": :server_repair_completed 
