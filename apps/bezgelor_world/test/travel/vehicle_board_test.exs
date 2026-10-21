defmodule BezgelorWorld.Travel.VehicleBoardTest do
  @moduledoc """
  bez-c57: "Pack Your Bags" (4767) asks to "Jump into the Stinger at Kriton's Command Post"
  (QuestObjective 6972, SucceedCSI on the Exile Stinger 20169). The Stinger has no activate
  spell and no prompt: the client boards it through its "Vehicle" activation, which it offers
  only for a unit created as a vehicle (EntityType 3 or 9 with its UnitVehicle), and which
  sends ClientVehicleBoard (0x01B0). Until bez-ie6 walking past it counted; now boarding does
  (`BezgelorWorld.Zone.VehicleSeats`).
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorProtocol.{PacketReader, PacketWriter}
  alias BezgelorProtocol.Packets.World.{ClientVehicleBoard, ServerEntityCreate}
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

    test "seats: the type asked for, or with 3 the first free one, pilot first" do
      vehicle = VehicleSeats.vehicle(@stinger)
      assert {0, 0} = VehicleSeats.seat(vehicle, [], 3)

      assert {1, 0} =
               VehicleSeats.seat(vehicle, [%{seat_type: 0, seat_position: 0, unit_id: 1}], 3)

      full = [
        %{seat_type: 0, seat_position: 0, unit_id: 1},
        %{seat_type: 1, seat_position: 0, unit_id: 2}
      ]

      assert VehicleSeats.seat(vehicle, full, 3) == nil
      assert VehicleSeats.seat(vehicle, [], 2) == nil
      assert {1, 0} = VehicleSeats.seat(vehicle, [], 1, 4)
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

    test "boarding it gets in: the seat, the objective, and off again", %{
      id: id,
      zone: zone,
      stinger: stinger
    } do
      guid = enter_near(zone, id, @stinger_at)
      collect_packets(300)

      Instance.board_vehicle(zone, guid, stinger.entity.guid, 3, 0)
      packets = collect_packets(500)
      ops = Enum.map(packets, &elem(&1, 0))

      assert :server089b in ops
      assert :server_vehicle_passenger_add in ops
      assert :server_quest_objective_update in ops
      assert objectives(id) == [1]

      # Seated: the Stinger stays in the player's view.
      refute :server_entity_destroy in ops

      # The vehicle's exit: off the platform, out of the seat, movement back.
      Instance.dismount(zone, guid)
      off = collect_packets(500) |> Enum.map(&elem(&1, 0))
      assert :server_vehicle_passenger_remove in off
      assert :server_movement_control in off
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
