# Day one: stalker (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 21674.9 s (budget 28800 s) |
| Quests | 192 completed of 195 attempted |
| Deaths | 12 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.4 |
| 4 | 390.5 |
| 5 | 1421.1 |
| 6 | 2667.3 |
| 7 | 3803.0 |
| 8 | 5806.8 |
| 9 | 7763.2 |
| 10 | 9910.4 |
| 11 | 11710.5 |
| 12 | 13809.7 |
| 13 | 16026.2 |
| 14 | 18550.8 |
| 15 | 21674.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 16.7 | 166.4 | 149.7 |
| 3667 | The Tower | 3 | completed | 166.9 | 174.1 | 7.1 |
| 3486 | Empowered Tower | 3 | completed | 174.6 | 271.9 | 97.2 |
| 8961 | Wreckage Refuge | 3 | completed | 288.6 | 289.1 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 305.9 | 306.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 340.9 | 341.4 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 387.3 | 387.8 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 388.7 | 389.2 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 389.9 | 390.5 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 391.5 | 392.1 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 439.5 | 440.0 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 440.6 | 607.8 | 167.2 |
| 3741 | Scattered Supplies | 4 | completed | 610.3 | 704.9 | 94.6 |
| 3886 | Fiery Distraction | 4 | achieved | 705.6 |  |  |
| 3797 | Securing the Area | 4 | completed | 912.3 | 1025.3 | 113.0 |
| 4526 | Spatial Anomaly | 4 | completed | 1030.3 | 1139.4 | 109.1 |
| 3712 | Final Farewell | 4 | completed | 1158.7 | 1159.2 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1159.9 | 1160.5 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1210.2 | 1210.7 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1211.9 | 1595.2 | 383.3 |
| 3963 | More Important Than Revenge | 5 | completed | 1595.7 | 2504.2 | 908.4 |
| 8962 | A Banner Day | 5 | completed | 1633.5 | 1634.1 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1653.6 | 1729.3 | 75.7 |
| 3780 | Deadstar Annihilation | 6 | completed | 2509.7 | 2727.3 | 217.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2731.1 | 3062.7 | 331.6 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3072.3 | 3086.8 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 3087.4 | 3143.9 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 3144.5 | 3171.3 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3176.6 | 3215.0 | 38.5 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3222.7 | 3228.3 | 5.6 |
| 6680 | Nature's Nightlight | 6 | completed | 3231.4 | 3334.2 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 3378.9 | 3411.7 | 32.8 |
| 8860 | The Protectors of Celestion | 6 | completed | 3429.7 | 4461.6 | 1032.0 |
| 6679 | Flower Brigade | 6 | completed | 3525.2 | 3667.5 | 142.2 |
| 6674 | Catch and Release | 6 | completed | 3714.5 | 3789.6 | 75.2 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 3803.7 | 3872.9 | 69.1 |
| 6671 | A Fiery Escape | 6 | completed | 3877.5 | 3971.3 | 93.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 3982.6 | 4112.8 | 130.2 |
| 6672 | Greenbough Guardian | 6 | completed | 4113.4 | 4265.1 | 151.8 |
| 6673 | Firefighting | 6 | completed | 4265.8 | 4449.8 | 184.0 |
| 6805 | Journey to Woodhaven | 6 | completed | 4462.8 | 4613.7 | 150.9 |
| 10071 | Support Training: Tanking | 6 | completed | 4615.0 | 4825.6 | 210.6 |
| 6677 | Restoring the Balance | 6 | completed | 4830.7 | 4971.4 | 140.8 |
| 6678 | Dear to My Heart | 6 | completed | 5012.1 | 5028.0 | 15.9 |
| 4949 | Tree Hugger | 6 | completed | 5029.2 | 5041.3 | 12.1 |
| 8953 | The Algoroc Accord | 6 | completed | 5047.2 | 5056.3 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5064.1 | 5121.7 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5137.5 | 5165.0 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 5179.8 | 5194.5 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 5236.7 | 5300.6 | 63.9 |
| 9452 | Venture into Algoroc! | 6 | completed | 5473.4 | 5593.9 | 120.5 |
| 4519 | Protostar SOS | 7 | completed | 5611.5 | 5669.8 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 5670.5 | 5724.1 | 53.6 |
| 4528 | Bots Can't Swim | 7 | completed | 5724.9 | 5806.8 | 81.9 |
| 4527 | Irradiated Creatures | 7 | completed | 5807.5 | 5898.7 | 91.2 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5902.3 | 6045.4 | 143.1 |
| 4536 | Yeti Extermination | 7 | completed | 6046.2 | 6150.5 | 104.3 |
| 4946 | Dragged Off.... | 7 | completed | 6159.4 | 6241.9 | 82.6 |
| 3792 | Trapped | 7 | completed | 6243.4 | 6273.5 | 30.1 |
| 4951 | Weapons of War | 7 | completed | 6279.4 | 6364.5 | 85.1 |
| 6619 | The Watcher's Way | 7 | completed | 6365.8 | 6455.0 | 89.2 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6455.7 | 6545.3 | 89.6 |
| 6620 | Predators and Prey | 7 | achieved | 6546.0 |  |  |
| 6623 | Stitched Together | 7 | completed | 6855.9 | 6925.6 | 69.6 |
| 6625 | Flush the Ambush | 7 | completed | 6933.2 | 7117.7 | 184.5 |
| 6624 | Composing a Toxoid | 7 | completed | 7118.3 | 7265.6 | 147.3 |
| 6621 | Tools of the Trade | 7 | completed | 7288.9 | 7386.5 | 97.5 |
| 6628 | A Heralded Horn | 7 | completed | 7448.8 | 7594.9 | 146.0 |
| 6629 | Watcher's Warning | 7 | completed | 7595.6 | 7815.6 | 220.0 |
| 9025 | An Explorer's Delicacy | 7 | completed | 7844.2 | 7844.8 | 0.6 |
| 6667 | Moodoo Voodoo | 8 | completed | 7846.2 | 8143.2 | 297.1 |
| 6666 | Bad Vibes | 8 | completed | 8163.9 | 8292.6 | 128.7 |
| 6668 | Science Lesson | 8 | completed | 8295.6 | 8306.3 | 10.7 |
| 6660 | Information Extraction | 8 | completed | 8313.3 | 8327.4 | 14.1 |
| 6661 | Moodie Necropsy | 8 | completed | 8328.1 | 8422.9 | 94.8 |
| 6662 | Grave Robbery | 8 | completed | 8423.6 | 8569.4 | 145.8 |
| 6663 | Relic Calling | 8 | completed | 8570.3 | 8685.5 | 115.2 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8708.0 | 8756.5 | 48.5 |
| 6665 | Vegging Out | 8 | completed | 8768.0 | 8891.1 | 123.0 |
| 4971 | Marooned | 8 | completed | 8892.4 | 8905.5 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 8953.9 | 8954.5 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 9009.8 | 9123.3 | 113.5 |
| 4952 | DRED Reckoning | 8 | completed | 9124.0 | 9204.8 | 80.8 |
| 3785 | Unwelcome Guests | 8 | completed | 9205.5 | 9340.5 | 135.0 |
| 3765 | He's the Brains | 8 | completed | 9341.2 | 9548.9 | 207.7 |
| 3766 | They're Back! | 8 | completed | 9549.9 | 9613.5 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 9614.1 | 9683.1 | 69.0 |
| 3769 | Up, Up, and Away | 8 | completed | 9703.9 | 9771.1 | 67.2 |
| 4538 | Expensive Diet | 8 | completed | 9800.0 | 9910.4 | 110.4 |
| 3770 | Finish Him! | 8 | completed | 9950.2 | 10086.4 | 136.2 |
| 3771 | Disturbing Data | 8 | completed | 10093.5 | 10208.5 | 115.0 |
| 4714 | Miner Savior | 9 | completed | 10238.0 | 10297.4 | 59.4 |
| 5024 | Rotten Roan | 9 | completed | 10314.1 | 10373.1 | 59.0 |
| 3912 | Roan Killers | 9 | completed | 10373.7 | 10749.9 | 376.2 |
| 4764 | A Noble Deed | 9 | completed | 10757.0 | 10763.2 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 10763.8 | 10770.1 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 10770.8 | 10775.1 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 10775.8 | 10880.9 | 105.1 |
| 4789 | The Next Steps | 9 | completed | 10881.9 | 10910.6 | 28.7 |
| 4786 | An Explosive Disruption | 9 | completed | 10911.2 | 10950.4 | 39.2 |
| 4705 | Vigilante Justice | 9 | completed | 10951.0 | 10991.3 | 40.3 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 10994.4 | 10995.0 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 10995.7 | 11166.3 | 170.6 |
| 5021 | Fire and Forget | 9 | completed | 11180.7 | 11227.6 | 46.9 |
| 4109 | Stop the Drilling | 9 | completed | 11234.1 | 11309.0 | 74.9 |
| 7022 | Herbal Remedy | 9 | completed | 11536.0 | 11684.4 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 11698.4 | 11710.5 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 11711.3 | 11806.9 | 95.6 |
| 7024 | Sylvan Test of Courage | 9 | completed | 11807.6 | 11862.8 | 55.2 |
| 7025 | Sylvan Test of Heart | 9 | completed | 11863.5 | 11971.9 | 108.5 |
| 8759 | Crowning Ceremony | 9 | completed | 11986.6 | 12001.4 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 12002.7 | 12047.8 | 45.1 |
| 6999 | Hijunga Defenses | 9 | completed | 12048.4 | 12217.4 | 169.0 |
| 7000 | Rowsdower at Stake | 9 | completed | 12218.1 | 12335.9 | 117.8 |
| 7002 | Breaking Free | 9 | completed | 12348.9 | 12471.3 | 122.4 |
| 7003 | Swapping Troubles | 9 | completed | 12527.7 | 12603.7 | 76.0 |
| 7004 | Biting Back | 9 | completed | 12605.3 | 12774.5 | 169.2 |
| 7005 | Risky Riches | 9 | completed | 12799.9 | 12909.9 | 110.0 |
| 7006 | On to Sylvan Glade | 9 | completed | 12911.3 | 12919.3 | 8.0 |
| 7590 | Meet the Explorers Union | 10 | completed | 12920.1 | 12933.7 | 13.6 |
| 6968 | Gather the Crew | 10 | completed | 12934.5 | 12989.6 | 55.1 |
| 6969 | Making Contact | 10 | completed | 12990.4 | 13045.9 | 55.5 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 13046.7 | 13115.6 | 68.9 |
| 6970 | Follow the Data | 10 | completed | 13116.4 | 13225.3 | 108.9 |
| 6971 | A Taste of Augmentation | 10 | completed | 13226.0 | 13355.3 | 129.3 |
| 6972 | Caretaker Showdown | 10 | completed | 13356.1 | 13489.9 | 133.9 |
| 6973 | Careful Pickings | 10 | completed | 13492.8 | 13562.5 | 69.7 |
| 6975 | GOOPed! | 10 | completed | 13577.9 | 13843.7 | 265.7 |
| 8813 | In Memory | 10 | completed | 13900.2 | 13913.0 | 12.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 13954.8 | 13955.4 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 13974.3 | 14040.2 | 66.0 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 14062.0 | 14126.9 | 64.9 |
| 4785 | Emergency Extraction | 10 | completed | 14127.7 | 14305.2 | 177.5 |
| 4023 | Gallow's Departed | 9 | completed | 14308.3 | 14323.9 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 14334.8 | 14444.9 | 110.1 |
| 3927 | The War On Slush | 10 | completed | 14494.8 | 14580.3 | 85.5 |
| 3925 | Slushed Away | 10 | completed | 14581.0 | 14796.2 | 215.2 |
| 8857 | Crushing the Crowes | 10 | completed | 14797.0 | 14797.6 | 0.6 |
| 4711 | Prohibition | 10 | completed | 14809.5 | 14893.5 | 84.0 |
| 4718 | Rummage for Clues | 10 | completed | 14906.1 | 14980.3 | 74.2 |
| 4294 | A Call to Arm | 11 | completed | 15024.9 | 15128.4 | 103.5 |
| 3939 | Alpha Strike | 11 | completed | 15129.1 | 15277.1 | 148.0 |
| 3930 | The Final Showdown | 11 | completed | 15283.3 | 15424.1 | 140.8 |
| 5425 | Gallow's Savior | 11 | completed | 15424.8 | 15460.4 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 15470.2 | 15520.8 | 50.6 |
| 5407 | Tracking the Trapper | 11 | completed | 15521.5 | 15618.9 | 97.4 |
| 3918 | Too Many Girrok! | 11 | completed | 15624.1 | 15744.9 | 120.7 |
| 4771 | Automated Demolition | 11 | completed | 15773.4 | 15892.2 | 118.8 |
| 5408 | A Grim Inquisition | 11 | completed | 15942.0 | 16097.4 | 155.4 |
| 4737 | Freedom at Any Cost | 11 | completed | 16098.5 | 16148.9 | 50.5 |
| 4741 | Breakout | 11 | completed | 16150.0 | 16259.0 | 109.0 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 16278.7 | 16397.4 | 118.7 |
| 4743 | Fiery Vengeance | 11 | completed | 16418.4 | 16506.4 | 88.1 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 16542.6 | 16633.9 | 91.3 |
| 7617 | Rockridge Rascals | 11 | completed | 16635.2 | 16709.2 | 74.0 |
| 7618 | Small But Effective | 11 | completed | 16709.9 | 16714.7 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 16715.4 | 16774.3 | 58.9 |
| 8842 | Invading Arachnids | 11 | completed | 16775.6 | 16930.6 | 155.0 |
| 8853 | Silk Prison | 11 | completed | 16931.3 | 17022.5 | 91.2 |
| 8816 | Unwinding Webs | 11 | completed | 17046.8 | 17128.3 | 81.5 |
| 7051 | Covert Communications | 11 | completed | 17159.1 | 17159.7 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 17160.4 | 17211.9 | 51.4 |
| 6982 | Reprogramming Interrogation | 11 | completed | 17212.6 | 17217.9 | 5.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 17218.6 | 17404.4 | 185.8 |
| 6984 | Divert Attention | 11 | completed | 17405.2 | 17549.4 | 144.2 |
| 6985 | Going Out with a Blast | 11 | completed | 17550.2 | 17704.9 | 154.7 |
| 6986 | Shoot for the Stars | 11 | completed | 17705.6 | 17773.4 | 67.8 |
| 6987 | Invasive Intelligence | 11 | completed | 17774.5 | 17938.6 | 164.1 |
| 6990 | Research and Development | 11 | completed | 17941.7 | 18144.2 | 202.5 |
| 6989 | Listen Like Shadows | 11 | completed | 18160.4 | 18289.3 | 128.8 |
| 8825 | Popping Spiders | 11 | completed | 18290.5 | 18306.9 | 16.4 |
| 6961 | A Meeting of Minds | 12 | completed | 18318.8 | 18356.8 | 38.0 |
| 6995 | Primal Extraction | 12 | accepted | 18357.6 |  |  |
| 6953 | Trespasser | 12 | completed | 18358.3 | 18383.0 | 24.7 |
| 6957 | Further Analysis | 12 | completed | 18383.8 | 18609.1 | 225.3 |
| 6955 | Seeking the Source | 12 | completed | 18662.8 | 18783.7 | 120.9 |
| 6956 | The Lifeblood Pool | 12 | completed | 18784.6 | 18844.8 | 60.2 |
| 6964 | Spilling Lifeblood | 12 | completed | 18845.6 | 18960.0 | 114.4 |
| 6959 | Horizon | 12 | completed | 19004.9 | 19065.5 | 60.6 |
| 6960 | Revealing the Source | 12 | completed | 19066.5 | 19070.6 | 4.1 |
| 6952 | Primal Blades | 12 | completed | 19071.4 | 19922.4 | 851.0 |
| 6978 | Auger Enhancements | 12 | completed | 19923.1 | 20059.5 | 136.4 |
| 6909 | Botched Negotiations | 12 | completed | 20060.3 | 20199.4 | 139.1 |
| 6979 | Godwood Ascension | 12 | completed | 20200.2 | 20290.6 | 90.3 |
| 6966 | Sapwork | 12 | completed | 20291.8 | 20440.8 | 148.9 |
| 6954 | Alchemy Hunt | 12 | completed | 20441.6 | 20775.0 | 333.4 |
| 7028 | Surf's Way Up | 12 | completed | 20778.0 | 20898.2 | 120.1 |
| 7027 | Data Mining | 12 | completed | 20898.9 | 20905.5 | 6.6 |
| 6962 | A Caring Nurturer | 12 | completed | 20925.0 | 20962.6 | 37.7 |
| 6963 | Indigenous Mapping | 12 | completed | 20963.4 | 20987.4 | 24.0 |
| 9073 | Protective Weaves | 12 | completed | 21031.0 | 21106.0 | 75.0 |
| 4830 | Dangerous Science | 12 | completed | 21282.9 | 21315.5 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 21316.2 | 21362.6 | 46.4 |
| 4856 | The Best Offense | 12 | completed | 21363.4 | 21578.3 | 214.9 |
| 4842 | Power Surge | 12 | completed | 21579.7 | 21674.4 | 94.7 |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| turn_in_refused | 1 | 6620 Predators and Prey | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 3
- action_set_updates: 10
- activations: 363
- amps_taken: 12
- attackers_cleared: 161
- bags_equipped: 1
- bags_full: 259
- cast_refused_0x35: 332
- cast_refused_0xB6: 176
- cast_refused_0xD: 35
- cast_refused_0xF: 16
- casts: 5367
- client_packets_received: 555153
- combat_log_entries: 29022
- csi_answered: 33
- deaths: 12
- equipped_upgrades: 22
- events_finished: 1
- events_joined: 1
- fight_notes: 16
- fight_seconds: 3505
- fight_secs_died: 8
- fight_secs_futile: 125
- fight_secs_goal: 14
- fight_secs_killed: 3117
- fight_secs_timeout: 241
- fights_died: 2
- fights_futile: 10
- fights_goal: 2
- fights_killed: 509
- fights_timeout: 4
- fights_unfinished: 18
- group_quests_skipped: 10
- holdouts_ended: 7
- holocrypt_wakes: 7
- item_uses: 11
- items_discarded: 332
- items_sold: 54
- junk_deleted: 261
- kills: 509
- loot_granted: 1093
- loot_offered: 1099
- metres_straight: 132400.83125477756
- metres_walked: 132622.95525480818
- move_corrections: 1
- objective_attempts: 346
- path_missions_completed: 2
- path_missions_offered: 3
- path_missions_stuck: 1
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 14
- quest_abilities_granted: 16
- quest_abilities_removed: 16
- quest_ability_casts: 56
- quests_completed: 192
- repairs: 3
- retreats: 2
- server_warnings_by_tag: {'Ability': 4, 'Challenge': 39, 'Instance': 1, 'MoveCheck': 4, 'Quest': 4, 'Terrain': 1, 'ZoneChange': 28, 'ZoneMap': 2, 'untagged': 2}
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 28
- spells_started: 35405
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 14
- taxi_no_no_node_near_target: 290
- taxi_no_no_unlocked_nodes: 77
- taxi_no_no_vendor_in_reach: 366
- taxi_notes: 80
- taxi_s: 580
- teleports: 81
- time_combat_s: 3820
- time_dialog_s: 182
- time_housekeeping_s: 80
- time_loot_s: 419
- time_overhead_s: 769
- time_pump_s: 21304
- time_recover_s: 698
- time_side_s: 102
- time_stuck_s: 12
- time_travel_s: 14368
- time_using_s: 1236
- training_room_entries: 1
- travel_calls: 757
- turn_in_room_made: 1
- units_credited: 408
- units_missed: 1
- vacuums: 502
- xp_kill: 33274
- xp_kill_events: 557
- xp_other: 2885
- xp_quest: 64839
- xp_rest_bonus: 0
- zone_changes: 404
