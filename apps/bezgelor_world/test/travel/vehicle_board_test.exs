defmodule BezgelorWorld.Travel.VehicleBoardTest do
  @moduledoc """
  bez-c57: "Pack Your Bags" (4767) asks to "Jump into the Stinger at Kriton's Command Post"
  (QuestObjective 6972, SucceedCSI on the Exile Stinger 20169). The Stinger has no activate
  spell and no prompt: the client boards it through its "Vehicle" activation, which it offers
  only for a unit created as a vehicle (EntityType 3 or 9 with its UnitVehicle), and which
  sends ClientVehicleBoard (0x01B0). Until bez-ie6 walking past it counted; now boarding does
  (`BezgelorWorld.Zone.VehicleSeats`).

  The Stinger is a Taxi (EntityType 9), and the client never sends its exit,
  ClientVehicleDisembark (0x01AF), from a Taxi (0x14039e400 returns for one): seated as its
  pilot with its own movement, the owner walked off while the client kept the camera on the
  Stinger. The server now seats a Taxi's rider as its passenger, without movement control,
  and sets them down when the ride is over.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorProtocol.{PacketReader, PacketWriter}

  alias BezgelorProtocol.Packets.World.{
    ClientVehicleBoard,
    ServerEntityCreate,
    ServerMovementControl,
    ServerVehiclePassengerAdd,
    ServerVehiclePassengerRemove
  }

  alias BezgelorWorld.Quest.{MemoryStore, ObjectiveRules}
  alias BezgelorWorld.Zone.VehicleSeats

  @quest 4767
  @stinger 20_169
  # The Stinger's designed spawn: the objective's marker (WorldLocation2 14423) in Galeras.
  @stinger_at {4619.56, -846.473, -2291.065}

  describe "which units are vehicles" do
    test "the Stinger and the other 1-15 vehicle quest units" do
      assert %{entity_type: 9, unit_vehicle_id: 288, seats: %{0 => 1, 1 => 1, 2 => 0}} =
               VehicleSeats.vehicle(@stinger)

      # The Fire Suppressor (6673), the Hoverbikes (6997, 7055), the Greenbough Guardian (6805).
      for creature_id <- [30_875, 34_026, 34_027, 31_734],
          do: assert(VehicleSeats.vehicle(creature_id), "#{creature_id}")

      # A mount's creature is a Mount (7), not a world vehicle; a plain unit has no UnitVehicle.
      refute VehicleSeats.vehicle(26_217)
      refute ObjectiveRules.inert_scenery?(@stinger)
    end

    test "a vehicle spawn is created with the Vehicle model; others keep theirs" do
      marked = VehicleSeats.mark(%{entity_type: 0, creature_id: @stinger}, @stinger)
      assert %{entity_type: 9, unit_vehicle_id: 288} = marked
      assert VehicleSeats.vehicle_spawn?(marked)

      # A spawn naming its own entity type keeps it.
      assert %{entity_type: 10} = VehicleSeats.mark(%{entity_type: 10}, @stinger)
      refute VehicleSeats.vehicle_spawn?(%{entity_type: 0})
    end

    test "seats: the type asked for, or with 3 the first free one, passenger first in a Taxi" do
      vehicle = VehicleSeats.vehicle(@stinger)
      assert VehicleSeats.taxi?(vehicle)
      assert {1, 0} = VehicleSeats.seat(vehicle, [], 3)

      assert {0, 0} =
               VehicleSeats.seat(vehicle, [%{seat_type: 1, seat_position: 0, unit_id: 1}], 3)

      full = [
        %{seat_type: 0, seat_position: 0, unit_id: 1},
        %{seat_type: 1, seat_position: 0, unit_id: 2}
      ]

      assert VehicleSeats.seat(vehicle, full, 3) == nil
      assert VehicleSeats.seat(vehicle, [], 2) == nil
      assert {0, 0} = VehicleSeats.seat(vehicle, [], 0)
      assert {1, 0} = VehicleSeats.seat(vehicle, [], 1, 4)
    end

    test "other seat layouts: a passenger-only Taxi, and a Vehicle whose rider drives" do
      # The Fire Suppressor (6673): a Taxi with one passenger seat and no pilot.
      suppressor = VehicleSeats.vehicle(30_875)
      assert %{entity_type: 9, seats: %{0 => 0, 1 => 1, 2 => 0}} = suppressor
      assert {1, 0} = VehicleSeats.seat(suppressor, [], 3)

      # The Stolen Hoverbike (3617): a Vehicle (EntityType 3) with one pilot seat. Its client
      # sends ClientVehicleDisembark, so the server doesn't end its ride.
      hoverbike = VehicleSeats.vehicle(12_046)
      assert %{entity_type: 3, seats: %{0 => 1, 1 => 0, 2 => 0}} = hoverbike
      refute VehicleSeats.taxi?(hoverbike)
      assert {0, 0} = VehicleSeats.seat(hoverbike, [], 3)
      assert VehicleSeats.seat(hoverbike, [], 1) == nil

      # A Vehicle with both: pilot first, the client's own order.
      assert {0, 0} = VehicleSeats.seat(%{hoverbike | seats: %{0 => 1, 1 => 1, 2 => 0}}, [], 3)

      # Only a Taxi's boarding takes the rider's movement control.
      assert [{:player, %BezgelorProtocol.Packets.World.ServerMovementControlRemove{}} | _] =
               VehicleSeats.board(suppressor, 0x4000_0001, 0x2000_0001, {1, 0})

      refute Enum.any?(
               VehicleSeats.board(hoverbike, 0x4000_0001, 0x2000_0001, {0, 0}),
               &match?({_, %BezgelorProtocol.Packets.World.ServerMovementControlRemove{}}, &1)
             )
    end
  end

  describe "ClientVehicleBoard (0x01B0), as the client's pack function writes it" do
    # Pack 0x140089250: uint32 unit id, 2 bits seat type, 3 bits seat position (37 bits).
    test "unit, seat type 3, seat position 0" do
      payload =
        PacketWriter.new()
        |> PacketWriter.write_bits(0x0100_0042, 32)
        |> PacketWriter.write_bits(3, 2)
        |> PacketWriter.write_bits(0, 3)
        |> PacketWriter.to_binary()

      assert byte_size(payload) == 5

      assert {:ok, %ClientVehicleBoard{unit_id: 0x0100_0042, seat_type: 3, seat_position: 0}, _} =
               ClientVehicleBoard.read(PacketReader.new(payload))
    end
  end

  describe "at Kriton's Command Post" do
    setup do
      id = 71_000 + System.unique_integer([:positive])
      MemoryStore.reset(id)
      on_exit(fn -> MemoryStore.reset(id) end)
      MemoryStore.save_quest(id, %{id: @quest, state: 1, flags: 2, objectives: [0], reset: nil})
      zone = start_zone(world_id: 51, instance_id: 810_000 + System.unique_integer([:positive]))
      [stinger] = creatures_of(zone, @stinger, @stinger_at, 5.0)
      {:ok, id: id, zone: zone, stinger: stinger}
    end

    defp payload(packets, opcode),
      do: Enum.find_value(packets, fn {op, data} -> if op == opcode, do: data end)

    defp encode(%module{} = packet) do
      {:ok, writer} = module.write(packet, PacketWriter.new())
      PacketWriter.to_binary(writer)
    end

    defp passengers(zone, stinger),
      do: %{
        passengers: Map.get(Instance.get_creature(zone, stinger.entity.guid), :passengers) || []
      }

    # The seat and control packets, and the player's own entity commands, in the order sent.
    defp player_sequence(packets, guid) do
      for {op, data} <- packets,
          op in [:server_movement_control_remove, :server089b, :server_vehicle_passenger_add] or
            op in [:server_vehicle_passenger_remove, :server_movement_control] or
            (op == :server_entity_command and match?(<<^guid::little-32, _::binary>>, data)),
          do: op
    end

    defp objectives(id),
      do: (id |> MemoryStore.dump() |> get_in([:quests, @quest]) || %{})[:objectives]

    defp enter_near(zone, id, {x, y, z}),
      do:
        enter(zone, connection(),
          id: id,
          position: {x + 2.0, y, z},
          character: [level: 14],
          health: 1_000
        )

    test "the Stinger is a vehicle unit: a Taxi with UnitVehicle 288 and no passengers", %{
      stinger: stinger
    } do
      assert VehicleSeats.vehicle_spawn?(stinger.spawn_def)
      packet = ServerEntityCreate.from_creature(stinger)
      assert %{entity_type: 9, unit_vehicle_id: 288, passengers: []} = packet
      assert {:ok, _} = ServerEntityCreate.write(packet, PacketWriter.new())
    end

    test "walking past it does not get in", %{id: id, zone: zone} do
      {x, y, z} = @stinger_at

      guid =
        enter(zone, connection(),
          id: id,
          position: {x + 40.0, y, z},
          character: [level: 14],
          health: 1_000
        )

      collect_packets(200)
      Instance.player_moved(zone, guid, {x + 1.0, y, z}, nil)
      Instance.player_moved(zone, guid, {x - 1.0, y, z}, nil)
      _ = Instance.info(zone)
      assert objectives(id) == [0]
    end

    test "boarding it gets in: the passenger seat, no movement control, the objective", %{
      id: id,
      zone: zone,
      stinger: stinger
    } do
      guid = enter_near(zone, id, @stinger_at)
      collect_packets(300)

      Instance.board_vehicle(zone, guid, stinger.entity.guid, 3, 0)
      packets = collect_packets(500)
      ops = Enum.map(packets, &elem(&1, 0))

      # The movement control goes before the seat and the platform command, so the client
      # applies the server's SetPlatform to the player's unit (Zone.Vehicles).
      assert [
               :server_movement_control_remove,
               :server089b,
               :server_vehicle_passenger_add,
               :server_entity_command
             ] =
               player_sequence(packets, guid)

      assert :server089b in ops

      assert payload(packets, :server_vehicle_passenger_add) ==
               encode(%ServerVehiclePassengerAdd{
                 self: stinger.entity.guid,
                 seat_type: 1,
                 seat_position: 0,
                 unit_id: guid
               })

      assert :server_quest_objective_update in ops
      assert objectives(id) == [1]

      # Seated: the Stinger stays in the player's view, and the player stays seated.
      refute :server_entity_destroy in ops
      refute :server_vehicle_passenger_remove in ops
    end

    test "the ride is over: off the platform, out of the seat, then movement back, at the Stinger",
         %{
           id: id,
           zone: zone,
           stinger: stinger
         } do
      Application.put_env(:bezgelor_world, :world_vehicle_ride_ms, 300)
      on_exit(fn -> Application.delete_env(:bezgelor_world, :world_vehicle_ride_ms) end)

      guid = enter_near(zone, id, @stinger_at)
      collect_packets(300)
      Instance.board_vehicle(zone, guid, stinger.entity.guid, 3, 0)

      # The client of a Taxi's rider sends no exit: the server sets them down, in the taxi
      # landing's order (Zone.Vehicles: off the platform before anything else).
      off = collect_packets(1_000)

      assert [
               # boarding
               :server_movement_control_remove,
               :server089b,
               :server_vehicle_passenger_add,
               :server_entity_command,
               # the ride is over
               :server_entity_command,
               :server_vehicle_passenger_remove,
               :server_movement_control
             ] = player_sequence(off, guid)

      assert payload(off, :server_movement_control) ==
               encode(%ServerMovementControl{ticket: 1, immediate: true, unit_id: guid})

      # The player's unit is back in the world where the Stinger stands; the Stinger (a world
      # unit, not the player's) stays in the zone.
      assert {:ok, %{position: position}} = Instance.get_entity(zone, guid)
      assert position == stinger.entity.position
      assert [_] = creatures_of(zone, @stinger, @stinger_at, 5.0)

      # Its seat is free again.
      assert %{passengers: []} = passengers(zone, stinger)
    end

    test "the client's exit (ClientVehicleDisembark) also sets the rider down", %{
      id: id,
      zone: zone,
      stinger: stinger
    } do
      guid = enter_near(zone, id, @stinger_at)
      collect_packets(300)
      Instance.board_vehicle(zone, guid, stinger.entity.guid, 3, 0)
      await_packet(:server_vehicle_passenger_add)

      Instance.dismount(zone, guid)
      off = collect_packets(500)

      assert payload(off, :server_vehicle_passenger_remove) ==
               encode(%ServerVehiclePassengerRemove{self: stinger.entity.guid, passenger: guid})

      assert :server_movement_control in Enum.map(off, &elem(&1, 0))
    end

    test "logging out seated: the others see the seat emptied, the Stinger stays, the seat is free",
         %{
           id: id,
           zone: zone,
           stinger: stinger
         } do
      guid = enter_near(zone, id, @stinger_at)
      collect_packets(300)
      Instance.board_vehicle(zone, guid, stinger.entity.guid, 3, 0)
      await_packet(:server_vehicle_passenger_add)

      # Another player watching, then the rider logs out.
      other =
        enter(zone, connection(),
          id: id + 1,
          position: @stinger_at,
          character: [level: 14],
          health: 1_000
        )

      collect_packets(300)
      assert {:ok, _} = Instance.leave(zone, guid)
      ops = collect_packets(400) |> Enum.map(&elem(&1, 0))
      assert :server_vehicle_passenger_remove in ops

      assert %{passengers: []} = passengers(zone, stinger)
      assert [_] = creatures_of(zone, @stinger, @stinger_at, 5.0)
      assert {:ok, _} = Instance.get_entity(zone, other)
    end

    test "too far away to board: nothing", %{id: id, zone: zone, stinger: stinger} do
      {x, y, z} = @stinger_at

      guid =
        enter(zone, connection(),
          id: id,
          position: {x + 30.0, y, z},
          character: [level: 14],
          health: 1_000
        )

      collect_packets(200)
      Instance.board_vehicle(zone, guid, stinger.entity.guid, 3, 0)
      refute_packet(:server_vehicle_passenger_add, 400)
      assert objectives(id) == [0]
    end
  end
end
