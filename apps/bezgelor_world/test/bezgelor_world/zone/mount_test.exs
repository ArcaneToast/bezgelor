defmodule BezgelorWorld.Zone.MountTest do
  @moduledoc """
  Mounts end to end in a zone instance (NexusForever SummonMount, VehicleEntity,
  Player.Dismount): summoning by casting the mount spell, riding (the client
  moves the mount), dismounting, and what other players see. Every packet sent
  to either player is checked against the client's parser.
  """
  use ExUnit.Case, async: false

  alias BezgelorCore.{AI, Entity, EntityId}
  alias BezgelorProtocol.{ClientOracle, PacketWriter}
  alias BezgelorWorld.{CreatureManager, CreatureViewers}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  alias BezgelorProtocol.Packets.World.{
    Server089B,
    ServerEntityFaction,
    ServerMovementControl,
    ServerVehiclePassengerAdd,
    ServerVehiclePassengerRemove
  }

  # [PMOUNT] Summon Spell - Ground Mount - Equivar: 1.5 s cast, Creature2 8725, UnitVehicle 1.
  @equivar 2823
  @rider EntityId.player(81)
  @watcher EntityId.player(82)
  @pos {1000.0, 10.0, 1000.0}

  setup do
    world_id = 950_000 + System.unique_integer([:positive])
    {:ok, zone_pid} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    on_exit(fn -> InstanceSupervisor.stop_instance(world_id, 1) end)
    allow_database(zone_pid)
    {:ok, zone: {world_id, 1}, world_id: world_id}
  end

  defp allow_database(zone_pid) do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(BezgelorDb.Repo)
    Ecto.Adapters.SQL.Sandbox.allow(BezgelorDb.Repo, self(), zone_pid)
  rescue
    _ -> :ok
  catch
    _, _ -> :ok
  end

  # A fake connection: every packet sent to it is reported (with the client's
  # verdict) as {:sent, tag, opcode, data, verdict}; control changes as
  # {:control, tag, guid}.
  defp connection(tag) do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, data}} ->
            send(test, {:sent, tag, opcode, data, ClientOracle.accepts?(opcode, data)})

          {:control_unit, guid} ->
            send(test, {:control, tag, guid})

          _ ->
            :ok
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  defp enter(zone, conn, guid, id, position \\ @pos) do
    player = %Entity{
      guid: guid,
      type: :player,
      name: "P#{id}",
      level: 3,
      position: position,
      rotation: {0.5, 0.0, 0.0},
      health: 100,
      max_health: 100
    }

    character = %{id: id, name: "P#{id}", race: 1, sex: 0, class: 1, level: 3, faction_id: 167}
    :ok = Instance.enter(zone, player, character, conn)
  end

  # Packets sent to `tag` until (and including) `opcode`, each checked by the client.
  defp collect_until(tag, opcode, timeout \\ 4_000) do
    receive do
      {:sent, ^tag, op, data, verdict} ->
        assert verdict == :ok, "#{op} rejected by the client: #{inspect(verdict)}"
        if op == opcode, do: [{op, data}], else: [{op, data} | collect_until(tag, opcode, timeout)]
    after
      timeout -> flunk("#{tag}: no #{opcode} within #{timeout} ms")
    end
  end

  defp collect_for(tag, ms) do
    receive do
      {:sent, ^tag, op, data, verdict} ->
        assert verdict == :ok, "#{op} rejected by the client: #{inspect(verdict)}"
        [{op, data} | collect_for(tag, ms)]
    after
      ms -> []
    end
  end

  defp encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end

  defp ops(packets), do: Enum.map(packets, &elem(&1, 0))

  defp mount_of({world_id, instance_id}, guid) do
    state = GenServer.call(Instance.via_tuple(world_id, instance_id), :get_state)
    state.player_info[guid].mount
  end

  # Mount up: cast the Equivar and wait for the pilot's packets.
  defp mount_up(zone) do
    Instance.cast_spell(zone, @rider, %{spell4_id: @equivar})
    sent = collect_until(:rider, :server_entity_command, 4_000)
    assert_receive {:control, :rider, mount_guid} when is_integer(mount_guid), 1_000
    {mount_guid, sent}
  end

  test "casting the mount spell summons the mount and seats the pilot", %{zone: zone} do
    rider = connection(:rider)
    watcher = connection(:watcher)
    enter(zone, rider, @rider, 81)
    enter(zone, watcher, @watcher, 82)
    collect_for(:rider, 300)
    collect_for(:watcher, 300)

    {mount, sent} = mount_up(zone)
    order = ops(sent)

    # The cast (1.5 s), then NexusForever's summon and PassengerAdd sequence.
    assert hd(order) == :server_spell_start

    assert Enum.drop_while(order, &(&1 != :server_entity_create)) == [
             :server_entity_create,
             :server_path_scientist_unit_scan_parameters,
             :server_interaction_change,
             :server089b,
             :server_vehicle_passenger_add,
             :server_movement_control,
             :server_entity_faction,
             :server_entity_command
           ]

    {:server_entity_create, create} = List.keyfind(sent, :server_entity_create, 0)
    # Guid then entity type 7 (6 bits) and Creature2 8725 (18 bits).
    assert <<^mount::little-32, _::binary>> = create

    assert {:server089b, encode(%Server089B{self: @rider, vehicle: mount, seat_type: 0, seat_position: 0})} in sent

    assert {:server_movement_control,
            encode(%ServerMovementControl{ticket: 1, immediate: true, unit_id: mount})} in sent

    assert {:server_entity_faction, encode(%ServerEntityFaction{unit_id: mount, faction: 167})} in sent

    # The riding skill (x1.0) and mount sprint (x1.5) are cast on the pilot.
    after_mount = collect_for(:rider, 600)
    assert Enum.count(after_mount, &match?({:server_spell_start, _}, &1)) == 2
    assert {:server_entity_properties_update, props} = List.keyfind(after_mount, :server_entity_properties_update, 0)
    assert props == encode(%BezgelorProtocol.Packets.World.ServerEntityPropertiesUpdate{
             unit_id: @rider,
             properties: [{191, 1.0, 1.5}]
           })

    # The watcher sees the mount and its pilot, not the pilot-only packets.
    seen = collect_for(:watcher, 300)
    assert :server_entity_create in ops(seen)

    assert {:server_vehicle_passenger_add,
            encode(%ServerVehiclePassengerAdd{self: mount, seat_type: 0, seat_position: 0, unit_id: @rider})} in seen

    assert :server_entity_faction in ops(seen)
    assert :server_entity_command in ops(seen)
    refute :server089b in ops(seen)
    refute :server_movement_control in ops(seen)

    assert %{guid: ^mount, creature_id: 8725, vehicle_id: 1, display_info: 22400} = mount_of(zone, @rider)
  end

  test "riding moves the mount and the pilot; disembarking removes it", %{zone: zone} do
    rider = connection(:rider)
    watcher = connection(:watcher)
    enter(zone, rider, @rider, 81)
    enter(zone, watcher, @watcher, 82)
    {mount, _} = mount_up(zone)
    collect_for(:rider, 600)
    collect_for(:watcher, 300)

    # The client moves the mount; the connection reports it as the player's move.
    Instance.player_moved(zone, @rider, {1030.0, 11.0, 990.0}, {1.0, 0.0, 0.0})
    Process.sleep(50)
    moved = mount_of(zone, @rider)
    assert moved.position == {1030.0, 11.0, 990.0}
    assert moved.rotation == {1.0, 0.0, 0.0}
    {:ok, rider_entity} = Instance.get_entity(zone, @rider)
    assert rider_entity.position == {1030.0, 11.0, 990.0}

    # ClientVehicleDisembark.
    Instance.dismount(zone, @rider)
    sent = collect_until(:rider, :server_entity_destroy)

    assert ops(sent) |> Enum.take(3) == [
             :server_movement_control,
             :server_vehicle_passenger_remove,
             :server_entity_destroy
           ]

    assert {:server_movement_control,
            encode(%ServerMovementControl{ticket: 1, immediate: true, unit_id: @rider})} in sent

    assert_receive {:control, :rider, nil}, 1_000
    assert mount_of(zone, @rider) == nil

    # The watcher: passenger gone, mount gone, the pilot standing where the mount was.
    seen = collect_until(:watcher, :server_entity_command)

    assert {:server_vehicle_passenger_remove,
            encode(%ServerVehiclePassengerRemove{self: mount, passenger: @rider})} in seen

    assert {:server_entity_destroy, <<^mount::little-32, _::binary>>} = List.keyfind(seen, :server_entity_destroy, 0)

    # MountSpeedMultiplier back to 1.0 for the pilot.
    assert {:server_entity_properties_update, _} =
             List.keyfind(collect_for(:rider, 300), :server_entity_properties_update, 0)

    # A second disembark (the client sends two when swapping mounts) does nothing.
    Instance.dismount(zone, @rider)
    assert collect_for(:rider, 200) == []
  end

  test "a cast while mounted dismounts first", %{zone: zone} do
    rider = connection(:rider)
    enter(zone, rider, @rider, 81)
    {_mount, _} = mount_up(zone)
    collect_for(:rider, 600)

    # Relentless Strikes (Spell4Base 38017).
    Instance.cast_spell(zone, @rider, %{spell4_base_id: 38017, client_cast_id: 7})
    sent = collect_until(:rider, :server_spell_start)
    assert :server_vehicle_passenger_remove in ops(sent)
    assert mount_of(zone, @rider) == nil
  end

  test "a player arriving later sees the mount with its pilot", %{zone: zone} do
    rider = connection(:rider)
    enter(zone, rider, @rider, 81)
    {mount, _} = mount_up(zone)

    watcher = connection(:watcher)
    enter(zone, watcher, @watcher, 82)
    seen = collect_for(:watcher, 400)

    creates = for {:server_entity_create, <<guid::little-32, _::binary>>} <- seen, do: guid
    assert @rider in creates
    assert mount in creates
    # The rider is on it.
    assert Enum.any?(seen, &match?({:server_entity_command, <<@rider::little-32, _::binary>>}, &1))
  end

  test "leaving the zone while mounted takes the mount away", %{zone: zone} do
    rider = connection(:rider)
    watcher = connection(:watcher)
    enter(zone, rider, @rider, 81)
    enter(zone, watcher, @watcher, 82)
    {mount, _} = mount_up(zone)
    collect_for(:watcher, 600)

    {:ok, _entity} = Instance.leave(zone, @rider)
    seen = collect_for(:watcher, 300)
    assert :server_vehicle_passenger_remove in ops(seen)
    destroyed = for {:server_entity_destroy, <<guid::little-32, _::binary>>} <- seen, do: guid
    assert mount in destroyed
    assert @rider in destroyed
  end

  test "a hit from a creature knocks the pilot off", %{zone: zone, world_id: world_id} do
    rider = connection(:rider)
    enter(zone, rider, @rider, 81)
    {mount, _} = mount_up(zone)
    collect_for(:rider, 600)

    # A hostile Famished Boreal Snowstalker next to the rider.
    {:ok, guid} = CreatureManager.spawn_creature(1, {1003.0, 10.0, 1000.0}, world_id)

    :ok =
      Instance.update_creature(zone, guid, fn c ->
        %{
          c
          | entity: %{c.entity | creature_id: 11441, level: 3},
            ai: AI.new({1003.0, 10.0, 1000.0}, wander_enabled: false)
        }
        # Dominion (166): hostile to the Exile rider.
        |> Map.put(:spawn_def, %{faction1: 166, faction2: 166, entity_type: 0})
      end)

    CreatureViewers.add(guid, rider)
    sent = collect_until(:rider, :server_vehicle_passenger_remove, 8_000)
    assert {:server_movement_control, _} = List.keyfind(sent, :server_movement_control, 0)
    assert mount_of(zone, @rider) == nil
    # The combat log says so (CombatLogMount, type 25 in the low 6 bits).
    tail = collect_for(:rider, 300)

    assert Enum.any?(sent ++ tail, fn
             {:server_combat_log, <<type, _::binary>>} -> Bitwise.band(type, 0x3F) == 25
             _ -> false
           end)

    assert {:server_entity_destroy, <<^mount::little-32, _::binary>>} =
             List.keyfind(sent ++ tail, :server_entity_destroy, 0)
    CreatureViewers.remove(guid, rider)
  end
end
