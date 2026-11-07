defmodule BezgelorWorld.E2E.Instances1520SessionTest do
  @moduledoc """
  The entry gates of the instances of levels 15 to 20, over the wire (docs/design/instances-15-20.md):

    * Stormtalon's Lair: the In portal (creature 23700 in Galeras, InstancePortal 13, levels 17 to 20, type 0: the
      game mode dialog) takes a level 17 character in, and a level 16 is refused with the wrong-level error; the
      group finder's map 10 (Stormtalon's Lair, matching type 7) refuses a level 19 and queues a level 20.
    * Infestation: the Exile door in Galeras (creature 22988, InstancePortal 7, levels 17 to 24, type 1: no dialog)
      and the Dominion door in the Blue Sparrow's world (creature 36831, world 22, InstancePortal 31, the same
      range) take a level 17 character to world 1232, and a level 16 is refused. The finder's map 74 (type 60,
      "Expeditions - 19+") refuses a level 18 (see the design note: the doors admit 17 and up).

  Stormtalon's Lair, by command (the development switch `gm_commands_for_all`, as the Stormtalon session test sets it):
  a wipe (all five die with `!death kill`, are revived with `!death revive`, and leave by `!instance leave`, with no
  occupant, no queue entry and no lockout left), and a member who drops the connection mid-run (no place kept in the run
  after the drop; back in on login, `!instance enter` again stays in the run, and the five leave cleanly). The fix
  behind the re-entry is in `Instances.destination/2` (an entrance asked for inside the instance is resolved to it) and
  `Teleport.teleport_to/2` (no leave from the instance the teleport enters, which cleared its reservation).

  Clicks are ClientEntityInteract (InteractionType InstancePortal) on the door's creature, which must stand in the
  world; every packet the character gets is read by the client's parser.
  """
  use BezgelorDb.DataCase

  alias BezgelorProtocol.{PacketWriter, TcpListener}
  alias BezgelorWorld.{GroupRun, Instances, TestClient}
  alias BezgelorWorld.Zone.Instance

  @moduletag timeout: 400_000

  @stormtalon_in {23_700, 51, {5597.29, -997.71, -1787.27}}
  @galeras_blue_sparrow {22_988, 51, {5828.06, -861.45, -2291.71}}
  @wilderrun_blue_sparrow {36_831, 22, {-1355.95, -898.63, -1159.3}}

  @stormtalon_map 10
  @stormtalon_type 1
  @expedition_map 74
  @expedition_type 8

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_instances_1520_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_instances_1520_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_instances_1520_listener)}
  end

  setup do
    # The by-command runs need the development switch the Stormtalon session test uses (its accounts hold no
    # `instances.enter`); the portal and finder checks are not commands.
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)

    on_exit(fn ->
      Application.delete_env(:bezgelor_world, :gm_commands_for_all)

      :sys.replace_state(BezgelorWorld.Matching.Manager, fn s ->
        %{s | core: BezgelorWorld.Matching.Core.new()}
      end)

      for i <- Instances.list(), do: Instances.force_reset(i.key)
    end)

    :ok
  end

  # A character in the door's world, two metres from the door.
  defp beside(prefix, level, faction, {_creature, world, {x, y, z}}) do
    zone = if world == 51, do: 1000, else: 1403
    GroupRun.player(prefix, 1, 1, level, faction, at: {world, zone, {x + 2.0, y, z}})
  end

  defp click({creature_id, world, {x, y, z}}, client) do
    door =
      Enum.find_value(1..50, fn _ ->
        found =
          {world, 1}
          |> Instance.creatures_in_range({x, y, z}, 30.0, false)
          |> Enum.find(&(&1.entity.creature_id == creature_id))

        found || (Process.sleep(100) && nil)
      end)

    assert door, "door #{creature_id} is not standing in world #{world}"

    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint32(door.entity.guid)
      |> PacketWriter.write_bits(Instances.interaction_type(), 7)
      |> PacketWriter.to_binary()

    {TestClient.send_packet(client, :client_entity_interact, payload), door.entity.guid}
  end

  defp settings(guid) do
    PacketWriter.new()
    |> PacketWriter.write_bits(guid, 32)
    |> PacketWriter.write_bits(0, 2)
    |> PacketWriter.write_bits(0, 8)
    |> PacketWriter.write_bits(0, 11)
    |> PacketWriter.flush_bits()
    |> PacketWriter.to_binary()
  end

  defp refused?(packets), do: not Enum.any?(packets, fn {op, _} -> op == :server_change_world end)

  describe "Stormtalon's Lair, the In portal" do
    test "a level 17 character clicks the In portal, answers the game mode dialog and arrives in the Lair (382)",
         ctx do
      p = beside("Stormin", 17, 167, @stormtalon_in)
      client = GroupRun.enter(ctx.port, p)
      {client, guid} = click(@stormtalon_in, client)

      {client, _dialog} =
        TestClient.expect(client, :server_show_instance_game_mode_dialog, 15_000)

      client = TestClient.send_packet(client, :client_set_instance_settings, settings(guid))
      {client, world} = GroupRun.change_world(client)
      assert world == 382
      {client, _} = TestClient.expect(client, :server_instance_settings)
      client = GroupRun.loaded(client)
      assert Enum.any?(Instances.list(), &(&1.world_id == 382))
      TestClient.close(client)
    end

    test "a level 16 character is refused by the In portal (its range is 17 to 20)", ctx do
      client = GroupRun.enter(ctx.port, beside("Stormlow", 16, 167, @stormtalon_in))
      {client, _guid} = click(@stormtalon_in, client)
      {client, error} = TestClient.expect(client, :server_generic_error, 15_000)
      assert <<code, _::binary>> = error
      assert code == Instances.error_code(:wrong_level)
      {client, packets} = TestClient.collect(client, 500)
      assert refused?(packets)
      refute Enum.any?(packets, fn {op, _} -> op == :server_show_instance_game_mode_dialog end)
      refute Enum.any?(Instances.list(), &(&1.world_id == 382))
      TestClient.close(client)
    end
  end

  describe "Stormtalon's Lair, the group finder (map 10, level 20)" do
    test "a level 19 character is refused the finder's Stormtalon's Lair (the map is for 20 and up)",
         ctx do
      p = GroupRun.player("Finder19", 1, 1, 19)
      client = GroupRun.enter(ctx.port, p)
      {client, result} = GroupRun.queue_result(client, @stormtalon_type, @stormtalon_map)
      assert result == BezgelorWorld.Matching.Result.code(:level)

      assert BezgelorWorld.Matching.Core.queued_types(
               BezgelorWorld.Matching.Manager.state(),
               p.character.id
             ) == []

      TestClient.close(client)
    end
  end

  describe "Infestation, the doors" do
    test "a level 17 character clicks the Exile door in Galeras (InstancePortal 7, no dialog) and arrives in Infestation (1232)",
         ctx do
      client = GroupRun.enter(ctx.port, beside("Infexit", 17, 167, @galeras_blue_sparrow))
      {client, _guid} = click(@galeras_blue_sparrow, client)
      {client, world} = GroupRun.change_world(client)
      assert world == 1232
      {client, _} = TestClient.expect(client, :server_instance_settings)
      client = GroupRun.loaded(client)
      assert Enum.any?(Instances.list(), &(&1.world_id == 1232))
      TestClient.close(client)
    end

    test "a level 16 character is refused by the Exile door in Galeras (its range is 17 to 24)",
         ctx do
      client = GroupRun.enter(ctx.port, beside("Infelow", 16, 167, @galeras_blue_sparrow))
      {client, _guid} = click(@galeras_blue_sparrow, client)
      {client, error} = TestClient.expect(client, :server_generic_error, 15_000)
      assert <<code, _::binary>> = error
      assert code == Instances.error_code(:wrong_level)
      {client, packets} = TestClient.collect(client, 500)
      assert refused?(packets)
      refute Enum.any?(Instances.list(), &(&1.world_id == 1232))
      TestClient.close(client)
    end

    test "a level 17 Dominion character clicks the Blue Sparrow door in world 22 (InstancePortal 31) and arrives in Infestation",
         ctx do
      client = GroupRun.enter(ctx.port, beside("Infedom", 17, 166, @wilderrun_blue_sparrow))
      {client, _guid} = click(@wilderrun_blue_sparrow, client)
      {client, world} = GroupRun.change_world(client)
      assert world == 1232
      {client, _} = TestClient.expect(client, :server_instance_settings)
      client = GroupRun.loaded(client)
      assert Enum.any?(Instances.list(), &(&1.world_id == 1232))
      TestClient.close(client)
    end

    test "the expedition's finder (map 74, type 60, 19 and up) refuses a level 18", ctx do
      client = GroupRun.enter(ctx.port, GroupRun.player("Expfind18", 1, 1, 18))
      {client, result} = GroupRun.queue_result(client, @expedition_type, @expedition_map)
      assert result == BezgelorWorld.Matching.Result.code(:level)
      TestClient.close(client)
    end

    test "the expedition's finder queues a level 19 for map 74 (the join, not a refusal)", ctx do
      p = GroupRun.player("Expfind19", 1, 1, 19)
      client = GroupRun.enter(ctx.port, p)

      client =
        TestClient.send_packet(
          client,
          :client_matching_queue,
          GroupRun.queue_payload(@expedition_type, @expedition_map, 0, 4)
        )

      {client, _} = TestClient.expect(client, :server_matching_queue_join, 15_000)

      assert BezgelorWorld.Matching.Core.queued_types(
               BezgelorWorld.Matching.Manager.state(),
               p.character.id
             ) != []

      TestClient.close(client)
    end
  end

  # The five of a run, by command, in Stormtalon's Lair (382): their instance and its key.
  defp instance_of(players) do
    ids = for p <- players, do: p.character.id

    keys =
      for id <- ids,
          do: Enum.find_value(Instances.list(), &(Map.has_key?(&1.occupants, id) && &1.key))

    assert [{382, instance_id}] = Enum.uniq(keys)
    {382, instance_id}
  end

  defp dead?(zone, guid) do
    case Instance.death_admin(zone, guid, :status) do
      {:ok, %{dead?: dead}} -> dead
      other -> flunk("no death status: #{inspect(other)}")
    end
  end

  describe "Stormtalon's Lair, a wipe and leaving" do
    test "five by command, all five die, are revived, and leave: nobody is left in the run, no queue, no lockout",
         ctx do
      players = GroupRun.players("Wipe", 20)
      {leader, members} = GroupRun.logged_in_group(ctx.port, players)
      clients = GroupRun.enter_by_command([leader | members], 382)
      zone = instance_of(players)

      guids = for p <- players, do: BezgelorCore.EntityId.player(p.character.id)

      clients = for c <- clients, do: GroupRun.chat(c, "!death kill")
      for g <- guids, do: GroupRun.until(fn -> dead?(zone, g) end, "a player down")

      clients = for c <- clients, do: GroupRun.chat(c, "!death revive")
      for g <- guids, do: GroupRun.until(fn -> not dead?(zone, g) end, "a player up again")

      clients = GroupRun.leave_by_command(clients)
      Enum.each(clients, &TestClient.close/1)

      occupied = for i <- Instances.list(), do: Map.keys(i.occupants)
      for p <- players, do: refute(Enum.any?(occupied, &(p.character.id in &1)))
      for p <- players, do: assert(BezgelorDb.Instances.lockouts(p.character.id) == [])

      for p <- players,
          do:
            assert(
              BezgelorWorld.Matching.Core.queued_types(
                BezgelorWorld.Matching.Manager.state(),
                p.character.id
              ) == []
            )
    end

    test "a member logs out mid-run and logs back in: no ghost in the run, and it enters again by command",
         ctx do
      players = GroupRun.players("Ghost", 20)
      {leader, members} = GroupRun.logged_in_group(ctx.port, players)
      [l | rest] = GroupRun.enter_by_command([leader | members], 382)
      zone = instance_of(players)

      # The second of the five (its client and its character) drops the connection while the run is on.
      [_leader_player, p1 | _] = players
      [m1 | others] = rest
      TestClient.close(m1)

      GroupRun.until(
        fn -> not Enum.any?(Instances.list(), &Map.has_key?(&1.occupants, p1.character.id)) end,
        "the member's place in the run is gone"
      )

      refute Enum.any?(Instances.list(), &Map.has_key?(&1.occupants, p1.character.id))

      # Back in: the character logs in again. The run is still on, so the login puts it back in the instance
      # (the place it kept), and asking for the instance again must not be refused: it stays in the run.
      back = GroupRun.enter(ctx.port, p1)
      assert Enum.any?(Instances.list(), &Map.has_key?(&1.occupants, p1.character.id))
      back = GroupRun.chat(back, "!instance enter 382")
      {back, 382} = GroupRun.change_world(back)
      {back, _} = TestClient.expect(back, :server_instance_settings)

      # The client loads the instance (ClientEnteredWorld), as the real one does, before it leaves again.
      back = GroupRun.loaded(back)

      # The move to the run's entrance reserves the place; it is an occupant again once the client has entered.
      assert Enum.any?(Instances.list(), fn i ->
               Map.has_key?(i.occupants, p1.character.id) or
                 Map.has_key?(i.reserved, p1.character.id)
             end)

      clients = GroupRun.leave_by_command([l | others] ++ [back])
      Enum.each(clients, &TestClient.close/1)
    end
  end
end
