# NexusForeverBots compared with Bezgelor's bots, wire layer and readings

Date: 2026-10-28. Question: what can Bezgelor learn from NexusForeverBots?

## Source and how far to trust it

* **The repository.** https://github.com/voidwatch/NexusForeverBots, default branch `main`, a single commit
  `389fbe995ea185278c57ba61932cc8eb328ddc3b` ("Initial release", 2026-10-24), AGPL-3.0, about 2,070 files. It was cloned
  read-only into a scratch folder outside this repository; nothing from it is stored here. Paths below are relative to its root.
* **What it says about itself.** Every server-side system it adds was exercised by its own bots only; no game client was used
  (its `README.md` "State" and `CHANGELOG.md` "Known limitations", item 1). Its protocol work is static analysis of the
  build 16042 client binary plus the upstream NexusForever `game_rework` branch and the WildstarPacketParser
  (`docs/PROTOCOL.md` "Sources checked"). It keeps a confidence label (certain, likely, single, guess) on every reading in
  `docs/ASSUMPTIONS.md`.
* **Rule for disagreements.** The client tables and the client's own code win. Where their reading and ours differ, the row
  below is a claim to verify against the client tables or the oracle, not a change.

## What it is

A fork of the C# NexusForever server (client build 16042, .NET 5) packaged for Docker, with a **server-side bot population**
built into the world server as a QA harness. It is not a client-side headless bot, not a load tester in the usual sense and not
a protocol fuzzer.

| Aspect | NexusForeverBots | Where |
|---|---|---|
| Bot model | Ordinary characters on hidden accounts whose `WorldSession` has no socket (`BotSession` hands every outgoing server message to the bot's code and keeps the heartbeat alive) | `Source/NexusForever.WorldServer/Bots/BotSession.cs` |
| How bots act | They call the same message handlers a client message reaches, with messages built bit by bit and read back through the server's own reader (`BotPackets.Build`); where no handler exists they call the managers directly | `Bots/BotPackets.cs`, `docs/BOTS.md` "What a bot is" |
| Login | None on the wire: no STS, SRP6, realm or world handshake is exercised. A bot goes straight to character list, create and select through `CharacterHandler` | `docs/BOTS.md` "The think loop" |
| Characters | Random race, class and appearance; ambient bots are set to a random level 5 to 50 on first think; "clean" bots start at 1 to 3 and level only from XP | `Bots/BotManager.cs`, `Bots/BotAppearance.cs`, `docs/TESTING.md` "Clean-bot quest verification" |
| Loop | A state machine per bot, a think every 0.5 s from the world update loop; an exception stops that bot and is counted | `Bots/Bot.cs`, `docs/BOTS.md` |
| Movement | Mostly **teleports**: to target spawns, quest spawns, event centres, dungeon creatures; a direct movement generator for short closes; a ground snap when the height is missing. No path finding, no navmesh | `TeleportTo` is called 67 times under `Bots/` (20 in `Bots/Bot.cs`); `docs/BOTS.md` "Harness limits" |
| Combat | Nearest hostile or quest target within 25 m (60 m for quest targets); the first usable ability in action-bar order; self-heal shortcut (5% every 3 s below 50%); no telegraph dodging; an optional immortal mode | `docs/BOTS.md` "Hunting and combat" |
| Quests | No walking to givers: a giverless accept that keeps every other rule; at most 2 quests; picks within -5..+3 levels; idle 90 s triggers a teleport to any doable quest's spawn; 6 minutes without progress abandons; synthetic credit (switchable) for objectives with no driver | `Bots/BotQuests.cs`, `Bots/QuestCoverage.cs` |
| Other roles | Dungeon and raid teams (group invites, raid convert, difficulty, portal or group-finder entry, clear, leave, lockout wait), public-event bots, path-mission bots, system probes (mail, guild, auction, commodity exchange, bank, trade, housing, costume, AMP, tradeskills, salvage, loot window), companion bots (follow and assist an owner) | `Bots/DungeonTeams.cs`, `Bots/DungeonEntry.cs`, `Bots/BotPaths.cs`, `Bots/BotSystems*.cs`, `Bots/BotSystemProbes*.cs`, `Bots/BotTradeskills.cs` |
| Scale | 60 bots at about 108% of one core (85 to 244%), heap flat at about 4.2 GiB over a 36-hour run; 30 bots 100 to 130% | `CHANGELOG.md` "Load", `docs/TESTING.md` "The thresholds" |
| Tests | No unit test project. The Docker build is the compile check; a 10-minute gate, soaks, a clean-bot quest-truth run and focused shell checks are the tests | `docs/TESTING.md` |
| Docs | Thorough: architecture, every `.env` key, operations runbook, a 232 KB assumptions register with confidences, protocol and opcode coverage, quest coverage, combat math | `docs/` |

### How it was built

* **Client binary static analysis** (pefile and capstone, scripts not shipped): the message registry (1097 registrations with
  size, writer or reader functions), the server dispatch jump table (645 handled server opcodes), and the client's Lua API binding
  table (3211 name-function pairs) followed to the opcodes each function sends (`docs/PROTOCOL.md` "Client binary static
  analysis"; `docs/OPCODE-COVERAGE.md`, whose "sent by (Lua)" column names the Lua function for 34 client messages without a
  handler).
* **Client UI Lua** (Carbine's own addons, extracted locally, not committed) for field sets and meanings.
* **Archived community data**: Jabbithole NPC, zone, event, quest and item pages through the Wayback Machine (about 24,000 NPC
  pages), the WildStar wikis, boss-mod addon sources (RaidCore, Drusera, LUI) for encounter timers, and the NexusForever world
  database for spawns (`docs/RESEARCH.md`, `docs/SOURCES.md`, `docs/DATA-PROVENANCE.md`).
* **Their reading of Bezgelor.** They read an earlier copy of this repository and rejected it as a numeric source: invented
  numbers, placeholder ids, loot packets on made-up opcodes 0x0A25/0x0A26 (`docs/PROTOCOL.md` "Sources checked",
  `docs/RESEARCH.md`, `docs/SOURCES.md`, `docs/ASSUMPTIONS.md` around lines 161 and 970). Those loot opcodes were deleted here
  with the never-started loot manager, and the creature health formula and the ground-truth reconciliation
  have replaced the per-level health guess since; their judgement describes an older state. The one place they cite us as
  agreeing is the ring telegraph reading (inner radius parameter 00, outer 01; `Source/NexusForever.WorldServer/Game/Spell/Telegraph.cs`
  line 151).

## Their bots and ours, side by side

| | NexusForeverBots | Bezgelor bot kit (`tools/botkit`) | Bezgelor day-one bot (`apps/bezgelor_world/test/support/day_one`) |
|---|---|---|---|
| Where it runs | Inside the world server, no socket | A separate Python process, standard library only | An ExUnit test process, `BezgelorWorld.TestClient` over TCP |
| Protocol exercised | Message handlers only; no framing, encryption or login | Everything: STS (`/Auth/LoginStart`, SRP6 `/Auth/KeyData`, RC4), auth server, world server, `ClientEncrypted` framing (`tools/botkit/README.md` "What the bot sends") | World framing and encryption from `ClientHelloRealm`; every server packet checked by the real client's parser when the oracle is present (`test_client.ex`) |
| Message correctness check | Requests built bit by bit and read back by the server reader; every server reply serialized once | Golden vectors from the server's own encoders, read to the last bit (`tests/test_messages.py`) | The client oracle |
| Movement | Teleports plus short direct moves | Straight line at the server's position rate, interpolated height | Steps at a legal run speed, resumes from server corrections (`bot.ex` revision 8), taxis and doors (revisions 11 and 12) |
| Quest flow | Giverless accept, turn-in anywhere, synthetic credit switchable | Talk, accept, hand in, as a client | Talk, accept, hand in, as a client; strict mode allows only `!teleport` |
| Combat | First usable slot in bar order, self-heal shortcut, optional immortality | Default attack and slot presses | The class's abilities, interrupts on the target's cast bar (revision 7), healer heals first on the bar from level 6 |
| Breadth | Questing, crafting, dungeons and raids in teams, events, paths, about 30 system probes, companions | Basics: login, walk, target, fight, loot, quest accept and hand-in, chat | Levels 3 to 15 for 12 class and faction lanes: quests, path missions, events, bags, gear, AMPs |
| What a run says | A failure ledger of counters, a quest-coverage line, quest truth per completion | Events and a summary | A report of blockers, counters, walk distances, levels and times (`report.ex`) |

The structural difference matters for everything below: their bots never touch the wire, so they cannot find framing, encryption,
login or packet-order faults, and their teleporting hides movement, line of sight and terrain faults. Ours are slower and narrower
but test what a player's client actually does. Their strength is breadth and bookkeeping.

## Behaviours and techniques worth adopting

| Technique | What they do | Where (theirs) | Where it would go (ours) | Value |
|---|---|---|---|---|
| Quest truth per completion | Every completion of a fresh character is classified `real`, `heuristic` (with the kind), `grant` or `synthetic`, with the turn-in a player would have had (`receiver-near`, `communicator`, `auto`, `no-receiver`, ...) | `docs/TESTING.md` "How a completion is classified", `Diagnostics/QuestTruth.cs` | `DayOne.Report` quest entries: strict runs are real by construction, but a fast run's `!character xp` or a GM step is not marked per quest | Medium: lets fast-mode runs feed coverage without overstating it |
| Isolation check after a bot run | Row counts and checksums of every other account and character table before and after; any change fails the run | `scripts/db-counts.sh`, `scripts/clean-run.sh` "verdict" | Day-one launcher and `tools/botkit/tests/test_live_server.py` | Medium: cheap proof that a bot run touched only its own rows |
| Save and restart in the middle of a run | A restart mid-run; the bots must come back with their quests | `scripts/clean-run.sh restart`, `scripts/save-restart-test.sh`, `scripts/save-stress.sh` | Several `test/e2e/*_session_test.exs` log out and back in for one system; the day-one bot never does mid-run. A day-one option to log out and back in (or restart the world app) at each level boundary | High: quest-log and inventory persistence over a whole levelling run is player-visible |
| Runaway-summon guards | Self-summoning abilities dropped from summoned units; at most 10 summons per cast and 400 live per map; refused casts finished; a backlog line in the report | `docs/PERFORMANCE.md` "Out of memory in world 1061", `scripts/summon-check.sh` | `BezgelorWorld.Spell.Summons` and `Zone.Summons`: summons already never respawn (`respawn_time_ms: 0`), but there is no cap per cast or per zone, and rows with target flag 4 summon on every telegraph target | High: one data row can grow a zone without bound |
| Flat-heap detector | A heap that grows 1 GiB in 2 minutes writes one ledger entry with a memory line | `docs/PERFORMANCE.md`, `docs/OPERATIONS.md` "Memory and heap diagnostics" | `BezgelorWorld.Telemetry.Alerts` with a per-zone process memory and message-queue alert | Medium |
| Counted, never thrown | Every unhandled effect, prerequisite type, message or refused cast is a deduplicated counter with one example | `Diagnostics/FailureLedger.cs`, `docs/ARCHITECTURE.md` "The failure ledger" | We have the same idea for effects (`Spell.EffectCoverage`, `[:bezgelor, :spell, :effect, :unhandled]`); unhandled client opcodes and unhandled prerequisite types could feed one portal page | Low to medium |
| Forced sweep of one quest | A bot drops its quests, takes one chosen quest with prerequisites skipped (faction, race and class kept) and records the outcome per quest | `Bots/ForceSweep.cs`, `docs/SWEEP-RESULTS.tsv` | `test/support/sweep` and the coverage sweeps in `docs/community/test-reports` already do this | Already have |
| Stall rules | Abandon after 6 minutes without progress, park quests flagged cannot-abandon (Quest2 flag 0x4000), leave a world whose targets are absent for 2 minutes | `docs/BOTS.md` "Quest picking" | The day-one bot has per-objective budgets and blockers; the flag is read in `quest/info.ex` (`cannot_abandon?/1`) | Already have |
| Role check and match entry | Group finder queue, role check answer (0x05B2), match ready (0x05C8), transfer into match (0x0606), leave (0x05DA, 0x057C) | `Bots/DungeonEntry.cs` | A botkit or day-one step for the group finder at level 10 (Protogames Academy) | Medium after 1.0 |

What we should not adopt: teleport movement, the self-heal shortcut, immortal bots, giverless accepts and synthetic credit. Each
makes their numbers describe the harness rather than a player, as their own `docs/BOTS.md` "Harness limits" says.

## Protocol facts

Both projects read layouts from the same client serializers, so the wire layouts agree almost everywhere: no opcode id clashes, no
enum value clashes in the enums compared (P2PTradeResult, GroupMemberInfoFlags, LootRule, HarvestLootRule, MatchType, LootItemType,
the 30 EntityCommand ids, the GenericError and CastResult values we use). Over 40 sampled layouts match bit for bit (trade
0x018D-0x0198, auction and commodity, the loot roll and loot window family, instance settings, group loot rules 0x042E/0x042F,
tradeskills and runes 0x084A-0x0860, mail take-all, challenge choice, periodic quest reset). Our reference
(`docs/community/protocol/`, 1132 messages) is the larger one; they name six messages we carry only as unnamed ids.

### Where they are right and our code is not

| Message | Theirs | Ours | Finding |
|---|---|---|---|
| ClientResurrectAccept 0x015A | unit u32, resurrection type **7 bits**, value u32 (the caster's unit for a caster resurrection); `Source/NexusForever.WorldServer/Network/Message/Model/DeathMessages.cs`, `docs/PROTOCOL.md` "Lua-reachable client messages" | Our reader takes unit u32 and type **32 bits** and stops (`apps/bezgelor_protocol/lib/bezgelor_protocol/packets/world/client_resurrect_accept.ex`, lines 19-20); our own reference already gives 32/7/32, 71 bits (`messages.json`, id 0x015A) | Read with a real client's bytes, our 32-bit type is the 7-bit type plus the low 25 bits of the value. Where the value is 0 (as for Wake Here, presumably) the type reads right; accepting a caster's resurrection would arrive as a garbled type. The bot kit (`tools/botkit/bezgelor_botkit/client_messages.py`, `resurrect_accept`) and the day-one wire (`test/support/day_one/wire.ex`, `resurrect_accept/2`) write the same wrong layout, so our tests agree with the bug. Fix all three together, with a caster-resurrection test |
| 0x015E | ClientItemSalvage: ItemLocation (9-bit location, u32 index), u64 item guid; sent by the salvage confirm button (`docs/PROTOCOL.md` "Crafting depth and salvage", marked certain) | Named ClientItemUseLootBag (the upstream name) in `opcode/table.ex`; the same 105-bit layout in `messages.json`; **no handler**; salvage is reachable only through a chat command (`tradeskills/commands.ex` calling `Crafting.Salvage.salvage/2`) | If their reading holds, a player who salvages from the inventory gets nothing. Salvage opens at level 8, inside the 1.0 band. Claim to verify with the oracle or the client's caller of the writer |

### Messages they name that we carry as unnamed ids

Each is in our `messages.json` and the bot kit's `opcodes.py` as `Unknown_0x....` with the same layout; none is in `opcode/table.ex`.

| Opcode | Their name | Layout | Their evidence |
|---|---|---|---|
| 0x0167 | ClientSellJunkToVendor | empty; sells every bag item of Item2Category 94 (Junk) to the open vendor | `docs/PROTOCOL.md` "Lua-reachable client messages" (certain) |
| 0x00D7 | ClientResourceConversion | conversion id 14 bits, count u32, u64 (0 from the vendor window) | `docs/PROTOCOL.md` "Client binary static analysis" |
| 0x0411 | ClientGroupGotoInstance | group id u64 | `docs/ASSUMPTIONS.md` (groups) |
| 0x0412 | ClientGroupInstanceDifficulty | group id u64, difficulty 2 bits (leader only) | same |
| 0x0431 | ServerGroupMarkers | group id, count, then marker and unit id pairs; marker 0 clears | same |
| 0x010F | ServerCharacter | one character record | their opcode enum |

ClientSellJunkToVendor matters for the 1.0 band: the vendor window's "sell junk" button would do nothing on our server today.

### Smaller differences

| Item | Detail |
|---|---|
| Three opcode names | Their ServerPublicEventStart 0x0700, ServerEmote 0x093C and ServerSpellBuffRemove 0x0813 keep upstream names; our table moved the names after client analysis (0x0112, 0x037F, 0x0811), and their bodies are our ServerEntityStandState 0x093C and the single-buff remove at 0x0813. The layouts agree; this is naming only |
| About 90 ids | Same id, different name: renames on our side (spell 0x07F5-0x0818, "Neighbor"/"Neighbour", PathChange/PathActivate), matching layouts |
| ClientCraftingCraftItem 0x0851 | Our `messages.json` labels the trailing 18 bits SchematicCount; they read a catalyst item. Our reader (`client_tradeskills.ex`) already treats it as the catalyst; a reference label to fix |
| ClientCommitAmpSpec 0x01A2 | They read a wide string (7-bit length, UTF-16). Our reader takes a 7-bit count; whether it counts characters or bytes is worth one oracle check |
| ClientQuestAccept from the Contract Board | They report location 300 and bag index 0xFFFFFFFF; the bot kit and our default use 0. Our handler should not depend on the index at location 300 |
| Group finder ready popup | They have not decoded it (`CHANGELOG.md` "Known limitations" 1); we send ServerMatchingMatchReady 0x05CA (`server_matching.ex`). Ours is ahead here |
| Login | The same STS sequence (Connect, LoginStart, KeyData, LoginFinish, ListMyAccounts, RequestGameToken); no extra step on their side, and their bots never use it |

### Client semantics they record that we could use

All marked certain or likely in `docs/ASSUMPTIONS.md`; each is a claim to check against the client before use.

* ResurrectionType bits: Wake Here 0x01, Holo-Crypt 0x02, caster location 0x04, exit instance 0x20, Wake Here with a service token 0x40.
  These equal ours (`apps/bezgelor_world/lib/bezgelor_world/death.ex`), which is why the 0x015A misread above shows only for 0x04:
  `Death.option/1` gets 0x04 plus the caster's unit bits shifted up by 7 and matches no option.
* HazardType: breath 0, radiation 1, temperature 2, proximity 3, timer 4; ServerHazard 0x0109 carries hazard (14 bits) and action (3 bits).
* ServerUpdateHealth 0x092F: mask 0x40 marks damage or healing done, 0x200 suffocation.
* The full GenericError table (about 170 values, `Source/NexusForever.WorldServer/Game/Static/GenericError.cs`); we carry the few we send.
* The salvage refusals: error 0x48 (item cannot be salvaged: Item2 flag 0x100 and no Salvage or SalvageException row), 0x2A (below the
  level in GameFormula 1034, 8), 0x06 (bad item).
* Their opcode coverage table names, for 34 client messages without a handler, the client Lua function that sends each one
  (`docs/OPCODE-COVERAGE.md`, "sent by (Lua)"). Our `messages.json` has no such column.

## Readings of retail behaviour that differ from ours

Every row is a **claim to verify against the client tables or the client's code**; nothing was changed. "Their basis" uses their own
confidence label. `A:` is a line of their `docs/ASSUMPTIONS.md`; `CM` is their `docs/COMBAT-MATH.md`. They agree with us on the
prerequisite comparison ids (3 greater, 4 greater or equal, 5 less, 6 less or equal; ours in `spell/prerequisite.ex` from the same
client function), the quest-objective prerequisite types 22, 23 and 33 to 36, the quest flag 0x4000 (cannot abandon), the ring
telegraph parameters, assault power, the rating curves, the armour mitigation cap, the AoE target count, the quest log limit of 40
and the pending-removal timer; those are not repeated below.

### Decoded client semantics we have as unknown or unhandled

| Topic | Their reading | Their basis | Ours | Why it matters for 1-15 |
|---|---|---|---|---|
| Prerequisite 246 and 13 | 246: an Item2 id is in the bags (791 of 793 rows); 13: the item is equipped | certain (error texts and joins), A:606 | Registry rows "hypothesis, 0%"; 13 is named ItemEquipped; unhandled types fail (`spell/prerequisite.ex` moduledoc) | Every condition of these types fails for us today |
| Path prerequisites 54, 155, 61, 107 | 54: the mission is open and not done; 155: compares a mission state (0 none, 1 scan not started, 2 available, 3 started, 4 complete); 61: completed missions of a PathEpisode, excluding flag 0x40; 107: always unset for a player, a per-object bit for a creature | certain for 155, 61, 107 (client code), A:1196 | Hypothesis, 0% (`docs/community/semantic-registry.md`); we name 107 "QuestObjective7" | Gates path content in every starting zone |
| Challenge prerequisites 69, 74, 125, 160 | 69: the challenge is running; 125: in its restart cooldown; **74: unlocked**; 160: compares the running count | certain for 69, 74, 125; likely for 160; A:1196 | Hypothesis, 0%; we name 74 "ChallengeLocked" | Opposite meanings for 74 |
| Location and unit prerequisites 16, 141, 39, 27, 71 | 16: distance to a WorldLocation2 in the same world; 141: inside a WorldLocation2 radius; 39: the unit is a character; 27: a WorldZone chain like 26; 71: a percent of a vital | certain for 16, 141, 39; likely for 27, 71 | Hypothesis or unknown, 0%; we name 27 "InTriggerVolume" (386 conditions) and 141 "IsOutOfBounds" | Their 27 contradicts our name |
| Prerequisite 143 | 0 normal, 1 veteran: 322 instance damage spells hold an Equal 0 copy and an Equal 1 copy, the veteran one a median 1.54 times stronger | likely, A:988 | Hypothesis, unhandled; effect-apply prerequisites are evaluated (`spell/caster.ex`) and unhandled types fail, so both copies may be dropped | Instance spells could deal nothing; check one |
| Spell4CCConditions | Per spell, bit n of the mask is CC state n; row 1 (about 49,900 spells) blocks stun, sleep, polymorph, fear, knockdown, vulnerability, disable, knockback, pull, position switch, grounded and bits 26 and 27; row 4 adds disarm, row 5 silence | certain (client cast check), A:1122 | No reader of the table; creatures use one fixed list (`zone/creature_combat.ex`, about line 232); the player unit carries `cc_states` but the caster never reads them | The client refuses its own player's casts, so this is about creatures, our bots and modified clients |
| Spell4Conditions | A mask and required value over dead, in combat, falling, moving, stealth, piloting, embarked, taxi, swimming, jumping, sprinting, with the common rows | certain, A:1026 | Not read anywhere | Mount, swim and sprint rules from level 1 |
| Sleep breaks on damage | CCStates.defaultBreakProbability is 1.0 for Sleep, 0 for every other state | certain (table column), A:205 | No break-on-damage handling found | One column read |
| Spell4Modification (AMPs, talents) | Parameter enum 0 to 21; type 0 adds `(d0 - 1) x base + d1` with d2 a stop value and d3 the direction; 1 multiplies, 2 clamps, 3 sets, 4 sets or clears bits; rows summed per priority, a clamp applies to that priority's sum | certain (client evaluator), A:1166 | Unknown, 0% (`semantic-registry.md`; `docs/research/2026-10-11-amps.md`) | AMPs open at level 10 |
| Achievement type 12 as quest flags | Type 12 achievements titled "Q&lt;quest&gt; Complete" (4719, 4727) are granted on that quest's completion; type 7 prerequisites gate follow-ups on them (quest 7009 and 14 chain quests behind 4727) | likely, A:639 | Type 12 treated as scripted and not tracked (`apps/bezgelor_data/lib/bezgelor_data/achievement_types.ex`, about line 115) | Could block chains; check whether any 1-15 quest is gated so |
| Proc triggers | 1 on kill (certain); 20 heal other, 146 suffered a crit, 17/18/19 damaged by melee/ranged/magic, 124 dash; likely: 10 cast, 21 healed, 30 hit, 114/115 shield damaged/depleted, 145/147 crit landed/crit heal, 251 multi-hit, 53 block, 41 CC'd, 40/152 health/focus threshold | A:145 | We handle 0, 12, 16, 44, 51, 217, 218 (`spell/procs.ex`) | Class procs from level 1 |
| PersonalDmgHealMod (effect 151) | DataBits00 a damage type (3 to 8, 12 healing), 01 the direction, 02 the factor (Analyze Weakness 1.2) | likely, A:49 | Probable, 0% | Stalker kit |
| Focus recovery | Pool from property 5; out of combat 0.011 x pool per second; in combat the GameFormula 1237 curve over base 107 plus the recovery rating, every 500 ms (GameFormula 88) | certain (client code and the wiki), A:1140 | A designed pool of 1000 and a flat 1.1% per second (`docs/design/designed-values.md`, Focus) | Healer lanes |
| Hazards and falling | HazardType 0 breath, 1 radiation, 2 temperature, 3 proximity, 4 timer; HazardModify carries the hazard in DataBits04 and the amount in DataBits03; ServerUpdateHealth 0x40 and property 134 FallingDamageMultiplier | A:1262 | Hazard effects 86 to 88 unknown | Neither side applies fall damage |
| Effect data bits | VitalModifier DataBits05 a share of the vital's maximum (-1.0 empties it); Resurrect DataBits01 the Focus restored; UnitPropertyConversion (145); SpellDispel (53) class and count; SummonTrap (106) arming delay and radius; PetCastSpell (111) | tooltips and table joins, A:1052 to A:1225 | Partly read | Each a small check |

### Values where both sides chose, with different numbers

| Topic | Theirs | Ours | Stronger evidence |
|---|---|---|---|
| Player base health, assault, shield | The player's level row of CreatureLevel plus gear: at level 10, 2777 health, 2777 shield, about 402 assault, 700 armour (their guess, CM step 4, A:203) | NexusForever's seed: 200 x level health, 18 x level assault, no shield (`spell/player_properties.ex`) | Neither; a retail character sheet at levels 5 to 15 (capture or video) would settle it. The largest gap between the two models |
| Shield share of a hit with no item value | 0.5 (the wiki's Shield page, CM step 15) | 0, the UnitProperty2 default (`spell/damage_calculator.ex`) | The wiki, against a table default |
| Player base crit, deflect, multi-hit, glance | 5% crit, nothing else | 5% deflect, 5% crit, 5% multi-hit at 30%, 30% glance, 5% reflect (NexusForever seeds) | Neither; UnitProperty2 defaults for 101, 102, 154 and 195 are 0 |
| Out-of-combat health regeneration; leaving combat | 5% per second; combat ends 5 s after the last hostile event | About 2% per second; a 10 s threat timeout | Neither (they note the client has no regeneration code) |
| Spellslinger Spell Power regeneration | 25 every 12 s (about 2.1 per second), from a class guide (A:1069) | 5% of the cap per second | The guide, against a design value |
| Kinetic Energy, Volatility, Psi, Actuators | Kinetic -10 per second in combat and -100 out; Volatility -10 out; Psi no decay; Actuators 1 per second | 10% of max per second out of combat after 3 s, none in combat; Actuators 1 per 1.5 s | Neither |
| Aggro and leash | 12 m; leash 45 m, 120 m for bosses | 15 m; 40 m | Neither |
| Rested XP | Only in housing, 0.24% of a level per hour, cap 1.5 levels, +50% on kills (upstream NexusForever code) | 5% per hour anywhere after 15 minutes, same cap, kills and quests | Both weak; a 20-fold difference |
| Damage variance | 0.85 to 1.15 | about 0.95 to 1.03 (`random.(95, 103)` in `spell/damage_calculator.ex`) | Neither |
| Item stat budgets | Fitted to 610 archived item tooltips: health 60 x item level x slot ArmorModifier; assault plus support 3.6 x item level x slot (4.5 with no ItemStat row); armour with a knee above item level 50 (A:209 to A:244) | NexusForever's CalculateProperties port (`item_properties.ex`) | Theirs is fitted to retail tooltips; worth a numeric cross-check on level 1-15 items |

Where ours is stronger: creature health (they use the table product and see live health 1.13 to 1.37 times higher; the BaseHealth' +
14 x Stamina' fit in our [semantic registry](../community/semantic-registry.md) explains that gap), kill experience and respawn (theirs
are placeholders: 40 + 25 x level XP, a flat 45 s respawn), the death penalty (their Wake Here is free), and the group finder ready
popup. They also read "zone 12" quests as developer content and keep bots off all 128 of them; the class holds the 12 quests worth
1.5 to 106 million XP at level 1 to 3 (7232, 7234, 8478, 8479, 9169 and others), but also Combat Training (9879), which our NPE
handles as real content.

## Provenance of their data folder

The repository holds no client files: `data/tbl` and `data/map` contain only `.gitkeep`, no `.tbl`, `.bin`, `.m3`, `.area` or
archive file is committed, and nothing under `Source/` is a binary or a generated blob (the 404 `GameTable` files are C# schema
classes, as upstream). "No client files" is not "no client-derived data", though. Labels: **own** (their own measurements or
inferences, citable as facts), **client** (derived from client tables or terrain: rebuild from our own client, never copy),
**scraped** (bulk third-party archive content, often with client text next to client ids: never copy), **code** (third-party code
with its own licence).

| Path | Size | What it holds | Label |
|---|---|---|---|
| `data/research/creature-drops.tsv` | 11.9 MB, about 224,000 rows | Per creature name, zone and level: item id, share of recorded drops, kills sampled; from archived Jabbithole NPC pages | scraped (client names) |
| `data/research/creature-abilities.tsv`, `creature-info.tsv` | 1.8 MB, 1.3 MB | Jabbithole ability lists (Spell4 id, tier, school) and creature level, rank, health, sightings | scraped |
| `data/research/zone-npcs.tsv`, `zone-info.tsv`, `event-npcs.tsv` | 1 MB, 20 KB, 138 KB | Jabbithole zone and event pages | scraped |
| `data/research/event-info.tsv` | 103 KB | Jabbithole event pages, **including objective sentences** copied from the pages (client strings) | scraped, the riskiest file |
| `data/research/salvage-outputs.tsv` | 1.2 MB | Observed salvage outputs from Jabbithole item pages, with client item names | scraped and client |
| `data/research/path-mission-targets.tsv`, `quest-links.tsv` | 128 KB, 18 KB | Jabbithole tabs matched to Creature2 ids (quest links carry ids only) | scraped (ids) |
| `data/spawns/research-spawns.tsv` | 1.2 MB, about 36,600 rows | Jabbithole sighting coordinates, clustered at 12 m, matched to Creature2 ids by name, zone and level | scraped |
| `data/spawns/questloc.tsv` | 4 KB | Quest2 receiver WorldLocation2 coordinates | client |
| `data/research/zone-points.tsv` | 274 KB | Points where the terrain map files resolve each zone | client (terrain) |
| `data/research/veteran-variants.tsv`, `challenge-sources.tsv`, `path-mission-name-targets.tsv` | 11 KB, 3 KB, 0.2 KB | Pairings and matches made from client ids and client names | client |
| `data/research/workorder-pools.tsv` | 12 KB | QuestObjective pool to schematic mapping (ids only, their inference) | client (ids), method is own |
| `data/encounters/raidcore/*.json` (29 files), `dungeons/`, `raids/`, `worldbosses/` | 0.3 to 12 KB each | Boss phases and ability timers taken from RaidCore, Drusera and LUI boss-mod sources and guides, with client spell names | own facts from unlicensed sources |
| `docs/SWEEP-RESULTS.tsv`, `docs/OPEN-QUESTS.tsv`, `docs/quest-gaps.tsv` | 73 KB, 6 KB, 40 KB | Their own bot results, some rows with client quest titles or creature names | own (with client strings) |
| `scripts/research/wsarchive.py` | | A reader of the client archive format, which says it is ported from The-Ham-Sandwich, a repository with no licence | code (no licence) |

Licences: the repository is AGPL-3.0 (the standard text, no per-file headers); NexusForever and its world database are AGPL-3.0 (the
world database is cloned at install, not copied); RaidCore, Drusera, LUI-BossMods and The-Ham-Sandwich publish no licence, so their
code is all rights reserved by default (RaidCore's own file carries only a 2015 copyright line). None of those addons is vendored.

## Follow-ups, in priority order

| # | What to look at | Where in our code | Expected value |
|---|---|---|---|
| 1 | Read ClientResurrectAccept 0x015A as unit u32, type 7 bits, value u32 (our own reference already says so); fix the bot kit and the day-one wire to write it the same way; add a test that accepts a caster's resurrection | `packets/world/client_resurrect_accept.ex`, `tools/botkit/bezgelor_botkit/client_messages.py` (`resurrect_accept`), `test/support/day_one/wire.ex` (`resurrect_accept/2`), `death.ex` | High, small: accepting a Medic's or Esper's resurrection from a real client is misread today |
| 2 | Check their client-code readings of the prerequisite types we fail closed on: 246 and 13 (items), 54, 155, 61, 107 (path missions), 69, 74, 125, 160 (challenges), 16, 141, 39, 27, 71 (location and unit), 143 (veteran); confirm each in the client's evaluator, then add the rules and move the registry rows | `spell/prerequisite.ex`, `apps/bezgelor_data/priv/semantics/prerequisites.json`, `docs/community/semantic-registry.md` | High: path and challenge gating in every starting zone; a contradiction on 74 and 27 |
| 3 | Confirm that the salvage button sends 0x015E and the vendor's sell-junk button sends 0x0167 (empty); name them in the opcode table and add handlers on top of `Crafting.Salvage` and the vendor sell path | `opcode/table.ex`, `handler/vendor_handlers.ex`, `crafting/salvage.ex` | High for 1.0: both buttons do nothing on our server today (salvage opens at level 8) |
| 4 | Bound summons: a cap per cast and per zone, no summoned unit that casts a spell summoning its own creature id, and a test that a target-flag-4 summon in a crowd does not double | `spell/summons.ex`, `zone/summons.ex` | High: one data row can grow a zone without bound; their 36-hour run lost the server four times this way |
| 5 | Crowd control from the tables: Spell4CCConditions per spell for creature casts and player casts, Spell4Conditions for state rules, Sleep breaking on damage from CCStates.defaultBreakProbability | `zone/creature_combat.ex` (fixed CC list), `spell/caster.ex`, `spell/auras.ex` | Medium-high: replaces a hand list with the client's own data |
| 6 | Compare their Spell4Modification reading (parameter enum, types 0 to 4, per-priority sums and clamps) with the client evaluator; it is the missing half of AMPs | `docs/research/2026-10-11-amps.md`, the AMP code under `apps/bezgelor_world/lib` | Medium-high: AMPs open at level 10 |
| 7 | Find the quests gated by type 12 "Q&lt;quest&gt; Complete" achievements (4719, 4727, then 7009 and its chain) and whether any falls in levels 1 to 15 | `apps/bezgelor_data/lib/bezgelor_data/achievement_types.ex`, `spell/prerequisite.ex` (type 7) | Medium: a whole chain can be blocked by one untracked flag |
| 8 | Day-one: log out and back in (or restart the world app) at each level boundary, and compare row counts and checksums of every other account before and after a run | `test/support/day_one/bot.ex`, `lanes.ex`, the launcher; `tools/botkit/tests/test_live_server.py` | Medium: proves quest log and inventory survive a whole levelling run, and that a run touches only its own rows |
| 9 | A test that no player can take the zone 12 quests worth millions of XP (7232, 7234, 8478, 8479, 9169, ...) from any giver, communicator call or pushed item | `quest/info.ex`, `quest/communicator.ex` | Medium, cheap: closes a levelling exploit if one exists |
| 10 | Tooling: add the client Lua function that sends each client message to `messages.json` (their method: the Lua binding table followed to the send call), and add archived item tooltips to the ground-truth harvest to check item stat budgets for levels 1 to 15 | `docs/community/protocol/` generator, `tools/ground_truth/` | Medium: names what each unhandled message does from the UI's side; a retail check of item stats we do not have |

## Can we reuse it?

* **Code: no, and there is little to take.** It is AGPL-3.0 like the server, so reuse would be allowed in principle, but it is C# on
  .NET 5 inside the NexusForever architecture; nothing ports without a rewrite. Our bot kit is MIT, so no AGPL code may enter
  `tools/botkit`. Their `scripts/research/wsarchive.py` is a port of an unlicensed project and must not be copied anywhere.
* **Data: no.** Their committed TSV files are bulk scrapes of archived Jabbithole pages, often with client text next to client ids
  (`data/research/event-info.tsv` carries copied objective sentences), or derivations of client tables and terrain. Both break our rule
  of storing citations and facts only (`docs/community/ground-truth.md`). Our own harvester already reaches the same archive under
  that rule; where we want a fact they found (a timer, a coordinate set, an item tooltip), we take it from the archive ourselves and
  cite it.
* **Encounter timers.** Their `data/encounters` timers come from RaidCore, Drusera and LUI boss mods, which publish no licence. A
  timer value is a fact and can be cited, but the files must not be copied and the addons' code must not be read into ours.
* **Facts and methods: yes, with a citation.** Their client-code readings (prerequisite types, Spell4CCConditions, Spell4Conditions,
  Spell4Modification, the message names above) are facts about the client; we verify each against our own client workspace and cite
  this repository, commit `389fbe995ea185278c57ba61932cc8eb328ddc3b`, with the file, as the pointer that sent us there.
