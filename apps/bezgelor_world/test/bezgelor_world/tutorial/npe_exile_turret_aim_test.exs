defmodule BezgelorWorld.Tutorial.NpeExileTurretAimTest do
  @moduledoc """
  The Exile lane's Sim-Turrets (73494, world 3460's captured spawns, EntityType 13: a turret on the
  client) drew their Charging line straight away from the player while hitting the player
  (playtest on the real client, twice, both turrets).

  The client aims a turret itself (`Zone.CreatureCombat`, `unturned/2`): it keeps an aim vector
  at the turret's target and draws its telegraphs along it (0x14054b1b0 -> 0x1405b42d0:
  atan2(-aim.x, -aim.z)), holding it while a telegraph is up (0x14045ae10). Turning the turret's
  body (SetRotationFaceUnit when it took the player on, SetRotation for a held cast) resets the aim
  to the body's +Z row, which points behind it (0x14046cdc0). So:

    * the turret is never sent a turn, before, during or after its cast;
    * its telegraph is placed along the yaw to its target in the client's convention,
      atan2(-dx, -dz), here at an oblique angle so that a sign or half-turn error cannot hide;
    * a player on that line when it fires is hit, and one who stepped 4.5 m off it is not.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Script.{Encounter, EncounterSpec}
  alias BezgelorWorld.Scripts.TutorialMap
  alias BezgelorWorld.Test.SpellPacketDecode

  @turret 73_494
  @charging 85_469
  # The lane's first turret (captured spawn 197, yaw 0.52).
  @turret_spot {-112.69, -864.691, 470.817}
  @far {-150.0, -860.0, 380.0}
  # 20 m from it, south-east of its axis: (12, -16).
  @offset {12.0, 0.0, -16.0}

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

    assert turret.spawn_def.entity_type == 13
    # A captured spawn's viewers are registered by the player's own connection as its view syncs
    # (the client's ServerEntityCreate); this test connection is made one by hand.
    BezgelorWorld.CreatureViewers.add(turret.entity.guid, conn)
    on_exit(fn -> BezgelorWorld.CreatureViewers.remove(turret.entity.guid, conn) end)
    {:ok, zone: zone, guid: guid, turret: turret.entity.guid}
  end

  defp offset({x, y, z}, {dx, dy, dz}), do: {x + dx, y + dy, z + dz}

  defp stand(zone, guid, at) do
    {x, _, z} = at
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

  test "the turret is never turned, and its telegraph is placed along the client's yaw to the player",
       %{zone: zone, guid: guid, turret: turret} do
    collect_packets(0)
    me = offset(@turret_spot, @offset)
    stand(zone, guid, me)

    # Its first Charging and the rest of it (packets in the order sent).
    eventually(fn -> charging_until(zone, turret) end, 6_000) || flunk("no charge")
    packets = collect_packets(10_000)

    starts =
      for {:server_spell_start, d} <- packets,
          %{caster_id: ^turret, spell4_id: @charging} = s <- [SpellPacketDecode.start(d)],
          do: s

    assert [%{telegraphs: [%{telegraph_id: 16_212, yaw: yaw, position: at}]} | _] = starts

    # The direction to the player in the client's convention (yaw 0 faces -z): atan2(-dx, -dz).
    {dx, _, dz} = @offset
    want = :math.atan2(-dx, -dz)
    turn = abs(:math.fmod(yaw - want + 3 * :math.pi(), 2 * :math.pi()) - :math.pi())
    assert turn < 0.01, "telegraph yaw #{yaw}, the player is at #{want}"
    {ax, _, az} = at
    {tx, _, tz} = @turret_spot
    assert abs(ax - tx) < 0.01 and abs(az - tz) < 0.01

    assert turns(packets, turret) == [], "the turret was turned: #{inspect(turns(packets, turret))}"
  end

  # The playtest's evidence: one line when the cast starts, one when it goes off (info level, which
  # the deployed server logs).
  test "the server logs where it placed the telegraph and where the target stood when it fired",
       %{zone: zone, guid: guid, turret: turret} do
    level = Logger.level()
    Logger.configure(level: :info)
    on_exit(fn -> Logger.configure(level: level) end)

    log =
      ExUnit.CaptureLog.capture_log([level: :info], fn ->
        stand(zone, guid, offset(@turret_spot, @offset))
        until = eventually(fn -> charging_until(zone, turret) end, 6_000) || flunk("no charge")
        Process.sleep(until - now() + 800)
      end)

    assert log =~ ~r/\[Telegraph\] start creature #{turret} \(73494, entity type 13\) cast \d+ spell4 85469 at .* \(turret: not turned, aims itself\) target #{guid} at .*telegraphs 16212@/
    assert log =~ ~r/\[Telegraph\] fire creature #{turret} cast \d+ spell4 85469 .*targets \[#{guid}\]; target #{guid} at .* 16212: along 20\.\d+ across -?0\.\d+ up -?\d+\.\d+ inside true/
  end

  test "a player on the oblique line when it fires is hit; one who stepped 4.5 m off it is not",
       %{zone: zone, guid: guid, turret: turret} do
    me = offset(@turret_spot, @offset)
    stand(zone, guid, me)
    until = eventually(fn -> charging_until(zone, turret) end, 6_000) || flunk("no charge")
    {:ok, %{health: before}} = Instance.get_entity(zone, guid)

    # Off the line, square to it: the line runs along (0.6, -0.8), so (0.8, 0.6) is across it.
    stand(zone, guid, offset(me, {0.8 * 4.5, 0.0, 0.6 * 4.5}))
    Process.sleep(until - now() + 800)
    assert {:ok, %{health: ^before}} = Instance.get_entity(zone, guid)

    # Back on it for the next charge: hit.
    stand(zone, guid, me)

    assert eventually(fn -> match?({:ok, %{health: h}} when h < before, Instance.get_entity(zone, guid)) end, 12_000),
           "not hit on the line"
  end
end
