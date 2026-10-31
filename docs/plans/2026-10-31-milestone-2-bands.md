# Milestone 2 in three bands: 15 to 20, 20 to 25, 25 to 30

Decided 2026-10-31 (owner). Milestone 2 was one all-or-nothing climb from level 15 to 30. It is now three bands run in
order, each with its own pass line, so a failure in a later band cannot hide a pass in an earlier one and the levelling
tests stay small. This replaces the single "levels 16 to 30" run in `2026-10-26-post-1-0-plan.md` (M2 to M4) as the way
the work is ordered; the milestone sizes and the guard (section 3 there) still apply.

## The rule

* A band opens when the one before it has closed. Work on band B waits for band A to close, except for fixes that are
  shared (a bug found in A is fixed in A).
* A band **closes** when all 12 lanes (6 classes x 2 factions) have a current-build run that reached the band's top
  level, or a miss attributed with evidence to the bot, the host or the budget. This is the pass line used for 1 to 15.
* Each band is run as segments (`round.sh start --segments 15-20` and so on, see `tools/levelling/README.md`), not as
  one run from level 1. The 1 to 15 results stay valid; a change in a band may not alter what a 1 to 15 character meets
  (the guard from the post-1.0 plan, section 3).
* `validated_through_level` moves to the band's top level only when the band closes.

## Composition of each band

Numbers are from `docs/research/2026-10-30-abilities-16-30.md`, `docs/community/fidelity-map.md` and
`docs/plans/2026-10-26-post-1-0-plan.md` (section 1).

### Band A: 15 to 20 (levels 16, 17, 18, 19, 20)

| Part | What is in it | State today |
|---|---|---|
| Abilities | 42 SpellLevel rows: 24 granted (levels 18 and 20, 4 per class), 18 behind an AMP (level 16, 3 per class) | Granted ones cast; the AMP gate is built and on vm1 (`969db72f2`); the in-play gaps are below |
| Effects | 4 rows with an unhandled effect: Esper Mental Boon and Mending Banner (type 55 ModifySpell, granted), Esper Mirage and Medic Rejuvenator (type 106 SummonTrap, gated) | Open |
| AMP in play | An AMP taken or removed after login changes the ability list at once: the retraction and the ability book resend | Open (the list is only right at login) |
| Zones | Galeras (14 to 21, Exile), Auroria (15 to 21, Dominion), the 15 to 20 slice of Whitevale (15 to 28, both) | Creatures and quests in; Galeras partly played (32 quests, up to 18, 5 stuck), Auroria and Whitevale never levelled |
| Instances | Infestation (19, expedition), Stormtalon's Lair (20, dungeon), Evil from the Ether (enters at 20, spans 20 to 26; entry and first clear here, balance in band B). Hycrest (15) and the other 1 to 15 instances are 1.0 content, not repeated | Stormtalon's Lair at L3 with an e2e and sim reports; Infestation and Evil from the Ether at L1-2 |
| Systems | XP table 16 to 20, quest and gear audit for the band, entry gating by level range (`matching/data.ex`) | Not audited |
| Runner | `--target-level 20`, a segment from 15 (first quest of the band as the start point), lane assembly | Target is 15 by default; segments exist |
| Done | 12 lanes at 20; a group of five characters (not sim bots) clears Stormtalon's Lair over the wire | None run |

### Band B: 20 to 25 (levels 21 to 25)

| Part | What is in it | State today |
|---|---|---|
| Abilities | 24 granted (levels 22 and 24, 4 per class), none gated, none with unhandled effects; none at 21, 23 or 25 | Cast test passes 48 of 48 for 16 to 25; "started" is not "correct", so a per-ability audit of the long Proxy chains (Medic Collider, Spellslinger Affinity, Engineer Shock Pulse, Warrior Sentinel and Augmented Blade) |
| Zones | Whitevale 21 to 25, the tail of Galeras and Auroria (to 21), the first of Wilderrun (25 to 40) | Never levelled |
| Instances | Kel Voreth (25, dungeon), War of the Wilds (25, adventure), the rest of Evil from the Ether (to 26) | Kel Voreth at L2 with an e2e; War of the Wilds L2, not simulated |
| Done | 12 lanes at 25; Kel Voreth and War of the Wilds simulated as Stormtalon's Lair was | None run |

### Band C: 25 to 30 (levels 26 to 30)

| Part | What is in it | State today |
|---|---|---|
| Abilities | None. The survey found no SpellLevel rows at 26 to 30; the classes' next abilities come at 31. The work is AMP power, tier points and gear | AMP power is 4 + 1 per level from level 10 |
| Zones | Whitevale 26 to 28, Wilderrun (25 to 40) | Never levelled |
| Instances | Siege of Tempest Refuge (30, adventure); Rage Logic (27, expedition) | L2 and L1, not simulated |
| Done | 12 lanes at 30 | None run |

Not in these bands: Space Madness (31) and everything above 30 (post-1.0 plan, M5), and PvP (M6, M7).

## Order inside a band

1. Inventory: what the band holds and what the runner needs (this document; kept current as the band proceeds).
2. Shared server work first (abilities, effects, XP, gating), each with a test that the 1 to 15 golden files do not change.
3. Drills for the stuck quests and mechanics of the band (`round.sh drill`, overkill gear), then fixes.
4. The 12 lanes as segments, then collect and publish, attributing each miss.
5. The instances of the band: headless group, then simulation.
6. Close the band: tally, move the marker, update the QA and status pages.

## Tracker

Epics `bez-m2-band-a-hzvx` (15 to 20), `bez-m2-band-b-va53` (20 to 25) and `bez-m2-band-c-ey6h` (25 to 30). Each carries its pass line; band A has one child task per open item above (`.1` to `.8`).
