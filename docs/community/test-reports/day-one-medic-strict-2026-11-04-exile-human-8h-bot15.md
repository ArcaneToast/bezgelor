# Day one: medic (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 20719.1 s (budget 28800 s) |
| Quests | 200 completed of 202 attempted |
| Deaths | 9 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.0 |
| 4 | 460.9 |
| 5 | 1180.6 |
| 6 | 2109.2 |
| 7 | 3853.8 |
| 8 | 5358.0 |
| 9 | 7382.9 |
| 10 | 9317.1 |
| 11 | 10863.9 |
| 12 | 13095.0 |
| 13 | 15188.6 |
| 14 | 17691.8 |
| 15 | 20718.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 21.1 | 197.2 | 176.1 |
| 8961 | Wreckage Refuge | 3 | completed | 233.3 | 233.9 | 0.6 |
| 3667 | The Tower | 3 | completed | 245.9 | 253.3 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 253.8 | 359.5 | 105.7 |
| 10138 | Stormy Weather | 3 | completed | 376.4 | 377.0 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 411.3 | 411.8 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 457.7 | 458.3 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 459.1 | 459.6 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 460.3 | 460.9 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 461.9 | 462.5 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 509.9 | 510.4 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 511.0 | 703.2 | 192.2 |
| 3741 | Scattered Supplies | 4 | completed | 705.5 | 799.4 | 93.8 |
| 3886 | Fiery Distraction | 4 | completed | 800.1 | 899.9 | 99.8 |
| 3797 | Securing the Area | 4 | completed | 900.4 | 995.3 | 94.9 |
| 4526 | Spatial Anomaly | 4 | completed | 1000.1 | 1109.1 | 109.0 |
| 3673 | Contact with Thayd | 4 | completed | 1128.3 | 1180.5 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1207.3 | 1207.8 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1257.1 | 1257.7 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1258.3 | 1258.9 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1294.5 | 1555.8 | 261.4 |
| 3963 | More Important Than Revenge | 5 | completed | 1556.4 | 2442.9 | 886.5 |
| 8962 | A Banner Day | 5 | completed | 1594.2 | 1594.7 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1614.2 | 1682.6 | 68.4 |
| 3670 | Calm Before the Storm | 5 | completed | 1728.2 | 1773.2 | 45.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 2448.6 | 2684.4 | 235.8 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2707.6 | 3217.9 | 510.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3227.4 | 3242.0 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 3242.6 | 3299.1 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 3299.7 | 3326.4 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3331.7 | 3370.1 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3377.8 | 3383.5 | 5.7 |
| 6680 | Nature's Nightlight | 6 | completed | 3386.8 | 3489.5 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 3534.2 | 3567.2 | 33.0 |
| 8860 | The Protectors of Celestion | 6 | completed | 3585.2 | 4757.1 | 1171.9 |
| 6679 | Flower Brigade | 6 | completed | 3680.8 | 3872.8 | 192.0 |
| 6674 | Catch and Release | 6 | completed | 3919.8 | 4006.8 | 87.0 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4020.7 | 4085.0 | 64.3 |
| 6671 | A Fiery Escape | 6 | completed | 4089.6 | 4183.5 | 93.9 |
| 6670 | Reclaiming Greenbough | 6 | completed | 4194.8 | 4382.7 | 187.9 |
| 6672 | Greenbough Guardian | 6 | completed | 4383.4 | 4546.3 | 163.0 |
| 6673 | Firefighting | 6 | completed | 4547.0 | 4745.3 | 198.3 |
| 6805 | Journey to Woodhaven | 6 | completed | 4758.3 | 4909.3 | 150.9 |
| 10072 | Support Training: Healing | 6 | completed | 4910.5 | 4933.8 | 23.3 |
| 6677 | Restoring the Balance | 6 | completed | 4938.9 | 5076.7 | 137.9 |
| 6678 | Dear to My Heart | 6 | completed | 5117.4 | 5131.1 | 13.7 |
| 4949 | Tree Hugger | 6 | completed | 5132.3 | 5139.5 | 7.2 |
| 8953 | The Algoroc Accord | 6 | completed | 5145.4 | 5154.4 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5162.2 | 5219.9 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5235.6 | 5263.2 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 5278.0 | 5292.6 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 5334.8 | 5389.7 | 54.9 |
| 9452 | Venture into Algoroc! | 6 | completed | 5562.5 | 5682.9 | 120.5 |
| 4519 | Protostar SOS | 7 | completed | 5700.7 | 5758.9 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 5759.6 | 5813.1 | 53.6 |
| 4528 | Bots Can't Swim | 7 | completed | 5814.0 | 5895.9 | 81.9 |
| 4527 | Irradiated Creatures | 7 | completed | 5896.6 | 5969.3 | 72.7 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5972.9 | 6105.0 | 132.1 |
| 4536 | Yeti Extermination | 7 | completed | 6105.8 | 6186.8 | 81.0 |
| 4946 | Dragged Off.... | 7 | completed | 6195.7 | 6278.4 | 82.7 |
| 3792 | Trapped | 7 | completed | 6279.6 | 6303.5 | 23.9 |
| 4951 | Weapons of War | 7 | completed | 6309.5 | 6386.2 | 76.7 |
| 6619 | The Watcher's Way | 7 | completed | 6387.4 | 6476.6 | 89.2 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6477.3 | 6566.9 | 89.6 |
| 6620 | Predators and Prey | 7 | completed | 6567.6 | 6958.0 | 390.5 |
| 6621 | Tools of the Trade | 7 | completed | 6962.7 | 7065.7 | 102.9 |
| 6625 | Flush the Ambush | 7 | completed | 7088.1 | 7253.9 | 165.8 |
| 6624 | Composing a Toxoid | 7 | completed | 7254.6 | 7382.1 | 127.5 |
| 6623 | Stitched Together | 7 | completed | 7385.4 | 7428.7 | 43.3 |
| 6628 | A Heralded Horn | 7 | completed | 7489.9 | 7631.6 | 141.6 |
| 6629 | Watcher's Warning | 7 | completed | 7632.3 | 7758.1 | 125.9 |
| 9025 | An Explorer's Delicacy | 7 | completed | 7786.7 | 7787.3 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 7789.6 | 7829.5 | 39.9 |
| 6797 | Tampered Signals | 8 | completed | 7833.8 | 7864.5 | 30.7 |
| 6622 | Preyfinder's Demise | 8 | completed | 7865.2 | 7875.2 | 10.0 |
| 6659 | A Visit to the Doctor | 8 | completed | 7901.5 | 7902.7 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 7903.4 | 7917.7 | 14.3 |
| 6661 | Moodie Necropsy | 8 | completed | 7918.4 | 7996.3 | 78.0 |
| 6662 | Grave Robbery | 8 | completed | 7997.8 | 8135.4 | 137.6 |
| 6663 | Relic Calling | 8 | completed | 8136.2 | 8248.6 | 112.4 |
| 6668 | Science Lesson | 8 | completed | 8255.4 | 8266.2 | 10.8 |
| 6666 | Bad Vibes | 8 | completed | 8268.9 | 8402.5 | 133.6 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8416.8 | 8466.3 | 49.5 |
| 6667 | Moodoo Voodoo | 8 | completed | 8467.0 | 8771.1 | 304.1 |
| 6665 | Vegging Out | 8 | completed | 8785.7 | 8903.9 | 118.1 |
| 6627 | Back to Woodhaven | 8 | completed | 8967.3 | 8968.1 | 0.8 |
| 4971 | Marooned | 8 | completed | 8969.3 | 8982.4 | 13.0 |
| 5284 | Mining Opportunity | 8 | completed | 9030.8 | 9031.4 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 9086.7 | 9189.3 | 102.6 |
| 4952 | DRED Reckoning | 8 | completed | 9190.0 | 9266.7 | 76.7 |
| 3785 | Unwelcome Guests | 8 | completed | 9267.3 | 9335.0 | 67.6 |
| 3765 | He's the Brains | 8 | completed | 9335.6 | 9485.8 | 150.2 |
| 3766 | They're Back! | 8 | completed | 9486.6 | 9550.2 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 9550.9 | 9619.8 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 9640.6 | 9703.2 | 62.6 |
| 4538 | Expensive Diet | 8 | completed | 9732.2 | 9812.8 | 80.7 |
| 3770 | Finish Him! | 8 | completed | 9852.5 | 9935.0 | 82.5 |
| 3771 | Disturbing Data | 8 | completed | 9942.0 | 10056.3 | 114.4 |
| 4714 | Miner Savior | 9 | completed | 10085.9 | 10215.6 | 129.6 |
| 5024 | Rotten Roan | 9 | completed | 10232.1 | 10290.8 | 58.8 |
| 3912 | Roan Killers | 9 | completed | 10291.5 | 10490.2 | 198.7 |
| 4764 | A Noble Deed | 9 | completed | 10497.3 | 10503.5 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 10504.2 | 10510.5 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 10511.3 | 10515.7 | 4.4 |
| 4784 | The Justice Assembly | 9 | completed | 10516.4 | 10627.1 | 110.7 |
| 4789 | The Next Steps | 9 | completed | 10628.1 | 10656.8 | 28.7 |
| 4786 | An Explosive Disruption | 9 | completed | 10657.4 | 10696.6 | 39.2 |
| 4705 | Vigilante Justice | 9 | completed | 10697.3 | 10724.9 | 27.6 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 10728.0 | 10728.6 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 10729.2 | 10860.0 | 130.8 |
| 5021 | Fire and Forget | 9 | completed | 10878.5 | 10925.3 | 46.8 |
| 4109 | Stop the Drilling | 9 | completed | 10931.8 | 10995.7 | 63.9 |
| 7022 | Herbal Remedy | 9 | completed | 11222.4 | 11370.8 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 11384.8 | 11396.9 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 11397.6 | 11493.2 | 95.6 |
| 7024 | Sylvan Test of Courage | 9 | completed | 11493.9 | 11546.1 | 52.2 |
| 7025 | Sylvan Test of Heart | 9 | completed | 11546.8 | 11639.7 | 92.9 |
| 8759 | Crowning Ceremony | 9 | completed | 11654.4 | 11669.2 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 11670.5 | 11715.5 | 45.1 |
| 6999 | Hijunga Defenses | 9 | completed | 11716.2 | 11902.8 | 186.6 |
| 7000 | Rowsdower at Stake | 9 | completed | 11903.5 | 12021.2 | 117.6 |
| 7002 | Breaking Free | 9 | completed | 12034.2 | 12155.1 | 120.9 |
| 7055 | Wayfarer's Passage | 9 | completed | 12198.9 | 12241.2 | 42.4 |
| 7003 | Swapping Troubles | 9 | completed | 12297.5 | 12373.1 | 75.7 |
| 7004 | Biting Back | 9 | completed | 12374.7 | 12535.1 | 160.4 |
| 7005 | Risky Riches | 9 | completed | 12560.4 | 12668.5 | 108.1 |
| 7006 | On to Sylvan Glade | 9 | completed | 12669.8 | 12677.7 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 12678.5 | 12691.9 | 13.5 |
| 6968 | Gather the Crew | 10 | completed | 12692.6 | 12747.3 | 54.7 |
| 6969 | Making Contact | 10 | completed | 12748.1 | 12803.3 | 55.2 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 12804.0 | 12870.7 | 66.6 |
| 6970 | Follow the Data | 10 | completed | 12871.5 | 12980.9 | 109.4 |
| 6971 | A Taste of Augmentation | 10 | completed | 12981.7 | 13097.2 | 115.5 |
| 6972 | Caretaker Showdown | 10 | completed | 13097.9 | 13220.8 | 122.9 |
| 6973 | Careful Pickings | 10 | completed | 13223.7 | 13291.8 | 68.1 |
| 6975 | GOOPed! | 10 | completed | 13307.2 | 13519.3 | 212.1 |
| 8813 | In Memory | 10 | completed | 13575.9 | 13588.6 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 13630.3 | 13630.9 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 13649.7 | 13673.8 | 24.1 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 13676.5 | 13741.4 | 64.8 |
| 4785 | Emergency Extraction | 10 | completed | 13742.1 | 13893.1 | 151.1 |
| 4023 | Gallow's Departed | 9 | completed | 13896.2 | 13911.8 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 13922.7 | 14034.1 | 111.4 |
| 3927 | The War On Slush | 10 | completed | 14084.0 | 14170.7 | 86.7 |
| 3925 | Slushed Away | 10 | completed | 14171.8 | 14339.6 | 167.9 |
| 8857 | Crushing the Crowes | 10 | completed | 14340.6 | 14341.2 | 0.6 |
| 4711 | Prohibition | 10 | completed | 14353.2 | 14419.2 | 66.0 |
| 4718 | Rummage for Clues | 10 | completed | 14431.8 | 14493.5 | 61.7 |
| 4294 | A Call to Arm | 11 | completed | 14537.9 | 14644.6 | 106.8 |
| 3939 | Alpha Strike | 11 | completed | 14645.3 | 14773.1 | 127.7 |
| 3930 | The Final Showdown | 11 | completed | 14779.3 | 14918.0 | 138.7 |
| 5425 | Gallow's Savior | 11 | completed | 14918.7 | 14954.3 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 14964.2 | 15008.2 | 44.1 |
| 5407 | Tracking the Trapper | 11 | completed | 15008.9 | 15106.2 | 97.3 |
| 3918 | Too Many Girrok! | 11 | completed | 15111.5 | 15197.9 | 86.4 |
| 4771 | Automated Demolition | 11 | completed | 15226.6 | 15318.5 | 91.8 |
| 5408 | A Grim Inquisition | 11 | completed | 15368.3 | 15502.0 | 133.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 15502.8 | 15552.7 | 49.9 |
| 4741 | Breakout | 11 | completed | 15553.4 | 15653.2 | 99.8 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 15673.4 | 15771.8 | 98.4 |
| 4743 | Fiery Vengeance | 11 | completed | 15792.9 | 15875.2 | 82.4 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 15911.4 | 15998.7 | 87.3 |
| 7617 | Rockridge Rascals | 11 | completed | 16000.0 | 16090.1 | 90.1 |
| 7618 | Small But Effective | 11 | completed | 16090.8 | 16095.6 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 16096.3 | 16155.3 | 58.9 |
| 8842 | Invading Arachnids | 11 | completed | 16156.7 | 16248.4 | 91.7 |
| 8853 | Silk Prison | 11 | completed | 16249.1 | 16340.3 | 91.1 |
| 8816 | Unwinding Webs | 11 | completed | 16364.6 | 16446.7 | 82.0 |
| 7051 | Covert Communications | 11 | completed | 16477.4 | 16478.0 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 16478.7 | 16530.2 | 51.5 |
| 6982 | Reprogramming Interrogation | 11 | completed | 16530.9 | 16536.3 | 5.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 16537.0 | 16723.9 | 186.9 |
| 6984 | Divert Attention | 11 | completed | 16724.6 | 16934.2 | 209.6 |
| 6985 | Going Out with a Blast | 11 | completed | 16934.9 | 17091.5 | 156.5 |
| 6986 | Shoot for the Stars | 11 | completed | 17092.2 | 17168.7 | 76.5 |
| 6987 | Invasive Intelligence | 11 | completed | 17169.9 | 17329.5 | 159.6 |
| 6990 | Research and Development | 11 | completed | 17332.5 | 17532.7 | 200.1 |
| 6989 | Listen Like Shadows | 11 | completed | 17548.9 | 17674.2 | 125.3 |
| 8825 | Popping Spiders | 11 | completed | 17675.4 | 17691.8 | 16.4 |
| 6961 | A Meeting of Minds | 12 | completed | 17703.9 | 17741.8 | 38.0 |
| 6995 | Primal Extraction | 12 | accepted | 17742.6 |  |  |
| 6953 | Trespasser | 12 | completed | 17743.4 | 17768.1 | 24.7 |
| 6957 | Further Analysis | 12 | completed | 17768.9 | 17955.4 | 186.5 |
| 6955 | Seeking the Source | 12 | completed | 18009.2 | 18138.2 | 129.0 |
| 6956 | The Lifeblood Pool | 12 | completed | 18139.0 | 18199.2 | 60.2 |
| 6964 | Spilling Lifeblood | 12 | completed | 18199.9 | 18286.0 | 86.1 |
| 6959 | Horizon | 12 | completed | 18331.0 | 18391.5 | 60.5 |
| 6960 | Revealing the Source | 12 | completed | 18392.6 | 18396.7 | 4.1 |
| 6952 | Primal Blades | 12 | completed | 18397.5 | 18961.4 | 563.9 |
| 6978 | Auger Enhancements | 12 | completed | 18962.2 | 19098.7 | 136.5 |
| 6909 | Botched Negotiations | 12 | completed | 19099.4 | 19235.0 | 135.6 |
| 6979 | Godwood Ascension | 12 | completed | 19235.8 | 19332.2 | 96.4 |
| 6966 | Sapwork | 12 | completed | 19333.5 | 19458.7 | 125.2 |
| 6954 | Alchemy Hunt | 12 | completed | 19459.4 | 19774.5 | 315.0 |
| 7028 | Surf's Way Up | 12 | completed | 19777.6 | 19897.6 | 120.1 |
| 7027 | Data Mining | 12 | achieved | 19898.4 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 19915.1 | 19952.7 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 19953.4 | 19977.4 | 23.9 |
| 9073 | Protective Weaves | 12 | completed | 20021.0 | 20332.8 | 311.8 |
| 4830 | Dangerous Science | 12 | completed | 20509.6 | 20542.2 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 20543.0 | 20589.5 | 46.4 |
| 4856 | The Best Offense | 12 | completed | 20590.2 | 20718.5 | 128.3 |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 7027 Data Mining | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 27898x1/f15/q3/- 28058x1/f15/q3/- 28056x1/f15/q3/- 89470x1/f1/q3/- 28041x1/f15/q3/- 89470x1/f1/q3/- 40203x1/f15/q3/- 16319x1/f15/q3/- 19035x1/f15/q3/- 89468x1/f1/q3/- 76408x1/f15/q3/- 19064x1/f15/q3 |  |

## Counters

- action_set_dead_retry: 1
- action_set_updates: 11
- activations: 435
- amps_taken: 12
- attackers_cleared: 157
- bags_equipped: 1
- bags_full: 284
- cast_refused_0x11: 1
- cast_refused_0x33: 552
- cast_refused_0xA7: 21
- cast_refused_0xD: 541
- cast_refused_0xE: 1
- cast_refused_0xF: 16
- casts: 3262
- client_packets_received: 313676
- combat_log_entries: 12889
- csi_answered: 33
- deaths: 9
- equipped_upgrades: 25
- events_finished: 1
- events_joined: 1
- fight_seconds: 2607
- fight_secs_killed: 2607
- fights_killed: 488
- group_quests_skipped: 10
- heals_cast: 267
- holdouts_ended: 5
- holocrypt_wakes: 4
- item_uses: 12
- items_discarded: 338
- items_sold: 51
- junk_deleted: 260
- kills: 488
- loot_granted: 1082
- loot_offered: 1099
- metres_straight: 133958.21929975942
- metres_walked: 134249.88708063832
- move_corrections: 1
- objective_attempts: 349
- path_missions_completed: 2
- path_missions_offered: 3
- path_missions_stuck: 1
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 14
- quest_abilities_granted: 16
- quest_abilities_removed: 16
- quest_ability_casts: 59
- quests_completed: 200
- repairs: 2
- rest_heals: 15
- retreats: 2
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 47, 'Instance': 1, 'Inventory': 1, 'MoveCheck': 3, 'Quest': 4, 'Terrain': 1, 'ZoneChange': 30, 'ZoneMap': 2, 'untagged': 3}
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 31
- spells_started: 17854
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 14
- taxi_no_no_node_near_target: 296
- taxi_no_no_unlocked_nodes: 71
- taxi_no_no_vendor_in_reach: 372
- taxi_notes: 80
- taxi_s: 579
- teleports: 83
- time_combat_s: 2904
- time_dialog_s: 293
- time_housekeeping_s: 82
- time_loot_s: 403
- time_overhead_s: 837
- time_pump_s: 20353
- time_recover_s: 344
- time_side_s: 81
- time_stuck_s: 188
- time_travel_s: 14360
- time_using_s: 1416
- training_room_entries: 1
- travel_calls: 763
- turn_in_room_made: 2
- units_credited: 415
- units_missed: 2
- vacuums: 499
- xp_kill: 33156
- xp_kill_events: 563
- xp_other: 3007
- xp_quest: 64510
- xp_rest_bonus: 0
- zone_changes: 403
