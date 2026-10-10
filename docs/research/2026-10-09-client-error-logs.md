# Client error logs from the Dec 2025 sessions

Source: 206 error reports (`.txt` summary, `.log` full session log, `.dmp` minidump) that the WildStar client wrote to
`NCSOFT/WildStar/Errors/` between 2025-12-13 and 2025-12-29 while connected to Bezgelor (192.0.2.10).

**Note:** the repo history ends 2025-12-15, but these sessions continue to 12-29. By 12-28 the client logged
`ServerSpellCastResult` (0x07FC) as malformed, so someone was sending a real combat opcode then. That work isn't in this repo.

## The client is a test oracle

The session log reports every packet it rejects, with the message ID:

| Client log line | Meaning |
|---|---|
| `Malformed Packet: unPackFromStreamFn failure : <id>` | Opcode known, but our payload didn't parse (wrong layout) |
| `Malformed Packet: Unknown Message: <id>` | Opcode doesn't exist (invented) |
| `Unhandled network message ... #id` | Parsed, but the client had no handler in its current state (wrong connection/state/timing) |
| `message from [id] without wrapper` | Sent unencrypted where the client expects it wrapped in an encrypted container |
| `unpacked data too big, ID = #id consumed N bytes rather than M` | Payload length/field widths wrong |

## Rejected packets, by frequency (all sessions)

| Count | Error | ID | Message |
|---|---|---|---|
| 1658 | Unhandled | 0x0638 | ServerEntityCommand |
| 412 | Invalid Message | 0x03DC | ServerRealmEncrypted |
| 268 | Unknown Message | 0x0593 | (invented `server_realm_messages`; real is 0x0763) — fixed in `3a1d614` |
| 268 | Invalid Message | 0x0076 | ServerAuthEncrypted (on the realm connection) |
| 186 | unPack failure | 0x0988 | ServerStoreCategories |
| 186 | Unhandled | 0x098B | ServerStoreOffers |
| 151 | Unhandled | 0x092C | ServerPremiumRewards (our `server_reward_property_set`) |
| 79 | unPack failure | 0x07FC | ServerSpellCastResult |
| 72 | unPack failure | 0x019E | ServerAttributePoints |
| 60 | unPack failure | 0x035F | ServerQuestInit |
| 12 | Without wrapper | 0x0591 | ServerAuthAccepted |
| 9 | Without wrapper | 0x0262 | ServerEntityCreate |
| 9 | Game: Unit not found | | likely a unit-ID mismatch (see review H4) |
| 4 | unPack failure | 0x0111 | ServerItemAdd |
| 4 | Unknown Message | 0x0620 | (invented `server_buff_apply`) |
| 2 | Data too big | 0x035F | ServerQuestInit: consumed 2491081031688 bytes rather than 8 |
| 1 | unPack failure / data too big | 0x00DC | ServerCharacterCreate |
| 1 | unPack failure | 0x0117 | ServerCharacterList |
| 1 | Spell: Unable to create spell! reason 4 | | 2025-12-21, during a stream of unhandled ServerEntityCommand |

The persistent errors through 12-29 are ServerEntityCommand (unhandled), ServerStoreCategories/Offers, and
ServerPremiumRewards. Several of the layout failures (QuestInit, AttributePoints, ItemAdd, StoreCategories) are
consistent with the byte-alignment bug fixed in `89bd040`.

## Next steps

- After each client test, collect the client's session log and diff the rejected-packet list. A run is clean
  when no `Malformed Packet`, `Unknown Message` or `without wrapper` lines remain.
- Map the crash call-stack offsets (e.g. `WildStar64+0x150cc`, the error reporter) with Ghidra (plan P5).
- Find what "reason 4" means in the spell-creation error.

## Session 2026-10-09 (after opcode table + bit-continuous reader/writer)

Verified in the real client: login, character select, world entry, movement and jumping, appearance, portrait,
map boundaries. Five non-fatal client error reports:

| Message | Error | When | Likely cause |
|---|---|---|---|
| ServerPremiumRewards 0x092C | Unhandled | char select | Sent before the client's in-game handler is active (handled at `0x1403ed64c` in the game switch) |
| ServerStoreCategories 0x0988 | unPack failure | char select | Wrong layout. The surrounding ServerRealmEncrypted (0x03DC) is then reported invalid. |
| ServerStoreOffers 0x098B | Unhandled | char select | State/timing |
| ServerQuestInit 0x035F | unPack failure | world entry | Layout still wrong after the alignment fix |
| ServerEntityCommand 0x0638 | Unhandled | in world | Movement for a unit ID the client doesn't know. Matches the observed single creature snapping between two spawn points (unit ID mismatch, review H4). |

Gone since December: malformed ServerCharacterList/Create/ItemAdd, unknown 0x0593/0x0620, and most entity-command spam.

## Session 2026-10-10 (Northern Wilds visibility test)

Client log after `d115415` (to_binary partial-byte fix): ServerStoreCategories and ServerStoreOffers errors gone.
Remaining: ServerPremiumRewards unhandled at character select (timing, same as NexusForever), and two
ServerEntityCommand "unhandled" right after a creature left view (race, fixed in `8dcd904`).

Verified in client: creatures stream in as the player moves (server visible set matched in-range counts);
spawn facing restored after relog; quest dialog (text, steps, navigation) renders from client tables;
quest accept is sent (ClientQuestAccept) but unhandled.

Open observations (not yet investigated):
- Spawned slightly under the platform at NexusForever's Northern Wilds veteran start coordinate.
- Some creatures/NPCs float from a few to 10+ feet above the ground.
- Not all friendly NPCs show nameplates.
- Some patrolling creatures take odd, repeating paths (animation fine). Suspects: our handling of
  NexusForever spline modes (mode 8 is most common and unimplemented in NF too; treated as cyclic) and
  linear interpolation between spline nodes; spline node heights may also explain some floating.

### Investigation of the open observations (client decompile + data)

**Patrols** (fixed in `33413e2`). Client spline semantics, from the decompile:
- Spline2Node `nodes[0]` and `nodes[n-1]` are control points for both Linear and CatmullRom splines;
  only `nodes[1..n-2]` are travelled (build 0x1407a4700, timing table 0x1407a4ce0; needs > 3 nodes).
  We used to walk to them: 807 patrol spawns have a control point > 5 units off the path, 293 more than
  3 units vertically (floating at the ends).
- SetPositionSpline (unpack 0x1400adec0: id u32, speed f32, position f32, formation 3x16, mode 4,
  offset u32, blend/isContinuing/adjustSpeedToLength bits) matches NF. Per tick
  `t = (offset - start + now) * 0.001 * rate + position`, `rate = 1 / (travel time + node delays)`;
  speed -1 means time the spline from node frameTime (cumulative, includes delays).
- Mode is a plain enum, all 0-10 implemented by the client (switch at 0x1407a3400): 0 OneShot,
  1 BackAndForth, 2 Cyclic, 3 OneShotReverse, 4 BackAndForthReverse, 5 CyclicReverse, 6 = 1 with fixed
  forward facing, 7 = 4 with fixed backward facing, 8 = ping-pong pausing once per turnaround
  (`t' = t + floor((t+p5)/p6)*p3 + (floor(t/p6)+1)*p2`, then mod-2 reflection; p2/p3 the normalized
  delays of the first/last travelled node, p5 = 1-p3, p6 = 2-p2-p3), 9 = 0 facing backward,
  10 = 3 facing forward. Modes 0, 3, 9, 10 terminate at t >= 1.
- Data: mode 8 (1,672 spawns) is 1,663 open paths, 1,559 with delays on both travelled ends (out and
  back, pausing at each end); we treated it as cyclic, so creatures cut straight back to the start.
  Mode 2 is 930/1,074 closed loops.
- Now: one SetPositionSpline per launch (as NF's SplineAI, but passing modes 6-10 and speed -1 too);
  `BezgelorCore.Spline` tracks the position server-side with the client's curve and mode formulas.

**Floating** (fixed in `b200d7a`, needs in-client confirmation). The client lowers a server-controlled
unit onto the ground only while its state has bit 0x100 (movement tick 0x1405b5070; terrain probe from
2 units up; offset clamped to >= -2.0 with 0x100, >= 0 without, applied to the drawn position only).
SetStateDefault derives 0x100 for Walk mode (0x280 Swim, 0x480 Slide, 0x80 Free); our explicit
SetState(0) in ServerEntityCreate, and SetState(0x02) for movement, never had it. SetModeDefault is
identical to SetMode(0). Units more than 2 units above the terrain will still float by the excess.

**Nameplates.** `Unit:ShouldShowNamePlate()` is false when Creature2.uiFlags & 0x20 (0x140649c40):
178 of the 534 NonPlayer spawns in world 426 (46 of 112 in 3460). With the stock addon defaults
friendly NPCs only get a nameplate as vendors, taxis, quest givers/receivers, TalkTo targets or quest
reward units. Vendor activation comes only from create flag 0x04 (0x140479560), which we never sent
(fixed in `b200d7a`); quest activations come from Creature2.questIdGiven/Receive checked against the
quest log we send, taxis from Creature2.taxiNodeId. Disposition uses Faction1, Faction2 as fallback.

**Veteran start (world 426).** NF's coordinate {4110.71, -658.6249, -5145.48} is 2.24 above a spawned
Simple entity at the same x/z: creature 13649 "Player Granok Drop Pod - Northern Wilds"
(y -660.86, spawn stats StandState 0, 13 = 0, 14 = 4745, now sent). Not resolved; the pod is
subject to the same client ground adjustment (raised out of the terrain if its origin is below it),
which would lift its floor above the player. Needs an in-client look at the pod with the new commands.
