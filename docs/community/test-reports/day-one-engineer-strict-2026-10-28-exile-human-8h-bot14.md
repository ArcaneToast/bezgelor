# Day one: engineer (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 22959.5 s (budget 28800 s) |
| Quests | 198 completed of 202 attempted |
| Deaths | 9 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.8 |
| 4 | 398.4 |
| 5 | 1187.0 |
| 6 | 2365.6 |
| 7 | 3604.5 |
| 8 | 5550.4 |
| 9 | 7565.0 |
| 10 | 9645.6 |
| 11 | 11444.0 |
| 12 | 13971.4 |
| 13 | 16806.0 |
| 14 | 19619.9 |
| 15 | 22958.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 20.0 | 171.4 | 151.5 |
| 3667 | The Tower | 3 | completed | 172.0 | 179.3 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 179.8 | 279.9 | 100.1 |
| 8961 | Wreckage Refuge | 3 | completed | 296.4 | 297.0 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 313.7 | 314.3 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 348.7 | 349.3 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 395.2 | 395.7 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 396.6 | 397.1 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 397.8 | 398.4 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 399.4 | 400.0 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 447.4 | 448.0 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 448.5 | 671.4 | 222.9 |
| 3741 | Scattered Supplies | 4 | completed | 673.8 | 775.3 | 101.5 |
| 3886 | Fiery Distraction | 4 | completed | 776.0 | 884.9 | 108.9 |
| 3797 | Securing the Area | 4 | completed | 885.7 | 1001.4 | 115.6 |
| 4526 | Spatial Anomaly | 4 | completed | 1006.1 | 1115.4 | 109.3 |
| 3673 | Contact with Thayd | 4 | completed | 1134.6 | 1186.8 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1213.6 | 1214.2 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1263.5 | 1264.1 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1264.8 | 1265.3 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1300.9 | 1691.5 | 390.6 |
| 3963 | More Important Than Revenge | 5 | completed | 1711.1 | 2371.1 | 660.1 |
| 8962 | A Banner Day | 5 | completed | 1748.7 | 1749.3 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1768.8 | 1858.5 | 89.7 |
| 3670 | Calm Before the Storm | 5 | completed | 1904.1 | 1949.1 | 45.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 2376.7 | 2520.4 | 143.8 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2524.3 | 2867.0 | 342.6 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 2876.4 | 2891.0 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 2891.8 | 2948.3 | 56.6 |
| 3777 | By Leaps and Bounds | 6 | completed | 2948.9 | 2975.7 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 2980.8 | 3019.4 | 38.5 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3027.1 | 3031.7 | 4.7 |
| 6680 | Nature's Nightlight | 6 | completed | 3035.1 | 3138.0 | 102.9 |
| 9087 | Touring Woodhaven | 6 | completed | 3182.7 | 3208.6 | 25.9 |
| 8860 | The Protectors of Celestion | 6 | completed | 3226.6 | 4381.2 | 1154.6 |
| 6679 | Flower Brigade | 6 | completed | 3322.2 | 3604.3 | 282.1 |
| 6674 | Catch and Release | 6 | completed | 3651.5 | 3733.5 | 82.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 3747.5 | 3817.6 | 70.1 |
| 6671 | A Fiery Escape | 6 | completed | 3822.2 | 3917.7 | 95.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 3929.0 | 4051.5 | 122.6 |
| 6672 | Greenbough Guardian | 6 | completed | 4052.2 | 4220.4 | 168.2 |
| 6673 | Firefighting | 6 | completed | 4221.0 | 4369.4 | 148.4 |
| 6805 | Journey to Woodhaven | 6 | completed | 4382.4 | 4533.3 | 150.9 |
| 10071 | Support Training: Tanking | 6 | completed | 4534.5 | 4682.1 | 147.6 |
| 6677 | Restoring the Balance | 6 | completed | 4687.1 | 4847.9 | 160.8 |
| 6678 | Dear to My Heart | 6 | completed | 4888.6 | 4909.1 | 20.5 |
| 4949 | Tree Hugger | 6 | completed | 4910.3 | 4927.3 | 17.0 |
| 8953 | The Algoroc Accord | 6 | completed | 4933.2 | 4942.2 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 4950.0 | 5007.7 | 57.7 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5023.4 | 5051.0 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 5065.8 | 5080.5 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 5122.6 | 5257.3 | 134.7 |
| 9452 | Venture into Algoroc! | 6 | completed | 5429.9 | 5550.4 | 120.4 |
| 4519 | Protostar SOS | 7 | completed | 5568.0 | 5626.4 | 58.4 |
| 4525 | Repairing the Core | 7 | completed | 5627.0 | 5680.6 | 53.6 |
| 4528 | Bots Can't Swim | 7 | completed | 5681.4 | 5763.2 | 81.8 |
| 4527 | Irradiated Creatures | 7 | completed | 5763.8 | 5874.3 | 110.5 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5877.9 | 6033.4 | 155.5 |
| 4536 | Yeti Extermination | 7 | completed | 6034.2 | 6147.6 | 113.4 |
| 4946 | Dragged Off.... | 7 | completed | 6156.4 | 6239.0 | 82.6 |
| 3792 | Trapped | 7 | completed | 6240.3 | 6288.5 | 48.2 |
| 4951 | Weapons of War | 7 | completed | 6294.4 | 6384.5 | 90.1 |
| 6619 | The Watcher's Way | 7 | completed | 6385.7 | 6475.0 | 89.2 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6475.6 | 6565.1 | 89.4 |
| 6620 | Predators and Prey | 7 | completed | 6565.7 | 6948.8 | 383.1 |
| 6621 | Tools of the Trade | 7 | completed | 6953.5 | 7119.3 | 165.8 |
| 6625 | Flush the Ambush | 7 | completed | 7141.7 | 7341.0 | 199.3 |
| 6624 | Composing a Toxoid | 7 | completed | 7341.6 | 7501.7 | 160.1 |
| 6623 | Stitched Together | 7 | completed | 7504.8 | 7560.3 | 55.5 |
| 6628 | A Heralded Horn | 7 | completed | 7621.6 | 7768.6 | 146.9 |
| 6629 | Watcher's Warning | 7 | completed | 7769.2 | 7931.7 | 162.5 |
| 9025 | An Explorer's Delicacy | 7 | completed | 7960.2 | 7960.8 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 7962.0 | 8013.3 | 51.2 |
| 6797 | Tampered Signals | 8 | completed | 8017.5 | 8052.7 | 35.2 |
| 6622 | Preyfinder's Demise | 8 | completed | 8053.3 | 8071.6 | 18.3 |
| 6659 | A Visit to the Doctor | 8 | completed | 8097.8 | 8099.0 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 8099.7 | 8114.0 | 14.3 |
| 6661 | Moodie Necropsy | 8 | completed | 8114.6 | 8214.7 | 100.1 |
| 6662 | Grave Robbery | 8 | completed | 8215.4 | 8357.8 | 142.4 |
| 6663 | Relic Calling | 8 | completed | 8358.6 | 8481.2 | 122.6 |
| 6668 | Science Lesson | 8 | completed | 8487.9 | 8498.5 | 10.6 |
| 6666 | Bad Vibes | 8 | completed | 8501.2 | 8643.8 | 142.6 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8658.0 | 8718.9 | 60.9 |
| 6667 | Moodoo Voodoo | 8 | completed | 8719.7 | 9006.8 | 287.1 |
| 6665 | Vegging Out | 8 | completed | 9018.1 | 9135.8 | 117.6 |
| 6627 | Back to Woodhaven | 8 | completed | 9199.2 | 9200.0 | 0.8 |
| 4971 | Marooned | 8 | completed | 9201.2 | 9214.3 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 9262.7 | 9263.3 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 9318.6 | 9454.5 | 135.9 |
| 4952 | DRED Reckoning | 8 | completed | 9455.1 | 9543.9 | 88.8 |
| 3785 | Unwelcome Guests | 8 | completed | 9544.5 | 9645.6 | 101.0 |
| 3765 | He's the Brains | 8 | completed | 9646.4 | 9837.2 | 190.9 |
| 3766 | They're Back! | 8 | completed | 9838.0 | 9901.6 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 9902.2 | 9971.2 | 69.0 |
| 3769 | Up, Up, and Away | 8 | completed | 9992.0 | 10047.5 | 55.5 |
| 4538 | Expensive Diet | 8 | completed | 10076.4 | 10220.4 | 144.0 |
| 3770 | Finish Him! | 8 | completed | 10259.9 | 10395.0 | 135.1 |
| 3771 | Disturbing Data | 8 | completed | 10401.9 | 10533.3 | 131.4 |
| 4714 | Miner Savior | 9 | completed | 10562.8 | 10649.2 | 86.3 |
| 5024 | Rotten Roan | 9 | completed | 10665.8 | 10724.6 | 58.8 |
| 3912 | Roan Killers | 9 | completed | 10725.2 | 11021.8 | 296.6 |
| 4764 | A Noble Deed | 9 | completed | 11028.9 | 11035.1 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 11035.7 | 11042.0 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 11042.7 | 11047.0 | 4.4 |
| 4784 | The Justice Assembly | 9 | completed | 11047.7 | 11146.7 | 99.0 |
| 4789 | The Next Steps | 9 | completed | 11147.5 | 11176.2 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 11176.8 | 11216.0 | 39.2 |
| 4705 | Vigilante Justice | 9 | completed | 11216.6 | 11251.4 | 34.8 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 11254.5 | 11255.1 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 11255.8 | 11440.0 | 184.2 |
| 5021 | Fire and Forget | 9 | completed | 11458.6 | 11512.8 | 54.2 |
| 4109 | Stop the Drilling | 9 | completed | 11519.2 | 11613.9 | 94.7 |
| 7022 | Herbal Remedy | 9 | completed | 11840.6 | 11988.9 | 148.3 |
| 7357 | Trials of a Matria | 9 | completed | 12002.8 | 12014.9 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 12015.6 | 12111.1 | 95.5 |
| 7024 | Sylvan Test of Courage | 9 | completed | 12111.7 | 12172.1 | 60.4 |
| 7025 | Sylvan Test of Heart | 9 | completed | 12172.7 | 12315.8 | 143.1 |
| 8759 | Crowning Ceremony | 9 | completed | 12330.8 | 12345.6 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 12346.9 | 12391.8 | 45.0 |
| 6999 | Hijunga Defenses | 9 | completed | 12392.6 | 12645.9 | 253.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 12646.7 | 12764.3 | 117.7 |
| 7002 | Breaking Free | 9 | completed | 12777.9 | 12913.7 | 135.9 |
| 7055 | Wayfarer's Passage | 9 | completed | 12957.4 | 12999.8 | 42.3 |
| 7003 | Swapping Troubles | 9 | completed | 13056.0 | 13133.4 | 77.4 |
| 7004 | Biting Back | 9 | completed | 13134.9 | 13335.9 | 201.0 |
| 7005 | Risky Riches | 9 | completed | 13361.0 | 13477.3 | 116.3 |
| 7006 | On to Sylvan Glade | 9 | completed | 13478.7 | 13486.7 | 8.0 |
| 7590 | Meet the Explorers Union | 10 | completed | 13487.3 | 13500.8 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 13501.4 | 13555.7 | 54.2 |
| 6969 | Making Contact | 10 | completed | 13556.3 | 13611.0 | 54.7 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 13611.7 | 13708.0 | 96.3 |
| 6970 | Follow the Data | 10 | completed | 13708.7 | 13817.3 | 108.7 |
| 6971 | A Taste of Augmentation | 10 | completed | 13818.0 | 13971.4 | 153.4 |
| 6972 | Caretaker Showdown | 10 | completed | 13972.2 | 14118.6 | 146.4 |
| 6973 | Careful Pickings | 10 | completed | 14121.3 | 14197.8 | 76.5 |
| 6975 | GOOPed! | 10 | completed | 14213.3 | 14505.2 | 292.0 |
| 8813 | In Memory | 10 | completed | 14562.1 | 14575.5 | 13.4 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 14617.6 | 14618.2 | 0.7 |
| 5034 | The Lurking Terror | 10 | completed | 14637.4 | 14704.4 | 67.0 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 14707.4 | 14772.6 | 65.3 |
| 4785 | Emergency Extraction | 10 | completed | 14773.5 | 14964.4 | 190.9 |
| 4023 | Gallow's Departed | 9 | completed | 14967.5 | 14983.2 | 15.7 |
| 4723 | Thieving Skeech | 10 | completed | 14994.0 | 15108.4 | 114.3 |
| 3927 | The War On Slush | 10 | achieved | 15158.3 |  |  |
| 4711 | Prohibition | 10 | completed | 15354.7 | 15492.7 | 138.0 |
| 3925 | Slushed Away | 10 | completed | 15512.5 | 15837.6 | 325.2 |
| 8857 | Crushing the Crowes | 10 | completed | 15838.5 | 15839.1 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 15851.7 | 15974.6 | 122.9 |
| 4294 | A Call to Arm | 11 | completed | 16019.0 | 16131.7 | 112.7 |
| 3939 | Alpha Strike | 11 | completed | 16132.4 | 16297.3 | 164.9 |
| 3930 | The Final Showdown | 11 | completed | 16303.6 | 16457.5 | 154.0 |
| 5425 | Gallow's Savior | 11 | completed | 16458.2 | 16493.8 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 16503.6 | 16563.9 | 60.4 |
| 5407 | Tracking the Trapper | 11 | completed | 16564.7 | 16662.0 | 97.3 |
| 3918 | Too Many Girrok! | 11 | completed | 16667.2 | 16815.1 | 147.9 |
| 4771 | Automated Demolition | 11 | completed | 16843.8 | 16947.5 | 103.7 |
| 5408 | A Grim Inquisition | 11 | completed | 16997.6 | 17214.6 | 217.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 17215.7 | 17270.8 | 55.1 |
| 4741 | Breakout | 11 | completed | 17271.6 | 17382.6 | 111.0 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 17402.4 | 17549.5 | 147.1 |
| 4743 | Fiery Vengeance | 11 | completed | 17570.6 | 17675.4 | 104.8 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 17712.7 | 17819.4 | 106.7 |
| 7617 | Rockridge Rascals | 11 | completed | 17820.9 | 17904.6 | 83.6 |
| 7618 | Small But Effective | 11 | completed | 17905.4 | 17910.2 | 4.9 |
| 7627 | Cat Burglary | 11 | completed | 17911.1 | 17970.3 | 59.2 |
| 8842 | Invading Arachnids | 11 | completed | 17971.8 | 18105.4 | 133.5 |
| 8853 | Silk Prison | 11 | completed | 18106.2 | 18197.5 | 91.2 |
| 8816 | Unwinding Webs | 11 | completed | 18221.9 | 18299.4 | 77.4 |
| 7051 | Covert Communications | 11 | completed | 18330.3 | 18330.9 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 18331.8 | 18383.5 | 51.7 |
| 6982 | Reprogramming Interrogation | 11 | completed | 18384.3 | 18389.7 | 5.4 |
| 6983 | Sum Zero Aggressor | 11 | completed | 18390.5 | 18606.1 | 215.6 |
| 6984 | Divert Attention | 11 | completed | 18606.9 | 18758.3 | 151.4 |
| 6985 | Going Out with a Blast | 11 | completed | 18759.9 | 18958.3 | 198.3 |
| 6986 | Shoot for the Stars | 11 | completed | 18959.1 | 19026.9 | 67.8 |
| 6987 | Invasive Intelligence | 11 | completed | 19028.0 | 19197.2 | 169.2 |
| 6990 | Research and Development | 11 | completed | 19201.1 | 19436.3 | 235.3 |
| 6989 | Listen Like Shadows | 11 | completed | 19452.5 | 19602.3 | 149.8 |
| 8825 | Popping Spiders | 11 | completed | 19603.4 | 19619.8 | 16.4 |
| 6961 | A Meeting of Minds | 12 | completed | 19631.8 | 19669.8 | 37.9 |
| 6995 | Primal Extraction | 12 | accepted | 19670.5 |  |  |
| 6953 | Trespasser | 12 | completed | 19671.3 | 19696.0 | 24.7 |
| 6957 | Further Analysis | 12 | completed | 19696.8 | 19928.5 | 231.8 |
| 6955 | Seeking the Source | 12 | completed | 19982.3 | 20130.2 | 147.9 |
| 6956 | The Lifeblood Pool | 12 | completed | 20131.1 | 20191.5 | 60.4 |
| 6964 | Spilling Lifeblood | 12 | completed | 20192.4 | 20319.1 | 126.7 |
| 6959 | Horizon | 12 | completed | 20363.9 | 20424.6 | 60.7 |
| 6960 | Revealing the Source | 12 | completed | 20425.6 | 20429.7 | 4.1 |
| 6952 | Primal Blades | 12 | completed | 20430.5 | 21114.8 | 684.3 |
| 6978 | Auger Enhancements | 12 | completed | 21115.6 | 21252.0 | 136.4 |
| 6909 | Botched Negotiations | 12 | completed | 21252.7 | 21437.0 | 184.2 |
| 6979 | Godwood Ascension | 12 | completed | 21437.8 | 21559.5 | 121.8 |
| 6966 | Sapwork | 12 | completed | 21560.8 | 21745.3 | 184.4 |
| 6954 | Alchemy Hunt | 12 | completed | 21746.0 | 22214.7 | 468.7 |
| 7028 | Surf's Way Up | 12 | completed | 22218.5 | 22338.5 | 120.0 |
| 7027 | Data Mining | 12 | achieved | 22340.2 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 22356.9 | 22394.6 | 37.7 |
| 6963 | Indigenous Mapping | 12 | completed | 22395.5 | 22419.5 | 24.0 |
| 9073 | Protective Weaves | 12 | completed | 22463.2 | 22486.3 | 23.1 |
| 4830 | Dangerous Science | 12 | completed | 22663.1 | 22695.7 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 22696.5 | 22742.9 | 46.4 |
| 4856 | The Best Offense | 12 | achieved | 22743.6 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 3927 The War On Slush | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 7027 Data Mining | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 40203x1/f15/q3/- 81334x1/f1/q3/- 76527x1/f15/q3/- 28058x1/f15/q3/- 27898x1/f15/q3/- 89476x1/f1/q3/- 28041x1/f15/q3/- 28056x1/f15/q3/- 89442x1/f1/q3/- 89428x1/f1/q3/- 54678x1/f15/q4/ |  |

## Counters

- action_set_updates: 10
- activations: 351
- amps_taken: 12
- attackers_cleared: 171
- bags_equipped: 1
- bags_full: 411
- cast_refused_0x11: 1
- cast_refused_0x33: 65
- cast_refused_0xD: 328
- cast_refused_0xF: 16
- casts: 4920
- client_packets_received: 707784
- combat_log_entries: 36302
- csi_answered: 33
- deaths: 9
- equipped_upgrades: 19
- events_finished: 1
- events_joined: 1
- fight_notes: 7
- fight_seconds: 5285
- fight_secs_died: 17
- fight_secs_goal: 11
- fight_secs_killed: 5137
- fight_secs_timeout: 120
- fights_died: 5
- fights_goal: 2
- fights_killed: 487
- fights_timeout: 2
- fights_unfinished: 9
- group_quests_skipped: 10
- holdouts_ended: 3
- holocrypt_wakes: 7
- item_uses: 11
- items_discarded: 332
- items_sold: 49
- junk_deleted: 260
- kills: 487
- loot_granted: 1058
- loot_offered: 1083
- metres_straight: 128429.14219470999
- metres_walked: 128429.1421943909
- move_corrections: 1
- objective_attempts: 352
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 14
- quest_abilities_granted: 16
- quest_abilities_removed: 16
- quest_ability_casts: 58
- quests_completed: 198
- repairs: 4
- retreats: 1
- server_warnings_by_tag: {'Challenge': 54, 'Instance': 1, 'MoveCheck': 3, 'Quest': 5, 'Terrain': 1, 'ZoneChange': 24, 'untagged': 4}
- spell_cast_notes: 30
- spells_started: 39798
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 13
- taxi_no_no_node_near_target: 301
- taxi_no_no_unlocked_nodes: 69
- taxi_no_no_vendor_in_reach: 360
- taxi_notes: 80
- taxi_s: 579
- teleports: 89
- time_combat_s: 5529
- time_dialog_s: 227
- time_housekeeping_s: 79
- time_loot_s: 425
- time_overhead_s: 834
- time_pump_s: 22519
- time_recover_s: 585
- time_side_s: 39
- time_stuck_s: 10
- time_travel_s: 14016
- time_using_s: 1226
- training_room_entries: 1
- travel_calls: 753
- turn_in_room_made: 6
- units_credited: 412
- units_missed: 4
- vacuums: 491
- xp_kill: 35049
- xp_kill_events: 538
- xp_other: 2885
- xp_quest: 62705
- xp_rest_bonus: 0
- zone_changes: 379
