# Day one: warrior (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 25126.6 s (budget 28800 s) |
| Quests | 194 completed of 208 attempted |
| Deaths | 17 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.4 |
| 4 | 421.3 |
| 5 | 1410.5 |
| 6 | 2208.8 |
| 7 | 3882.1 |
| 8 | 5446.9 |
| 9 | 7614.0 |
| 10 | 10216.2 |
| 11 | 11878.9 |
| 12 | 14400.4 |
| 13 | 17035.8 |
| 14 | 20185.5 |
| 15 | 25126.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 20.6 | 181.1 | 160.5 |
| 8961 | Wreckage Refuge | 3 | completed | 217.3 | 217.8 | 0.6 |
| 3667 | The Tower | 3 | completed | 229.9 | 237.3 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 237.8 | 320.0 | 82.2 |
| 10138 | Stormy Weather | 3 | completed | 336.8 | 337.3 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 371.6 | 372.2 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 418.1 | 418.7 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 419.5 | 420.0 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 420.7 | 421.3 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 422.3 | 422.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 470.3 | 470.8 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 471.4 | 695.5 | 224.1 |
| 3741 | Scattered Supplies | 4 | completed | 697.9 | 810.5 | 112.6 |
| 3886 | Fiery Distraction | 4 | completed | 811.3 | 1042.0 | 230.7 |
| 3797 | Securing the Area | 4 | completed | 1042.7 | 1224.7 | 182.0 |
| 4526 | Spatial Anomaly | 4 | completed | 1229.6 | 1338.9 | 109.3 |
| 3673 | Contact with Thayd | 4 | completed | 1358.1 | 1410.2 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1437.2 | 1437.7 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1487.0 | 1487.6 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1488.3 | 1488.8 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1524.4 | 1865.7 | 341.3 |
| 3963 | More Important Than Revenge | 5 | completed | 1885.3 | 2745.1 | 859.8 |
| 8962 | A Banner Day | 5 | completed | 1923.0 | 1923.5 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1943.0 | 2029.8 | 86.8 |
| 3670 | Calm Before the Storm | 5 | completed | 2075.4 | 2120.5 | 45.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 2750.8 | 2922.5 | 171.7 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2926.4 | 3247.6 | 321.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3257.2 | 3271.8 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 3272.4 | 3328.9 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 3329.6 | 3356.2 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3361.4 | 3399.9 | 38.5 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3407.6 | 3412.5 | 4.9 |
| 6680 | Nature's Nightlight | 6 | completed | 3415.8 | 3518.7 | 102.9 |
| 9087 | Touring Woodhaven | 6 | completed | 3563.5 | 3591.5 | 28.0 |
| 8860 | The Protectors of Celestion | 6 | completed | 3609.5 | 4741.2 | 1131.7 |
| 6679 | Flower Brigade | 6 | completed | 3705.1 | 3894.7 | 189.6 |
| 6674 | Catch and Release | 6 | completed | 3942.0 | 4021.4 | 79.4 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4035.4 | 4104.9 | 69.5 |
| 6671 | A Fiery Escape | 6 | completed | 4109.5 | 4219.2 | 109.7 |
| 6670 | Reclaiming Greenbough | 6 | completed | 4230.5 | 4382.8 | 152.3 |
| 6672 | Greenbough Guardian | 6 | completed | 4383.4 | 4528.1 | 144.7 |
| 6673 | Firefighting | 6 | completed | 4528.7 | 4729.3 | 200.6 |
| 6805 | Journey to Woodhaven | 6 | completed | 4742.4 | 4893.4 | 150.9 |
| 10071 | Support Training: Tanking | 6 | completed | 4894.6 | 5039.0 | 144.4 |
| 6677 | Restoring the Balance | 6 | completed | 5044.0 | 5198.3 | 154.3 |
| 6678 | Dear to My Heart | 6 | completed | 5239.0 | 5258.1 | 19.1 |
| 4949 | Tree Hugger | 6 | completed | 5259.3 | 5293.8 | 34.5 |
| 8953 | The Algoroc Accord | 6 | completed | 5299.7 | 5308.8 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5316.6 | 5374.2 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5389.9 | 5417.5 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 5432.3 | 5446.9 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 5489.1 | 5549.6 | 60.5 |
| 9452 | Venture into Algoroc! | 6 | completed | 5722.3 | 5842.6 | 120.4 |
| 4519 | Protostar SOS | 7 | completed | 5860.3 | 5918.7 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 5919.3 | 5972.8 | 53.6 |
| 4528 | Bots Can't Swim | 7 | completed | 5973.6 | 6055.4 | 81.8 |
| 4527 | Irradiated Creatures | 7 | completed | 6056.0 | 6146.8 | 90.7 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6150.4 | 6301.1 | 150.7 |
| 4536 | Yeti Extermination | 7 | completed | 6301.9 | 6398.2 | 96.3 |
| 4946 | Dragged Off.... | 7 | completed | 6407.0 | 6489.7 | 82.7 |
| 3792 | Trapped | 7 | completed | 6491.0 | 6536.1 | 45.1 |
| 4951 | Weapons of War | 7 | completed | 6542.0 | 6618.2 | 76.3 |
| 6619 | The Watcher's Way | 7 | completed | 6619.5 | 6708.6 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6709.3 | 6798.7 | 89.4 |
| 6620 | Predators and Prey | 7 | achieved | 6799.3 |  |  |
| 6623 | Stitched Together | 7 | completed | 7149.3 | 7194.7 | 45.4 |
| 6625 | Flush the Ambush | 7 | completed | 7202.1 | 7374.5 | 172.4 |
| 6624 | Composing a Toxoid | 7 | completed | 7375.1 | 7509.8 | 134.7 |
| 6621 | Tools of the Trade | 7 | completed | 7533.1 | 7615.9 | 82.8 |
| 6628 | A Heralded Horn | 7 | completed | 7659.4 | 7815.5 | 156.1 |
| 6629 | Watcher's Warning | 7 | completed | 7816.2 | 8018.2 | 202.0 |
| 9025 | An Explorer's Delicacy | 7 | completed | 8046.6 | 8047.2 | 0.6 |
| 6667 | Moodoo Voodoo | 8 | completed | 8048.5 | 8431.7 | 383.2 |
| 6666 | Bad Vibes | 8 | completed | 8447.2 | 8575.2 | 128.0 |
| 6668 | Science Lesson | 8 | completed | 8578.2 | 8588.9 | 10.6 |
| 6660 | Information Extraction | 8 | completed | 8595.8 | 8609.9 | 14.1 |
| 6661 | Moodie Necropsy | 8 | completed | 8610.5 | 8776.3 | 165.7 |
| 6662 | Grave Robbery | 8 | completed | 8776.9 | 8955.5 | 178.6 |
| 6663 | Relic Calling | 8 | completed | 8956.3 | 9093.2 | 136.9 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 9115.5 | 9184.4 | 68.9 |
| 6665 | Vegging Out | 8 | completed | 9195.8 | 9342.9 | 147.0 |
| 4971 | Marooned | 8 | completed | 9344.4 | 9357.4 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 9405.8 | 9406.4 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 9461.7 | 9592.9 | 131.2 |
| 4952 | DRED Reckoning | 8 | completed | 9593.5 | 9690.2 | 96.6 |
| 3785 | Unwelcome Guests | 8 | completed | 9690.8 | 9735.6 | 44.8 |
| 3765 | He's the Brains | 8 | completed | 9736.2 | 9982.9 | 246.7 |
| 3766 | They're Back! | 8 | completed | 9983.7 | 10047.3 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 10047.9 | 10116.8 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 10137.6 | 10216.2 | 78.7 |
| 4538 | Expensive Diet | 8 | completed | 10245.3 | 10426.3 | 181.0 |
| 3770 | Finish Him! | 8 | completed | 10466.0 | 10605.4 | 139.4 |
| 3771 | Disturbing Data | 8 | completed | 10612.3 | 10745.8 | 133.5 |
| 4714 | Miner Savior | 9 | completed | 10775.5 | 10907.9 | 132.5 |
| 5024 | Rotten Roan | 9 | completed | 10924.3 | 10983.1 | 58.8 |
| 3912 | Roan Killers | 9 | completed | 10983.8 | 11250.5 | 266.7 |
| 4764 | A Noble Deed | 9 | completed | 11257.6 | 11263.8 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 11264.4 | 11270.7 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 11271.4 | 11275.7 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 11276.4 | 11390.2 | 113.8 |
| 4789 | The Next Steps | 9 | completed | 11391.0 | 11419.7 | 28.7 |
| 4786 | An Explosive Disruption | 9 | completed | 11420.3 | 11452.5 | 32.2 |
| 4705 | Vigilante Justice | 9 | completed | 11460.5 | 11502.4 | 41.9 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 11505.6 | 11506.1 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 11506.8 | 11671.7 | 164.9 |
| 5021 | Fire and Forget | 9 | completed | 11690.0 | 11748.5 | 58.5 |
| 4109 | Stop the Drilling | 9 | completed | 11755.0 | 11896.8 | 141.8 |
| 7022 | Herbal Remedy | 9 | completed | 12123.4 | 12271.8 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 12285.8 | 12297.9 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 12298.6 | 12394.1 | 95.6 |
| 7024 | Sylvan Test of Courage | 9 | completed | 12395.0 | 12500.2 | 105.2 |
| 7025 | Sylvan Test of Heart | 9 | completed | 12501.1 | 12659.3 | 158.2 |
| 8759 | Crowning Ceremony | 9 | completed | 12674.8 | 12689.8 | 14.9 |
| 6998 | Gargantuan Tale | 9 | completed | 12691.5 | 12736.8 | 45.3 |
| 6999 | Hijunga Defenses | 9 | completed | 12737.6 | 13013.6 | 276.0 |
| 7000 | Rowsdower at Stake | 9 | completed | 13014.3 | 13131.9 | 117.6 |
| 7002 | Breaking Free | 9 | completed | 13145.1 | 13285.2 | 140.1 |
| 7003 | Swapping Troubles | 9 | completed | 13341.3 | 13416.8 | 75.6 |
| 7004 | Biting Back | 9 | completed | 13418.4 | 13537.1 | 118.7 |
| 7005 | Risky Riches | 9 | completed | 13562.4 | 13683.3 | 121.0 |
| 7006 | On to Sylvan Glade | 9 | completed | 13684.6 | 13692.5 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 13693.2 | 13706.7 | 13.5 |
| 6968 | Gather the Crew | 10 | completed | 13707.4 | 13761.7 | 54.3 |
| 6969 | Making Contact | 10 | completed | 13762.4 | 13817.1 | 54.8 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 13817.8 | 13945.1 | 127.2 |
| 6970 | Follow the Data | 10 | completed | 13945.8 | 14054.4 | 108.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 14055.1 | 14209.0 | 154.0 |
| 6972 | Caretaker Showdown | 10 | completed | 14209.7 | 14400.2 | 190.5 |
| 6973 | Careful Pickings | 10 | completed | 14403.2 | 14483.4 | 80.2 |
| 6975 | GOOPed! | 10 | completed | 14498.9 | 14781.0 | 282.1 |
| 8813 | In Memory | 10 | completed | 14838.1 | 14851.4 | 13.3 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 14893.7 | 14894.3 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 14913.5 | 14966.9 | 53.4 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 14969.7 | 15034.6 | 64.9 |
| 4785 | Emergency Extraction | 10 | completed | 15035.4 | 15228.8 | 193.5 |
| 4023 | Gallow's Departed | 9 | completed | 15231.9 | 15247.6 | 15.7 |
| 4723 | Thieving Skeech | 10 | completed | 15258.5 | 15369.1 | 110.6 |
| 3927 | The War On Slush | 10 | completed | 15419.2 | 15502.3 | 83.0 |
| 3925 | Slushed Away | 10 | completed | 15503.0 | 15795.0 | 292.0 |
| 8857 | Crushing the Crowes | 10 | completed | 15795.9 | 15796.5 | 0.6 |
| 4711 | Prohibition | 10 | completed | 15808.3 | 15894.1 | 85.7 |
| 4718 | Rummage for Clues | 10 | completed | 15906.7 | 15989.1 | 82.4 |
| 4294 | A Call to Arm | 11 | completed | 16033.5 | 16133.9 | 100.4 |
| 3939 | Alpha Strike | 11 | completed | 16134.6 | 16290.9 | 156.3 |
| 3930 | The Final Showdown | 11 | completed | 16297.1 | 16440.8 | 143.8 |
| 5425 | Gallow's Savior | 11 | completed | 16441.5 | 16477.1 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 16486.9 | 16547.2 | 60.3 |
| 5407 | Tracking the Trapper | 11 | completed | 16547.9 | 16645.3 | 97.3 |
| 3918 | Too Many Girrok! | 11 | completed | 16650.5 | 16870.1 | 219.7 |
| 5408 | A Grim Inquisition | 11 | achieved | 16947.6 |  |  |
| 4737 | Freedom at Any Cost | 11 | completed | 17120.9 | 17187.2 | 66.3 |
| 4741 | Breakout | 11 | completed | 17188.2 | 17313.7 | 125.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 17333.5 | 17462.0 | 128.5 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 17518.5 | 17612.9 | 94.4 |
| 7617 | Rockridge Rascals | 11 | completed | 17614.3 | 17697.8 | 83.5 |
| 7618 | Small But Effective | 11 | completed | 17698.6 | 17703.5 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 17704.4 | 17763.8 | 59.4 |
| 8842 | Invading Arachnids | 11 | completed | 17765.2 | 17883.0 | 117.8 |
| 8853 | Silk Prison | 11 | completed | 17883.9 | 17975.5 | 91.6 |
| 8816 | Unwinding Webs | 11 | completed | 18000.0 | 18084.5 | 84.4 |
| 7051 | Covert Communications | 11 | completed | 18116.2 | 18116.8 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 18117.6 | 18169.2 | 51.6 |
| 6982 | Reprogramming Interrogation | 11 | completed | 18169.9 | 18175.3 | 5.4 |
| 6983 | Sum Zero Aggressor | 11 | completed | 18176.0 | 18402.9 | 226.9 |
| 6984 | Divert Attention | 11 | completed | 18403.7 | 18548.1 | 144.4 |
| 6985 | Going Out with a Blast | 11 | completed | 18549.7 | 18706.9 | 157.2 |
| 6986 | Shoot for the Stars | 11 | achieved | 18707.8 |  |  |
| 6987 | Invasive Intelligence | 11 | achieved | 18776.9 |  |  |
| 6990 | Research and Development | 11 | achieved | 18936.0 |  |  |
| 6989 | Listen Like Shadows | 11 | completed | 19160.9 | 19294.1 | 133.2 |
| 8825 | Popping Spiders | 11 | completed | 19295.3 | 19311.7 | 16.4 |
| 6995 | Primal Extraction | 12 | accepted | 19338.3 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 19340.8 | 19460.8 | 120.0 |
| 6962 | A Caring Nurturer | 12 | completed | 19470.1 | 19507.7 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 19508.4 | 19532.3 | 23.9 |
| 4830 | Dangerous Science | 12 | completed | 19723.8 | 19756.4 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 19757.1 | 19803.6 | 46.6 |
| 4856 | The Best Offense | 12 | completed | 19804.4 | 20185.5 | 381.1 |
| 4842 | Power Surge | 12 | completed | 20187.2 | 20282.1 | 94.9 |
| 4983 | Stone Compatriot Rescue | 12 | achieved | 20282.9 |  |  |
| 5465 | Shields Up | 12 | achieved | 20331.2 |  |  |
| 4826 | Power Struggle  | 12 | completed | 20462.5 | 20495.3 | 32.8 |
| 8986 | A Dangerous Discovery | 13 | completed | 20594.5 | 20810.1 | 215.6 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 20819.7 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 20827.9 | 20863.7 | 35.8 |
| 7064 | Desperate Times | 13 | completed | 20897.2 | 20949.2 | 52.0 |
| 6897 | Decontamination | 13 | achieved | 20950.0 |  |  |
| 6905 | Vital Recovery | 13 | completed | 20997.7 | 21224.2 | 226.5 |
| 6903 | Sparks | 13 | completed | 21232.9 | 21328.2 | 95.3 |
| 6904 | Tinder | 13 | achieved | 21328.9 |  |  |
| 9137 | Eldan Prismatic Lens | 13 | completed | 21471.6 | 21482.7 | 11.1 |
| 9136 | Loftite Crystal Skull | 13 | completed | 21484.9 | 21497.0 | 12.1 |
| 9160 | Housing of the Future | 14 | achieved | 21526.9 |  |  |
| 9083 | Chromatic Magnificence | 14 | accepted | 21580.0 |  |  |
| 5014 | The Focus of Air | 14 | completed | 21917.3 | 21941.8 | 24.5 |
| 5183 | Out on a Whim | 14 | completed | 21942.6 | 22334.0 | 391.4 |
| 9459 | Venture into Galeras! | 14 | completed | 22362.4 | 22376.1 | 13.7 |
| 5181 | Exile Express | 14 | completed | 22391.9 | 22496.9 | 105.0 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 22502.0 | 22729.0 | 227.1 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 22729.8 | 22918.3 | 188.5 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | achieved | 22919.1 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 23176.6 | 23566.2 | 389.6 |
| 4876 | Migrant Mootation | 14 | completed | 23595.1 | 24152.5 | 557.3 |
| 4760 | The Medical Station | 14 | completed | 24163.5 | 24178.4 | 14.9 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 24209.2 | 24209.8 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 24255.8 | 24466.9 | 211.1 |
| 5187 | Ammunition Reloaded! | 14 | completed | 24492.0 | 24983.1 | 491.1 |
| 5101 | A Sticky Situation | 14 | completed | 24987.5 | 25126.2 | 138.7 |
| 4982 | Following Orders | 12 | offered |  |  |  |
| 4984 | Death from Above | 12 | offered |  |  |  |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 4771 | Automated Demolition | 11 | offered |  |  |  |
| 4743 | Fiery Vengeance | 11 | offered |  |  |  |
| 4944 | Unlikely Heroes | 14 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 6620 Predators and Prey | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| accept_refused | 1 | 4771 Automated Demolition | the server didn't accept the quest | no ServerQuestStateChange Accepted from Inactive Demolitionbot (17577) |  |
| turn_in_refused | 1 | 5408 A Grim Inquisition | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| accept_refused | 1 | 4743 Fiery Vengeance | the server didn't accept the quest | no ServerQuestStateChange Accepted from Arms Cache (17402) |  |
| turn_in_refused | 1 | 6986 Shoot for the Stars | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| turn_in_refused | 1 | 6987 Invasive Intelligence | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| turn_in_refused | 1 | 6990 Research and Development | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| turn_in_refused | 1 | 4983 Stone Compatriot Rescue | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| turn_in_refused | 1 | 5465 Shields Up | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| accept_refused | 1 | 4984 Death from Above | the server didn't accept the quest | no ServerQuestStateChange Accepted from Mercenary Terek (19340) |  |
| accept_refused | 1 | 4982 Following Orders | the server didn't accept the quest | no ServerQuestStateChange Accepted from Fallen Mercenary (19307) |  |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 2 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| turn_in_refused | 1 | 6897 Decontamination | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| turn_in_refused | 1 | 6904 Tinder | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| turn_in_refused | 1 | 9160 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| accept_refused | 1 | 4944 Unlikely Heroes | the server didn't accept the quest | no ServerQuestStateChange Accepted from Sergeant Renzig (19263) |  |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (122 s last) |  |
| turn_in_refused | 1 | 9900 Thayd Tour: Gate to Galeras | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 81334x1/f1/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 89465x1/f1/q3/- 89467x1/f1/q3/- 89422x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q3/- 54678x1/f15/q4/- 16319x1/f15/q3/- 89467x1/f1/q3/- |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 2
- action_set_updates: 10
- activations: 489
- amps_taken: 12
- attackers_cleared: 164
- bags_equipped: 1
- bags_full: 678
- cast_refused_0x33: 264
- cast_refused_0xA6: 1
- cast_refused_0xD: 86
- cast_refused_0xF: 204
- casts: 8854
- client_packets_received: 577600
- combat_log_entries: 26413
- creatures_avoided: 1
- csi_answered: 38
- deaths: 17
- equipped_upgrades: 22
- events_finished: 1
- events_joined: 1
- fight_notes: 40
- fight_seconds: 5156
- fight_secs_died: 55
- fight_secs_futile: 721
- fight_secs_goal: 3
- fight_secs_killed: 4317
- fight_secs_timeout: 60
- fights_died: 7
- fights_futile: 46
- fights_goal: 2
- fights_killed: 444
- fights_timeout: 1
- fights_unfinished: 56
- group_quests_skipped: 10
- holdouts_ended: 4
- holocrypt_wakes: 8
- item_uses: 5
- items_discarded: 235
- items_sold: 38
- junk_deleted: 172
- kills: 444
- loot_granted: 1119
- loot_offered: 1136
- metres_straight: 133391.67446372358
- metres_walked: 133747.19511495982
- move_corrections: 1
- objective_attempts: 364
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 361
- quest_abilities_granted: 18
- quest_abilities_removed: 18
- quest_ability_awaited: 1
- quest_ability_casts: 72
- quests_completed: 194
- repairs: 3
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 25, 'Instance': 1, 'MoveCheck': 3, 'Quest': 25, 'Terrain': 1, 'ZoneChange': 23, 'untagged': 4}
- spell_cast_notes: 42
- spells_started: 39385
- taxi_flights: 4
- taxi_gate_other_world: 8
- taxi_no_margin: 18
- taxi_no_no_node_near_target: 296
- taxi_no_no_unlocked_nodes: 74
- taxi_no_no_vendor_in_reach: 335
- taxi_notes: 80
- taxi_s: 580
- teleports: 76
- time_combat_s: 5421
- time_dialog_s: 376
- time_housekeeping_s: 65
- time_loot_s: 383
- time_overhead_s: 1954
- time_pump_s: 24660
- time_recover_s: 1030
- time_side_s: 125
- time_stuck_s: 507
- time_travel_s: 14208
- time_using_s: 1564
- training_room_entries: 1
- travel_calls: 735
- turn_in_room_made: 26
- units_credited: 456
- units_missed: 14
- vacuums: 460
- xp_kill: 33719
- xp_kill_events: 579
- xp_other: 3402
- xp_quest: 63127
- xp_rest_bonus: 0
- zone_changes: 391
