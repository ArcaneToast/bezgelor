defmodule BezgelorWorld.Durability.Service do
  @moduledoc """
  Applies durability loss to a character's equipped items and tells the client:
  the database write (one transaction, `BezgelorDb.Inventory.set_durabilities/1`)
  and a ServerItemDurabilityUpdate per changed item, plus the combat log line
  of a death ("Your equipped items suffer a minor durability loss").

  Called by `BezgelorWorld.Zone.ServiceHooks` outside the zone process (the
  database work stays out of the zone tick). Logs with the `[Durability]` tag
  and emits `[:bezgelor, :durability, :lost]` telemetry (`items`, `percent`,
  `reason`).
  """

  alias BezgelorDb.Inventory, as: Db
  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.{ServerCombatLog, ServerItemDurabilityUpdate}
  alias BezgelorWorld.Durability
  alias BezgelorWorld.Durability.Wear

  require Logger

  # EquippedItem.WeaponPrimary
  @weapon_slot 16

  @type result :: %{changes: [tuple()], packets: [struct()], broken_changed?: boolean()}

  @doc """
  Every equipped durable item loses `percent` (the death penalty by default).
  Returns what changed and the packets for the client, or `{:ok, empty}` when
  nothing could lose any.
  """
  @spec death(integer(), non_neg_integer()) :: {:ok, result()} | {:error, term()}
  def death(character_id, percent \\ Durability.death_loss()) do
    items = Db.get_items(character_id, :equipped)
    apply_loss(character_id, Durability.lose(items, percent), :death, percent)
  end

  @doc """
  Wear: the weapon (equipped slot #{@weapon_slot}) or armor piece number `n`
  loses 1%. See `BezgelorWorld.Durability.Wear`.
  """
  @spec wear(integer(), Wear.loss()) :: {:ok, result()} | {:error, term()}
  def wear(character_id, :weapon) do
    items = Db.get_items(character_id, :equipped)

    weapon =
      Enum.find(items, &(&1.slot == @weapon_slot and Durability.durable?(&1.item_id)))

    apply_loss(character_id, Durability.lose(List.wrap(weapon), 1), :wear, 1)
  end

  def wear(character_id, {:armor, n}) do
    armor =
      character_id
      |> Db.get_items(:equipped)
      |> Enum.filter(&(Durability.family(&1.item_id) == Durability.family_armor()))
      |> Enum.sort_by(& &1.slot)

    piece = Wear.pick(armor, n)
    apply_loss(character_id, Durability.lose(List.wrap(piece), 1), :wear, 1)
  end

  defp apply_loss(_character_id, [], _reason, _percent) do
    {:ok, %{changes: [], packets: [], broken_changed?: false}}
  end

  defp apply_loss(character_id, changes, reason, percent) do
    pairs = for {item, _old, new} <- changes, do: {item.id, new}

    case Db.set_durabilities(pairs) do
      {:ok, _} ->
        Logger.info(
          "[Durability] character #{character_id}: #{length(changes)} item(s) lost " <>
            "#{percent}% (#{reason})"
        )

        :telemetry.execute(
          [:bezgelor, :durability, :lost],
          %{items: length(changes), percent: percent},
          %{character_id: character_id, reason: reason}
        )

        packets = for {item, _old, new} <- changes, do: update_packet(item.id, new)

        {:ok,
         %{
           changes: changes,
           packets: packets,
           broken_changed?: Enum.any?(changes, fn {_i, old, new} -> old > 0 and new == 0 end)
         }}

      {:error, reason} = error ->
        Logger.warning(
          "[Durability] character #{character_id}: could not save: #{inspect(reason)}"
        )

        error
    end
  end

  @doc "The ServerItemDurabilityUpdate for an item at a durability percent."
  @spec update_packet(integer(), number()) :: ServerItemDurabilityUpdate.t()
  def update_packet(item_guid, percent),
    do: %ServerItemDurabilityUpdate{
      item_guid: item_guid,
      durability: Durability.fraction(percent)
    }

  @doc "The combat log entry of a death's durability loss (CombatLogDurabilityLoss)."
  @spec death_log(non_neg_integer(), number()) :: ServerCombatLog.t()
  def death_log(unit_id, percent),
    do: %ServerCombatLog{entry: {:durability_loss, %{unit_id: unit_id, amount: percent / 100}}}

  @doc "Encode packet structs as `{opcode, payload}`."
  def encode(packets) do
    for %module{} = packet <- packets do
      {:ok, writer} = module.write(packet, PacketWriter.new())
      {module.opcode(), PacketWriter.to_binary(writer)}
    end
  end
end
