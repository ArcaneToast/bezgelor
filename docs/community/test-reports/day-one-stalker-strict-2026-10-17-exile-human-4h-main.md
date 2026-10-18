# Day one: stalker (Exile), strict mode - 4h

An automated headless client created a fresh Exile Human Stalker (veteran start) and levelled
against the strict ruleset. The Exile stalker stopped at level 13/15 when the 4h budget ran out -
the first Exile run of the wave to miss the target, with 178 deaths: like its Dominion
pair-mate, the strict ruleset's no-rest rule grinds a stealth class down, and this one also
burned time in world 22 (an out-of-sequence world visit at level 6) and a teleport failure
pair. 154 quests completed, 15 accepted-but-not-completed, 17 blockers.

| | |
|---|---|
| Commit | 4e15f7c8 |
| Class / Race | Stalker / Human (Exile, veteran start) |
| Start | world 426 (Northern Wilds) at level 3 |
| Result | stopped - level 13/15 at budget (14460.9 s) |
| Quests | 154 completed, 14 accepted but not completed |
| Deaths | 178 |
| Reproduce | `DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one` |


- Result: **stopped** at the 14400 s budget; reached level **13** (target 15)
- Runtime: 14460.9 s (241 min)
- Character: %{id: 1, level: 13, class: 5, deaths: 178, faction: 167, world: 51}
- Quests completed: 154; accepted but not completed: 14
- Blockers: 17 distinct (objective_stuck 12, teleport_failed 2, spell_not_known 1, accept_refused 1, unsupported_objective 1)

## Levels

| Level | At (s) |
|---|---|
| Level | At (s) |
|---|---|
| 3 | 4.4 |
| 4 | 368.1 |
| 5 | 601.0 |
| 6 | 738.1 |
| 7 | 1573.9 |
| 8 | 1932.7 |
| 9 | 2797.3 |
| 10 | 3978.1 |
| 11 | 4533.5 |
| 12 | 6101.8 |
| 13 | 12151.8 |
## Worlds

| World | At (s) | Level |
|---|---|---|
| 426 | 4.4 | 3 |
| 426 | 6.3 | 3 |
| 51 | 649.1 | 5 |
| 22 | 1307.3 | 6 |
| 51 | 1311.5 | 6 |
| 3406 | 1600.5 | 7 |
| 51 | 1615.6 | 7 |
## Quests completed

| Quest | Level | Title | Duration (s) |
|---|---|---|---|
| 3480 | 3 | Reporting for Duty | 121.3 |
| 3667 | 3 | The Tower | 2.0 |
| 3486 | 3 | Empowered Tower | 64.4 |
| 8961 | 3 | Wreckage Refuge | 0.6 |
| 10138 | 3 | Stormy Weather | 0.6 |
| 3689 | 3 | Body in the Snow | 0.6 |
| 3671 | 4 | Setting Up Camp | 0.6 |
| 3668 | 4 | Indigenous Intelligence | 165.8 |
| 3741 | 4 | Scattered Supplies | 8.6 |
| 3886 | 4 | Fiery Distraction | 6.3 |
| 3797 | 4 | Securing the Area | 87.3 |
| 4526 | 4 | Spatial Anomaly | 2.0 |
| 3673 | 4 | Contact with Thayd | 5.0 |
| 8960 | 4 | Finding the Primal Disruptor | 0.6 |
| 3712 | 4 | Final Farewell | 0.6 |
| 9153 | 4 | A Widow's Closure | 0.6 |
| 3487 | 5 | Shellshock! | 149.7 |
| 3963 | 5 | More Important Than Revenge | 2.8 |
| 3781 | 5 | Captives of the Dominion | 4.4 |
| 8962 | 5 | A Banner Day | 0.6 |
| 3670 | 5 | Calm Before the Storm | 1.0 |
| 3780 | 6 | Deadstar Annihilation | 67.8 |
| 4949 | 6 | Tree Hugger | 14.1 |
| 4609 | 6 | The Loftite Hunt Begins | 0.6 |
| 4541 | 6 | Troublesome Tremors | 5.0 |
| 10126 | 6 | Expedition: They Came from Fragment Zero! | 4.8 |
| 6680 | 6 | Nature's Nightlight | 4.4 |
| 9087 | 6 | Touring Woodhaven | 5.6 |
| 8860 | 6 | The Protectors of Celestion | 263.7 |
| 6679 | 6 | Flower Brigade | 154.5 |
| 6674 | 6 | Catch and Release | 20.0 |
| 6675 | 6 | From the Ashes of Greenbough | 6.9 |
| 6671 | 6 | A Fiery Escape | 8.0 |
| 6670 | 6 | Reclaiming Greenbough | 53.7 |
| 6672 | 6 | Greenbough Guardian | 5.4 |
| 6673 | 6 | Firefighting | 5.9 |
| 6805 | 6 | Journey to Woodhaven | 7.4 |
| 10071 | 6 | Support Training: Tanking | 18.4 |
| 6677 | 6 | Restoring the Balance | 28.6 |
| 6678 | 6 | Dear to My Heart | 1.8 |
| 4948 | 6 | Release the Hounds  | 4.7 |
| 4544 | 6 | Sweep and Clear | 7.9 |
| 8953 | 6 | The Algoroc Accord | 0.6 |
| 4520 | 6 | Tremor Ridge Kidnappings | 23.9 |
| 4523 | 6 | Local Loftite Discoveries | 13.3 |
| 5317 | 6 | An Eye for the Color | 1.0 |
| 9164 | 6 | Touring Tremor Ridge | 5.0 |
| 9452 | 6 | Venture into Algoroc! | 1.2 |
| 4519 | 7 | Protostar SOS | 1.1 |
| 4525 | 7 | Repairing the Core | 5.4 |
| 4528 | 7 | Bots Can't Swim | 22.8 |
| 4527 | 7 | Irradiated Creatures | 63.8 |
| 4530 | 7 | Protostar Pure Loftite Survey | 7.0 |
| 4536 | 7 | Yeti Extermination | 116.5 |
| 4946 | 7 | Dragged Off.... | 6.2 |
| 3792 | 7 | Trapped | 134.1 |
| 4951 | 7 | Weapons of War | 48.2 |
| 6619 | 7 | The Watcher's Way | 22.6 |
| 6618 | 7 | Sanctuary Enshrined | 12.5 |
| 6620 | 7 | Predators and Prey | 165.8 |
| 6621 | 7 | Tools of the Trade | 6.9 |
| 6623 | 7 | Stitched Together | 11.7 |
| 6624 | 7 | Composing a Toxoid | 146.3 |
| 6628 | 7 | A Heralded Horn | 20.4 |
| 6629 | 7 | Watcher's Warning | 108.1 |
| 9025 | 7 | An Explorer's Delicacy | 0.6 |
| 6626 | 8 | End of the Elders | 22.0 |
| 6797 | 8 | Tampered Signals | 4.5 |
| 6622 | 8 | Preyfinder's Demise | 45.1 |
| 6660 | 8 | Information Extraction | 30.4 |
| 6661 | 8 | Moodie Necropsy | 10.0 |
| 6662 | 8 | Grave Robbery | 9.3 |
| 6663 | 8 | Relic Calling | 13.9 |
| 6668 | 8 | Science Lesson | 5.6 |
| 6666 | 8 | Bad Vibes | 23.0 |
| 6669 | 8 | Dance, Moodie, Dance | 2.8 |
| 6665 | 8 | Vegging Out | 26.4 |
| 6659 | 8 | A Visit to the Doctor | 1.2 |
| 4971 | 8 | Marooned | 1.8 |
| 3769 | 8 | Up, Up, and Away | 7.0 |
| 4952 | 8 | DRED Reckoning | 30.6 |
| 3785 | 8 | Unwelcome Guests | 61.5 |
| 3765 | 8 | He's the Brains | 43.7 |
| 3771 | 8 | Disturbing Data | 46.2 |
| 4538 | 8 | Expensive Diet | 132.0 |
| 3782 | 8 | Dead Silence | 2.0 |
| 4714 | 9 | Miner Savior | 58.6 |
| 5024 | 9 | Rotten Roan | 4.9 |
| 3912 | 9 | Roan Killers | 113.4 |
| 4764 | 9 | A Noble Deed | 1.8 |
| 4780 | 9 | Sizing Up the Situation | 0.6 |
| 5234 | 9 | Alerting the Judge | 0.8 |
| 4784 | 9 | The Justice Assembly | 3.7 |
| 4789 | 9 | The Next Steps | 0.9 |
| 4786 | 9 | An Explosive Disruption | 5.1 |
| 4705 | 9 | Vigilante Justice | 37.6 |
| 4707 | 9 | An Emergency of Granok Proportions | 0.6 |
| 4713 | 9 | Medical Mishap | 140.6 |
| 5021 | 9 | Fire and Forget | 4.5 |
| 4109 | 9 | Stop the Drilling | 4.9 |
| 6998 | 9 | Gargantuan Tale | 3.1 |
| 6999 | 9 | Hijunga Defenses | 78.5 |
| 7000 | 9 | Rowsdower at Stake | 6.0 |
| 7002 | 9 | Breaking Free | 10.0 |
| 7055 | 9 | Wayfarer's Passage | 2.2 |
| 7003 | 9 | Swapping Troubles | 8.8 |
| 7004 | 9 | Biting Back | 80.7 |
| 7005 | 9 | Risky Riches | 11.9 |
| 7006 | 9 | On to Sylvan Glade | 2.0 |
| 7022 | 9 | Herbal Remedy | 57.5 |
| 7357 | 9 | Trials of a Matria | 1.3 |
| 4023 | 9 | Gallow's Departed | 39.5 |
| 6968 | 10 | Gather the Crew | 12.9 |
| 6969 | 10 | Making Contact | 10.0 |
| 6974 | 10 | Of Augmentation and Aggression | 61.7 |
| 6970 | 10 | Follow the Data | 12.5 |
| 6971 | 10 | A Taste of Augmentation | 8.5 |
| 6972 | 10 | Caretaker Showdown | 7.8 |
| 9763 | 10 | [Dungeon] Protogames Preparations | 0.6 |
| 6975 | 10 | GOOPed! | 136.7 |
| 8813 | 10 | In Memory | 5.6 |
| 5034 | 10 | The Lurking Terror | 19.4 |
| 4719 | 10 | Beyond the Realm of Medicine | 3.0 |
| 4785 | 10 | Emergency Extraction | 468.9 |
| 4723 | 10 | Thieving Skeech | 64.9 |
| 3915 | 10 | A Freebot Puzzle | 65.1 |
| 4711 | 10 | Prohibition | 45.7 |
| 3927 | 10 | The War On Slush | 47.1 |
| 3925 | 10 | Slushed Away | 1233.4 |
| 8857 | 10 | Crushing the Crowes | 19.7 |
| 4718 | 10 | Rummage for Clues | 49.8 |
| 6973 | 10 | Careful Pickings | 47.2 |
| 8825 | 11 | Popping Spiders | 64.5 |
| 8816 | 11 | Unwinding Webs | 62.8 |
| 8842 | 11 | Invading Arachnids | 935.7 |
| 8853 | 11 | Silk Prison | 46.4 |
| 7051 | 11 | Covert Communications | 19.7 |
| 6981 | 11 | Ghost Intel | 62.7 |
| 6982 | 11 | Reprogramming Interrogation | 40.3 |
| 6983 | 11 | Sum Zero Aggressor | 1352.9 |
| 6984 | 11 | Divert Attention | 65.6 |
| 6985 | 11 | Going Out with a Blast | 83.5 |
| 6986 | 11 | Shoot for the Stars | 41.3 |
| 6987 | 11 | Invasive Intelligence | 134.6 |
| 6990 | 11 | Research and Development | 413.8 |
| 6989 | 11 | Listen Like Shadows | 45.9 |
| 7617 | 11 | Rockridge Rascals | 236.6 |
| 7618 | 11 | Small But Effective | 41.5 |
| 7627 | 11 | Cat Burglary | 45.4 |
| 4029 | 11 | Choppin' Down Stumpkins | 613.0 |
| 4737 | 11 | Freedom at Any Cost | 26.7 |
| 4741 | 11 | Breakout | 88.5 |
| 4771 | 11 | Automated Demolition | 43.6 |
| 4294 | 11 | A Call to Arm | 41.2 |
## Quests not completed

| Quest | Level | Title |
|---|---|---|
| 3777 | 6 | By Leaps and Bounds |
| 6625 | 7 | Flush the Ambush |
| 7613 | 8 | WANTED: Grevitch the Gruesome [GROUP 2+] |
| 6667 | 8 | Moodoo Voodoo |
| 3786 | 8 | Technical Difficulties |
| 3766 | 8 | They're Back! |
| 3889 | 8 | WANTED: Demonclaw [GROUP 2+] |
| 5284 | 8 | Mining Opportunity |
| 7001 | 9 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] |
| 7023 | 9 | Sylvan Test of Spirit |
| 9798 | 10 | [Dungeon] Academic Excellence |
| 7108 | 11 | WANTED: Darkbite [GROUP 2+] |
| 5408 | 11 | A Grim Inquisition |
| 4743 | 11 | Fiery Vengeance |
| 3939 | 11 | Alpha Strike |
## Blockers

| At (s) | Level | World | Kind | Detail |
|---|---|---|---|---|
| 1304.0 | 6 | 51 | objective_stuck | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (186 s last) |
| 2477.0 | 8 | 51 | objective_stuck | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 1/5 after 3 attempts (0 s last) |
| 2994.2 | 9 | 51 | objective_stuck | kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last) |
| 3198.1 | 9 | 51 | spell_not_known | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list |
| 3199.2 | 9 | 51 | objective_stuck | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) |
| 3247.6 | 9 | 51 | accept_refused | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |
| 3268.1 | 9 | 51 | objective_stuck | activate [16680]; objective text: "Destroy $(creature=16680)"; progress 3/4 after 3 attempts (4 s last) |
| 3414.2 | 9 | 51 | unsupported_objective | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |
| 3519.6 | 9 | 51 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 51 {3202.64, -930.9461, -2923.296}; server said [""] |
| 3691.8 | 9 | 51 | objective_stuck | kill [13639]; objective text: "Find and kill $(creature=13639)"; progress 0/1 after 3 attempts (0 s last) |
| 4420.1 | 10 | 51 | objective_stuck | kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last) |
| 4699.6 | 11 | 51 | objective_stuck | {:spell, 36715, []}; objective text: "Use the Vind's Tracking Sense"; progress 0/1 after 3 attempts (2 s last) |
| 6035.8 | 11 | 51 | objective_stuck | kill [67944]; objective text: "Complete the Protogames Academy"; progress 0/1 after 3 attempts (0 s last) |
| 7874.7 | 12 | 51 | objective_stuck | kill [33850]; objective text: "Kill $(creature=33850)"; progress 0/1 after 3 attempts (0 s last) |
| 12728.1 | 13 | 51 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 51 {4440.15, -1105.721, -3939.031}; server said [""] |
| 12748.1 | 13 | 51 | objective_stuck | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |
| 13240.5 | 13 | 51 | objective_stuck | activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (194 s last) |## Notes

created Day200 (character 1) from CharacterCreation 343; ServerCharacterCreate world 426
[1310 s, level 6] back to world 51 (the run was taken to world 22)
[1614 s, level 7] 10071 "Support Training: Tanking" is turned in in world 51
[1614 s, level 7] back to world 51 to hand in quests
[2143 s, level 8] repair at "Merchant Clara Clearfield": :server_repair_completed 
[2476 s, level 8] repair at "Quartermaster Zoya Kevich": :server_repair_completed 
[3520 s, level 9] repair at "Merchant Petroko": :server_generic_error 11
[3653 s, level 9] repair at "Merchant Petroko": :server_generic_error 11
[3732 s, level 9] repair at "Merchant Clara Clearfield": :server_repair_completed 
[5385 s, level 11] repair at "Merchant Holdster": :server_repair_completed 
[6036 s, level 11] repair at "Merchant Windsmith": :server_repair_completed 
[6166 s, level 12] repair at "Vendorbot 9000": :server_repair_completed 
[6829 s, level 12] repair at "Merchant Petroko": :server_repair_completed 
[7663 s, level 12] repair at "Merchant Windstem": :server_repair_completed 
