defmodule BezgelorProtocol.Packets.World.ClientLootTest do
  @moduledoc """
  Reader tests built from the client's pack functions (bit-packed, LSB first):
  ClientLootItem packs OwnerUnitId 32, LootUnitId 32, Request 1 (`value != 0`);
  ClientLootRollAction OwnerUnitId 32, LootUnitId 32, Action 2;
  ClientLootAssignMaster OwnerUnitId 32, LootUnitId 32, Identity (RealmId 14,
  Id 64); ClientLootVacuum packs nothing.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ClientLoot

  @owner 0x0100_0042
  @loot 0x0100_0101

  defp pack(fields) do
    fields
    |> Enum.reduce(PacketWriter.new(), fn {v, n}, w -> PacketWriter.write_bits(w, v, n) end)
    |> PacketWriter.to_binary()
  end

  test "ClientLootItem: walk-over/click (Request 0) and the BoP confirm (Request 1)" do
    assert {:ok, %{owner_unit_id: @owner, loot_unit_id: @loot, request: false}} =
             ClientLoot.read(:client_loot_item, pack([{@owner, 32}, {@loot, 32}, {0, 1}]))

    assert {:ok, %{request: true}} =
             ClientLoot.read(:client_loot_item, pack([{@owner, 32}, {@loot, 32}, {1, 1}]))

    # 65 bits: 9 bytes on the wire.
    assert byte_size(pack([{@owner, 32}, {@loot, 32}, {1, 1}])) == 9
  end

  test "ClientLootRollAction: need, greed, pass; 3 is refused" do
    for {action, id} <- [need: 0, greed: 1, pass: 2] do
      assert {:ok, %{owner_unit_id: @owner, loot_unit_id: @loot, action: ^action}} =
               ClientLoot.read(:client_loot_roll_action, pack([{@owner, 32}, {@loot, 32}, {id, 2}]))
    end

    assert {:error, {:invalid_roll_action, 3}} =
             ClientLoot.read(:client_loot_roll_action, pack([{@owner, 32}, {@loot, 32}, {3, 2}]))
  end

  test "ClientLootAssignMaster: the looter's identity" do
    payload = pack([{@owner, 32}, {@loot, 32}, {1, 14}, {0x1_2345_6789, 64}])
    assert byte_size(payload) == 18

    assert {:ok,
            %{owner_unit_id: @owner, loot_unit_id: @loot, realm_id: 1, character_id: 0x1_2345_6789}} =
             ClientLoot.read(:client_loot_assign_master, payload)
  end

  test "ClientLootVacuum has no payload" do
    assert {:ok, %{}} = ClientLoot.read(:client_loot_vacuum, <<>>)
  end

  test "cut-short messages and other opcodes are errors" do
    assert {:error, _} = ClientLoot.read(:client_loot_item, <<1, 2, 3, 4, 5>>)
    assert {:error, _} = ClientLoot.read(:client_loot_assign_master, pack([{@owner, 32}, {@loot, 32}]))
    assert {:error, {:not_a_loot_message, :client_duel_accept}} = ClientLoot.read(:client_duel_accept, <<>>)
  end
end
