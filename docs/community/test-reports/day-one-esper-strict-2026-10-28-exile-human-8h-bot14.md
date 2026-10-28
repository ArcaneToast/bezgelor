# Day one: esper (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 24742.4 s (budget 28800 s) |
| Quests | 194 completed of 199 attempted |
| Deaths | 22 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.9 |
| 4 | 423.3 |
| 5 | 1264.4 |
| 6 | 3546.9 |
| 7 | 5038.7 |
| 8 | 7117.0 |
| 9 | 9406.3 |
| 10 | 11741.8 |
| 11 | 13431.6 |
| 12 | 15617.9 |
| 13 | 18451.3 |
| 14 | 21182.7 |
| 15 | 24741.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 19.9 | 161.6 | 141.7 |
| 3667 | The Tower | 3 | completed | 162.3 | 169.6 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 170.1 | 304.8 | 134.7 |
| 8961 | Wreckage Refuge | 3 | completed | 321.3 | 321.9 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 338.6 | 339.2 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 373.6 | 374.2 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 420.1 | 420.7 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 421.5 | 422.1 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 422.8 | 423.3 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 424.4 | 424.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 472.3 | 472.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | achieved | 473.4 |  |  |
| 3712 | Final Farewell | 4 | completed | 720.5 | 721.1 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 721.6 | 722.2 | 0.6 |
| 4526 | Spatial Anomaly | 4 | completed | 742.0 | 850.8 | 108.8 |
| 3741 | Scattered Supplies | 4 | completed | 855.6 | 943.4 | 87.8 |
| 3886 | Fiery Distraction | 4 | completed | 944.1 | 1035.2 | 91.1 |
| 3797 | Securing the Area | 4 | completed | 1035.8 | 1167.5 | 131.8 |
| 3673 | Contact with Thayd | 4 | completed | 1185.0 | 1237.2 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1263.8 | 1264.4 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1290.4 | 1336.2 | 45.8 |
| 3487 | Shellshock! | 5 | completed | 1336.7 | 1829.9 | 493.2 |
| 3963 | More Important Than Revenge | 5 | completed | 1849.5 | 2948.6 | 1099.1 |
| 8962 | A Banner Day | 5 | completed | 1887.4 | 1887.9 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1907.4 | 2018.2 | 110.8 |
| 3780 | Deadstar Annihilation | 6 | achieved | 2954.4 |  |  |
| 4948 | Release the Hounds  | 6 | completed | 3452.6 | 3537.3 | 84.7 |
| 4544 | Sweep and Clear | 6 | completed | 3547.7 | 3585.9 | 38.2 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3593.6 | 3598.1 | 4.5 |
| 6680 | Nature's Nightlight | 6 | completed | 3601.4 | 3704.2 | 102.9 |
| 9087 | Touring Woodhaven | 6 | completed | 3748.9 | 3782.3 | 33.4 |
| 8860 | The Protectors of Celestion | 6 | completed | 3800.3 | 5228.2 | 1427.9 |
| 6679 | Flower Brigade | 6 | completed | 3896.0 | 4209.7 | 313.7 |
| 6674 | Catch and Release | 6 | completed | 4256.7 | 4342.7 | 86.0 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4356.9 | 4431.8 | 74.8 |
| 6671 | A Fiery Escape | 6 | completed | 4436.4 | 4535.0 | 98.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 4535.6 | 4886.2 | 350.7 |
| 6672 | Greenbough Guardian | 6 | completed | 4886.8 | 5038.7 | 151.9 |
| 6673 | Firefighting | 6 | completed | 5039.5 | 5216.4 | 176.9 |
| 6805 | Journey to Woodhaven | 6 | completed | 5229.4 | 5380.4 | 150.9 |
| 10072 | Support Training: Healing | 6 | completed | 5381.6 | 5435.9 | 54.3 |
| 6677 | Restoring the Balance | 6 | completed | 5440.9 | 5591.9 | 151.0 |
| 6678 | Dear to My Heart | 6 | completed | 5632.6 | 5651.6 | 19.0 |
| 4949 | Tree Hugger | 6 | completed | 5653.0 | 5672.4 | 19.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 5678.4 | 5692.6 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 5693.2 | 5751.1 | 57.9 |
| 3777 | By Leaps and Bounds | 6 | completed | 5751.8 | 5778.5 | 26.7 |
| 8953 | The Algoroc Accord | 6 | completed | 5792.8 | 5802.2 | 9.4 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 5808.2 | 6192.3 | 384.1 |
| 4523 | Local Loftite Discoveries | 6 | completed | 6201.6 | 6229.1 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 6243.9 | 6258.6 | 14.7 |
| 9164 | Touring Tremor Ridge | 6 | completed | 6274.8 | 6332.5 | 57.7 |
| 9452 | Venture into Algoroc! | 6 | completed | 6483.3 | 6603.9 | 120.5 |
| 4519 | Protostar SOS | 7 | completed | 6621.5 | 6679.8 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 6680.4 | 6733.9 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 6734.7 | 6816.4 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 6817.1 | 6937.7 | 120.6 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6941.4 | 7116.7 | 175.3 |
| 4536 | Yeti Extermination | 7 | completed | 7117.6 | 7236.9 | 119.3 |
| 4946 | Dragged Off.... | 7 | completed | 7245.8 | 7328.2 | 82.5 |
| 3792 | Trapped | 7 | completed | 7329.4 | 7411.5 | 82.0 |
| 4951 | Weapons of War | 7 | completed | 7417.4 | 7519.1 | 101.7 |
| 6619 | The Watcher's Way | 7 | completed | 7520.3 | 7609.4 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 7610.1 | 7699.6 | 89.5 |
| 6620 | Predators and Prey | 7 | completed | 7700.3 | 8378.0 | 677.7 |
| 6621 | Tools of the Trade | 7 | completed | 8382.7 | 8523.8 | 141.1 |
| 6625 | Flush the Ambush | 7 | accepted | 8546.1 |  |  |
| 6624 | Composing a Toxoid | 7 | completed | 8546.8 | 8736.5 | 189.7 |
| 6623 | Stitched Together | 7 | completed | 8739.5 | 8797.8 | 58.3 |
| 6628 | A Heralded Horn | 7 | completed | 8859.2 | 9012.3 | 153.1 |
| 6629 | Watcher's Warning | 7 | completed | 9012.9 | 9224.8 | 211.9 |
| 9025 | An Explorer's Delicacy | 7 | completed | 9253.3 | 9253.8 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 9255.1 | 9334.3 | 79.2 |
| 6797 | Tampered Signals | 8 | completed | 9357.5 | 9406.3 | 48.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 9407.1 | 9428.4 | 21.3 |
| 6659 | A Visit to the Doctor | 8 | completed | 9454.6 | 9455.8 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 9456.4 | 9470.7 | 14.3 |
| 6661 | Moodie Necropsy | 8 | completed | 9471.3 | 9567.3 | 96.0 |
| 6662 | Grave Robbery | 8 | completed | 9568.0 | 9764.7 | 196.7 |
| 6663 | Relic Calling | 8 | completed | 9765.5 | 9887.8 | 122.4 |
| 6668 | Science Lesson | 8 | completed | 9894.7 | 9905.4 | 10.7 |
| 6666 | Bad Vibes | 8 | completed | 9908.0 | 10036.9 | 128.8 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 10051.0 | 10108.4 | 57.3 |
| 6667 | Moodoo Voodoo | 8 | completed | 10109.0 | 10444.9 | 335.9 |
| 6627 | Back to Woodhaven | 8 | completed | 10509.0 | 10509.6 | 0.6 |
| 4971 | Marooned | 8 | completed | 10510.9 | 10524.0 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 10572.4 | 10573.0 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 10628.4 | 10769.1 | 140.7 |
| 4952 | DRED Reckoning | 8 | completed | 10769.7 | 10858.5 | 88.8 |
| 3785 | Unwelcome Guests | 8 | completed | 10859.1 | 10955.8 | 96.7 |
| 3765 | He's the Brains | 8 | completed | 10956.5 | 11170.9 | 214.5 |
| 3769 | Up, Up, and Away | 8 | completed | 11191.6 | 11289.0 | 97.4 |
| 4538 | Expensive Diet | 8 | completed | 11317.9 | 11469.3 | 151.3 |
| 3771 | Disturbing Data | 8 | completed | 11470.5 | 11598.7 | 128.1 |
| 4714 | Miner Savior | 9 | completed | 11628.1 | 11741.7 | 113.5 |
| 5024 | Rotten Roan | 9 | completed | 11758.3 | 11817.0 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 11817.6 | 12135.0 | 317.3 |
| 4764 | A Noble Deed | 9 | completed | 12142.1 | 12148.3 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 12148.9 | 12155.2 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 12155.8 | 12160.1 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 12160.8 | 12278.5 | 117.7 |
| 4789 | The Next Steps | 9 | completed | 12279.3 | 12308.0 | 28.7 |
| 4786 | An Explosive Disruption | 9 | completed | 12308.6 | 12347.7 | 39.1 |
| 4705 | Vigilante Justice | 9 | completed | 12348.6 | 12393.5 | 44.9 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 12396.7 | 12397.3 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 12398.0 | 12568.9 | 170.9 |
| 5021 | Fire and Forget | 9 | completed | 12583.4 | 12644.5 | 61.1 |
| 4109 | Stop the Drilling | 9 | completed | 12651.3 | 12753.6 | 102.4 |
| 7022 | Herbal Remedy | 9 | completed | 12980.4 | 13128.7 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 13142.7 | 13154.9 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 13155.5 | 13251.1 | 95.6 |
| 7024 | Sylvan Test of Courage | 9 | completed | 13251.7 | 13311.5 | 59.8 |
| 7025 | Sylvan Test of Heart | 9 | completed | 13312.2 | 13501.6 | 189.4 |
| 8759 | Crowning Ceremony | 9 | completed | 13516.5 | 13531.2 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 13532.5 | 13577.5 | 45.0 |
| 6999 | Hijunga Defenses | 9 | completed | 13578.2 | 13797.4 | 219.2 |
| 7000 | Rowsdower at Stake | 9 | completed | 13798.0 | 13915.6 | 117.5 |
| 7002 | Breaking Free | 9 | completed | 13928.6 | 14061.1 | 132.6 |
| 7055 | Wayfarer's Passage | 9 | completed | 14104.9 | 14147.1 | 42.3 |
| 7003 | Swapping Troubles | 9 | completed | 14203.3 | 14278.8 | 75.5 |
| 7004 | Biting Back | 9 | completed | 14280.3 | 14447.6 | 167.2 |
| 7005 | Risky Riches | 9 | completed | 14472.7 | 14588.9 | 116.2 |
| 7006 | On to Sylvan Glade | 9 | completed | 14590.3 | 14598.3 | 8.0 |
| 7590 | Meet the Explorers Union | 10 | completed | 14599.2 | 14612.7 | 13.5 |
| 6968 | Gather the Crew | 10 | completed | 14613.5 | 14669.1 | 55.6 |
| 6969 | Making Contact | 10 | completed | 14670.0 | 14725.9 | 56.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 14726.8 | 14843.2 | 116.4 |
| 6970 | Follow the Data | 10 | completed | 14844.0 | 14953.1 | 109.1 |
| 6971 | A Taste of Augmentation | 10 | completed | 14953.9 | 15102.9 | 149.0 |
| 6972 | Caretaker Showdown | 10 | completed | 15103.6 | 15255.0 | 151.4 |
| 6973 | Careful Pickings | 10 | completed | 15257.9 | 15333.9 | 75.9 |
| 6975 | GOOPed! | 10 | completed | 15349.3 | 15617.9 | 268.6 |
| 8813 | In Memory | 10 | completed | 15674.6 | 15687.4 | 12.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 15729.2 | 15729.8 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 15748.6 | 15791.4 | 42.8 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 15794.1 | 15858.9 | 64.8 |
| 4785 | Emergency Extraction | 10 | completed | 15859.5 | 16045.7 | 186.2 |
| 4023 | Gallow's Departed | 9 | completed | 16048.8 | 16064.4 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 16075.1 | 16197.2 | 122.1 |
| 3927 | The War On Slush | 10 | achieved | 16247.1 |  |  |
| 4711 | Prohibition | 10 | completed | 16460.0 | 16572.0 | 112.1 |
| 3925 | Slushed Away | 10 | completed | 16572.7 | 16915.7 | 343.0 |
| 8857 | Crushing the Crowes | 10 | completed | 16916.6 | 16917.3 | 0.7 |
| 4718 | Rummage for Clues | 10 | completed | 16930.1 | 17069.9 | 139.8 |
| 4294 | A Call to Arm | 11 | completed | 17111.2 | 17218.2 | 107.1 |
| 3939 | Alpha Strike | 11 | completed | 17225.2 | 17405.3 | 180.1 |
| 3930 | The Final Showdown | 11 | completed | 17411.7 | 17583.2 | 171.5 |
| 5425 | Gallow's Savior | 11 | completed | 17583.9 | 17619.5 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 17629.3 | 17691.3 | 62.0 |
| 5407 | Tracking the Trapper | 11 | completed | 17692.1 | 17789.6 | 97.5 |
| 3918 | Too Many Girrok! | 11 | completed | 17795.0 | 17961.7 | 166.7 |
| 4771 | Automated Demolition | 11 | completed | 17990.2 | 18130.2 | 140.0 |
| 5408 | A Grim Inquisition | 11 | completed | 18194.2 | 18451.2 | 257.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 18452.2 | 18510.2 | 58.0 |
| 4741 | Breakout | 11 | completed | 18511.2 | 18621.1 | 109.9 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 18640.9 | 18793.6 | 152.7 |
| 4743 | Fiery Vengeance | 11 | completed | 18814.6 | 18922.1 | 107.4 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 18958.4 | 19061.9 | 103.5 |
| 7617 | Rockridge Rascals | 11 | completed | 19063.2 | 19144.1 | 80.9 |
| 7618 | Small But Effective | 11 | completed | 19144.9 | 19149.6 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 19150.4 | 19209.3 | 59.0 |
| 8842 | Invading Arachnids | 11 | completed | 19210.6 | 19375.7 | 165.1 |
| 8853 | Silk Prison | 11 | completed | 19376.4 | 19467.4 | 91.0 |
| 8816 | Unwinding Webs | 11 | completed | 19491.8 | 19577.8 | 86.0 |
| 7051 | Covert Communications | 11 | completed | 19608.5 | 19609.1 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 19609.8 | 19661.3 | 51.5 |
| 6982 | Reprogramming Interrogation | 11 | completed | 19662.0 | 19667.4 | 5.4 |
| 6983 | Sum Zero Aggressor | 11 | completed | 19668.1 | 19974.0 | 305.9 |
| 6984 | Divert Attention | 11 | completed | 19974.8 | 20125.2 | 150.3 |
| 6985 | Going Out with a Blast | 11 | completed | 20126.0 | 20290.0 | 164.0 |
| 6986 | Shoot for the Stars | 11 | completed | 20290.7 | 20386.1 | 95.3 |
| 6987 | Invasive Intelligence | 11 | completed | 20387.2 | 20571.2 | 183.9 |
| 6990 | Research and Development | 11 | completed | 20574.5 | 20791.2 | 216.7 |
| 6989 | Listen Like Shadows | 11 | completed | 20807.5 | 20943.3 | 135.9 |
| 8825 | Popping Spiders | 11 | completed | 20944.5 | 20960.9 | 16.4 |
| 6961 | A Meeting of Minds | 12 | completed | 20972.8 | 21010.7 | 37.9 |
| 6995 | Primal Extraction | 12 | accepted | 21011.5 |  |  |
| 6953 | Trespasser | 12 | completed | 21012.2 | 21040.5 | 28.3 |
| 6957 | Further Analysis | 12 | completed | 21041.3 | 21355.6 | 314.3 |
| 6955 | Seeking the Source | 12 | completed | 21409.4 | 21555.0 | 145.6 |
| 6956 | The Lifeblood Pool | 12 | completed | 21556.1 | 21616.2 | 60.2 |
| 6964 | Spilling Lifeblood | 12 | completed | 21617.0 | 21743.8 | 126.8 |
| 6959 | Horizon | 12 | completed | 21788.6 | 21849.1 | 60.5 |
| 6960 | Revealing the Source | 12 | completed | 21850.0 | 21854.1 | 4.1 |
| 6952 | Primal Blades | 12 | completed | 21854.8 | 22663.9 | 809.1 |
| 6978 | Auger Enhancements | 12 | completed | 22664.7 | 22801.2 | 136.5 |
| 6909 | Botched Negotiations | 12 | completed | 22802.0 | 22947.7 | 145.7 |
| 6979 | Godwood Ascension | 12 | completed | 22948.5 | 23067.8 | 119.3 |
| 6966 | Sapwork | 12 | completed | 23069.1 | 23243.4 | 174.3 |
| 6954 | Alchemy Hunt | 12 | completed | 23244.2 | 23678.1 | 433.9 |
| 7028 | Surf's Way Up | 12 | completed | 23681.2 | 23801.2 | 120.0 |
| 7027 | Data Mining | 12 | completed | 23802.0 | 23808.5 | 6.6 |
| 6962 | A Caring Nurturer | 12 | completed | 23827.9 | 23865.4 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 23866.2 | 23890.1 | 23.9 |
| 9073 | Protective Weaves | 12 | completed | 23933.7 | 23956.7 | 23.0 |
| 4830 | Dangerous Science | 12 | completed | 24133.5 | 24166.0 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 24166.8 | 24213.2 | 46.4 |
| 4856 | The Best Offense | 12 | completed | 24214.0 | 24645.5 | 431.5 |
| 4842 | Power Surge | 12 | completed | 24646.9 | 24741.9 | 95.0 |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 6665 | Vegging Out | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3668 Indigenous Intelligence | the server didn't complete the quest | no ServerQuestStateChange Completed | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| turn_in_refused | 1 | 3780 Deadstar Annihilation | the server didn't complete the quest | no ServerQuestStateChange Completed | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 0/5 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 6665 Vegging Out | the server didn't accept the quest | no ServerQuestStateChange Accepted from Ashrynn Strongstem (30524) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 3927 The War On Slush | the server didn't complete the quest | no ServerQuestStateChange Completed |  |

## Counters

- action_set_in_combat: 3
- action_set_updates: 11
- activations: 347
- amps_taken: 12
- attackers_cleared: 156
- bags_equipped: 1
- bags_full: 193
- cast_refused_0x33: 314
- cast_refused_0xB6: 594
- cast_refused_0xD: 4
- cast_refused_0xE: 1
- cast_refused_0xF: 17
- casts: 5914
- client_packets_received: 572034
- combat_log_entries: 28023
- creatures_avoided: 1
- csi_answered: 33
- deaths: 22
- equipped_upgrades: 24
- events_finished: 1
- events_joined: 1
- fight_notes: 37
- fight_seconds: 6297
- fight_secs_died: 37
- fight_secs_futile: 500
- fight_secs_killed: 5760
- fights_died: 6
- fights_futile: 31
- fights_killed: 483
- fights_unfinished: 37
- group_quests_skipped: 10
- heals_cast: 250
- holdouts_ended: 9
- holocrypt_wakes: 12
- item_uses: 12
- items_discarded: 316
- items_sold: 58
- junk_deleted: 252
- kills: 483
- loot_granted: 985
- loot_offered: 997
- metres_straight: 130383.5152178889
- metres_walked: 130171.52364546861
- move_corrections: 1
- objective_attempts: 354
- path_missions_tried: 3
- position_resyncs: 18
- quest_abilities_granted: 19
- quest_abilities_removed: 15
- quest_ability_casts: 58
- quests_completed: 194
- repair_not_reached: 1
- repairs: 2
- rest_heals: 83
- retreats: 5
- server_warnings_by_tag: {'Ability': 3, 'Challenge': 41, 'Inventory': 1, 'MoveCheck': 7, 'Quest': 2, 'Terrain': 1, 'ZoneChange': 26, 'ZoneMap': 1, 'untagged': 4}
- shields_cast: 51
- spell_cast_notes: 29
- spells_started: 37215
- taxi_flights: 4
- taxi_gate_other_world: 4
- taxi_no_margin: 14
- taxi_no_no_node_near_target: 316
- taxi_no_no_unlocked_nodes: 87
- taxi_no_no_vendor_in_reach: 353
- taxi_notes: 80
- taxi_s: 580
- teleports: 85
- time_combat_s: 6614
- time_dialog_s: 386
- time_housekeeping_s: 79
- time_loot_s: 400
- time_overhead_s: 746
- time_pump_s: 24339
- time_recover_s: 1117
- time_side_s: 81
- time_stuck_s: 8
- time_travel_s: 14105
- time_using_s: 1216
- training_room_entries: 1
- travel_calls: 778
- turn_in_room_made: 0
- units_credited: 405
- units_missed: 4
- vacuums: 475
- xp_kill: 34341
- xp_kill_events: 519
- xp_other: 2139
- xp_quest: 64472
- xp_rest_bonus: 0
- zone_changes: 402
