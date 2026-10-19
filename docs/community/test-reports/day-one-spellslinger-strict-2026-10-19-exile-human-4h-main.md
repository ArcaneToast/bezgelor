# Day one: spellslinger (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `cfbf50ec` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 12717.2 s (budget 14400 s) |
| Quests | 193 completed of 212 attempted |
| Deaths | 35 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.8 |
| 4 | 639.1 |
| 5 | 1252.5 |
| 6 | 1691.8 |
| 7 | 2779.6 |
| 8 | 3130.6 |
| 9 | 4294.0 |
| 10 | 5689.9 |
| 11 | 6671.8 |
| 12 | 7390.6 |
| 13 | 9522.4 |
| 14 | 10915.1 |
| 15 | 12716.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 9.0 | 248.3 | 239.3 |
| 8961 | Wreckage Refuge | 3 | completed | 249.2 | 249.8 | 0.6 |
| 3667 | The Tower | 3 | completed | 250.6 | 252.5 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 253.1 | 350.7 | 97.6 |
| 10138 | Stormy Weather | 3 | completed | 351.5 | 352.1 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 353.0 | 353.5 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 354.4 | 354.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 355.5 | 639.1 | 283.6 |
| 3741 | Scattered Supplies | 4 | completed | 639.8 | 648.7 | 8.9 |
| 3886 | Fiery Distraction | 4 | completed | 649.3 | 655.5 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 656.1 | 834.9 | 178.8 |
| 4526 | Spatial Anomaly | 4 | completed | 835.6 | 837.6 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 838.4 | 843.4 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 844.3 | 844.8 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 845.8 | 846.4 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 847.1 | 1452.8 | 605.7 |
| 3963 | More Important Than Revenge | 5 | completed | 1453.4 | 1456.1 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 1456.9 | 1461.3 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 1462.2 | 1462.7 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1463.8 | 1464.7 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1465.3 | 1597.4 | 132.1 |
| 9153 | A Widow's Closure | 4 | completed | 1617.7 | 1637.3 | 19.6 |
| 4949 | Tree Hugger | 6 | completed | 1638.5 | 1684.9 | 46.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1685.5 | 1686.1 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1686.7 | 1691.8 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1692.4 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 2249.6 | 2257.5 | 7.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2258.3 | 2263.4 | 5.2 |
| 6680 | Nature's Nightlight | 6 | completed | 2266.2 | 2270.6 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 2271.5 | 2277.2 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 2278.1 | 2794.2 | 516.2 |
| 6679 | Flower Brigade | 6 | completed | 2281.6 | 2655.5 | 373.9 |
| 6674 | Catch and Release | 6 | completed | 2656.5 | 2676.6 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2677.2 | 2683.9 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 2684.5 | 2695.7 | 11.2 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2696.2 | 2780.7 | 84.4 |
| 6672 | Greenbough Guardian | 6 | completed | 2781.3 | 2786.6 | 5.4 |
| 6673 | Firefighting | 6 | completed | 2787.2 | 2793.1 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 2795.4 | 2803.0 | 7.5 |
| 10072 | Support Training: Healing | 6 | accepted | 2804.2 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 2813.0 | 2841.7 | 28.6 |
| 6678 | Dear to My Heart | 6 | completed | 2842.6 | 2844.4 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 2845.6 | 2850.4 | 4.8 |
| 8953 | The Algoroc Accord | 6 | completed | 2851.0 | 2851.6 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2852.2 | 2885.5 | 33.3 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2886.1 | 2899.3 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 2900.2 | 2901.1 | 0.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2901.7 | 2906.5 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 2907.7 | 2908.9 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 2909.5 | 2910.6 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2911.2 | 2916.3 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2916.9 | 2939.5 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 2940.1 | 3036.8 | 96.7 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 3037.6 | 3044.6 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 3046.0 | 3123.8 | 77.8 |
| 4946 | Dragged Off.... | 7 | completed | 3124.5 | 3130.6 | 6.1 |
| 3792 | Trapped | 7 | completed | 3131.8 | 3219.8 | 88.0 |
| 4951 | Weapons of War | 7 | completed | 3221.0 | 5167.8 | 1946.8 |
| 6619 | The Watcher's Way | 7 | completed | 3224.2 | 3227.8 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 3228.4 | 3240.8 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 3241.5 | 3399.9 | 158.4 |
| 6621 | Tools of the Trade | 7 | completed | 3419.5 | 3426.5 | 6.9 |
| 6625 | Flush the Ambush | 7 | completed | 3427.4 | 3554.5 | 127.1 |
| 6624 | Composing a Toxoid | 7 | completed | 3555.1 | 3779.0 | 223.9 |
| 6623 | Stitched Together | 7 | completed | 3780.4 | 3791.7 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 3793.4 | 3821.3 | 27.9 |
| 6629 | Watcher's Warning | 7 | completed | 3821.9 | 3982.3 | 160.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 3983.2 | 3983.8 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 3985.0 | 4022.1 | 37.1 |
| 6797 | Tampered Signals | 8 | completed | 4022.7 | 4027.2 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 4027.8 | 4073.7 | 45.9 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 4074.6 |  |  |
| 6660 | Information Extraction | 8 | completed | 4272.0 | 4283.4 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 4284.0 | 4294.0 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 4294.7 | 4304.6 | 9.9 |
| 6663 | Relic Calling | 8 | completed | 4305.4 | 4333.4 | 28.0 |
| 6668 | Science Lesson | 8 | completed | 4334.0 | 4339.6 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 4340.2 | 4363.3 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 4364.1 | 4366.9 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 4367.5 |  |  |
| 6665 | Vegging Out | 8 | completed | 4504.5 | 4541.5 | 37.1 |
| 6659 | A Visit to the Doctor | 8 | completed | 4542.5 | 4543.7 | 1.2 |
| 4971 | Marooned | 8 | completed | 4544.9 | 4546.7 | 1.8 |
| 3786 | Technical Difficulties | 8 | accepted | 4563.6 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 4584.0 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted | 4588.1 |  |  |
| 3771 | Disturbing Data | 8 | completed | 4937.0 | 5016.3 | 79.3 |
| 4952 | DRED Reckoning | 8 | completed | 5016.9 | 5074.0 | 57.2 |
| 3785 | Unwelcome Guests | 8 | completed | 5074.6 | 5167.2 | 92.6 |
| 3765 | He's the Brains | 8 | completed | 5168.4 | 5264.8 | 96.4 |
| 3766 | They're Back! | 8 | accepted | 5265.4 |  |  |
| 4538 | Expensive Diet | 8 | completed | 5266.4 | 5414.0 | 147.7 |
| 3782 | Dead Silence | 8 | completed | 5415.0 | 5417.0 | 1.9 |
| 4714 | Miner Savior | 9 | completed | 5418.0 | 5524.0 | 106.0 |
| 5024 | Rotten Roan | 9 | completed | 5524.6 | 5529.5 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 5530.1 | 5761.3 | 231.2 |
| 4764 | A Noble Deed | 9 | completed | 5761.9 | 5763.7 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 5764.3 | 5764.9 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 5765.5 | 5766.3 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 5766.9 | 5770.6 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 5771.2 | 5772.1 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 5772.7 | 5777.9 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 5778.5 | 5795.8 | 17.3 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 5796.6 | 5797.2 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 5797.8 | 5939.4 | 141.6 |
| 5021 | Fire and Forget | 9 | completed | 5940.0 | 5944.6 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 5945.8 | 5950.6 | 4.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 5951.8 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 6396.9 | 6400.0 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 6400.6 | 6521.2 | 120.6 |
| 7000 | Rowsdower at Stake | 9 | completed | 6521.9 | 6527.9 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 6528.5 | 6538.4 | 9.9 |
| 7055 | Wayfarer's Passage | 9 | completed | 6539.4 | 6541.6 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 6542.7 | 6551.5 | 8.8 |
| 7004 | Biting Back | 9 | completed | 6552.1 | 6672.9 | 120.8 |
| 7005 | Risky Riches | 9 | completed | 6673.8 | 6685.4 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 6686.7 | 6688.7 | 2.0 |
| 7022 | Herbal Remedy | 9 | completed | 6689.3 | 6746.2 | 56.9 |
| 7357 | Trials of a Matria | 9 | completed | 6746.9 | 6748.2 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 6748.8 | 6762.0 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 6762.7 | 6785.7 | 23.0 |
| 7025 | Sylvan Test of Heart | 9 | completed | 6786.3 | 6825.7 | 39.4 |
| 8759 | Crowning Ceremony | 9 | completed | 6826.4 | 6828.1 | 1.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 6828.7 | 6829.3 | 0.6 |
| 7590 | Meet the Explorers Union | 10 | completed | 6830.1 | 6831.0 | 0.8 |
| 6968 | Gather the Crew | 10 | completed | 6831.6 | 6844.6 | 13.0 |
| 6969 | Making Contact | 10 | completed | 6845.2 | 6855.3 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 6855.9 | 6950.1 | 94.2 |
| 6970 | Follow the Data | 10 | completed | 6950.8 | 6963.3 | 12.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 6963.9 | 6972.4 | 8.5 |
| 6972 | Caretaker Showdown | 10 | completed | 6973.1 | 6980.8 | 7.7 |
| 8813 | In Memory | 10 | completed | 6982.1 | 6987.7 | 5.6 |
| 6975 | GOOPed! | 10 | completed | 6988.9 | 7137.2 | 148.2 |
| 6973 | Careful Pickings | 10 | completed | 7138.4 | 7145.5 | 7.1 |
| 5034 | The Lurking Terror | 10 | completed | 7146.8 | 7198.3 | 51.6 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 7199.0 | 7202.1 | 3.1 |
| 4785 | Emergency Extraction | 10 | completed | 7202.7 | 7388.5 | 185.8 |
| 4023 | Gallow's Departed | 9 | completed | 7389.1 | 7390.6 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 7391.4 | 7399.0 | 7.6 |
| 9798 | [Dungeon] Academic Excellence | 10 | accepted | 7399.7 |  |  |
| 3915 | A Freebot Puzzle | 10 | completed | 7524.9 | 7532.9 | 8.0 |
| 4711 | Prohibition | 10 | completed | 7533.6 | 7539.4 | 5.8 |
| 3927 | The War On Slush | 10 | completed | 7540.1 | 7548.9 | 8.8 |
| 3925 | Slushed Away | 10 | completed | 7549.6 | 7744.4 | 194.8 |
| 8857 | Crushing the Crowes | 10 | completed | 7745.0 | 7745.6 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 7746.5 | 7775.0 | 28.5 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | accepted | 7776.0 |  |  |
| 4294 | A Call to Arm | 11 | completed | 8043.5 | 8046.5 | 3.0 |
| 3939 | Alpha Strike | 11 | completed | 8047.1 | 8102.0 | 54.9 |
| 3930 | The Final Showdown | 11 | completed | 8102.7 | 8140.2 | 37.6 |
| 5425 | Gallow's Savior | 11 | completed | 8140.9 | 8141.8 | 1.0 |
| 4727 | Seeking Forster | 11 | completed | 8142.5 | 8145.8 | 3.2 |
| 5407 | Tracking the Trapper | 11 | completed | 8146.4 | 8149.7 | 3.3 |
| 3918 | Too Many Girrok! | 11 | completed | 8150.6 | 8329.5 | 178.9 |
| 4771 | Automated Demolition | 11 | completed | 8330.3 | 8332.3 | 2.0 |
| 5408 | A Grim Inquisition | 11 | completed | 8333.4 | 8604.1 | 270.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 8604.8 | 8629.4 | 24.7 |
| 4741 | Breakout | 11 | completed | 8630.1 | 8680.3 | 50.2 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 8681.0 | 9095.4 | 414.4 |
| 4743 | Fiery Vengeance | 11 | accepted | 9096.1 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 9097.6 | 9229.8 | 132.2 |
| 7617 | Rockridge Rascals | 11 | accepted | 9231.9 |  |  |
| 8842 | Invading Arachnids | 11 | completed | 9244.8 | 9514.0 | 269.2 |
| 8853 | Silk Prison | 11 | completed | 9514.7 | 9521.6 | 6.9 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | accepted | 9523.3 |  |  |
| 8825 | Popping Spiders | 11 | completed | 9751.0 | 9777.3 | 26.3 |
| 8816 | Unwinding Webs | 11 | completed | 9778.0 | 9783.2 | 5.3 |
| 7051 | Covert Communications | 11 | completed | 9784.1 | 9784.7 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 9785.4 | 9790.6 | 5.3 |
| 6982 | Reprogramming Interrogation | 11 | completed | 9791.3 | 9793.3 | 2.0 |
| 6983 | Sum Zero Aggressor | 11 | completed | 9794.7 | 10005.3 | 210.5 |
| 6984 | Divert Attention | 11 | completed | 10006.0 | 10071.6 | 65.6 |
| 6985 | Going Out with a Blast | 11 | completed | 10072.3 | 10079.0 | 6.8 |
| 6986 | Shoot for the Stars | 11 | completed | 10079.7 | 10082.5 | 2.8 |
| 6987 | Invasive Intelligence | 11 | completed | 10083.2 | 10101.7 | 18.6 |
| 6990 | Research and Development | 11 | completed | 10102.4 | 10192.3 | 89.9 |
| 6989 | Listen Like Shadows | 11 | completed | 10193.3 | 10200.9 | 7.6 |
| 6961 | A Meeting of Minds | 12 | completed | 10202.1 | 10203.8 | 1.7 |
| 6995 | Primal Extraction | 12 | accepted | 10204.4 |  |  |
| 6953 | Trespasser | 12 | completed | 10205.1 | 10207.0 | 1.8 |
| 6957 | Further Analysis | 12 | completed | 10207.6 | 10443.5 | 235.8 |
| 6955 | Seeking the Source | 12 | completed | 10444.4 | 10449.1 | 4.7 |
| 6956 | The Lifeblood Pool | 12 | completed | 10449.8 | 10451.9 | 2.1 |
| 6964 | Spilling Lifeblood | 12 | completed | 10452.5 | 10573.8 | 121.3 |
| 6959 | Horizon | 12 | completed | 10574.9 | 10581.1 | 6.2 |
| 6960 | Revealing the Source | 12 | completed | 10581.7 | 10584.0 | 2.3 |
| 6952 | Primal Blades | 12 | completed | 10584.7 | 10878.5 | 293.8 |
| 6978 | Auger Enhancements | 12 | accepted | 10879.2 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 10903.3 | 10910.0 | 6.7 |
| 6963 | Indigenous Mapping | 12 | completed | 10910.7 | 10915.1 | 4.5 |
| 7028 | Surf's Way Up | 12 | completed | 10916.2 | 10922.5 | 6.2 |
| 7027 | Data Mining | 12 | completed | 10923.3 | 10939.0 | 15.7 |
| 6909 | Botched Negotiations | 12 | completed | 10930.7 | 10938.4 | 7.7 |
| 6966 | Sapwork | 12 | completed | 10939.6 | 10946.8 | 7.2 |
| 6954 | Alchemy Hunt | 12 | completed | 10947.5 | 11140.6 | 193.0 |
| 4830 | Dangerous Science | 12 | completed | 11141.9 | 11142.8 | 0.9 |
| 4978 | Coming in Hot! | 12 | completed | 11143.5 | 11145.5 | 2.0 |
| 4856 | The Best Offense | 12 | completed | 11146.2 | 11362.7 | 216.5 |
| 4842 | Power Surge | 12 | completed | 11363.4 | 11367.4 | 4.0 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 11368.1 | 11372.8 | 4.6 |
| 5465 | Shields Up | 12 | completed | 11373.5 | 11384.0 | 10.5 |
| 4989 | Clear a Path to Belle | 12 | completed | 11384.7 | 11555.8 | 171.1 |
| 5469 | Scientific Sampling | 12 | completed | 11575.5 | 11819.8 | 244.3 |
| 7635 | Augmentation Case Study | 12 | completed | 11820.5 | 11828.1 | 7.6 |
| 4826 | Power Struggle  | 12 | completed | 11828.8 | 11829.7 | 0.9 |
| 4984 | Death from Above | 12 | completed | 11830.5 | 11845.1 | 14.6 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | accepted | 11846.1 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 12044.5 | 12541.3 | 496.8 |
| 4987 | Spawned Out | 12 | accepted | 12542.1 |  |  |
| 4982 | Following Orders | 12 | accepted | 12584.4 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 12590.3 | 12711.8 | 121.5 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 12712.5 | 12716.8 | 4.3 |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (181 s last) |  |
| no_heal | 3 |  |  | no healing ability in the action set [27638, 20684, 20325, 20718, 30666, 23441] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (1 s last) |  |
| quest_item_missing | 11 |  |  | the quest's item 12635 is not in the bags, so the unit 20795 cannot be used |  |
| quest_item_missing | 22 |  |  | the quest's item 12635 is not in the bags, so the unit 20794 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12635 is not in the bags, so the unit 13636 cannot be used |  |
| quest_item_missing | 27 |  |  | the quest's item 12635 is not in the bags, so the unit 20797 cannot be used |  |
| quest_item_missing | 1 |  |  | the quest's item 12635 is not in the bags, so the unit 61548 cannot be used |  |
| quest_item_missing | 4 |  |  | the quest's item 12635 is not in the bags, so the unit 20798 cannot be used |  |
| quest_item_missing | 7 |  |  | the quest's item 12635 is not in the bags, so the unit 20796 cannot be used |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | the objective didn't advance in three tries | kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 3786 Technical Difficulties | the objective didn't advance in three tries | activate [16680]; objective text: "Destroy $(creature=16680)"; progress 3/4 after 3 attempts (4 s last) |  |
| quest_item_missing | 29 |  |  | the quest's item 6938 is not in the bags, so the unit 20795 cannot be used |  |
| quest_item_missing | 41 |  |  | the quest's item 6938 is not in the bags, so the unit 20794 cannot be used |  |
| quest_item_missing | 5 |  |  | the quest's item 6938 is not in the bags, so the unit 20798 cannot be used |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 3889 WANTED: Demonclaw [GROUP 2+] | the objective didn't advance in three tries | kill [13639]; objective text: "Find and kill $(creature=13639)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | the objective didn't advance in three tries | kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 9798 [Dungeon] Academic Excellence | the objective didn't advance in three tries | kill [67944]; objective text: "Complete the Protogames Academy"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3913 WANTED: Blackpaw [GROUP 2+] | the objective didn't advance in three tries | kill [13803]; objective text: "Kill $(creature=13803)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 4 |  |  | the quest's item 12452 is not in the bags, so the unit 17581 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17397 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17399 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17398 cannot be used |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7617 Rockridge Rascals | the objective didn't advance in three tries | {:mixed, [], [37336]}; objective text: "Recover $(vitem=425) from $(creature=37336)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7108 WANTED: Darkbite [GROUP 2+] | the objective didn't advance in three tries | kill [33850]; objective text: "Kill $(creature=33850)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6978 Auger Enhancements | the objective didn't advance in three tries | activate [52860]; objective text: "Upgrade the $m(creature=52860)"; progress 3/4 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4973 WANTED: The Dredger [GROUP 2+] | the objective didn't advance in three tries | kill [18630]; objective text: "Kill the Dredger"; progress 0/1 after 3 attempts (0 s last) |  |
| no_live_target | 3 | 4987  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [20996] near their spawns in world 51 |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 0/1000 after 3 attempts (6 s last) |  |
| quest_item_missing | 27 |  |  | the quest's item 12689 is not in the bags, so the unit 19308 cannot be used |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (1 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 16
- action_set_updates: 9
- activations: 442
- amps_taken: 11
- bags_full: 360
- cast_refused_0xA7: 240
- cast_refused_0xD: 1
- cast_refused_0xF: 41
- casts: 7318
- client_packets_received: 405584
- combat_log_entries: 23885
- creatures_avoided: 10
- csi_answered: 37
- deaths: 35
- equipped_upgrades: 2
- fight_notes: 40
- fight_seconds: 7823
- fight_secs_died: 396
- fight_secs_futile: 743
- fight_secs_killed: 5844
- fight_secs_timeout: 840
- fights_died: 26
- fights_futile: 30
- fights_killed: 347
- fights_timeout: 14
- fights_unfinished: 70
- heals_cast: 684
- holocrypt_wakes: 23
- junk_deleted: 11
- kills: 347
- loot_granted: 719
- loot_offered: 744
- objective_attempts: 441
- quest_abilities_granted: 31
- quest_abilities_removed: 14
- quest_ability_casts: 36
- quests_completed: 193
- repairs: 8
- rest_heals: 298
- retreats: 32
- server_warnings_by_tag: {'Ability': 17, 'Challenge': 19, 'Terrain': 1}
- shields_cast: 327
- spells_started: 31361
- teleports: 132
- time_combat_s: 8035
- time_dialog_s: 142
- time_housekeeping_s: 10
- time_loot_s: 317
- time_overhead_s: 265
- time_pump_s: 12487
- time_recover_s: 2735
- time_stuck_s: 2275
- time_travel_s: 459
- time_using_s: 754
- training_room_entries: 1
- vacuums: 326
- xp_kill: 27735
- xp_kill_events: 409
- xp_other: 1546
- xp_quest: 72211
- xp_rest_bonus: 0
- zone_changes: 450
