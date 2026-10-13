# Tower-Engineer Renhakul

World boss. Labels: **derived** = client tables, **reference** = public record (URL), **guess** = extrapolation. See [the raids README](../raids/README.md). Data: `apps/bezgelor_data/priv/data/instances/world-bosses.json` (slug `tower-engineer-renhakul`).

## Summary

| | | Label |
|---|---|---|
| Public event | **870** "Tower-Engineer Renhakul [GROUP 20+]" (min level 50, flags 256, reward rotation 37) | derived (PublicEvent 870) |
| World | 3335 `Map\Arcterra` | derived |
| Zone | Arcterra (4763) < Arcterra (4762) | derived (WorldZone) |
| Boss location | WorldLocation2 51106 (-914.6, -844.6, 169.2), radius 30.0 | derived |
| Location (public record) | Arcterra (world 3335), near Shiverskull Tower: "the master architect of Shiverskull Tower and servant to the Osun of Bor Milug". | reference: https://wildstar.fandom.com/wiki/Patch_05/04/2016; https://wildstar.fandom.com/wiki/Patch_06/07/2016 |
| Boss creature | 70445 "Tower-Engineer Renhakul" (Raid Prime (20 Man), tier 6, level 50) | derived (Creature2) |
| Est. health | 13,215,140 | derived (the creature formula: BaseHealth' + 14 x Stamina', level 50, Creature2 70445) |
| Respawn controller | 72905 "Tower-Engineer Renhakul" ((Zone Boss) Tower-Engineer Renhakul - Invisible World Boss Force Respawn Unit) | derived |
| Progenitor Data Cache | creature 71753 at (-914.6, -844.6, 169.2); **75 Progenitor Access Particles** (item 81325) force-spawn the boss; resets for **3600000 ms** (1 h) after a kill | derived (PublicEventObjective type 7/13) |
| Arrival countdown | 300000 ms ("Tower-Engineer Renhakul is coming…") | derived; the 2-minute value was normalized on 12/09/2015, reference: https://wildstar.fandom.com/wiki/Patch_12/09/2015 |
| Natural respawn | 1-2 days after a kill (post-Reloaded) | reference: http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org) |
| Group | balanced for 20: 1-2 tanks, 2-3 healers, the rest DPS; no hard limit | reference: http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org) |
| Contract / achievement | - / - | reference: https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html |

## History

- A 2016 Arcterra world boss that can be force-spawned with Progenitor Access Particles; a "World Boss Cache" spawns on his kill (06/07/2016). He got 40 free PAPs during the Boss Hunter event (05/04/2016). (reference)
- Client: his "is coming" countdown is 300000 ms, not 120000 like the others. (reference)

## Strategy (reference)

-

## Abilities (derived)

Spell4 rows whose internal description names this boss. Telegraph params follow NF `Telegraph.cs`: circle [radius]; cone [inner, radius, angle]; rect/square [half-width, height, length]; ring [inner, outer].

| Ability | Spell4 | Telegraph | Timing | Internal / effects |
|---|---|---|---|---|
| (none found by name) | - | - | - | - |

## Implementation notes

- Drive it with public event 870. Objectives: 5120 type 1 "Kill $(creature=70445), the master architect of Shiverskull "; 5142 type 13 "The $(creature=71753) is resetting. Once this timer complete" 3600000ms; 5143 type 7 "Place $m(item=81325) into the $(creature=71753) or wait for "; 5144 type 13 "$(creature=70445) is coming..." 300000ms.
- State machine (**guess**, built from the objective types): `idle (respawn timer 24-48h)` or `cache filled (75 PAP)` → `arrival countdown` → `active (kill objective)` → `defeated` → `cache reset 1h` → idle. Pick the natural respawn uniformly in 24-48h, from the official "1-2 days".
- Spawn the boss at the boss location above and the Data Cache at its location. Open tagging and reward bags for all participants (https://wildstar.fandom.com/wiki/Patch_10/21/2015).
- Ability cadences aren't published. Start with the cast times above and **guess** cooldowns of 15-30s for single-target abilities and 45-60s for raid-wide ones.

## Open questions

- Ability cooldowns and phase thresholds.
- Exact natural respawn distribution.
- Loot tables (not in client data).
