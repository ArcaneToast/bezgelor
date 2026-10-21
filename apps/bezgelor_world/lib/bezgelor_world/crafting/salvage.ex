defmodule BezgelorWorld.Crafting.Salvage do
  @moduledoc """
  Salvage: breaking an item into crafting materials. NexusForever has only the
  table models. What the client's data gives (reference):

    * **What can be salvaged**: the `Salvage` table lists 30 Item2Types (the
      armour slots of the three armour weights, pistols, psyblades, claws,
      greatswords, heavy guns, resonators, energy shields, weapon attachments,
      support systems, implants and decor) at power levels 5 to 120 (every
      level to 50, then the content levels); `SalvageException` names about
      1,100 single items (junk, supply bags, heirloom kits).
    * **The crit chance**: `ItemQuality.salvageCritChance` (5% for good items
      and better); the Lua inventory marks items with `CanSalvage` /
      `CanAutoSalvage` and asks the server, which answers with a
      ServerItemDelete (item update reason Salvage, 5) and the loot.

  No table says what a salvage gives, so the yield is **designed** from the
  materials the client's supply satchel holds (`docs/design/designed-values.md`,
  "Salvage"):

  | Item | Material family (primary / secondary / rare of the tier) |
  |---|---|
  | heavy armour, weapons, shields, weapon attachments | ore: chunk / crystal / gem (Mining) |
  | medium armour | leather: leather / pelt / bone |
  | light armour | cloth: cloth / cloth / cloth (the tier's three) |
  | support systems, implants | Omni-Plasm / Eldan part / relic (Relic Hunter) |
  | decor | wood (Survivalist) |
  | exceptions | by their type when it has a family, else ore |

  The tier of the material follows the item's power level through the
  Weaponsmith's `TradeskillTier.itemLevelMin` (levels 20, 30, 40, 50 start tiers
  2 to 5; there are no sixth-tier materials, so higher levels give the fifth).
  Primary: 1 or 2, plus 1 for excellent items and better; secondary 30%, rare
  5%, 1 each; a crit (the quality's chance) doubles every count.

  Salvaging is one atomic order like a craft: the item (one of a stack) goes,
  the materials arrive in the supply satchel while it has room and in the bags
  after, and nothing changes if the bags have no room for the rest.
  """

  alias BezgelorData.Store
  alias BezgelorData.Tradeskills, as: Data
  alias BezgelorDb.Repo
  alias BezgelorDb.Tradeskills, as: Db
  alias BezgelorWorld.{EconomyEvents, Inventory, SupplySatchel}
  alias BezgelorWorld.Harvest.Yields
  alias Bezgelor.Events

  require Logger

  @inventory 1

  @light_armor 1..6
  @medium_armor 8..13
  @heavy_armor 15..20
  @support_types [299, 301]
  @decor 155

  @leather %{
    1 => {81_824, 81_825, 81_826},
    2 => {81_833, 81_834, 81_835},
    3 => {81_842, 81_843, 81_844},
    4 => {81_851, 81_852, 81_853},
    5 => {81_860, 81_861, 81_862}
  }
  @cloth %{
    1 => {81_827, 81_828, 81_829},
    2 => {81_836, 81_837, 81_838},
    3 => {81_845, 81_846, 81_847},
    4 => {81_854, 81_855, 81_856},
    5 => {81_863, 81_864, 81_865}
  }

  @secondary_chance 0.30
  @rare_chance 0.05
  @excellent 4

  # -- pure: what an item gives ----------------------------------------------------------

  @doc "The material family of an item type: `:ore`, `:leather`, `:cloth`, `:omni` or `:wood`."
  @spec family(non_neg_integer()) :: :ore | :leather | :cloth | :omni | :wood
  def family(type_id) do
    cond do
      type_id in @light_armor -> :cloth
      type_id in @medium_armor -> :leather
      type_id in @heavy_armor -> :ore
      type_id in @support_types -> :omni
      type_id == @decor -> :wood
      true -> :ore
    end
  end

  @doc """
  The material tier (1-5) of a power level: tier k starts at the Weaponsmith's
  `itemLevelMin` of its k-th tier (reference), capped at 5.
  """
  @spec tier_for_level(non_neg_integer()) :: 1..5
  def tier_for_level(level) do
    2..5 |> Enum.count(fn k -> match?(%{itemLevelMin: min} when min <= level, Data.tier(Data.id(:weaponsmith), k)) end) |> Kernel.+(1)
  end

  @doc "The `{primary, secondary, rare}` item ids of a family at a tier."
  @spec materials(atom(), 1..5) :: {non_neg_integer(), non_neg_integer() | nil, non_neg_integer() | nil}
  def materials(:leather, tier), do: Map.fetch!(@leather, tier)
  def materials(:cloth, tier), do: Map.fetch!(@cloth, tier)

  def materials(family, tier) do
    tradeskill = %{ore: 13, omni: 18, wood: 15}[family]
    {p, s, r, _range} = Yields.table(%{tradeskill_id: tradeskill, tier: tier})
    {p, s, r}
  end

  @doc """
  Roll the yield of salvaging an item: `[{item_id, count}]`. `item` is
  `%{type_id, power_level, quality_id}`; `rand` returns a float in [0, 1).
  """
  @spec roll(map(), (-> float())) :: [{non_neg_integer(), pos_integer()}]
  def roll(%{type_id: type, power_level: level, quality_id: quality}, rand \\ &:rand.uniform/0) do
    {primary, secondary, rare} = type |> family() |> materials(tier_for_level(level))
    crit = crit_chance(quality)
    multiplier = if rand.() < crit, do: 2, else: 1

    count = 1 + trunc(rand.() * 2) + if(quality >= @excellent, do: 1, else: 0)

    [
      {primary, count * multiplier},
      if(secondary && rand.() < @secondary_chance, do: {secondary, multiplier}),
      if(rare && rand.() < @rare_chance, do: {rare, multiplier})
    ]
    |> Enum.reject(&is_nil/1)
  end

  @doc "The quality's salvage crit chance (ItemQuality.salvageCritChance)."
  @spec crit_chance(non_neg_integer()) :: float()
  def crit_chance(quality) do
    case Data.item_quality(quality) do
      %{salvageCritChance: chance} -> chance / 1
      _ -> 0.0
    end
  end

  @doc "Can the item be salvaged (the client's `CanSalvage`)? `item` is an Item2 row."
  @spec salvageable?(map()) :: boolean()
  def salvageable?(%{id: id, type_id: type, power_level: level}), do: Data.salvageable?(id, type, level || 0)
  def salvageable?(_), do: false

  # -- the order --------------------------------------------------------------------------

  @doc """
  Salvage one item of the character's bags by its guid. `character` is
  `%{id, name}`; `opts[:rand]` replaces the random source. Returns `{:ok,
  packets, yield}` (the item's delete or stack update, the materials' item and
  satchel packets) or `{:error, reason}` (`:no_item`, `:not_in_bags`,
  `:not_salvageable`, `:item_inventory_full`).
  """
  @spec salvage(map(), term(), keyword()) :: {:ok, [struct()], [{non_neg_integer(), pos_integer()}]} | {:error, atom()}
  def salvage(%{id: cid} = character, guid, opts \\ []) do
    rand = Keyword.get(opts, :rand, &:rand.uniform/0)

    result =
      BezgelorDb.WriteBehind.transaction(cid, fn ->
        Db.lock_character!(cid)
        model = Inventory.load(cid)
        satchel = SupplySatchel.load(cid)

        with {:ok, item, info} <- find(model, guid),
             yield = roll(info, rand),
             model = remove_one(model, item),
             {:ok, model, satchel2} <- add_yield(model, satchel, yield),
             {:ok, packets} <- Inventory.commit(model, emit: false) do
          satchel_packets = SupplySatchel.save(cid, satchel, satchel2)
          %{model: model, satchel: satchel, satchel2: satchel2, packets: packets ++ satchel_packets, yield: yield, item: item, info: info}
        else
          {:error, reason} -> Repo.rollback(reason)
        end
      end)

    case result do
      {:ok, done} ->
        after_commit(character, done)
        {:ok, done.packets, done.yield}

      {:error, reason} ->
        Logger.warning("[Salvage] #{character[:name] || cid} can't salvage #{inspect(guid)}: #{reason}", character_id: cid)
        Events.emit(:craft_refused, %{character_id: cid, schematic_id: 0, reason: reason, kind: :salvage})
        {:error, reason}
    end
  end

  defp find(model, guid) do
    case Inventory.get_item_by_guid(model, guid) do
      nil ->
        {:error, :no_item}

      %{location: @inventory} = item ->
        info = item_row(item.item_id)
        if salvageable?(info), do: {:ok, item, info}, else: {:error, :not_salvageable}

      _ ->
        {:error, :not_in_bags}
    end
  end

  defp item_row(item_id) do
    case Store.get(:items, item_id) do
      {:ok, row} -> row |> Map.put(:quality_id, row.quality_id || 0) |> Map.put(:id, item_id)
      _ -> nil
    end
  end

  # One item of the stack goes (the whole item when it is alone).
  defp remove_one(model, %{quantity: q} = item) when q > 1, do: Inventory.set_stack_count(model, item, q - 1, :salvage)

  defp remove_one(model, item) do
    {:ok, model} = Inventory.delete(model, {item.location, item.index}, :salvage)
    model
  end

  # The materials go to the satchel while it has room, the rest to the bags.
  defp add_yield(model, satchel, yield) do
    Enum.reduce_while(yield, {:ok, model, satchel}, fn {item_id, count}, {:ok, model, satchel} ->
      {satchel2, _added, rest} = SupplySatchel.add(satchel, item_id, count)

      case if(rest > 0, do: Inventory.create(model, item_id, rest, :salvage), else: {:ok, model}) do
        {:ok, model} -> {:cont, {:ok, model, satchel2}}
        {:error, reason} -> {:halt, {:error, reason}}
      end
    end)
  end

  defp after_commit(%{id: cid} = character, done) do
    satchel_deltas = for {item_id, _} <- done.yield, material = SupplySatchel.material_id(item_id), diff = Map.get(done.satchel2, material, 0) - Map.get(done.satchel, material, 0), diff > 0, do: {item_id, diff}
    EconomyEvents.items(cid, merge(Inventory.item_deltas(done.model) ++ satchel_deltas), :salvage)

    Events.emit(:craft_salvaged, %{
      character_id: cid,
      item_id: done.item.item_id,
      type_id: done.info.type_id,
      power_level: done.info.power_level,
      yield: Enum.map(done.yield, fn {item, n} -> [item, n] end)
    })

    # Salvaged items count for the tradeskill achievements (types 33, 44, 77)
    BezgelorWorld.Progress.publish(cid, {:tradeskill_tiers, BezgelorWorld.Tradeskills.tiers(cid)})
    BezgelorWorld.Progress.publish(cid, {:salvage, done.item.item_id, 1})

    :telemetry.execute([:bezgelor, :craft, :salvaged], %{count: 1, materials: Enum.sum(Enum.map(done.yield, &elem(&1, 1)))}, %{type_id: done.info.type_id})

    Logger.info(
      "[Salvage] #{character[:name] || cid} salvaged item #{done.item.item_id} into " <>
        Enum.map_join(done.yield, ", ", fn {item, n} -> "#{n} x #{item}" end),
      character_id: cid
    )
  end

  defp merge(deltas) do
    deltas
    |> Enum.reduce(%{}, fn {item, n}, acc -> Map.update(acc, item, n, &(&1 + n)) end)
    |> Enum.reject(fn {_, n} -> n == 0 end)
  end
end
