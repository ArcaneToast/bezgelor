# Day one: stalker (Exile), strict mode, 2026-10-25

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `faa6bcee` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 24090.1 s (budget 28800 s) |
| Quests | 182 completed of 209 attempted |
| Deaths | 44 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.8 |
| 4 | 741.3 |
| 5 | 1743.7 |
| 6 | 3316.4 |
| 7 | 4487.8 |
| 8 | 6294.9 |
| 9 | 9095.8 |
| 10 | 10833.4 |
| 11 | 12731.6 |
| 12 | 14776.8 |
| 13 | 16801.1 |
| 14 | 19945.0 |
| 15 | 24089.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 21.9 | 195.0 | 173.1 |
| 3667 | The Tower | 3 | completed | 195.6 | 202.9 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 203.5 | 301.4 | 97.9 |
| 8961 | Wreckage Refuge | 3 | completed | 318.0 | 318.6 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 335.4 | 335.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 370.3 | 370.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 391.3 | 391.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | achieved | 392.4 |  |  |
| 3712 | Final Farewell | 4 | completed | 592.3 | 611.9 | 19.6 |
| 9153 | A Widow's Closure | 4 | completed | 612.4 | 613.0 | 0.6 |
| 4526 | Spatial Anomaly | 4 | completed | 632.8 | 741.3 | 108.5 |
| 3741 | Scattered Supplies | 4 | completed | 746.3 | 834.1 | 87.7 |
| 3886 | Fiery Distraction | 4 | completed | 834.8 | 925.8 | 91.0 |
| 3797 | Securing the Area | 4 | completed | 926.3 | 1048.1 | 121.7 |
| 3673 | Contact with Thayd | 4 | completed | 1065.4 | 1117.5 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1144.2 | 1144.7 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1170.6 | 1216.2 | 45.6 |
| 3487 | Shellshock! | 5 | accepted | 1216.7 |  |  |
| 3781 | Captives of the Dominion | 5 | completed | 1591.2 | 1647.2 | 56.0 |
| 6680 | Nature's Nightlight | 6 | completed | 2514.0 | 2616.8 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 2661.6 | 2698.5 | 36.9 |
| 8860 | The Protectors of Celestion | 6 | completed | 2716.4 | 4520.5 | 1804.1 |
| 6679 | Flower Brigade | 6 | completed | 2811.9 | 3033.9 | 222.0 |
| 6674 | Catch and Release | 6 | completed | 3080.8 | 3141.4 | 60.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 3155.7 | 3217.5 | 61.8 |
| 6671 | A Fiery Escape | 6 | completed | 3222.1 | 3316.4 | 94.3 |
| 6670 | Reclaiming Greenbough | 6 | completed | 3336.0 | 3635.6 | 299.5 |
| 6672 | Greenbough Guardian | 6 | completed | 3636.2 | 3792.1 | 155.9 |
| 6673 | Firefighting | 6 | completed | 3792.7 | 3940.3 | 147.6 |
| 6805 | Journey to Woodhaven | 6 | completed | 3951.7 | 4102.3 | 150.6 |
| 10071 | Support Training: Tanking | 6 | completed | 4103.6 | 4131.8 | 28.2 |
| 6677 | Restoring the Balance | 6 | completed | 4136.8 | 4263.0 | 126.2 |
| 6678 | Dear to My Heart | 6 | completed | 4303.7 | 4312.0 | 8.4 |
| 4949 | Tree Hugger | 6 | completed | 4313.3 | 4324.3 | 11.0 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 4330.2 | 4344.4 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 4345.0 | 4402.8 | 57.8 |
| 3777 | By Leaps and Bounds | 6 | completed | 4403.4 | 4430.1 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 4435.4 | 4473.7 | 38.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4481.4 | 4487.5 | 6.1 |
| 10037 | Support Training: Tanking | 6 | achieved | 4491.4 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 4521.7 | 4522.9 | 1.2 |
| 5410 | Serve and Protect | 6 | completed | 4523.6 | 4538.5 | 14.9 |
| 3780 | Deadstar Annihilation | 6 | completed | 4539.1 | 4736.9 | 197.8 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 4740.8 | 5027.8 | 287.1 |
| 8953 | The Algoroc Accord | 6 | completed | 5037.1 | 5046.0 | 8.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5053.8 | 5111.3 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5127.1 | 5154.6 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 5169.4 | 5184.0 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 5226.1 | 5272.8 | 46.6 |
| 4519 | Protostar SOS | 7 | completed | 5304.2 | 5362.1 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 5362.7 | 5416.1 | 53.4 |
| 4528 | Bots Can't Swim | 7 | completed | 5416.9 | 5498.5 | 81.6 |
| 4527 | Irradiated Creatures | 7 | completed | 5499.1 | 5597.4 | 98.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5601.0 | 5717.5 | 116.5 |
| 4536 | Yeti Extermination | 7 | completed | 5718.2 | 5826.1 | 107.9 |
| 4946 | Dragged Off.... | 7 | completed | 5835.0 | 5917.3 | 82.4 |
| 3792 | Trapped | 7 | completed | 5918.6 | 5965.7 | 47.2 |
| 4951 | Weapons of War | 7 | completed | 5990.6 | 6294.9 | 304.3 |
| 6619 | The Watcher's Way | 7 | completed | 6296.2 | 6385.2 | 89.0 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6385.8 | 6475.0 | 89.2 |
| 6620 | Predators and Prey | 7 | accepted | 6475.6 |  |  |
| 6623 | Stitched Together | 7 | completed | 7071.4 | 7106.1 | 34.7 |
| 6625 | Flush the Ambush | 7 | accepted | 7113.5 |  |  |
| 6624 | Composing a Toxoid | 7 | completed | 7114.1 | 7326.3 | 212.2 |
| 6621 | Tools of the Trade | 7 | achieved | 7368.6 |  |  |
| 9025 | An Explorer's Delicacy | 7 | completed | 7517.5 | 7518.1 | 0.6 |
| 6628 | A Heralded Horn | 7 | completed | 7546.1 | 7692.4 | 146.3 |
| 6629 | Watcher's Warning | 7 | completed | 7693.0 | 7837.1 | 144.1 |
| 6667 | Moodoo Voodoo | 8 | completed | 7838.5 | 8370.2 | 531.7 |
| 6666 | Bad Vibes | 8 | completed | 8385.7 | 8513.5 | 127.8 |
| 6668 | Science Lesson | 8 | completed | 8516.5 | 8527.0 | 10.5 |
| 6660 | Information Extraction | 8 | completed | 8533.9 | 8547.8 | 13.9 |
| 6661 | Moodie Necropsy | 8 | completed | 8548.4 | 8630.0 | 81.5 |
| 6662 | Grave Robbery | 8 | completed | 8630.6 | 8749.4 | 118.8 |
| 6663 | Relic Calling | 8 | completed | 8750.2 | 8870.8 | 120.6 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8893.1 | 8934.5 | 41.5 |
| 6665 | Vegging Out | 8 | completed | 8945.9 | 9081.4 | 135.4 |
| 4971 | Marooned | 8 | completed | 9082.7 | 9095.8 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 9214.6 | 9321.6 | 107.0 |
| 4952 | DRED Reckoning | 8 | completed | 9322.2 | 9438.9 | 116.7 |
| 3785 | Unwelcome Guests | 8 | completed | 9439.5 | 9551.9 | 112.4 |
| 3765 | He's the Brains | 8 | completed | 9552.5 | 9737.0 | 184.4 |
| 3766 | They're Back! | 8 | completed | 9737.9 | 9801.4 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 9802.0 | 9870.9 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 9891.6 | 9969.3 | 77.7 |
| 4538 | Expensive Diet | 8 | completed | 10017.2 | 10115.9 | 98.7 |
| 3770 | Finish Him! | 8 | accepted | 10155.6 |  |  |
| 3771 | Disturbing Data | 8 | completed | 10243.9 | 10356.7 | 112.7 |
| 4714 | Miner Savior | 9 | completed | 10386.1 | 10480.7 | 94.6 |
| 5024 | Rotten Roan | 9 | completed | 10497.2 | 10555.8 | 58.6 |
| 3912 | Roan Killers | 9 | accepted | 10556.4 |  |  |
| 4764 | A Noble Deed | 9 | completed | 10713.9 | 10720.0 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 10720.6 | 10726.8 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 10727.4 | 10731.8 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 10732.4 | 10763.7 | 31.3 |
| 4789 | The Next Steps | 9 | completed | 10764.6 | 10793.3 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 10793.9 | 10826.0 | 32.1 |
| 4705 | Vigilante Justice | 9 | completed | 10834.1 | 10880.3 | 46.2 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 10883.4 | 10884.0 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 10884.6 | 11199.1 | 314.5 |
| 5021 | Fire and Forget | 9 | completed | 11217.3 | 11255.2 | 37.8 |
| 4109 | Stop the Drilling | 9 | completed | 11261.5 | 11309.8 | 48.2 |
| 7022 | Herbal Remedy | 9 | completed | 11311.2 | 11459.2 | 148.1 |
| 7357 | Trials of a Matria | 9 | completed | 11473.2 | 11485.2 | 12.0 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 11485.8 | 11581.1 | 95.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 11581.7 | 11634.5 | 52.7 |
| 7025 | Sylvan Test of Heart | 9 | achieved | 11635.1 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 11780.7 | 11825.4 | 44.7 |
| 6999 | Hijunga Defenses | 9 | completed | 11826.1 | 12015.4 | 189.4 |
| 7000 | Rowsdower at Stake | 9 | completed | 12016.0 | 12133.4 | 117.3 |
| 7002 | Breaking Free | 9 | completed | 12146.3 | 12251.6 | 105.3 |
| 7003 | Swapping Troubles | 9 | completed | 12307.7 | 12383.0 | 75.3 |
| 7004 | Biting Back | 9 | completed | 12384.4 | 12529.0 | 144.6 |
| 7005 | Risky Riches | 9 | completed | 12554.1 | 12655.6 | 101.5 |
| 7006 | On to Sylvan Glade | 9 | completed | 12656.8 | 12664.7 | 7.9 |
| 6968 | Gather the Crew | 10 | completed | 12677.9 | 12731.6 | 53.7 |
| 6969 | Making Contact | 10 | accepted | 12732.4 |  |  |
| 8813 | In Memory | 10 | completed | 12780.7 | 12793.2 | 12.5 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 12834.9 | 12835.5 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 12854.2 | 12886.6 | 32.4 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 12889.2 | 12953.9 | 64.7 |
| 4785 | Emergency Extraction | 10 | completed | 12954.6 | 13132.7 | 178.1 |
| 4023 | Gallow's Departed | 9 | completed | 13135.7 | 13151.2 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 13162.0 | 13253.6 | 91.6 |
| 3927 | The War On Slush | 10 | completed | 13301.0 | 13589.9 | 288.9 |
| 3925 | Slushed Away | 10 | completed | 13590.6 | 13808.3 | 217.7 |
| 8857 | Crushing the Crowes | 10 | completed | 13809.1 | 13809.7 | 0.6 |
| 4711 | Prohibition | 10 | completed | 13821.5 | 13889.6 | 68.0 |
| 4718 | Rummage for Clues | 10 | completed | 13902.2 | 13967.4 | 65.2 |
| 4294 | A Call to Arm | 11 | completed | 14011.7 | 14096.6 | 84.9 |
| 3939 | Alpha Strike | 11 | completed | 14097.3 | 14225.7 | 128.4 |
| 3930 | The Final Showdown | 11 | completed | 14231.9 | 14360.7 | 128.8 |
| 5425 | Gallow's Savior | 11 | completed | 14361.4 | 14396.9 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 14406.7 | 14445.7 | 39.0 |
| 5407 | Tracking the Trapper | 11 | completed | 14446.4 | 14543.7 | 97.2 |
| 3918 | Too Many Girrok! | 11 | completed | 14548.9 | 14656.7 | 107.8 |
| 4771 | Automated Demolition | 11 | completed | 14685.1 | 14776.8 | 91.7 |
| 5408 | A Grim Inquisition | 11 | completed | 14826.7 | 15034.9 | 208.2 |
| 4737 | Freedom at Any Cost | 11 | completed | 15035.8 | 15069.6 | 33.9 |
| 4741 | Breakout | 11 | accepted | 15089.4 |  |  |
| 4743 | Fiery Vengeance | 11 | completed | 15252.5 | 15321.5 | 69.1 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 15341.4 | 15460.9 | 119.5 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 15496.9 | 15583.4 | 86.5 |
| 7617 | Rockridge Rascals | 11 | completed | 15584.7 | 15660.2 | 75.5 |
| 7618 | Small But Effective | 11 | completed | 15660.9 | 15665.7 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 15666.4 | 15725.1 | 58.7 |
| 8842 | Invading Arachnids | 11 | achieved | 15726.4 |  |  |
| 8853 | Silk Prison | 11 | completed | 16038.5 | 16129.4 | 90.9 |
| 8825 | Popping Spiders | 11 | completed | 16130.6 | 16143.1 | 12.4 |
| 6995 | Primal Extraction | 12 | accepted | 16169.6 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 16172.1 | 16291.9 | 119.8 |
| 6962 | A Caring Nurturer | 12 | completed | 16301.3 | 16338.6 | 37.4 |
| 6963 | Indigenous Mapping | 12 | completed | 16339.3 | 16363.2 | 23.8 |
| 4830 | Dangerous Science | 12 | completed | 16364.5 | 16397.0 | 32.5 |
| 4978 | Coming in Hot! | 12 | completed | 16397.7 | 16444.0 | 46.4 |
| 4856 | The Best Offense | 12 | completed | 16444.7 | 16663.2 | 218.5 |
| 4842 | Power Surge | 12 | completed | 16664.5 | 16759.2 | 94.6 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 16759.8 | 16796.4 | 36.5 |
| 5465 | Shields Up | 12 | completed | 16802.1 | 16887.4 | 85.3 |
| 4989 | Clear a Path to Belle | 12 | completed | 16896.8 | 17021.7 | 124.9 |
| 5469 | Scientific Sampling | 12 | completed | 17022.4 | 17229.3 | 207.0 |
| 7635 | Augmentation Case Study | 12 | completed | 17230.1 | 17340.1 | 110.1 |
| 4826 | Power Struggle  | 12 | completed | 17359.9 | 17392.1 | 32.2 |
| 4984 | Death from Above | 12 | completed | 17414.5 | 17465.0 | 50.5 |
| 4987 | Spawned Out | 12 | accepted | 17491.7 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 17875.4 | 18258.1 | 382.8 |
| 8986 | A Dangerous Discovery | 13 | completed | 18370.9 | 18563.5 | 192.6 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 18573.0 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 18580.8 | 18616.5 | 35.7 |
| 7064 | Desperate Times | 13 | completed | 18649.9 | 18701.7 | 51.7 |
| 6897 | Decontamination | 13 | achieved | 18702.4 |  |  |
| 6905 | Vital Recovery | 13 | completed | 18749.8 | 18915.6 | 165.9 |
| 6903 | Sparks | 13 | completed | 18924.2 | 19024.8 | 100.6 |
| 6904 | Tinder | 13 | achieved | 19025.5 |  |  |
| 9137 | Eldan Prismatic Lens | 13 | completed | 19161.9 | 19173.0 | 11.0 |
| 9136 | Loftite Crystal Skull | 13 | completed | 19174.3 | 19186.3 | 12.0 |
| 5101 | A Sticky Situation | 14 | completed | 19241.9 | 19351.1 | 109.2 |
| 5187 | Ammunition Reloaded! | 14 | completed | 19355.0 | 19945.0 | 590.0 |
| 5182 | Dominion Crash Data | 14 | completed | 19969.7 | 20169.9 | 200.1 |
| 4876 | Migrant Mootation | 14 | completed | 20198.9 | 20413.2 | 214.2 |
| 4760 | The Medical Station | 14 | completed | 20424.4 | 20439.1 | 14.7 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 20469.8 | 20470.4 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 20595.0 | 20970.0 | 375.1 |
| 5014 | The Focus of Air | 14 | completed | 21015.0 | 21039.3 | 24.3 |
| 5183 | Out on a Whim | 14 | completed | 21040.0 | 21133.4 | 93.4 |
| 9083 | Chromatic Magnificence | 14 | accepted | 21168.7 |  |  |
| 5181 | Exile Express | 14 | completed | 21225.3 | 21329.9 | 104.6 |
| 9459 | Venture into Galeras! | 14 | completed | 21334.2 | 21348.2 | 14.0 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 21368.0 | 21595.4 | 227.4 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 21596.1 | 21785.1 | 189.0 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | achieved | 21785.8 |  |  |
| 9160 | Housing of the Future | 14 | achieved | 21982.9 |  |  |
| 9093 | Talon of Osiric | 14 | completed | 22016.7 | 22023.8 | 7.2 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 22082.3 | 22082.9 | 0.6 |
| 4745 | Chemical Warfare | 15 | achieved | 22129.9 |  |  |
| 4816 | Last Moments | 15 | completed | 22211.3 | 22267.3 | 56.0 |
| 5207 | Evacuate Tempest Refuge | 15 | completed | 22269.5 | 22301.5 | 32.0 |
| 5124 | Beyond the Barricades | 15 | completed | 22302.2 | 22380.4 | 78.2 |
| 4753 | Defense Breach | 15 | completed | 22381.1 | 22810.6 | 429.4 |
| 4926 | Calling the Arkship | 15 | achieved | 22830.5 |  |  |
| 4756 | Sabotage | 15 | completed | 22937.9 | 23095.7 | 157.8 |
| 4961 | Double Trouble | 15 | achieved | 23096.4 |  |  |
| 4758 | Target This | 15 | achieved | 23187.3 |  |  |
| 5205 | Secret Plans: Project Groundswell | 15 | completed | 23261.7 | 23262.2 | 0.6 |
| 4980 | In Memoriam | 15 | completed | 23296.7 | 23371.5 | 74.9 |
| 4791 | Setting Up Shop | 16 | completed | 23372.8 | 23492.0 | 119.1 |
| 4808 | Resourceful Reallocation | 16 | accepted | 23514.2 |  |  |
| 4802 | The Warden | 16 | accepted | 23710.2 |  |  |
| 4847 | Anomalous Augmentation | 17 | achieved | 23798.5 |  |  |
| 4982 | Following Orders | 12 | offered |  |  |  |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 8816 | Unwinding Webs | 11 | offered |  |  |  |
| 8962 | A Banner Day | 5 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |
| 4944 | Unlikely Heroes | 14 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3668 Indigenous Intelligence | the server didn't complete the quest | no ServerQuestStateChange Completed | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 2/4 after 3 attempts (13 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 8962 A Banner Day | the server didn't accept the quest | no ServerQuestStateChange Accepted from Lone Flower (50977) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| no_spawn | 1 |  | a creature the quest needs has no spawn in the world data | holdout 34: no beacon [11141] near {4565, -724, -5305} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| no_receiver | 1 | 10037 Support Training: Tanking | no receiver spawned in the worlds played | receivers [70963] ("M.A.C.") have no spawn in any world played ([426, 51]) and the quest can't be turned in by communicator | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6620 Predators and Prey | the objective didn't advance in three tries | activate [30762]; objective text: "Open $m(creature=30762)"; progress 3/4 after 3 attempts (16 s last) |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 0/5 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 6621 Tools of the Trade | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| no_live_target | 3 | 3770  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13147] near their spawns in world 930 |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | kill [13147]; objective text: "Kill $(creature=13147)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 3912 Roan Killers | the objective didn't advance in three tries | kill [20992]; objective text: "Kill $m(creature=20992)"; progress 0/4 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 7025 Sylvan Test of Heart | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| objective_stuck | 1 | 4741 Breakout | the objective didn't advance in three tries | activate [17371]; objective text: "Disable the first $(creature=17371)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 8842 Invading Arachnids | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| accept_refused | 1 | 8816 Unwinding Webs | the server didn't accept the quest | no ServerQuestStateChange Accepted from Explorer Faynar (46662) |  |
| no_live_target | 3 | 4987  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [20996] near their spawns in world 51 |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 0/1000 after 3 attempts (55 s last) |  |
| accept_refused | 1 | 4982 Following Orders | the server didn't accept the quest | no ServerQuestStateChange Accepted from Fallen Mercenary (19307) |  |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 2 slots, 0 free; bags: 28053x1/f15/q3/- 28056x1/f15/q3/- 76527x1/f15/q3/- 89447x1/f1/q3/- 16319x1/f15/q3/- 6489x1/f24/q2/P 27898x1/f15/q3/- 6912x1/f24/q2/P 28041x1/f15/q3/- 89430x1/f1/q3/- 76408x1/f15/q3/- 40203x1/f15/q3/ |  |
| turn_in_refused | 1 | 6897 Decontamination | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 28056x1/f15/q3/- 76527x1/f15/q3/- 89447x1/f1/q3/- 16319x1/f15/q3/- 6489x1/f24/q2/P 27898x1/f15/q3/- 6912x1/f24/q2/P 28041x1/f15/q3/- 89430x1/f1/q3/- 76408x1/f15/q3/- 40203x1/f15/q3/ |  |
| turn_in_refused | 1 | 6904 Tinder | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 28056x1/f15/q3/- 76527x1/f15/q3/- 89447x1/f1/q3/- 16319x1/f15/q3/- 6489x1/f24/q2/P 27898x1/f15/q3/- 6912x1/f24/q2/P 28041x1/f15/q3/- 89430x1/f1/q3/- 76408x1/f15/q3/- 40203x1/f15/q3/ |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| accept_refused | 1 | 4944 Unlikely Heroes | the server didn't accept the quest | no ServerQuestStateChange Accepted from Sergeant Renzig (19263) |  |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 9900 Thayd Tour: Gate to Galeras | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 28056x1/f15/q3/- 76527x1/f15/q3/- 89447x1/f1/q3/- 16319x1/f15/q3/- 6489x1/f24/q2/P 27898x1/f15/q3/- 6912x1/f24/q2/P 28041x1/f15/q3/- 89430x1/f1/q3/- 76408x1/f15/q3/- 40203x1/f15/q3/ |  |
| turn_in_refused | 1 | 9160 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 28056x1/f15/q3/- 76527x1/f15/q3/- 89447x1/f1/q3/- 16319x1/f15/q3/- 6489x1/f24/q2/P 27898x1/f15/q3/- 6912x1/f24/q2/P 28041x1/f15/q3/- 89430x1/f1/q3/- 76408x1/f15/q3/- 40203x1/f15/q3/ |  |
| turn_in_refused | 1 | 4745 Chemical Warfare | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 28056x1/f15/q3/- 76527x1/f15/q3/- 89447x1/f1/q3/- 16319x1/f15/q3/- 6489x1/f24/q2/P 27898x1/f15/q3/- 6912x1/f24/q2/P 28041x1/f15/q3/- 89430x1/f1/q3/- 76408x1/f15/q3/- 40203x1/f15/q3/ |  |
| turn_in_refused | 1 | 4926 Calling the Arkship | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 28056x1/f15/q3/- 76527x1/f15/q3/- 89447x1/f1/q3/- 16319x1/f15/q3/- 6489x1/f24/q2/P 27898x1/f15/q3/- 6912x1/f24/q2/P 28041x1/f15/q3/- 89430x1/f1/q3/- 76408x1/f15/q3/- 40203x1/f15/q3/ |  |
| turn_in_refused | 1 | 4961 Double Trouble | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 28056x1/f15/q3/- 76527x1/f15/q3/- 89447x1/f1/q3/- 16319x1/f15/q3/- 6489x1/f24/q2/P 27898x1/f15/q3/- 6912x1/f24/q2/P 28041x1/f15/q3/- 89430x1/f1/q3/- 76408x1/f15/q3/- 40203x1/f15/q3/ |  |
| turn_in_refused | 1 | 4758 Target This | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 28056x1/f15/q3/- 76527x1/f15/q3/- 89447x1/f1/q3/- 16319x1/f15/q3/- 6489x1/f24/q2/P 27898x1/f15/q3/- 6912x1/f24/q2/P 28041x1/f15/q3/- 89430x1/f1/q3/- 76408x1/f15/q3/- 40203x1/f15/q3/ |  |
| objective_stuck | 1 | 4808 Resourceful Reallocation | the objective didn't advance in three tries | activate [20589]; objective text: "Place Fuel Canisters on the $(creature=20589)"; progress 0/1 after 3 attempts (0 s last) |  |
| no_live_target | 3 | 4802  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [17921] near their spawns in world 51 |  |
| objective_stuck | 1 | 4802 The Warden | the objective didn't advance in three tries | kill [17921]; objective text: "Kill $(creature=17921)"; progress 0/1 after 3 attempts (5 s last) |  |

## Counters

- action_set_in_combat: 2
- action_set_updates: 10
- activations: 442
- amps_taken: 12
- bags_equipped: 1
- bags_full: 580
- cast_refused_0x35: 402
- cast_refused_0x4: 14
- cast_refused_0xB6: 195
- cast_refused_0xD: 48
- cast_refused_0xF: 15
- casts: 4898
- client_packets_received: 364581
- combat_log_entries: 15541
- creatures_avoided: 1
- csi_answered: 34
- deaths: 44
- equipped_upgrades: 16
- events_finished: 1
- events_joined: 1
- fight_notes: 40
- fight_seconds: 3175
- fight_secs_died: 31
- fight_secs_futile: 496
- fight_secs_goal: 25
- fight_secs_killed: 2623
- fights_died: 8
- fights_futile: 44
- fights_goal: 4
- fights_killed: 353
- fights_unfinished: 56
- group_quests_skipped: 10
- holdouts_ended: 7
- holocrypt_wakes: 22
- item_uses: 26
- items_discarded: 161
- items_sold: 52
- junk_deleted: 112
- kills: 353
- loot_granted: 743
- loot_offered: 750
- metres_straight: 142203.66056675176
- metres_walked: 141195.53849925692
- move_corrections: 1
- objective_attempts: 387
- path_missions_completed: 1
- path_missions_tried: 3
- position_resyncs: 28
- quest_abilities_granted: 37
- quest_abilities_removed: 15
- quest_ability_casts: 87
- quests_completed: 182
- repairs: 7
- repairs_refused: 1
- retreats: 10
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 12, 'MoveCheck': 17, 'Quest': 27, 'Repair': 1, 'Terrain': 1, 'ZoneChange': 29, 'ZoneMap': 2}
- spells_started: 15588
- teleports: 77
- time_combat_s: 3389
- time_dialog_s: 421
- time_housekeeping_s: 53
- time_loot_s: 296
- time_overhead_s: 1314
- time_pump_s: 23755
- time_recover_s: 2117
- time_side_s: 87
- time_stuck_s: 618
- time_travel_s: 14677
- time_using_s: 1735
- training_room_entries: 2
- turn_in_room_made: 24
- vacuums: 349
- xp_kill: 32307
- xp_kill_events: 388
- xp_other: 3052
- xp_quest: 68208
- xp_rest_bonus: 0
- zone_changes: 420
