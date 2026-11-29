defmodule BezgelorWorld.Tutorial.NpeExileTurretAimTest do
  @moduledoc """
  The Exile lane's Sim-Turrets (Creature2 73494, world 3460's captured spawns 196 and 197,
  EntityType 13 in the capture) drew their Charging line away from the player while the server's
  line hit the player (playtests on the real client: first build, then with the turret never
  turned, in-game reports 71 and 72).

  As entity type 13 the client draws a turret's telegraph along its own aim, and its aim gates
  (0x14046cdc0) kept that aim off the player; the real cause is not settled. The workaround
  (`Zone.InstanceHooks`, keyed by world 3460 and Creature2 73494; docs/design/designed-values.md)
  sends them as entity type 0, as the instance data already spawns the Dominion lane's twin
  (74862), which the playtest showed drawing correctly. The client then draws the line along the
  body, which the held cast turns to its target first (`Zone.CreatureCombat.hold_facing/2`).

  The geometry is report 72's: the player south-west of the lane's first turret (spawn 197),
  25 m away at an oblique angle, so that a sign or half-turn error cannot hide.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Script.{Encounter, EncounterSpec}
  alias BezgelorWorld.Scripts.TutorialMap
  alias BezgelorWorld.Test.SpellPacketDecode
  alias BezgelorWorld.Zone.{Creatures, InstanceHooks}

  @turret 73_494
  @charging 85_469
  # The lane's first turret (captured spawn 197, yaw 0.52) and report 72's position.
  @turret_spot {-112.69, -864.691, 470.817}
  @report_72 {-128.5, -865.2, 451.1}
  @far {-150.0, -860.0, 380.0}

  setup do
    id = 63_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)

    bindings =
      for {_source, spec} <- EncounterSpec.load_instance_encounters(),
          spec.creature_id in [@turret, 74_862],
          do: {:creature, [spec.creature_id], Encounter, spec}

    zone =
      start_zone(
        world_id: 3460,
        instance_id: 730_000 + System.unique_integer([:positive]),
        scripts: [{:map, :all, TutorialMap, nil} | bindings]
      )

    conn = connection()
    guid = enter(zone, conn, id: id, position: @far, character: [faction_id: 167, race: 1, class: 1, level: 1], health: 100_000, luck: false)

    [turret | _] =
      eventually(fn -> match?([_ | _], l = creatures_of(zone, @turret, @turret_spot, 3.0)) && l end, 2_000) ||
        flunk("no turret")

    # A captured spawn's viewers are registered by the player's own connection as its view syncs
    # (the client's ServerEntityCreate); this test connection is made one by hand.
    BezgelorWorld.CreatureViewers.add(turret.entity.guid, conn)
    on_exit(fn -> BezgelorWorld.CreatureViewers.remove(turret.entity.guid, conn) end)
    {:ok, zone: zone, guid: guid, turret: turret}
  end

  defp stand(zone, guid, {x, _, z} = at) do
    {tx, _, tz} = @turret_spot
    Instance.player_moved(zone, guid, at, {:math.atan2(-(tx - x), -(tz - z)), 0.0, 0.0})
    _ = Instance.info(zone)
  end

  defp now, do: System.monotonic_time(:millisecond)

  defp charging_until(zone, turret) do
    case Instance.get_creature(zone, turret) do
      %{casting_until: until} when is_integer(until) -> if until > now(), do: until
      _ -> nil
    end
  end

  defp turns(packets, turret) do
    for {:server_entity_command, data} <- packets,
        %{guid: ^turret, commands: commands} <- [SpellPacketDecode.entity_command(data)],
        command <- commands,
        match?({:set_rotation, _}, command) or match?({:face_unit, _}, command),
        do: command
  end

  defp same_angle?(a, b), do: abs(:math.fmod(a - b + 3 * :math.pi(), 2 * :math.pi()) - :math.pi()) < 0.01

  # The direction from the turret to `at` in the client's convention (yaw 0 faces -z).
  defp client_yaw({x, _, z}) do
    {tx, _, tz} = @turret_spot
    :math.atan2(-(x - tx), -(z - tz))
  end

  test "the Exile Sim-Turrets are sent as entity type 0, and no other creature changes", %{turret: turret} do
    assert turret.spawn_def.entity_type == 0
    [{:server_entity_create, create} | _] = BezgelorProtocol.CreatureView.packets_for(turret)
    assert %{entity_type: 0, creature_id: @turret} = SpellPacketDecode.entity_create(create)

    # The other creatures of world 3460 keep their captured entity type, and a turret of another
    # world (Creature2 32512 in world 22, entity type 13) stays a turret.
    {_, npe} = InstanceHooks.load_spawns(%{zone_id: 3460, zone_data: %{}, zone_creatures: Creatures.new(3460)})
    {:ok, captured} = BezgelorData.Store.get_creature_spawns(3460)
    captured_types = Map.new(captured.creature_spawns, &{{&1.creature_id, &1.position}, &1.entity_type})

    checked =
      for {_, c} <- npe.creatures, c.entity.creature_id != @turret,
          type = captured_types[{c.entity.creature_id, c.spawn_def.position}],
          type != nil do
        assert c.spawn_def.entity_type == type, "creature #{c.entity.creature_id} changed"
      end

    assert length(checked) > 100

    {_, other} = InstanceHooks.load_spawns(%{zone_id: 22, zone_data: %{}, zone_creatures: Creatures.new(22)})
    assert Enum.any?(Map.values(other.creatures), &(&1.entity.creature_id == 32_512 and &1.spawn_def.entity_type == 13))
  end

  test "at report 72's spot the turret turns to the player before its Charging, and the telegraph is placed along that facing",
       %{zone: zone, guid: guid, turret: %{entity: %{guid: turret}}} do
    collect_packets(0)
    stand(zone, guid, @report_72)
    eventually(fn -> charging_until(zone, turret) end, 6_000) || flunk("no charge")
    packets = collect_packets(2_000)

    {before_start, [{:server_spell_start, start} | _]} =
      Enum.split_while(packets, fn {op, d} ->
        not (op == :server_spell_start and match?(%{caster_id: ^turret, spell4_id: @charging}, SpellPacketDecode.start(d)))
      end)

    want = client_yaw(@report_72)
    %{telegraphs: [%{telegraph_id: 16_212, yaw: yaw}]} = SpellPacketDecode.start(start)
    assert same_angle?(yaw, want), "telegraph yaw #{yaw}, the player is at #{want}"

    # The body (which the client now draws the line along) is turned to that facing first.
    assert {:set_rotation, turned} = List.last(turns(before_start, turret)), "not turned: #{inspect(turns(before_start, turret))}"
    assert same_angle?(turned, want)
  end

  test "at report 72's spot a player on the line when it fires is hit; one who stepped 4.5 m off it is not",
       %{zone: zone, guid: guid, turret: %{entity: %{guid: turret}}} do
    stand(zone, guid, @report_72)
    until = eventually(fn -> charging_until(zone, turret) end, 6_000) || flunk("no charge")
    {:ok, %{health: before}} = Instance.get_entity(zone, guid)

    # Square to the line (from the turret towards the player, (-0.626, -0.780)): (0.780, -0.626).
    {x, y, z} = @report_72
    stand(zone, guid, {x + 0.780 * 4.5, y, z - 0.626 * 4.5})
    Process.sleep(until - now() + 800)
    assert {:ok, %{health: ^before}} = Instance.get_entity(zone, guid)

    # Back on it for the next charge: hit.
    stand(zone, guid, @report_72)

    assert eventually(fn -> match?({:ok, %{health: h}} when h < before, Instance.get_entity(zone, guid)) end, 12_000),
           "not hit on the line"
  end

  # The playtest's evidence: one line when the cast starts, one when it goes off (info level, which
  # the deployed server logs).
  test "the server logs where it placed the telegraph and where the target stood when it fired",
       %{zone: zone, guid: guid, turret: %{entity: %{guid: turret}}} do
    level = Logger.level()
    Logger.configure(level: :info)
    on_exit(fn -> Logger.configure(level: level) end)

    log =
      ExUnit.CaptureLog.capture_log([level: :info], fn ->
        stand(zone, guid, @report_72)
        until = eventually(fn -> charging_until(zone, turret) end, 6_000) || flunk("no charge")
        Process.sleep(until - now() + 800)
      end)

    assert log =~ ~r/\[Telegraph\] start creature #{turret} \(73494, entity type 0\) cast \d+ spell4 85469 at .* \(turned\) target #{guid} at .*telegraphs 16212@/
    assert log =~ ~r/\[Telegraph\] fire creature #{turret} cast \d+ spell4 85469 .*targets \[#{guid}\]; target #{guid} at .* 16212: along 25\.\d+ across -?0\.\d+ up -?\d+\.\d+ inside true/
  end
end
