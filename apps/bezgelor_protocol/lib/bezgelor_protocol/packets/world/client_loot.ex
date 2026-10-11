defmodule BezgelorProtocol.Packets.World.ClientLoot do
  @moduledoc """
  The loot family's client messages (layouts from the client's pack
  functions; senders from the decompiled client):

  | Message | Sent by | Payload |
  |---|---|---|
  | ClientLootItem 0x014F | walking within 2.0 x the player's radius (GameFormula 428) of a lootable cash pinata (FUN_140459330 → FUN_14039cff0); interacting with (clicking) a PinataLoot unit or a chest (FUN_14039d0f0), Request 0; the LootConfirm bind-on-pickup button (FUN_140516ae0), Request 1 | OwnerUnitId 32 (the owner the loot was notified with; for a chest the chest), LootUnitId 32, Request 1 |
  | ClientLootRollAction 0x015D | `GameLib.RollOnLoot(nLootId, bNeed)` (Need 0 / Greed 1), `GameLib.PassOnLoot(nLootId)` (Pass 2) | OwnerUnitId 32, LootUnitId 32, Action 2 |
  | ClientLootVacuum 0x01AD | the Vacuum key, when `GameLib.CanVacuum()`: alive and a lootable PinataLoot unit within 30 units (GameFormula 326) (FUN_140398400) | none |
  | ClientLootAssignMaster 0x00B5 | `GameLib.AssignMasterLoot(nLootId, unitLooter)` (MasterLoot) | OwnerUnitId 32, LootUnitId 32, the looter's Identity (RealmId 14, Id 64) |
  """

  alias BezgelorProtocol.PacketReader

  @actions %{0 => :need, 1 => :greed, 2 => :pass}

  @doc "Read a loot message: `{:ok, map}` or `{:error, reason}`."
  @spec read(atom(), binary()) :: {:ok, map()} | {:error, term()}
  def read(:client_loot_vacuum, _payload), do: {:ok, %{}}

  def read(:client_loot_item, payload) do
    with {:ok, [owner, loot, request]} <- bits(payload, [32, 32, 1]),
         do: {:ok, %{owner_unit_id: owner, loot_unit_id: loot, request: request == 1}}
  end

  def read(:client_loot_roll_action, payload) do
    with {:ok, [owner, loot, action]} <- bits(payload, [32, 32, 2]) do
      case Map.fetch(@actions, action) do
        {:ok, a} -> {:ok, %{owner_unit_id: owner, loot_unit_id: loot, action: a}}
        :error -> {:error, {:invalid_roll_action, action}}
      end
    end
  end

  def read(:client_loot_assign_master, payload) do
    with {:ok, [owner, loot, realm, character]} <- bits(payload, [32, 32, 14, 64]),
         do:
           {:ok,
            %{owner_unit_id: owner, loot_unit_id: loot, realm_id: realm, character_id: character}}
  end

  def read(opcode, _payload), do: {:error, {:not_a_loot_message, opcode}}

  defp bits(payload, widths) do
    Enum.reduce_while(widths, {:ok, [], PacketReader.new(payload)}, fn n, {:ok, acc, r} ->
      case PacketReader.read_bits(r, n) do
        {:ok, v, r} -> {:cont, {:ok, [v | acc], r}}
        {:error, reason} -> {:halt, {:error, reason}}
      end
    end)
    |> case do
      {:ok, acc, _r} -> {:ok, Enum.reverse(acc)}
      error -> error
    end
  end
end
