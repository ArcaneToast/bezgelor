defmodule BezgelorProtocol.ClientOracle.InventoryPacketsTest do
  @moduledoc "Inventory, equipment and vendor packets, checked against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle

  alias BezgelorProtocol.Packets.World.{
    ServerItemAdd,
    ServerPlayerCreate
  }

  # Tester's starting Warrior gear at EquippedItem indexes, plus a stack in the
  # flat Inventory at index 17 (past the 16 default slots, i.e. in a bag).
  @inventory [
    %{
      guid: 2,
      item_id: 81359,
      location: :equipped,
      bag_index: 0,
      stack_count: 1,
      durability: 100
    },
    %{
      guid: 5,
      item_id: 81346,
      location: :equipped,
      bag_index: 16,
      stack_count: 1,
      durability: 100
    },
    %{
      guid: 4,
      item_id: 8534,
      location: :equipped,
      bag_index: 15,
      stack_count: 1,
      durability: 100
    },
    %{guid: 9, item_id: 33270, location: :bag, bag_index: 17, stack_count: 20, durability: 100}
  ]

  defp truncated(payload), do: binary_part(payload, 0, byte_size(payload) - 4)

  describe "ServerPlayerCreate (0x025E)" do
    test "with equipped and bag items and money" do
      packet = %ServerPlayerCreate{
        inventory: @inventory,
        money: %{1 => 123_456, 2 => 7, 7 => 0xFFFF_FFFF_FF},
        xp: 1050,
        faction_id: 167
      }

      payload = ClientOracle.encode(ServerPlayerCreate, packet)
      assert :ok = ClientOracle.accepts?(:server_player_create, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_player_create, truncated(payload))
    end
  end

  describe "ServerItemAdd (0x0111)" do
    test "a stored item with reason NoReason" do
      payload =
        ClientOracle.encode(
          ServerItemAdd,
          struct(ServerItemAdd, Map.put(hd(@inventory), :reason, :no_reason))
        )

      assert :ok = ClientOracle.accepts?(:server_item_add, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_item_add, truncated(payload))
    end
  end
end
