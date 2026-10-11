defmodule BezgelorProtocol.ClientOracle.LootPacketsTest do
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World.ServerChannelUpdateLoot

  test "ServerChannelUpdateLoot" do
    payload =
      ClientOracle.encode(ServerChannelUpdateLoot, %ServerChannelUpdateLoot{currency_id: 1, amount: 11})

    assert :ok = ClientOracle.accepts?(:server_channel_update_loot, payload)

    assert {:error, _} =
             ClientOracle.accepts?(:server_channel_update_loot, binary_part(payload, 0, byte_size(payload) - 1))
  end
end
