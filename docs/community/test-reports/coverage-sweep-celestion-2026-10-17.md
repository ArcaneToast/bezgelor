# Coverage sweep: quests played through the real server (levels 1-15)

Dynamic sweep, 2026-10-17 (schema `bezgelor.coverage_sweep.v1`), commit `8ef3b798`. For each quest in scope that the
static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
used up or put on cooldown, and that the quest can be handed in. Scope: celestion.

**Packets checked by the client's parser:** no (SWEEP_ORACLE=1 turns it on). **Per-quest time budget:** 240 s.

## Result

| Runs | Pass | Fail | Skipped | Wall time |
|---|---|---|---|---|
| 129 | 113 | 3 | 13 | 3916.4 s |

## Failure reasons

| Step | Quests | Example |
|---|---|---|
| `achieved` | 2 | quest still in state 1 after the objectives (progress 0, 0, 0, 0, 0, 0) |
| `objective zone: progress` | 1 | 0 of 1 after entering zone 1805 |
| `run` | 1 | quest time budget used up |

## Skipped

| Reason | Runs |
|---|---|
| no place in zone N (no marker, exit or live spawn there) | 12 |
| no live quest giver and not a communicator quest | 4 |
| statically blocked by the audit: no_giver | 3 |
| Combat Training Room N: covered by training_room_session_test | 2 |

## Per zone

| Zone | Runs | Pass | Fail | Skipped |
|---|---|---|---|---|
| celestion | 129 | 113 | 3 | 13 |

## Per quest

| Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
|---|---|---|---|---|---|---|---|
| 6670 | Reclaiming Greenbough | 6 | celestion | e | pass | 29.4 s |  |
| 6671 | A Fiery Escape | 6 | celestion | e | pass | 19.5 s |  |
| 6672 | Greenbough Guardian | 6 | celestion | e | pass | 23.8 s |  |
| 6673 | Firefighting | 6 | celestion | e | pass | 16.9 s |  |
| 6674 | Catch and Release | 6 | celestion | e | pass | 54.7 s |  |
| 6675 | From the Ashes of Greenbough | 6 | celestion | e | pass | 37.2 s |  |
| 6677 | Restoring the Balance | 6 | celestion | e | pass | 54.9 s |  |
| 6678 | Dear to My Heart | 6 | celestion | e | pass | 15.2 s |  |
| 6679 | Flower Brigade | 6 | celestion | e | pass | 34.1 s |  |
| 6680 | Nature's Nightlight | 6 | celestion | e | pass | 11.4 s |  |
| 6805 | Journey to Woodhaven | 6 | celestion | e | pass | 25.4 s |  |
| 6834 | SETTLER: Project Tutorial- Woodhaven | 6 | celestion | e | pass | 17.1 s |  |
| 6840 | SETTLER: Pioneering League | 6 | celestion | e | pass | 7.5 s |  |
| 8860 | The Protectors of Celestion | 6 | celestion | e | pass | 13.6 s |  |
| 9087 | Touring Woodhaven | 6 | celestion | e | pass | 33.4 s |  |
| 9422 | Venture into Celestion | 6 | celestion | e | pass | 9.8 s |  |
| 9873 | Expedition: Lost in the Ring | 6 | celestion | e | skipped | 10.4 s | coverage: no place in zone 4618 (no marker, exit or live spawn there); achieved: no place in zone 4618 (no marker, exit or live spawn there); turn_in: no place in zone 4618 (no marker, exit or live sp |
| 10071 | Support Training: Tanking | 6 | celestion | e | skipped | 0.0 s | setup: Combat Training Room 4819: covered by training_room_session_test |
| 10072 | Support Training: Healing | 6 | celestion | e | skipped | 0.0 s | setup: Combat Training Room 4821: covered by training_room_session_test |
| 6618 | Sanctuary Enshrined | 7 | celestion | e | pass | 36.1 s |  |
| 6619 | The Watcher's Way | 7 | celestion | e | pass | 15.4 s |  |
| 6620 | Predators and Prey | 7 | celestion | e | pass | 58.6 s |  |
| 6621 | Tools of the Trade | 7 | celestion | e | pass | 31.6 s |  |
| 6623 | Stitched Together | 7 | celestion | e | pass | 41.7 s |  |
| 6624 | Composing a Toxoid | 7 | celestion | e | pass | 121.5 s |  |
| 6625 | Flush the Ambush | 7 | celestion | e | pass | 23.9 s |  |
| 6628 | A Heralded Horn | 7 | celestion | e | pass | 47.3 s |  |
| 6629 | Watcher's Warning | 7 | celestion | e | pass | 55.2 s |  |
| 6630 | Doom's Sting | 7 | celestion | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 6676 | A Failed Experiment | 7 | celestion | e | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 6819 | Making Amends | 7 | celestion | e | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 9025 | An Explorer's Delicacy | 7 | celestion | e | pass | 7.5 s |  |
| 6622 | Preyfinder's Demise | 8 | celestion | e | pass | 12.0 s |  |
| 6626 | End of the Elders | 8 | celestion | e | pass | 15.6 s |  |
| 6627 | Back to Woodhaven | 8 | celestion | e | pass | 9.6 s |  |
| 6659 | A Visit to the Doctor | 8 | celestion | e | pass | 9.8 s |  |
| 6660 | Information Extraction | 8 | celestion | e | pass | 20.1 s |  |
| 6661 | Moodie Necropsy | 8 | celestion | e | pass | 51.5 s |  |
| 6662 | Grave Robbery | 8 | celestion | e | fail | 243.0 s | run: quest time budget used up |
| 6663 | Relic Calling | 8 | celestion | e | pass | 13.6 s |  |
| 6665 | Vegging Out | 8 | celestion | e | pass | 54.5 s |  |
| 6666 | Bad Vibes | 8 | celestion | e | pass | 46.8 s |  |
| 6667 | Moodoo Voodoo | 8 | celestion | e | pass | 126.0 s |  |
| 6668 | Science Lesson | 8 | celestion | e | pass | 29.8 s |  |
| 6669 | Dance, Moodie, Dance | 8 | celestion | e | pass | 13.9 s |  |
| 6797 | Tampered Signals | 8 | celestion | e | pass | 21.7 s |  |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | celestion | e | pass | 13.6 s |  |
| 6997 | Wayfarer's Passage | 9 | celestion | e | pass | 15.4 s |  |
| 6998 | Gargantuan Tale | 9 | celestion | e | pass | 20.3 s |  |
| 6999 | Hijunga Defenses | 9 | celestion | e | pass | 52.6 s |  |
| 7000 | Rowsdower at Stake | 9 | celestion | e | pass | 30.2 s |  |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | celestion | e | pass | 103.2 s |  |
| 7002 | Breaking Free | 9 | celestion | e | pass | 41.5 s |  |
| 7003 | Swapping Troubles | 9 | celestion | e | pass | 42.3 s |  |
| 7004 | Biting Back | 9 | celestion | e | pass | 23.9 s |  |
| 7005 | Risky Riches | 9 | celestion | e | pass | 53.6 s |  |
| 7006 | On to Sylvan Glade | 9 | celestion | e | pass | 13.0 s |  |
| 7022 | Herbal Remedy | 9 | celestion | e | pass | 98.2 s |  |
| 7023 | Sylvan Test of Spirit | 9 | celestion | e | pass | 33.1 s |  |
| 7024 | Sylvan Test of Courage | 9 | celestion | e | pass | 19.2 s |  |
| 7025 | Sylvan Test of Heart | 9 | celestion | e | pass | 76.1 s |  |
| 7055 | Wayfarer's Passage | 9 | celestion | e | pass | 15.3 s |  |
| 7357 | Trials of a Matria | 9 | celestion | e | pass | 13.4 s |  |
| 8759 | Crowning Ceremony | 9 | celestion | e | pass | 10.7 s |  |
| 6968 | Gather the Crew | 10 | celestion | e | pass | 63.2 s |  |
| 6969 | Making Contact | 10 | celestion | e | pass | 30.6 s |  |
| 6970 | Follow the Data | 10 | celestion | e | skipped | 40.1 s | coverage: no place in zone 382 (no marker, exit or live spawn there); achieved: no place in zone 382 (no marker, exit or live spawn there); turn_in: no place in zone 382 (no marker, exit or live spawn |
| 6971 | A Taste of Augmentation | 10 | celestion | e | pass | 40.1 s |  |
| 6972 | Caretaker Showdown | 10 | celestion | e | pass | 32.1 s |  |
| 6973 | Careful Pickings | 10 | celestion | e | pass | 36.4 s |  |
| 6974 | Of Augmentation and Aggression | 10 | celestion | e | pass | 23.0 s |  |
| 6975 | GOOPed! | 10 | celestion | e | pass | 62.3 s |  |
| 7590 | Meet the Explorers Union | 10 | celestion | e | pass | 9.9 s |  |
| 8813 | In Memory | 10 | celestion | e | pass | 23.2 s |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | celestion | e | pass | 7.8 s |  |
| 6981 | Ghost Intel | 11 | celestion | e | pass | 19.0 s |  |
| 6982 | Reprogramming Interrogation | 11 | celestion | e | pass | 15.4 s |  |
| 6983 | Sum Zero Aggressor | 11 | celestion | e | pass | 39.9 s |  |
| 6984 | Divert Attention | 11 | celestion | e | pass | 30.0 s |  |
| 6985 | Going Out with a Blast | 11 | celestion | e | pass | 19.2 s |  |
| 6986 | Shoot for the Stars | 11 | celestion | e | pass | 15.5 s |  |
| 6987 | Invasive Intelligence | 11 | celestion | e | pass | 44.3 s |  |
| 6989 | Listen Like Shadows | 11 | celestion | e | pass | 36.9 s |  |
| 6990 | Research and Development | 11 | celestion | e | pass | 48.4 s |  |
| 7051 | Covert Communications | 11 | celestion | e | pass | 7.5 s |  |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | celestion | e | pass | 12.0 s |  |
| 7385 | Mechanisms of War | 11 | celestion | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 8816 | Unwinding Webs | 11 | celestion | e | pass | 19.7 s |  |
| 8825 | Popping Spiders | 11 | celestion | e | pass | 24.4 s |  |
| 8842 | Invading Arachnids | 11 | celestion | e | pass | 30.5 s |  |
| 8853 | Silk Prison | 11 | celestion | e | pass | 33.7 s |  |
| 6909 | Botched Negotiations | 12 | celestion | e | skipped | 29.1 s | coverage: no place in zone 1812 (no marker, exit or live spawn there); achieved: no place in zone 1812 (no marker, exit or live spawn there); turn_in: no place in zone 1812 (no marker, exit or live sp |
| 6952 | Primal Blades | 12 | celestion | e | pass | 44.2 s |  |
| 6953 | Trespasser | 12 | celestion | e | pass | 12.8 s |  |
| 6954 | Alchemy Hunt | 12 | celestion | e | pass | 34.3 s |  |
| 6955 | Seeking the Source | 12 | celestion | e | pass | 19.7 s |  |
| 6956 | The Lifeblood Pool | 12 | celestion | e | pass | 13.0 s |  |
| 6957 | Further Analysis | 12 | celestion | e | pass | 30.8 s |  |
| 6958 | An Ancient Sword | 12 | celestion | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 6959 | Horizon | 12 | celestion | e | pass | 28.6 s |  |
| 6960 | Revealing the Source | 12 | celestion | e | pass | 12.9 s |  |
| 6961 | A Meeting of Minds | 12 | celestion | e | pass | 13.4 s |  |
| 6962 | A Caring Nurturer | 12 | celestion | e | pass | 38.2 s |  |
| 6963 | Indigenous Mapping | 12 | celestion | e | pass | 17.1 s |  |
| 6964 | Spilling Lifeblood | 12 | celestion | e | pass | 24.0 s |  |
| 6966 | Sapwork | 12 | celestion | e | pass | 29.4 s |  |
| 6978 | Auger Enhancements | 12 | celestion | e | pass | 32.1 s |  |
| 6979 | Godwood Ascension | 12 | celestion | e | pass | 40.3 s |  |
| 6995 | Primal Extraction | 12 | celestion | e | fail | 4.5 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0, 0, 0, 0); turn_in: quest not achieved |
| 7027 | Data Mining | 12 | celestion | e | pass | 20.5 s |  |
| 7028 | Surf's Way Up | 12 | celestion | e | pass | 20.4 s |  |
| 9073 | Protective Weaves | 12 | celestion | e | pass | 24.0 s |  |
| 6897 | Decontamination | 13 | celestion | e | pass | 60.2 s |  |
| 6898 | On Chernobog's Trail | 13 | celestion | e | pass | 14.9 s |  |
| 6899 | Ring of Fire | 13 | celestion | e | pass | 46.0 s |  |
| 6900 | Ravenous Dusk | 13 | celestion | e | pass | 12.6 s |  |
| 6901 | The Reaper's Harvest | 13 | celestion | e | pass | 22.8 s |  |
| 6902 | Ravenous Reaping | 13 | celestion | e | pass | 35.8 s |  |
| 6903 | Sparks | 13 | celestion | e | pass | 62.6 s |  |
| 6904 | Tinder | 13 | celestion | e | pass | 44.8 s |  |
| 6905 | Vital Recovery | 13 | celestion | e | pass | 52.0 s |  |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | celestion | e | pass | 12.0 s |  |
| 6907 | Grim Reality | 13 | celestion | e | skipped | 3.6 s | accept: no live quest giver and not a communicator quest |
| 7064 | Desperate Times | 13 | celestion | e | pass | 47.4 s |  |
| 7065 | The Reaper Beckons | 13 | celestion | e | pass | 7.5 s |  |
| 7118 | Helping Hamhorn | 13 | celestion | e | fail | 10.1 s | achieved: quest still in state 1 after the objectives (progress 0); zone 13110: progress: 0 of 1 after entering zone 1805 |
| 8991 | Expedition: The Steady Traveler | 13 | celestion | e | skipped | 7.3 s | coverage: no place in zone 1582 (no marker, exit or live spawn there); achieved: no place in zone 1582 (no marker, exit or live spawn there); turn_in: no place in zone 1582 (no marker, exit or live sp |
| 9033 | A Captain in Need | 13 | celestion | e | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 9137 | Eldan Prismatic Lens | 13 | celestion | e | pass | 15.3 s |  |

To reproduce: `cd apps/bezgelor_world && SWEEP_ZONE=celestion LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep`
