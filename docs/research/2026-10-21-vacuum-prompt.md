# The Vacuum prompt: what keeps "V - loot" on screen (bez-6a1)

Owner retest, 2026-10-21 about 21:42 PDT (dev server eb70351a), Abigale Hollowheath (Exile Medic,
level 8): "it certainly was a loot drop and Abigale moved very far away from it and the v/loot prompt
didn't disappear." Two fights, both with cash and items: after the first the prompt went away on
walking off and came back on returning; after the second it never went away. The owner then took the
cash with V from far away (cash at any distance is intended, 109d4627); the items stayed out of reach.

## How the client decides to show the prompt

Decompiled from `WildStar64.exe` (`$XDG_DATA_HOME/bezgelor/re/ghidra`).

* **The Vacuum key** (`0x140398400`) sends ClientLootVacuum only while the flag `world+0x66e0` is set.
* **The flag is rebuilt every frame** in the world update `0x1403e85d0`:
  1. first `world+0x66e0 = 0x1405fdfd0(loot manager)` (the loot manager is `world+0x7d90`);
  2. then, for **every unit the client has** (the update walks the whole unit list `world+0x6f30`, the
     units grouped by `0x1405b3f30`; there is no distance cut), `0x140459330(unit)` calls
     **CanVacuum** `0x1403a64f0(unit)` and sets the flag to 1 when it says yes. The local player and
     the unit it controls are skipped.
* **CanVacuum** (`0x1403a64f0`) is yes for a unit that is a **PinataLoot unit** (EntityType 18 at
  `unit+0x80`), has a **loot-manager entry** under its unit id (`0x1403967f0`), is not a flagged
  LootSpell (entry `+0x30`), has Explosion 0 (`+0x48`) and CanLoot set (`+0x4c`), and then either is
  **cash** (LootItemType 2 at `+0xc`: no range test at all) or passes the range test `0x14039d230`
  (`0x1403ad690` against GameFormula 326, 30 units).
* **The loot manager's own test** (`0x1405fdfd0`) walks its entries (a map at `+0x28`, the entry's
  value at node `+0x28`: loot unit id `+0x28`, owner unit id `+0x2c`, LootSpell `+0x58`) and turns the
  flag on with no pinata unit at all when, for an entry that is not a flagged LootSpell, either
  * an object at `world+0x7258` exists with its `+0x14` set (the same object is read by the Lua
    `Unit:IsMentoring` `0x1406540c0` and the housing decor limits; not identified), or
  * the entry's **owner unit** (the corpse) is known and its virtual `+0x10` returns at least
    GameFormula 1107 (13). That virtual (`0x14045ba40`, vtable `0x140b66fd0`) returns `unit+0x30`, the
    unit's **Creature2Difficulty id**: the unit set-up `0x140458a40` copies it from the Creature2 row
    (`+0x14`) and looks up its Creature2Difficulty row into `unit+0x100`, and the Lua `Unit:GetRank`
    (`0x14045ba60`) reads the same field as `(id - 1) mod 6`. Ids 13 to 24 are the 20- and 40-player
    ranks, so only **raid creatures'** corpses light the key by themselves.
* **What removes an entry:** ServerLootGrant (`0x1403db050`: `0x1405fefc0` removes the entry, then
  the pinata unit is destroyed) and ServerLootRemove (all entries of an owner, `0x1405ff100`).
  ServerEntityDestroy of the pinata (`0x1403d98f0` -> `0x1403d9590`) removes the **unit** only.

So the prompt is a list kept from server messages (the loot manager, filled by ServerLootNotify)
**joined with the units the client has**: an item pinata lights it within 30 units, a cash pinata at
any distance, as long as the client has the pinata unit; a raid corpse lights it while the client
has the corpse. The client never forgets a far unit by itself.

## What the server did

`Zone.Loot` sent each pinata once (ServerEntityCreate and ServerLootNotify, at the kill or on entering
the zone) and removed it only on pickup or after its 180 s lifetime. `CreatureView` creates creatures
within 200 units and destroys them beyond 220, but pinatas were not part of it. So a player who
walked off kept every pinata unit, and with it the prompt for any cash pinata however far away.

NexusForever's grid treats every map entity alike: `GridEntity.UpdateVision` searches
`Map.VisionRange` and removes what has left it (its pinatas are not implemented, but they would be
grid entities like the rest).

## The dev log (agent-d0d3 `logs/dev.log.3`, 13 300 to 14 050)

* 21:41:51 Darkloam Spirit Kin (Creature2 30252, difficulty 4, standard) dropped 84 copper, items
  47767 and 14401. It respawned at 21:42:44 with the same unit id (1073761884) while its drop was
  still on the ground.
* 21:42:02 Darkloam Lichkin (Creature2 61425, difficulty 5, elite; unit 1073776553) dropped 101
  copper, items 47767 and 89236. It respawned at 21:43:49.
* Nothing was picked up until 21:43:46: the vacuum then took **both** cash drops (gold 1823 -> 1907
  -> 2008 at 21:43:47; credits are not logged at info) and skipped the four items as `:out_of_range`.
* 21:44:10 to 21:44:12 three vacuums took the four items after the return.

The log has no outgoing packets, so it cannot show which units the client had. What the code
settles: the elite corpse does not light the key (difficulty 5 is below 13), and while either cash
pinata was on the ground the prompt should have stayed on wherever the player went, for both
drops. Why the owner saw it go away after the first fight is not explained by the code above; if
the prompt was still on after 21:43:47, when only item pinatas more than 30 units away were left,
neither is that. The client test below is meant to show it.

## The change

A pinata is a unit like any other (`Zone.Loot` `sync_views/1`, each second): a party member beyond
220 units of it is sent ServerEntityDestroy, and on coming back within 200 units it is sent the
pinata again (ServerEntityCreate and its ServerLootNotify). At the kill and on entering the zone only
the pinatas within 200 units are sent. The ranges are `CreatureView`'s (`view_range/0`,
`forget_range/0`). The loot itself is unchanged: cash is still taken by V at any distance and items
within 30 units, and a far pinata keeps its lifetime. A member who has rolled is not asked to roll
again by a repeated notify.

Test: `test/loot/zone_loot_test.exs` ("loot left behind leaves the client's view ..." and "each
party member's view of the pinatas follows its own distance").

## Client test (owner)

Kill something with cash and items and leave everything on the ground.

1. Walk off: the prompt stays while you are within about 200 m (the cash pinata), and goes away
   once you are about 220 m off.
2. Walk back: the pinatas are there again and the prompt comes back (for items, within 30 m).
3. If the prompt stays far away with nothing on the ground within view, say which creature it was:
   the remaining client reasons are a raid creature's corpse or the unidentified `world+0x7258` flag.
