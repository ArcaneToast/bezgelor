defmodule BezgelorProtocol.ClientOracle.AdminPacketsTest do
  @moduledoc "Packets the admin portal sends to players, checked against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World.ServerRealmBroadcast

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  describe "ServerRealmBroadcast (0x03E1)" do
    test "every tier" do
      for tier <- ServerRealmBroadcast.tiers() do
        payload =
          ClientOracle.encode(
            ServerRealmBroadcast,
            ServerRealmBroadcast.new(tier, "Server restart in 10 minutes.")
          )

        assert :ok = ClientOracle.accepts?(:server_realm_broadcast, payload)
        assert {:error, _} = ClientOracle.accepts?(:server_realm_broadcast, cut(payload))
      end
    end

    test "a long message (extended string length)" do
      payload =
        ClientOracle.encode(
          ServerRealmBroadcast,
          ServerRealmBroadcast.new(:high, String.duplicate("x", 300))
        )

      assert :ok = ClientOracle.accepts?(:server_realm_broadcast, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_realm_broadcast, cut(payload))
    end
  end
end
