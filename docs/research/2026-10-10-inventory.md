# Inventory, equipment and vendors (NexusForever port)

Date: 2026-10-10. Source of truth: NexusForever (NF) `Game/Entity/Inventory.cs`,
`Bag.cs`, `ItemInfo.cs`, `CurrencyManager.cs`, `BuybackManager.cs`, `VendorInfo.cs`,
`WorldServer/Network/Message/Handler/{Item,Vendor}/`, and
`ClientEntityInteractionHandler.HandleVendor`. Every new or changed server packet
has a client oracle test (`apps/bezgelor_protocol/test/client_oracle/inventory_packets_test.exs`),
including a check that a truncated payload is rejected.

## What was ported

### Item locations (migration `20261010120000_nexusforever_inventory_locations`)
- **Equipped items** are stored at their `EquippedItem` index, the client's bag index
  in location 0 (for example 16 is WeaponPrimary and 15 is Shields). Before this they
  were stored by ItemSlot id. The migration maps ItemSlot to the lowest bit of
  `equippedSlotFlags`.
- **Bag items** are stored at NF's flat Inventory index (`bag_index` 0, `slot` 0..N).
  - Capacity is 16 plus `max_stack` (the bag's MaxStackCount) of the bags equipped in
    EquippedItem 17-20. The PlayerBank works the same way: 32 plus BankBag0-9.
  - Bags that existed only in the old `bags` table become equipped bag items.
  - `BezgelorDb.Inventory.find_empty_slot/2` and `add_item/4` (used by loot and quest
    rewards) use the flat index.
- **Guids are database ids.** Synthetic guids are gone.

### Login (`ServerPlayerCreate`)
- Items are sent with `ItemUpdateReason.NoReason` (0x31); it was 0 (StackSplit). The
  shared item writer is `NetworkItem`.
- `Money[i]` holds the amount of CurrencyType id i+1, taken from `character_currencies`:
  - credits=1, renown=2, elder gems=3, crafting vouchers=4, prestige=5,
    Shade's Eve silver=6, glory=7;
  - war coins and Protostar notes have no CurrencyType.tbl row, so they are not sent.

### ClientItemMove / Split / Delete
- **The logic** lives in `BezgelorWorld.Inventory` and follows NF:
  - `CanMoveItem`;
  - `ItemMove`: move to an empty slot (ServerItemMove), stack merge
    (ServerItemStackCountUpdate, plus ServerItemDelete with reason Loot when the source
    stack empties), swap (ServerItemSwap), and bag-for-bag swap with a resize;
  - equipping a bag grows the inventory, and unequipping it shrinks it, moving items out
    of the removed slots with ServerItemMove;
  - `ItemSplit`: ServerItemAdd NoReason, then a stack update;
  - `ItemDelete`: reason Loot, as NF does.
- **Failures** answer with `ServerItemError` carrying the item guid. NF's
  InvalidPacketValueException cases are ignored and logged.
- **Persistence.** Each packet loads the character's items, runs the logic on a model,
  and writes the difference in one transaction (`BezgelorDb.Inventory.apply_changes/1`).
- **Equipment changes** call `Zone.Instance.refresh_equipment/2`, which runs
  `BezgelorWorld.EquipmentRefresh`:
  - recomputes the player's properties (the ItemInfo port) and default attack, so
    unequipping the weapon switches to the punch;
  - sends `ServerEntityVisualUpdate` with the full visual set (body plus gear) to
    everyone in the zone, the player included, as NF `SetVisualEmit` does.

### Vendors
- **Data.**
  - **Stock.** NF reads vendor stock from its world database. The only published rows
    are in `nexusforever/Obsolete/Database/Base/World.sql`: one vendor, entity 263029,
    which is creature 24491 "Supply Officer Mazzu" in world 870 at
    (-7663.98, -942.842, -683.979), with 4 categories and 24 items. The
    NexusForever.WorldDatabase repo used for the spawn import has no vendor rows.
    `tools/spawn_importer/nf_vendor_import.py` turns that dump into `entity_vendors.json`.
  - **Old files.** The older `npc_vendors.json` is a generated guess: it decides which
    creatures get the "has interaction" create flag. `vendor_inventories.json` holds the
    retail list of every vendor with an archived Jabbithole page (provenance `reference`) and
    a filtered list chosen by vendor type for the others (`guess`); both are offered
    (`Vendor.stock/1`, issue 213; `tools/vendor_inventory_generator.py`).
  - **Prices.** `Item2VendorPrice.json` holds Item2's explicit currency costs and
    `buyFromVendorStackCount`. `vendorMultiplier` was added to Item2Family and
    Item2Category.
- **Opening.** ClientEntityInteract event 0x31 sends `ServerVendorItemsUpdated` (NF
  `VendorInfo.Build`).
- **Purchase, sell and buyback** follow NF's handlers:
  - currency is checked and changed in the same transaction as the inventory, and each
    change is sent as `ServerCombatReward` (`Stat` = CurrencyType-1, `NewValue` = total);
  - selling deletes the item with reason Vendor and sends `ServerBuybackItemUpdated`;
  - buying back sends `ServerBuybackItemRemoved`.
- **Prices** follow NF ItemInfo:
  - buy price: Item2's explicit price, otherwise `floor(7.5 x PL^2 x quality x multipliers)`
    (GameFormula 1078);
  - sell price: explicit, otherwise the formula x 0.15 (GameFormula 1026);
  - credits are multiplied by `ceil(BuyPriceMultiplier)`.

## Deviations from NF (and why)
- **CanMoveItem has no `IsInventoryFull(destination)` check.** An empty destination
  always means there is a free slot. NF's check only ever rejected swaps and stack merges
  inside a full bag.
- **The displaced item must fit too.** When a swap would move it into an Equipped slot,
  it must fit that slot. NF doesn't check, so dropping a weapon onto a potion would put
  the potion in the weapon slot.
- **Bag-for-bag swaps** resize by the bag that ends up equipped. NF only checks the
  dragged bag's new slot.
- **ServerItemError.ErrorCode is u32.** NF writes it as a 64-bit enum, and the client
  oracle reads 32 bits.
- **Vendors are keyed by creature id.** Our spawns don't carry NF entity ids.
- **Purchases check room before charging.** NF charges, then fails with
  ItemInventoryFull and keeps the money. `Inventory.create` changes nothing unless all
  of the items fit.
- **Sell price.** We credit only the item's sell price. NF also adds
  `GetVendorSellAmount(0)` credits on top of an explicit price, which pays twice.
- **Partial stacks.** Selling part of a stack reduces the stack. NF deletes the whole
  item.
- **Buyback list lifetime.** It lives with the connection, in the process dictionary of
  the connection process. NF keeps it per character until the server restarts. Expiry is
  30 minutes, as in NF, but it is checked whenever the list is used rather than on a
  tick.
- **A full inventory on buyback** sends `ServerItemError ItemInventoryFull`. NF sends
  ServerGenericError, which bezgelor has no packet for yet.
- **ServerEntityVisualUpdate** is sent on every equipment change. NF sends it only when
  a visual slot changes; resending the same visuals is harmless.

## TODO
- `ServerEntityPropertiesUpdate` after an equip, which NF sends for changed properties.
  It is not sent because the player's ServerEntityCreate carries only BaseHealth
  (200+50 x level). Sending NF's full property values would change the client's maximum
  health while the server's stays the same. This belongs with player stats.
- Item use is built (docs/research/2026-10-16-item-use.md). Class, race and level requirements (NF has them
  commented out too). The bank (location 2) is built: see
  `docs/research/2026-10-11-services.md` (access gate, bag slots, purchase).
  Equipped capacity is now 31 (NF's 30 leaves BankBag9 out of range).
- ServerBuybackItems at login, which only matters once buyback survives a relog.
- Loot gold and quest money don't send ServerCombatReward yet (see `CurrencyManager`).
  `Inventory.add_item` callers (loot, quests) don't pass `max_stack`, so those stacks
  don't merge, and they send no ServerItemAdd.
- Account currencies (vendor ExtraCost type 3) aren't modelled, so those purchases are
  refused.
- Real vendor data for other NPCs: none is published. NF's live world DB vendors are
  not in any dump on this machine.

## Client test checklist (Warrior "Tester", tester@bezgelor.dev / test)

Setup:
1. Run `mix ecto.migrate`. It moves Tester's equipped items to EquippedItem indexes; a
   server without it shows gear in the wrong slots.
2. Give Tester money:
   `psql -h /tmp -p 5433 -U bezgelor bezgelor_dev -c "insert into character_currencies (character_id,gold,elder_gems,renown,prestige,glory,crafting_vouchers,war_coins,shade_silver,protostar_promissory_notes,inserted_at,updated_at) values (1,250000,0,0,0,0,0,0,0,0,now(),now()) on conflict (character_id) do update set gold=250000;"`
3. Restart the server.

Steps, with the expected result for each:
1. **Log in (Northern Wilds).**
   - The character sheet shows the sword in the primary weapon slot, the shield in the
     shield slot, and armor in its slots.
   - Credits read 25g 0s 0c (250000 copper).
   - The bag shows 16 empty slots.
   - No "item" errors appear in the server log.
2. **Unequip the sword:** drag it from the character sheet into an empty bag slot.
   - The sword appears in that bag slot and the weapon is gone from your model.
   - Left-click attacks punch instead of Sword Strike.
3. **Re-equip the sword:** drag it back to the weapon slot, or right-click it.
   - It shows on the sheet and the model, and Sword Strike returns.
4. **Move it inside the bag:** drag the sword to another bag slot. It moves.
5. **Try an invalid equip:** drag the shield onto the weapon slot. It stays put. Either
   the client refuses the drop itself, or the server answers with an error ("not valid
   for slot" or "You can't use that").
6. **Swap:**
   - Unequip the chest into bag slot 1 and the gloves into bag slot 2, then drag the
     gloves onto slot 1. The two exchange places.
   - With the chest in the bag, drag the equipped sword onto the chest. Nothing changes,
     because the chest doesn't fit the weapon slot.
7. **Destroy an item:** drag an item out of the bag and confirm. It disappears and stays
   gone after relog.
8. **Relog.** Everything is where you left it.
9. **Vendor.** The only NF vendor is Supply Officer Mazzu (creature 24491) in world 870.
   Get there with `/teleport 870 -7663.98 -942.842 -683.979`, then right-click Mazzu.
   - A vendor window opens with 4 categories and 24 items.
10. **Buy** the first item (13179). It costs 5s 25c (525 copper).
    - Credits drop by 525 and the item appears in the bag.
11. **Sell** it back by right-clicking it with the vendor open.
    - Credits rise by 78 and the item is listed on the buyback tab.
12. **Buy it back.** Credits drop by 78, the item returns to the bag, and the buyback
    entry disappears.
13. **Split a stack** (once you have a stackable item from loot): shift-drag it and enter
    an amount. Two stacks appear and the counts add up. Dragging one onto the other merges
    them.

If your model loses hair or skin after an equip change, the visual update is missing
the appearance visuals. Report it along with the server log.
