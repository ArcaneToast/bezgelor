defmodule BezgelorProtocol.ClientOracle.TaxiPacketsTest do
  @moduledoc "Flight-path taxi packets, checked against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.{ClientOracle, PacketReader, PacketWriter, TaxiFlight}

  alias BezgelorProtocol.Packets.World.{
    ClientPurchaseFlightPath,
    ServerFlightPathAdd,
    ServerFlightPathClear,
    ServerFlightPathUpdate,
    ServerInteractionChange
  }

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  describe "ServerFlightPathUpdate (0x0188)" do
    test "an empty set is a zero count" do
      payload = ClientOracle.encode(ServerFlightPathUpdate, %ServerFlightPathUpdate{nodes: []})
      assert payload == <<0, 0, 0, 0>>
      assert {:ok, %{consumed_bits: 32}} = ClientOracle.unpack(:server_flight_path_update, payload)
      assert :ok = ClientOracle.accepts?(:server_flight_path_update, payload)
    end

    test "count then one uint32 per node" do
      payload =
        ClientOracle.encode(ServerFlightPathUpdate, %ServerFlightPathUpdate{nodes: [5, 80, 6]})

      assert byte_size(payload) == 16
      assert {:ok, %{consumed_bits: 128}} = ClientOracle.unpack(:server_flight_path_update, payload)
      assert :ok = ClientOracle.accepts?(:server_flight_path_update, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_flight_path_update, cut(payload))
    end
  end

  test "ServerFlightPathAdd (0x0186) is a 14-bit TaxiNode id" do
    payload = ClientOracle.encode(ServerFlightPathAdd, %ServerFlightPathAdd{taxi_node: 0x3FFF})
    assert byte_size(payload) == 2
    assert {:ok, %{consumed_bits: 14}} = ClientOracle.unpack(:server_flight_path_add, payload)
    assert :ok = ClientOracle.accepts?(:server_flight_path_add, payload)
    assert {:error, _} = ClientOracle.accepts?(:server_flight_path_add, cut(payload))
  end

  test "ServerFlightPathClear (0x0187) has no fields" do
    payload = ClientOracle.encode(ServerFlightPathClear, %ServerFlightPathClear{})
    assert payload == <<>>
    assert {:ok, %{consumed_bits: 0}} = ClientOracle.unpack(:server_flight_path_clear, payload)
  end

  test "ServerInteractionChange (0x0237) is a uint32 unit id" do
    payload =
      ClientOracle.encode(ServerInteractionChange, %ServerInteractionChange{unit_id: 0x0100_0042})

    assert payload == <<0x42, 0x00, 0x00, 0x01>>
    assert :ok = ClientOracle.accepts?(:server_interaction_change, payload)
    assert {:error, _} = ClientOracle.accepts?(:server_interaction_change, cut(payload))
  end

  describe "ServerEntityCommand (0x0638) for a taxi flight (BezgelorProtocol.TaxiFlight)" do
    setup do
      nodes =
        for i <- 0..4,
            do: %{position: {4200.0 + i * 10, -1020.0, -4010.0 - i * 10}, delay: 0.0, frame_time: 0.0}

      {:ok, spline} = BezgelorCore.Spline.new(10458, nodes, 1, 0, 30.0)
      {:ok, spline: spline}
    end

    test "a hop: flying state, defaults, SetPositionSpline", %{spline: spline} do
      payload =
        BezgelorProtocol.CreatureMovement.encode(0x2000_0001, TaxiFlight.hop_commands(spline))

      assert :ok = ClientOracle.accepts?(:server_entity_command, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_entity_command, cut(payload))
    end

    test "the landing: default state, SetPosition" do
      payload =
        BezgelorProtocol.CreatureMovement.encode(
          0x2000_0001,
          TaxiFlight.landing_commands({3801.665, -998.535, -4550.24})
        )

      assert :ok = ClientOracle.accepts?(:server_entity_command, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_entity_command, cut(payload))
    end
  end

  describe "ClientPurchaseFlightPath (0x00FF), as the client's pack function writes it" do
    # Pack 0x140089490: uint32 count, then the TaxiRoute ids as raw
    # little-endian uint32s continuing the bit stream (0x1403360d0).
    defp client_bytes(routes) do
      Enum.reduce(routes, PacketWriter.new() |> PacketWriter.write_bits(length(routes), 32), fn id, w ->
        PacketWriter.write_bits(w, id, 32)
      end)
      |> PacketWriter.to_binary()
    end

    test "a two-hop route" do
      payload = client_bytes([114, 113])
      assert payload == <<2, 0, 0, 0, 114, 0, 0, 0, 113, 0, 0, 0>>

      assert {:ok, %ClientPurchaseFlightPath{routes: [114, 113]}, _} =
               ClientPurchaseFlightPath.read(PacketReader.new(payload))
    end

    test "a single hop" do
      assert {:ok, %ClientPurchaseFlightPath{routes: [7]}, _} =
               ClientPurchaseFlightPath.read(PacketReader.new(client_bytes([7])))
    end

    test "a truncated message is an error" do
      payload = client_bytes([114, 113])

      assert {:error, _} =
               ClientPurchaseFlightPath.read(PacketReader.new(binary_part(payload, 0, 10)))
    end

    test "an absurd count is refused" do
      assert {:error, {:too_many_routes, _}} =
               ClientPurchaseFlightPath.read(PacketReader.new(<<0xFF, 0xFF, 0xFF, 0x7F>>))
    end
  end
end
