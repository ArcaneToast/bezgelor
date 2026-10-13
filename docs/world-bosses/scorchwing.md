# Scorchwing

World boss. Labels: **derived** = client tables, **reference** = public record (URL), **guess** = extrapolation. See [the raids README](../raids/README.md). Data: `apps/bezgelor_data/priv/data/instances/world-bosses.json` (slug `scorchwing`).

## Summary

| | | Label |
|---|---|---|
| Public event | **855** "Scorchwing [GROUP 20+]" (min level 50, flags 256, reward rotation 36) | derived (PublicEvent 855) |
| World | 1061 `Map\NewCentral` | derived |
| Zone | Scorchwing's Landing (4152) < Blighthaven (2874) < Blighthaven (2227) < Grimvault (2033) | derived (WorldZone) |
| Boss location | WorldLocation2 43606 (2311.9, -840.5, -6722.5), radius 1.0 | derived |
| Location (public record) | Scorchwing's Landing, north-west of the Blighthaven arrival point, through an underground teleporter tunnel. Avoid the Nursery. | reference: jabbithole.com (archived 2014-15 NPC pages); https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html; http://dulfy.net/2014/07/24/wildstar-world-boss-raid-attunement-guide/ (archive 20140727195600) |
| Boss creature | 53918 "Scorchwing" (Raid Prime (20 Man), tier 5, level 50) | derived (Creature2) |
| Est. health | 15,633,211 | derived (the creature formula: BaseHealth' + 14 x Stamina', level 50, Creature2 53918) |
| Respawn controller | 72034 "Scorchwing's Pyre" ([WB] Blighthaven - Scorchwing - Scorchwing's Pyre - Invisible Respawn Unit) | derived |
| Progenitor Data Cache | creature 71753 at (2401.1, -841.0, -6700.3); **75 Progenitor Access Particles** (item 81325) force-spawn the boss; resets for **3600000 ms** (1 h) after a kill | derived (PublicEventObjective type 7/13) |
| Arrival countdown | 120000 ms ("Scorchwing is coming…") | derived; the 2-minute value was normalized on 12/09/2015, reference: https://wildstar.fandom.com/wiki/Patch_12/09/2015 |
| Natural respawn | 1-2 days after a kill (post-Reloaded) | reference: http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org) |
| Group | balanced for 20: 1-2 tanks, 2-3 healers, the rest DPS; no hard limit | reference: http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org) |
| Contract / achievement | Lunar Liquidation / - | reference: https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html |

## History

- Added in Drop 1 ("The Strain"): level 50, 12,500,000 HP. Respawned about every 90 minutes pre-Reloaded (http://dulfy.net/2014/07/24/wildstar-world-boss-raid-attunement-guide/ (archive 20140727195600)). (reference)
- Egg/Hatching and Molten phases (https://wildstar.fandom.com/wiki/Patch_09/11/2014, 02/04/2015). Scorchlings became 5-man creatures on 09/29/2015. (reference)

## Strategy (reference)

Feed him the "Scorchwing Feast" yetis (the Breakfast/Brunch/Lunch/Dinner/Feast creatures).

## Abilities (derived)

Spell4 rows whose internal description names this boss. Telegraph params follow NF `Telegraph.cs`: circle [radius]; cone [inner, radius, angle]; rect/square [half-width, height, length]; ring [inner, outer].

| Ability | Spell4 | Telegraph | Timing | Internal / effects |
|---|---|---|---|---|
| Flame Arcs | 69871 | circle[4.5] | channel 4s | [PROXY](ct) (Zone Boss) Scorchwing (Grimvault) - Flame Arcs — Fluff, NpcExecutionDelay, Proxy |
| Flame Arcs | 69875 | circle[4.5] | channel 4s | [PROXY](ct) (Zone Boss) Scorchwing )Grimvault) - Flame Arcs — Damage |
| Flame Arcs | 69880 | circle[100.0] | channel 4s | [TELEGRAPH](ct) (Zone Boss) Scorchwing (Grimvault) - Flame Arcs — Proxy |
| Flame and Ash | 69922 | cone[8.0, 35.0, 60.0] 0-1833ms | cast 1.5s | [TELEGRAPH](ct) (Zone Boss) Scorchwing (Grimvault) - Flame and Ash — Damage, NpcExecutionDelay |
| Fiery Crash | 69942 | circle[5.0] 0-1400ms | cast 1.4s, channel 6s | [TELEGRAPH](ct) (Zone Boss) Scorchwing (Grimvault) - Fiery Crash — ForcedMove, Proxy |
| Fiery Crash | 69956 | circle[5.0] 0-400ms; circle[5.0] 400-1200ms (+1) | channel 6s | [PROXY](ct) (Zone Boss) Scorchwing (Grimvault) - Fiery Crash — Damage |
| Flame Paths | 69980 | rect[10.0, 15.0, 50.0] 0-2000ms; rect[10.0, 15.0, 12.5] (+3) | cast 2.5s | [TELEGRAPH](ct) (Zone Boss) Scorchwing (Grimvault) - Flame Paths — Damage, ForcedMove, NpcExecutionDelay, Proxy |
| Flame Paths | 69993 | rect[10.0, 17.0, 50.0] 0-20000ms | cast 1.0s, channel 180s | [PROXY](ct) (Zone Boss) Scorchwing (Grimvault) - Flaming Path — Damage, Fluff |
| Wind Buffet (Flames) | 70067 | ring[50.0, 75.0, 50.0] 0-20000ms | channel 180s | [PROXY](ct) (Zone Boss) Scorchwing (Grimvault) - Wind Buffet — Damage, Fluff |
| Wind Buffet | 70073 | circle[100.0] | cast 20.0s, channel 4s | [SPELL](ct) Zone Boss (Scorchwing  - Grimvault) - Wind Buffet — Damage, ForcedMove |
| Hatching | 70074 | - | cast 60.0s | [SPELL](ct) (Zone Boss) Scorchwing (Grimvault) - Hatching — Disguise, Proxy |
| Summon Guardians | 70096 | - | - | [PROXY](ct) (Zone Boss) Scorchwing (Grimvault) - Summon Guardians — SummonCreature; summons 59738,59744 |
| Regenerating Presence | 70097 | circle[8.0] | cast 2.0s, channel 120s | [TELEGRAPH](ct) (Zone Boss) Scorchwing (Grimvault) - Regenerating Presence — Fluff, Heal |
| Burning Cinders | 70098 | circle[6.0] 0-60000ms | channel 60s | [TELEGRAPH](ct) (Zone Boss) Scorchwing (Grimvault) - Burning Cinders — Damage |
| Flickering Flame | 70110 | circle[4.0] 0-30000ms | channel 30s | [TELEGRAPH](ct) (Zone Boss) Scorchwing (Grimvault) - Flickering Flame — Damage |
| Flickering Flames | 70113 | - | - | [SPELL](ct) (Zone Boss) Scorchwing (Grimvault) - Flickering Flames — SummonCreature; summons 59746,59746,59746,59746 |
| Fixated | 70116 | - | - | [SPELL](ct) (Zone Boss) Scorchwing (Grimvault) - Fixated — Fluff, Proxy |
| Molten | 70126 | - | - | [SPELL](ct) (Zone Boss) Scorchwing (Grimvault) - Molten — Fluff, Proxy |
| Regeneration | 76059 | - | - | [SPELL](ct) (Zone Boss) Scorchwing (Grimvault) - Regeneration — Fluff, Heal |
| [DNT]  Interrupt | 76671 | - | - | [SPELL](ct) (Zone Boss) Scorchwing (Grimvault) - Interrupt — Proxy, RavelSignal |

## Mapping public-record mechanics to spells

| Mechanic | Spell4 / creature | Public description | Label |
|---|---|---|---|
| Hatching phase | 70074 Hatching (60s cast, Disguise), 70096 Summon Guardians (59738/59744), 70097 Regenerating Presence | egg phase | derived; reference phase names |
| Molten phase | 70126 Molten | damageable during Molten (09/11/2014) | derived; reference |

## Implementation notes

- Drive it with public event 855. Objectives: 5046 type 13 "The $(creature=71753) is resetting. Once this timer is compl" 3600000ms; 5047 type 7 "Place $m(item=81325) into the $(creature=71753) or wait for "; 5052 type 13 "$(creature=53918) is coming..." 120000ms; 5053 type 0 "Defeat $(creature=53918)".
- State machine (**guess**, built from the objective types): `idle (respawn timer 24-48h)` or `cache filled (75 PAP)` → `arrival countdown` → `active (kill objective)` → `defeated` → `cache reset 1h` → idle. Pick the natural respawn uniformly in 24-48h, from the official "1-2 days".
- Spawn the boss at the boss location above and the Data Cache at its location. Open tagging and reward bags for all participants (https://wildstar.fandom.com/wiki/Patch_10/21/2015).
- Ability cadences aren't published. Start with the cast times above and **guess** cooldowns of 15-30s for single-target abilities and 45-60s for raid-wide ones.

## Level 2 (2026-10-13)

`BezgelorWorld.Scripts.Scorchwing` (an encounter module, `script.module` in `world-bosses.json`) on the
generic encounter runner, the `WorldBoss` map script for the lifecycle, and `Scripts.BossKit` for the
timed ground zones the modules share. Full account, sources and the client test checklist:
`docs/research/2026-10-13-world-bosses-level-2.md`. Era: the target is the final live game (the
Reloaded build of 2015-09-29 and later); older facts are marked with their era.

**Level 1.** She spawns at her anchor (WorldLocation2 43606) when public event 855 starts (summon, natural respawn 24 to 48
hours; before the Reloaded patch about every 90 minutes, reference: Dulfy 2014-07-24, older era); the countdown is
objective 5052, the kill objective 5053. Level 50, health 15,633,211 (formula; 12,500,000 at launch, Jabbithole,
older era). The kill ends the event with rewards for everyone; loot is generic. Abilities as the archived Jabbithole
list has them (Wind Buffet, Wind Buffet (Flames), Peck, Tear, Flame and Ash, Flame Paths, Flame Arcs, Fiery Crash)
and a timed Fixated / egg cycle in place of health phases; no enrage.

Reference: the 11 September 2014 patch notes (damageable "during the Molten Phase", no regeneration "during the
Hatching Phase"); the Reloaded notes (Scorchlings become five-player creatures).

| Mechanic | Spell4 | How | Label |
|---|---|---|---|
| The cycle | 70074 Hatching (60 s cast, Disguise 58 s) -> 70116 Fixated (120 s) -> 70126 Molten (60 s) -> 76671 Interrupt -> Hatching | Fixated 120 s, then the egg (Hatching and Molten together) 60 s, repeating; first egg at 120 s | derived durations; the reading and the order are guesses |
| Fixated: her kit | 69922, 69980, 69942, 69880, 70073 | Flame and Ash (cone), Flame Paths (50 m line), Fiery Crash, Flame Arcs, Wind Buffet; the pipeline's | derived; the Jabbithole list is reference |
| Flaming Path | 69993 | the line Flame Paths draws burns on for 20 s, 3.75 x assault power every 0.5 s: a zone | derived values, designed delivery |
| Wind Buffet's ring of fire | 70067 | 20 s cast, then a ring from 50 to 75 m burns for 20 s (1.8 x assault power every 0.5 s); the push of its channel is not built | derived values; designed delivery |
| The egg: guardians | 70096 | a Vulcarrion Shaman (59738) and a Blazer (59744), 58 s; the Shaman's Regenerating Presence (70097) tends her: 0.5% of her health every 2 s | derived creatures; the tending is a guess |
| The egg: Burning Cinders | 70098 | four fields of 6 m for the 60 s, 3.0 x assault power every 0.75 s | derived values, designed placement |
| The egg: Flickering Flames | 70110 / 70113 | four fields of 4 m for 30 s, from 25 s into the egg, 1.8 x assault power every 0.75 s | derived values, designed timing |
| Damageable in the egg, no regeneration | | she is not invulnerable in the egg and the Regeneration spell (76059) is not cast | reference (09/11/2014) |
| Damage scale 0.4, leash 100 | | Kraggar's, not simulated (#278) | guess |

Not built: the Disguise (she does not look like an egg), the egg unit 59716, the Scorchlings and the Feast yetis
of her plateau, the guardians' real kit (#275); the knockback of Wind Buffet (#274); a warning before the
instant casts (#273).


## Open questions

- Ability cooldowns and phase thresholds.
- Exact natural respawn distribution.
- Loot tables (not in client data).
