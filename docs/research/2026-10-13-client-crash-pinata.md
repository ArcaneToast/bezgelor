# Client crash on kills (loot pinatas) and script creatures drawn as symbols

2026-10-12/13. Two bugs from the joint client test in the Northern Wilds.

## Bug 1: the client crashed on every kill

### What happened

| time (local) | event | crash |
|---|---|---|
| 21:48 | quest unlocks Galactic Archive article 3 | no |
| 21:50 | kill (Crystal Guardian): achievement 2411, article 104 | yes |
| 21:52 | login, 2.5 min after that kill | yes |
| 22:08 | login after a server restart | no |
| 22:13 | kill (holdout yeti): achievement 1558, article 48 | yes |
| 22:16 | login, 3 min after that kill | yes |
| 22:17, 22:20 | logins | no |
| 22:21 | kill (holdout yeti), in-progress achievement rows held back | yes |
| 22:53 | login with article 48 and 1558 completed | no |
| 22:53 | `!archive unlock 9`, `!achievement grant 1563` | no |
| 22:55 | kill (Crystal Guardian) | yes |

The first suspects were the achievement-triggered Galactic Archive unlock and
the achievement progress rows (the 22:16 login after 25 in-progress rows were
stored). Both were cleared:

* the archive bits are right: the client's ServerGalacticArchiveUpdate handler
  (`0x14049a860` → `0x140499a20`) reads bit *i* as the article's entry *i* and
  bit 31 as the article, which is what the server sends (article 104, entry 231
  at index 0: `0x80000001`); article 48 at login and an in-session unlock did
  not crash;
* achievement rows are stored as sent (`0x140611f20` → `0x140643f00`); a
  completed hidden achievement takes the same client path as ones that did not
  crash, and the Lua handlers of AchievementGranted do nothing; the 22:08 login
  carried 22 in-progress rows without a crash, and the 22:21 kill crashed with
  the in-progress rows held back.

### The loot pinata

Every crash is a moment a **loot pinata** reached the client: each kill drops
one (copper) and anyone entering the zone is sent the pinatas still on the
ground (180 s). The 21:52 login was 24 s before the 21:50 pinata expired, the
22:16 login 2 s before the 22:13 one expired; logins with no pinata on the
ground never crashed. Pinatas had never been checked in the real client
(`docs/plans/2026-10-10-playable-roadmap.md`: "client test pending").

The PinataLoot unit (EntityType 18) was sent with **DisplayInfo 0**, the only
kind of unit sent without its model. The client stores no model for 0
(`0x14047c210`), and the pinata's fly-out physics (`0x14045f080`, run once the
unit's ServerLootNotify item is known) reads the unit's actor and its physics
data without a null check after the actor test. The fix sends the pinata
creature's Creature2DisplayInfo (its display group's entry, 26461 for the
copper pinata 19830). Not confirmed in the client yet: see the checklist.

### Test aids (`BezgelorWorld.Loot.Commands`)

* `!loot pinata [copper]`: a cash pinata at your feet, as a kill drops it (with
  its model); no kill, achievement or lore.
* `!loot pinata nodisplay`: the same without the model (as before the fix).
* `!loot pinata unit|notify|faction`: only the unit, only the loot notify, or
  the unit with your faction instead of 0.
* `!loot pinata kill`: kills your target with GM damage (normal kill path).
* `!loot pinatas off|on`: loot goes straight to the bags, no pinata units
  (realm-wide, kept across restarts).

The hotfix that held back in-progress achievement rows (6388b4aa) is removed.

## Bug 2: script-spawned creatures drawn as purple symbols

Creatures spawned by scripts (holdout waves, dungeon adds without captured
spawn data, public event units, duel flags) took their Creature2's
`creature2DisplayGroupId` as the entity's DisplayInfo, and
`creature2OutfitGroupId` as its OutfitInfo. Those are group ids; the packet
carries a Creature2DisplayInfo / Creature2OutfitInfo id. The Fierce Yeti
Icefang (36331) was sent 24971 (its group) instead of 22384. Open-world spawns
were fine (their display is captured from retail). Now the group is resolved
through Creature2DisplayGroupEntry / Creature2OutfitGroupEntry (by weight; 96%
of groups have one entry), as NexusForever's PetEntity does.
`BezgelorData.Store.display_info_for_group/2`, `outfit_info_for_group/2`.

## Client test checklist (Tester, Northern Wilds)

1. Type `!loot pinata`. A pile of copper should appear at your feet and the
   game should **not** crash. Walk over it or click it: 10 copper.
2. Kill any creature. It should drop loot on the ground without a crash; pick
   it up.
3. Only if 1 and 2 worked: type `!loot pinata nodisplay` once to confirm the
   old pinata is what crashed (expect a crash; wait 3 minutes before logging
   back in, or the pinata is still there).
4. Start a Soldier holdout. The wave creatures should look like creatures
   (yetis), not purple symbols.
5. If anything still crashes: `!loot pinatas off` lets you keep playing (loot
   goes straight to the bags); report which step crashed.
