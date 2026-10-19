# Day one: stalker (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `cfbf50ec` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 11587.2 s (budget 14400 s) |
| Quests | 192 completed of 210 attempted |
| Deaths | 35 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.3 |
| 4 | 395.3 |
| 5 | 643.9 |
| 6 | 768.2 |
| 7 | 1615.4 |
| 8 | 1961.9 |
| 9 | 3063.6 |
| 10 | 3853.1 |
| 11 | 4493.3 |
| 12 | 5084.7 |
| 13 | 6358.7 |
| 14 | 8116.5 |
| 15 | 11586.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.5 | 131.9 | 123.4 |
| 3667 | The Tower | 3 | completed | 132.6 | 134.6 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 135.1 | 199.0 | 63.9 |
| 8961 | Wreckage Refuge | 3 | completed | 199.8 | 200.4 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 201.2 | 201.7 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 202.7 | 203.2 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 204.1 | 204.6 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 205.2 | 395.3 | 190.1 |
| 3741 | Scattered Supplies | 4 | completed | 396.0 | 404.6 | 8.6 |
| 3886 | Fiery Distraction | 4 | completed | 405.1 | 411.4 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 412.0 | 492.5 | 80.6 |
| 4526 | Spatial Anomaly | 4 | completed | 493.2 | 495.2 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 496.1 | 501.0 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 501.9 | 502.5 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 503.5 | 504.1 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 504.8 | 660.3 | 155.5 |
| 3963 | More Important Than Revenge | 5 | completed | 660.9 | 663.5 | 2.6 |
| 3781 | Captives of the Dominion | 5 | completed | 664.2 | 668.7 | 4.5 |
| 8962 | A Banner Day | 5 | completed | 669.5 | 670.1 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 671.1 | 672.1 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 672.7 | 741.5 | 68.8 |
| 9153 | A Widow's Closure | 4 | completed | 742.7 | 743.3 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 744.5 | 761.4 | 16.9 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 761.9 | 762.6 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 763.2 | 768.2 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 768.8 |  |  |
| 5317 | An Eye for the Color | 6 | completed | 1326.9 | 1327.7 | 0.8 |
| 8953 | The Algoroc Accord | 6 | completed | 1328.5 | 1329.1 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1329.7 | 1354.2 | 24.5 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1354.8 | 1368.0 | 13.2 |
| 10070 | Support Training: Tanking | 6 | accepted | 1368.6 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1390.1 | 1395.3 | 5.2 |
| 6680 | Nature's Nightlight | 6 | completed | 1398.0 | 1402.5 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1403.5 | 1409.1 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1410.0 | 1704.7 | 294.7 |
| 6679 | Flower Brigade | 6 | completed | 1413.7 | 1586.9 | 173.3 |
| 6674 | Catch and Release | 6 | completed | 1588.0 | 1608.1 | 20.2 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1608.7 | 1615.4 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 1616.2 | 1626.1 | 9.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1626.6 | 1691.1 | 64.5 |
| 6672 | Greenbough Guardian | 6 | completed | 1691.7 | 1697.1 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1697.7 | 1703.5 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 1705.9 | 1713.5 | 7.6 |
| 6677 | Restoring the Balance | 6 | completed | 1714.6 | 1743.3 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 1744.3 | 1746.1 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1747.4 | 1752.1 | 4.7 |
| 4544 | Sweep and Clear | 6 | completed | 1752.7 | 1760.6 | 7.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1761.3 | 1766.1 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1767.3 | 1768.5 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1769.1 | 1770.2 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1770.8 | 1775.9 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1776.5 | 1799.0 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1799.6 | 1872.5 | 72.9 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1873.3 | 1880.3 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 1880.9 | 1955.1 | 74.2 |
| 4946 | Dragged Off.... | 7 | completed | 1955.7 | 1961.9 | 6.1 |
| 3792 | Trapped | 7 | completed | 1963.1 | 2022.4 | 59.3 |
| 4951 | Weapons of War | 7 | completed | 2023.6 | 3493.6 | 1470.0 |
| 6619 | The Watcher's Way | 7 | completed | 2026.8 | 2030.4 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2031.0 | 2043.4 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 2044.0 | 2175.3 | 131.2 |
| 6621 | Tools of the Trade | 7 | completed | 2175.8 | 2201.8 | 25.9 |
| 6625 | Flush the Ambush | 7 | accepted | 2221.7 |  |  |
| 6624 | Composing a Toxoid | 7 | accepted | 2379.3 |  |  |
| 6623 | Stitched Together | 7 | completed | 2632.4 | 2643.7 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2644.6 | 2686.2 | 41.6 |
| 6629 | Watcher's Warning | 7 | completed | 2686.8 | 2794.0 | 107.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2794.9 | 2795.5 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2796.7 | 2845.5 | 48.8 |
| 6797 | Tampered Signals | 8 | completed | 2846.1 | 2850.6 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2851.2 | 2867.5 | 16.3 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 2868.4 |  |  |
| 6660 | Information Extraction | 8 | completed | 2991.9 | 3003.2 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 3003.8 | 3013.8 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 3014.4 | 3023.8 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 3024.4 | 3063.6 | 39.2 |
| 6668 | Science Lesson | 8 | completed | 3064.3 | 3069.9 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 3070.5 | 3093.6 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 3094.5 | 3097.3 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3097.9 |  |  |
| 6665 | Vegging Out | 8 | completed | 3178.4 | 3203.9 | 25.5 |
| 6659 | A Visit to the Doctor | 8 | completed | 3204.9 | 3206.1 | 1.2 |
| 4971 | Marooned | 8 | completed | 3207.3 | 3209.1 | 1.8 |
| 3786 | Technical Difficulties | 8 | accepted | 3226.0 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 3246.4 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted | 3250.4 |  |  |
| 3771 | Disturbing Data | 8 | completed | 3412.6 | 3418.9 | 6.3 |
| 4952 | DRED Reckoning | 8 | completed | 3419.5 | 3435.8 | 16.3 |
| 3785 | Unwelcome Guests | 8 | completed | 3436.4 | 3493.0 | 56.6 |
| 3765 | He's the Brains | 8 | completed | 3494.2 | 3547.5 | 53.3 |
| 3766 | They're Back! | 8 | accepted | 3548.1 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3549.0 | 3656.8 | 107.8 |
| 3782 | Dead Silence | 8 | completed | 3657.8 | 3659.7 | 1.9 |
| 4714 | Miner Savior | 9 | completed | 3660.8 | 3705.5 | 44.7 |
| 5024 | Rotten Roan | 9 | completed | 3706.1 | 3711.1 | 5.0 |
| 3912 | Roan Killers | 9 | completed | 3711.7 | 3850.7 | 139.0 |
| 4764 | A Noble Deed | 9 | completed | 3851.3 | 3853.1 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3853.9 | 3854.4 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3855.0 | 3855.8 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3856.4 | 3860.1 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 3860.8 | 3861.7 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3862.3 | 3867.4 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 3868.0 | 3890.3 | 22.3 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3891.1 | 3891.7 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3892.3 | 4067.1 | 174.8 |
| 5021 | Fire and Forget | 9 | completed | 4086.8 | 4110.3 | 23.5 |
| 4109 | Stop the Drilling | 9 | completed | 4111.5 | 4116.3 | 4.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 4117.5 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 4295.8 | 4299.0 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 4299.6 | 4374.1 | 74.5 |
| 7000 | Rowsdower at Stake | 9 | completed | 4374.7 | 4380.7 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 4381.3 | 4391.4 | 10.1 |
| 7055 | Wayfarer's Passage | 9 | completed | 4392.5 | 4394.7 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 4395.7 | 4404.5 | 8.8 |
| 7004 | Biting Back | 9 | completed | 4405.1 | 4480.7 | 75.6 |
| 7005 | Risky Riches | 9 | completed | 4481.6 | 4493.3 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4494.7 | 4496.7 | 2.0 |
| 7022 | Herbal Remedy | 9 | completed | 4497.3 | 4554.3 | 56.9 |
| 7357 | Trials of a Matria | 9 | completed | 4554.9 | 4556.2 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 4556.8 | 4570.0 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 4570.7 | 4584.7 | 14.0 |
| 7025 | Sylvan Test of Heart | 9 | completed | 4585.3 | 4657.1 | 71.9 |
| 8759 | Crowning Ceremony | 9 | completed | 4657.8 | 4659.5 | 1.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4660.1 | 4660.7 | 0.6 |
| 7590 | Meet the Explorers Union | 10 | completed | 4661.6 | 4662.4 | 0.8 |
| 6968 | Gather the Crew | 10 | completed | 4663.0 | 4676.0 | 13.0 |
| 6969 | Making Contact | 10 | completed | 4676.6 | 4686.6 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4687.3 | 4765.3 | 78.0 |
| 6970 | Follow the Data | 10 | completed | 4765.9 | 4778.4 | 12.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 4779.0 | 4787.5 | 8.5 |
| 6972 | Caretaker Showdown | 10 | completed | 4788.2 | 4795.9 | 7.7 |
| 8813 | In Memory | 10 | completed | 4797.2 | 4802.7 | 5.6 |
| 6975 | GOOPed! | 10 | completed | 4804.0 | 4917.9 | 114.0 |
| 6973 | Careful Pickings | 10 | completed | 4919.2 | 4926.3 | 7.1 |
| 5034 | The Lurking Terror | 10 | completed | 4927.5 | 4946.2 | 18.7 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4946.9 | 4949.9 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 4950.5 | 5074.3 | 123.8 |
| 4023 | Gallow's Departed | 9 | completed | 5074.9 | 5076.4 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 5077.1 | 5084.7 | 7.6 |
| 9798 | [Dungeon] Academic Excellence | 10 | accepted | 5085.5 |  |  |
| 3915 | A Freebot Puzzle | 10 | completed | 5219.0 | 5227.1 | 8.1 |
| 4711 | Prohibition | 10 | completed | 5227.8 | 5233.6 | 5.8 |
| 3927 | The War On Slush | 10 | completed | 5234.2 | 5243.0 | 8.8 |
| 3925 | Slushed Away | 10 | completed | 5243.7 | 5459.9 | 216.2 |
| 8857 | Crushing the Crowes | 10 | completed | 5460.5 | 5461.1 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 5462.0 | 5490.5 | 28.5 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | accepted | 5491.5 |  |  |
| 4294 | A Call to Arm | 11 | completed | 5660.0 | 5662.9 | 2.9 |
| 3939 | Alpha Strike | 11 | completed | 5663.5 | 5687.4 | 23.9 |
| 3930 | The Final Showdown | 11 | completed | 5688.0 | 5748.4 | 60.4 |
| 5425 | Gallow's Savior | 11 | completed | 5768.1 | 5769.0 | 0.9 |
| 4727 | Seeking Forster | 11 | completed | 5769.7 | 5772.9 | 3.2 |
| 5407 | Tracking the Trapper | 11 | completed | 5773.6 | 5776.8 | 3.3 |
| 3918 | Too Many Girrok! | 11 | completed | 5777.7 | 5904.5 | 126.8 |
| 4771 | Automated Demolition | 11 | completed | 5905.2 | 5907.2 | 2.0 |
| 5408 | A Grim Inquisition | 11 | completed | 5908.3 | 6038.4 | 130.1 |
| 4737 | Freedom at Any Cost | 11 | completed | 6039.1 | 6044.7 | 5.6 |
| 4741 | Breakout | 11 | completed | 6045.3 | 6057.1 | 11.8 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6057.9 | 6163.0 | 105.2 |
| 4743 | Fiery Vengeance | 11 | accepted | 6163.8 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 6165.3 | 6262.7 | 97.4 |
| 7617 | Rockridge Rascals | 11 | completed | 6264.0 | 6276.8 | 12.9 |
| 7618 | Small But Effective | 11 | completed | 6277.5 | 6280.7 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 6281.3 | 6288.4 | 7.1 |
| 8842 | Invading Arachnids | 11 | completed | 6289.7 | 6370.2 | 80.6 |
| 8853 | Silk Prison | 11 | completed | 6370.9 | 6379.0 | 8.1 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | accepted | 6379.7 |  |  |
| 8825 | Popping Spiders | 11 | completed | 6487.6 | 6494.8 | 7.2 |
| 8816 | Unwinding Webs | 11 | completed | 6495.5 | 6500.7 | 5.3 |
| 7051 | Covert Communications | 11 | completed | 6501.5 | 6502.1 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 6502.8 | 6508.1 | 5.3 |
| 6982 | Reprogramming Interrogation | 11 | completed | 6508.7 | 6510.7 | 2.0 |
| 6983 | Sum Zero Aggressor | 11 | completed | 6512.2 | 6646.9 | 134.7 |
| 6984 | Divert Attention | 11 | completed | 6647.6 | 6653.9 | 6.3 |
| 6985 | Going Out with a Blast | 11 | completed | 6654.6 | 6716.4 | 61.8 |
| 6986 | Shoot for the Stars | 11 | completed | 6717.0 | 6719.9 | 2.9 |
| 6987 | Invasive Intelligence | 11 | completed | 6720.6 | 6739.1 | 18.5 |
| 6990 | Research and Development | 11 | completed | 6739.7 | 6828.7 | 88.9 |
| 6989 | Listen Like Shadows | 11 | completed | 6829.6 | 6837.3 | 7.7 |
| 6961 | A Meeting of Minds | 12 | completed | 6838.5 | 6840.1 | 1.7 |
| 6995 | Primal Extraction | 12 | accepted | 6840.8 |  |  |
| 6953 | Trespasser | 12 | completed | 6841.5 | 6843.2 | 1.7 |
| 6957 | Further Analysis | 12 | completed | 6843.9 | 7542.0 | 698.2 |
| 6955 | Seeking the Source | 12 | completed | 7562.1 | 7605.0 | 42.9 |
| 6956 | The Lifeblood Pool | 12 | completed | 7605.7 | 7607.8 | 2.1 |
| 6964 | Spilling Lifeblood | 12 | completed | 7608.4 | 7912.6 | 304.2 |
| 6959 | Horizon | 12 | completed | 7913.7 | 7919.9 | 6.2 |
| 6960 | Revealing the Source | 12 | completed | 7920.6 | 7922.9 | 2.3 |
| 6952 | Primal Blades | 12 | completed | 7923.5 | 8116.5 | 193.0 |
| 6978 | Auger Enhancements | 12 | accepted | 8117.4 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 8142.3 | 8149.3 | 7.0 |
| 6963 | Indigenous Mapping | 12 | completed | 8150.2 | 8155.1 | 4.9 |
| 7028 | Surf's Way Up | 12 | completed | 8156.1 | 8162.4 | 6.3 |
| 7027 | Data Mining | 12 | completed | 8163.3 | 8180.5 | 17.3 |
| 6909 | Botched Negotiations | 12 | completed | 8171.6 | 8179.8 | 8.2 |
| 6966 | Sapwork | 12 | completed | 8181.4 | 8188.9 | 7.5 |
| 6954 | Alchemy Hunt | 12 | completed | 8189.7 | 8297.2 | 107.4 |
| 4830 | Dangerous Science | 12 | completed | 8298.6 | 8299.7 | 1.1 |
| 4978 | Coming in Hot! | 12 | completed | 8300.6 | 8303.0 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 8303.8 | 9013.9 | 710.1 |
| 4842 | Power Surge | 12 | completed | 9033.9 | 9114.7 | 80.8 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 9134.6 | 9177.9 | 43.2 |
| 5465 | Shields Up | 12 | completed | 9197.8 | 9246.8 | 49.0 |
| 4989 | Clear a Path to Belle | 12 | completed | 9247.8 | 9666.0 | 418.2 |
| 5469 | Scientific Sampling | 12 | completed | 9685.8 | 10510.0 | 824.2 |
| 4826 | Power Struggle  | 12 | completed | 10510.9 | 10512.0 | 1.1 |
| 4984 | Death from Above | 12 | completed | 10512.9 | 10528.0 | 15.0 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | accepted | 10529.1 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 10674.7 | 11424.9 | 750.3 |
| 7635 | Augmentation Case Study | 12 | completed | 11444.9 | 11586.8 | 141.9 |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (190 s last) |  |
| teleport_failed | 1 | 10070  | a GM teleport was refused | interacting with teleporter 71124 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10070  | a creature the quest needs has no spawn in the world data | no spawn of [70975] ("Holo-Assailant") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | activate [70975]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| quest_item_missing | 11 |  |  | the quest's item 12635 is not in the bags, so the unit 20795 cannot be used |  |
| quest_item_missing | 22 |  |  | the quest's item 12635 is not in the bags, so the unit 20794 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12635 is not in the bags, so the unit 13636 cannot be used |  |
| quest_item_missing | 27 |  |  | the quest's item 12635 is not in the bags, so the unit 20797 cannot be used |  |
| quest_item_missing | 1 |  |  | the quest's item 12635 is not in the bags, so the unit 61548 cannot be used |  |
| quest_item_missing | 4 |  |  | the quest's item 12635 is not in the bags, so the unit 20798 cannot be used |  |
| quest_item_missing | 7 |  |  | the quest's item 12635 is not in the bags, so the unit 20796 cannot be used |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 1/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6624 Composing a Toxoid | the objective didn't advance in three tries | {:spell, 34435, [30331, 30332, 30333, 30334, 30600, 30601, 31820, 52935, 30641, 30642, 30643, 61453, 31135, 31136, 31137, 45734, 45740, 45743, 45744, 31421, 31422]}; objective text: "Inject Bonerazer Draken with Bloodbane Toxoid"; progress 2/5 after 3 attempts (2 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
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
| objective_stuck | 1 | 7108 WANTED: Darkbite [GROUP 2+] | the objective didn't advance in three tries | kill [33850]; objective text: "Kill $(creature=33850)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6978 Auger Enhancements | the objective didn't advance in three tries | activate [52860]; objective text: "Upgrade the $m(creature=52860)"; progress 3/4 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4973 WANTED: The Dredger [GROUP 2+] | the objective didn't advance in three tries | kill [18630]; objective text: "Kill the Dredger"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 8
- action_set_in_combat: 94
- action_set_updates: 8
- activations: 447
- amps_taken: 10
- bags_full: 319
- cast_refused_0x35: 510
- cast_refused_0xB6: 300
- cast_refused_0xD: 85
- cast_refused_0xF: 9
- casts: 6283
- client_packets_received: 320924
- combat_log_entries: 16114
- creatures_avoided: 10
- csi_answered: 37
- deaths: 35
- equipped_upgrades: 3
- fight_notes: 32
- fight_seconds: 3805
- fight_secs_died: 489
- fight_secs_futile: 72
- fight_secs_killed: 3244
- fights_died: 27
- fights_futile: 5
- fights_killed: 365
- fights_unfinished: 32
- holocrypt_wakes: 27
- junk_deleted: 19
- kills: 365
- loot_granted: 699
- loot_offered: 706
- objective_attempts: 423
- quest_abilities_granted: 85
- quest_abilities_removed: 13
- quest_ability_casts: 33
- quests_completed: 192
- repairs: 8
- retreats: 35
- server_warnings_by_tag: {'Ability': 102, 'Challenge': 22, 'Instance': 1, 'Terrain': 1}
- spells_started: 15790
- teleports: 121
- time_combat_s: 4007
- time_dialog_s: 141
- time_housekeeping_s: 25
- time_loot_s: 339
- time_overhead_s: 252
- time_pump_s: 11337
- time_recover_s: 5630
- time_stuck_s: 1399
- time_travel_s: 470
- time_using_s: 724
- vacuums: 316
- xp_kill: 28701
- xp_kill_events: 385
- xp_other: 1062
- xp_quest: 70228
- xp_rest_bonus: 0
- zone_changes: 417
