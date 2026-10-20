defmodule BezgelorProtocol.ClientOracle.TaxiPacketsTest do
  @moduledoc "Flight-path taxi packets, checked against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.{ClientOracle, PacketReader, PacketWriter, TaxiFlight}

  alias BezgelorProtocol.Packets.World.{
    ClientPurchaseFlightPath,
    Server089B,
    ServerEntityCommand,
    ServerEntityCreate,
    ServerEntityDeathState,
    ServerEntityStandState,
    ServerFlightPathAdd,
    ServerFlightPathClear,
    ServerFlightPathUpdate,
    ServerInteractionChange,
    ServerTaxiLanding,
    ServerVehiclePassengerAdd
  }

  @player 0x2000_0001
  @taxi 0x6000_0007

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

    test "the climb, a join between hops and the descent: flying state, facing, SetPositionPath",
         %{spline: spline} do
      flight = %{
        splines: [spline, spline],
        pad: {4203.1, -1044.3, -4006.7},
        destination: %{position: {4245.0, -1040.0, -4052.0}}
      }

      assert [%{kind: :hold}, climb, _, join, _, descent] = TaxiFlight.legs(flight, 2_000)
      assert %{kind: :path, rotation: {_, _, _}, landing: false} = climb
      assert %{kind: :path, rotation: nil, landing: false} = join
      assert %{kind: :path, rotation: {_, _, _}, landing: true} = descent

      for leg <- [climb, join, descent] do
        payload =
          BezgelorProtocol.CreatureMovement.encode(0x2000_0001, TaxiFlight.path_commands(leg))

        assert :ok = ClientOracle.accepts?(:server_entity_command, payload)
        assert {:error, _} = ClientOracle.accepts?(:server_entity_command, cut(payload))
      end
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

  describe "the taxi vehicle (BezgelorWorld.Zone.TaxiVehicle)" do
    # The world taxi: Creature2 37280, UnitVehicle 335, display 27805, faction 219.
    defp taxi(opts) do
      ServerEntityCreate.taxi(%{
        guid: @taxi,
        creature_id: 37280,
        vehicle_id: 335,
        display_info: 27805,
        faction: 219,
        position: {4203.1, -1044.3, -4006.7},
        rotation: {1.2, 0.0, 0.0},
        passengers: Keyword.get(opts, :passengers, []),
        create_flags: Keyword.get(opts, :create_flags, 0x01)
      })
    end

    defp whole(opcode, payload) do
      assert :ok = ClientOracle.accepts?(opcode, payload)
      assert {:error, _} = ClientOracle.accepts?(opcode, cut(payload))
      # Every bit is read: the layout ends where ours does.
      assert {:ok, %{consumed_bits: bits}} = ClientOracle.unpack(opcode, payload)
      assert bits > byte_size(payload) * 8 - 8
    end

    test "ServerEntityCreate, entity type 9 with the Vehicle model (no owner)" do
      payload = ClientOracle.encode(ServerEntityCreate, taxi([]))
      # Guid, entity type 9 (6 bits), CreatureId 37280 (18 bits), UnitVehicleId 335 (14 bits).
      <<guid::little-32, rest::bitstring>> = payload
      assert guid == @taxi
      reader = BezgelorProtocol.PacketReader.new(rest)
      {:ok, 9, reader} = BezgelorProtocol.PacketReader.read_bits(reader, 6)
      {:ok, 37280, reader} = BezgelorProtocol.PacketReader.read_bits(reader, 18)
      {:ok, 335, _} = BezgelorProtocol.PacketReader.read_bits(reader, 14)
      whole(:server_entity_create, payload)
    end

    test "ServerEntityCreate with its passenger, as a later viewer sees it" do
      passengers = [%{seat_type: 1, seat_position: 0, unit_id: @player}]

      whole(
        :server_entity_create,
        ClientOracle.encode(ServerEntityCreate, taxi(passengers: passengers, create_flags: 0x02))
      )
    end

    test "Server089B and ServerVehiclePassengerAdd: the player in the passenger seat (1, 0)" do
      whole(
        :server089b,
        ClientOracle.encode(Server089B, %Server089B{
          self: @player,
          vehicle: @taxi,
          seat_type: 1,
          seat_position: 0
        })
      )

      whole(
        :server_vehicle_passenger_add,
        ClientOracle.encode(ServerVehiclePassengerAdd, %ServerVehiclePassengerAdd{
          self: @taxi,
          seat_type: 1,
          seat_position: 0,
          unit_id: @player
        })
      )
    end

    test "the vehicle's hop: flying state, defaults, SetPositionSpline" do
      nodes =
        for i <- 0..4,
            do: %{
              position: {4200.0 + i * 10, -1020.0, -4010.0 - i * 10},
              delay: 0.0,
              frame_time: 0.0
            }

      {:ok, spline} = BezgelorCore.Spline.new(10458, nodes, 1, 0, 30.0)
      payload = BezgelorProtocol.CreatureMovement.encode(@taxi, TaxiFlight.hop_commands(spline))
      assert :ok = ClientOracle.accepts?(:server_entity_command, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_entity_command, cut(payload))
    end

    test "the passenger leaving: off the platform, at the destination" do
      packet = %ServerEntityCommand{
        guid: @player,
        time: 123_456,
        time_reset: false,
        server_controlled: true,
        commands: TaxiFlight.off_vehicle_commands({3801.665, -998.535, -4550.24}, {0.5, 0.0, 0.0})
      }

      payload = ClientOracle.encode(ServerEntityCommand, packet)
      assert :ok = ClientOracle.accepts?(:server_entity_command, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_entity_command, cut(payload))
    end

    test "the taxi's StandState: State1 (4) takes off, State0 (3) lands" do
      for {stand_state, field} <- [{4, "04000000"}, {3, "03000000"}] do
        payload =
          ClientOracle.encode(ServerEntityStandState, %ServerEntityStandState{
            unit_id: @taxi,
            stand_state: stand_state
          })

        whole(:server_entity_stand_state, payload)
        # The handler (0x14045bf30) takes the unit at +0 and the stand state at +4.
        {:ok, %{struct: struct}} = ClientOracle.unpack(:server_entity_stand_state, payload)
        assert String.contains?(String.upcase(struct), "07000060" <> field)
      end
    end

    test "the taxi's exit: ServerEntityDeathState, dead" do
      payload =
        ClientOracle.encode(ServerEntityDeathState, %ServerEntityDeathState{
          unit_id: @taxi,
          dead: true
        })

      assert :ok = ClientOracle.accepts?(:server_entity_death_state, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_entity_death_state, cut(payload))
    end

    test "ServerEntityCreate on the ground and flying (StandState stat)" do
      for stand_state <- [3, 4] do
        packet = %{taxi([]) | stats: List.keyreplace(taxi([]).stats, 12, 0, {12, 2, stand_state})}
        assert {12, 2, _} = List.keyfind(taxi([]).stats, 12, 0)
        whole(:server_entity_create, ClientOracle.encode(ServerEntityCreate, packet))
      end
    end

    test "ServerTaxiLanding (0x083A) has no fields" do
      payload = ClientOracle.encode(ServerTaxiLanding, %ServerTaxiLanding{})
      assert payload == <<>>
      assert {:ok, %{consumed_bits: 0}} = ClientOracle.unpack(:server_taxi_landing, payload)
      assert :ok = ClientOracle.accepts?(:server_taxi_landing, payload)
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
