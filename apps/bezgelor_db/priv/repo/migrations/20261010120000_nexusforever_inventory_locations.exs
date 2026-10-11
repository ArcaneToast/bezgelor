defmodule BezgelorDb.Repo.Migrations.NexusforeverInventoryLocations do
  @moduledoc """
  Store inventory positions the way NexusForever (and the client) address them.

  * Equipped items: `slot` becomes the `EquippedItem` index (the client's bag
    index in the Equipped location, e.g. 16 WeaponPrimary) instead of the
    item's ItemSlot id (e.g. 20). The index is the lowest bit of the ItemSlot's
    `equippedSlotFlags` (ItemSlot.tbl); ItemSlot 47 (Bag) maps to Bag0 (17).
  * Bag items: NexusForever has one flat Inventory bag whose capacity is 16
    plus the size of each bag equipped in Equipped slots 17-20. Items in
    `bag_index` N > 0 move to `bag_index` 0 at their flat index.
  * Bags recorded only in the `bags` table become equipped bag items
    (EquippedItem 16 + bag_index), as NexusForever stores them.

  Both remaps go through negative slots first so the location unique index
  never sees a transient duplicate.
  """
  use Ecto.Migration

  # ItemSlot id => EquippedItem index (lowest set bit of equippedSlotFlags).
  @item_slot_to_equipped [
    {1, 0},
    {2, 1},
    {3, 2},
    {4, 3},
    {5, 4},
    {6, 5},
    {7, 6},
    {57, 7},
    {58, 8},
    {59, 9},
    {60, 10},
    {46, 11},
    {43, 15},
    {20, 16},
    {47, 17}
  ]

  def up do
    remap_equipped(@item_slot_to_equipped)

    execute("""
    INSERT INTO inventory_items
      (character_id, item_id, container_type, bag_index, slot, quantity, max_stack,
       durability, max_durability, bound, gem_ids, inserted_at, updated_at)
    SELECT b.character_id, b.item_id, 'equipped', 0, 16 + b.bag_index, 1, b.size,
           100, 100, false, '{}', NOW(), NOW()
    FROM bags b
    WHERE b.item_id IS NOT NULL AND b.bag_index BETWEEN 1 AND 4
      AND NOT EXISTS (
        SELECT 1 FROM inventory_items i
        WHERE i.character_id = b.character_id AND i.container_type = 'equipped'
          AND i.bag_index = 0 AND i.slot = 16 + b.bag_index)
    """)

    execute("""
    UPDATE inventory_items i
    SET slot = -1 - (i.slot + COALESCE((
          SELECT SUM(b.size) FROM bags b
          WHERE b.character_id = i.character_id AND b.bag_index < i.bag_index), 0)),
        bag_index = 0
    WHERE i.container_type = 'bag' AND i.bag_index > 0
    """)

    execute("UPDATE inventory_items SET slot = -1 - slot WHERE slot < 0")
  end

  def down do
    remap_equipped(
      Enum.map(@item_slot_to_equipped, fn {item_slot, index} -> {index, item_slot} end)
    )
  end

  defp remap_equipped(pairs) do
    cases = Enum.map_join(pairs, " ", fn {from, to} -> "WHEN #{from} THEN #{-1 - to}" end)

    execute("""
    UPDATE inventory_items SET slot = CASE slot #{cases} ELSE slot END
    WHERE container_type = 'equipped'
    """)

    execute("UPDATE inventory_items SET slot = -1 - slot WHERE slot < 0")
  end
end
