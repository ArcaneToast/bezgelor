defmodule BezgelorWorld.Zone.CreatureAwarenessZoneTest do
  @moduledoc """
  The awareness eye in a running zone (`BezgelorWorld.Zone.CreatureAwareness`): it shows on a creature a player stands
  near, and never on one that is fighting, however the fight began.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorWorld.Zone.{CreatureAwareness, Creatures}

  @at {1000.0, 10.0, 1000.0}
  @near {1016.0, 10.0, 1000.0}
  @edge {1019.5, 10.0, 1000.0}
  @close {1004.0, 10.0, 1000.0}

  setup do
    Application.put_env(:bezgelor_world, :creature_awareness, grow_ms: 10_000)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :creature_awareness) end)
    {zone, world_id} = start_zone()
    %{zone: zone, guid: spawn_creature(world_id, @at, health: 100_000)}
  end

  defp eyes(c) do
    {blue, red} = CreatureAwareness.eyes()
    for {_id, %{spell4_id: id}} <- Map.get(c, :auras, %{}), id in [blue, red], do: id
  end

  # The longest time (ms) without an eye until the red one is up.
  defp until_red(zone, guid, red, shown_at, gap) do
    up = eyes(creature(zone, guid))
    now = System.monotonic_time(:millisecond)
    assert length(up) <= 1, "it shows #{inspect(up)}"
    gap = max(gap, now - shown_at)

    if up == [red] do
      gap
    else
      Process.sleep(5)
      until_red(zone, guid, red, if(up == [], do: shown_at, else: now), gap)
    end
  end

  # No eye on it for `ms` of its fight.
  defp no_eye_in_combat(zone, guid, ms) do
    for _ <- 1..div(ms, 50) do
      c = creature(zone, guid)
      assert c.ai.state == :combat
      assert eyes(c) == []
      Process.sleep(50)
    end
  end

  test "blue, then red, never both, then none once it attacks the player who stayed", %{zone: zone, guid: guid} do
    {blue, red} = CreatureAwareness.eyes()
    enter_player(zone, 1, position: @near, health: 100_000)

    eventually(fn -> blue in eyes(creature(zone, guid)) end)

    # Never both; the blue one goes just before the red one is cast.
    gap = until_red(zone, guid, red, System.monotonic_time(:millisecond), 0)
    assert gap <= 150, "no eye for #{gap} ms"

    eventually(fn -> creature(zone, guid).ai.state == :combat end)
    no_eye_in_combat(zone, guid, 1_500)
  end

  test "with the real timings an eye is cast before the last one has played (2.2 s), until it attacks", %{zone: zone, guid: guid} do
    Application.delete_env(:bezgelor_world, :creature_awareness)
    conn = connection(1)
    view(guid, conn)
    enter_player(zone, 1, position: @edge, health: 100_000, connection: conn)

    assert_receive {:sent, 1, :server_spell_go, _}, 3_000
    started = System.monotonic_time(:millisecond)
    casts = eye_casts(started, [started])

    # Blue at 0, red at 1 s, then the attack at 2 s.
    assert length(casts) == 2, "eyes cast at #{inspect(Enum.map(casts, &(&1 - started)))} ms"

    for {a, b} <- Enum.zip(casts, tl(casts) ++ [System.monotonic_time(:millisecond)]),
        do: assert(b - a <= 2_200, "no eye for #{b - a - 2_200} ms")
  end

  for {kind, id} <- [burrowed: 24_168, cloaked: 19_900] do
    test "a #{kind} creature takes its stance for a player it notices, with no eye, and attacks", %{zone: {world, instance} = zone, guid: guid} do
      :sys.replace_state(BezgelorWorld.Zone.Instance.via_tuple(world, instance), fn state ->
        put_in(state.zone_creatures.creatures[guid].entity.creature_id, unquote(id))
      end)

      conn = connection(1)
      view(guid, conn)
      # In front of it (it looks along -z): the cloaked one is a humanoid.
      enter_player(zone, 1, position: {1000.0, 10.0, 984.0}, health: 100_000, connection: conn)

      assert_receive {:sent, 1, :server_unit_aware, <<^guid::little-32, _::binary>>}, 3_000
      assert_receive {:sent, 1, :server_entity_stand_state, _}, 1_000

      eventually(fn ->
        c = creature(zone, guid)
        assert eyes(c) == []
        c.ai.state == :combat
      end)
    end
  end

  test "the stance and the aware cue come after the eye, not before it", %{zone: zone, guid: guid} do
    conn = connection(1)
    view(guid, conn)
    enter_player(zone, 1, position: @near, health: 100_000, connection: conn)

    assert_receive {:sent, 1, :server_spell_go, _}, 3_000
    eye_at = System.monotonic_time(:millisecond)
    refute_received {:sent, 1, :server_entity_stand_state, _}
    refute_received {:sent, 1, :server_unit_aware, _}

    assert_receive {:sent, 1, :server_entity_stand_state, _}, 900
    assert System.monotonic_time(:millisecond) - eye_at >= CreatureAwareness.stance_delay_ms() - 50
    assert_received {:sent, 1, :server_unit_aware, _}
  end

  # A Scarhide Raider (Creature2 24140) plays an idle emote about every 11 s, and is put back to State0 when it ends:
  # one that had noticed a player lost its stance to it (a tester, 2026-12-29).
  test "no idle emote is played, or ends, on a creature that has noticed a player", %{zone: {world, instance} = zone, guid: guid} do
    conn = connection(1)
    view(guid, conn)
    now = System.monotonic_time(:millisecond)

    :sys.replace_state(BezgelorWorld.Zone.Instance.via_tuple(world, instance), fn state ->
      update_in(state.zone_creatures.creatures[guid], fn c ->
        c
        |> put_in([:entity, Access.key(:creature_id)], 24_140)
        |> Map.merge(%{emote_ends_at: now + 1_800, next_emote_at: now + 1_800})
      end)
    end)

    # In front of it (it looks along -z): the Raider is a humanoid.
    enter_player(zone, 1, position: {1000.0, 10.0, 984.0}, health: 100_000, connection: conn)
    assert_receive {:sent, 1, :server_spell_go, _}, 1_500

    state0 = BezgelorProtocol.Packets.World.ServerEntityStandState.state0()
    {poses, emotes} = until_combat({[], []})
    assert emotes == [], "it played #{length(emotes)} idle emote(s) while aware"
    refute state0 in poses, "put back to State0 while aware: stand states #{inspect(poses)}"
    refute Map.has_key?(creature(zone, guid), :emote_ends_at)
  end

  defp until_combat({poses, emotes}) do
    receive do
      {:sent, 1, :server_entity_stand_state, <<_guid::little-32, pose, _::binary>>} -> until_combat({poses ++ [pose], emotes})
      {:sent, 1, :server_emote, data} -> until_combat({poses, emotes ++ [data]})
      {:sent, 1, :server_unit_entered_combat, _} -> {poses, emotes}
    after
      6_000 -> flunk("it never attacked")
    end
  end

  test "a player who leaves: the creature is told to stand down, once, and there is no fight", %{zone: zone, guid: guid} do
    conn = connection(1)
    view(guid, conn)
    player = enter_player(zone, 1, position: @edge, health: 100_000, connection: conn)
    assert_receive {:sent, 1, :server_unit_aware, <<^guid::little-32, _::binary>>}, 3_000
    refute_received {:sent, 1, :server_unit_unaware, _}

    move(zone, player, {1060.0, 10.0, 1000.0})
    assert_receive {:sent, 1, :server_unit_unaware, <<^guid::little-32>>}, 4_000
    assert eyes(creature(zone, guid)) == []
    refute_receive {:sent, 1, :server_unit_unaware, _}, 1_200
    refute_received {:sent, 1, :server_unit_entered_combat, _}
  end

  test "the player its zone reaches hears the aggro sting, and the creature does not stand down", %{zone: zone, guid: guid} do
    conn = connection(1)
    view(guid, conn)
    enter_player(zone, 1, position: @near, health: 100_000, connection: conn)
    me = BezgelorCore.EntityId.player(1)

    assert_receive {:sent, 1, :server_entity_aggro_switch, <<^guid::little-32, ^me::little-32>>}, 6_000
    refute_received {:sent, 1, :server_unit_unaware, _}
  end

  test "a creature that is fighting by then does not take notice" do
    assert CreatureAwareness.take_notice(%{entity: %{guid: 1}}, 0, 0) == %{entity: %{guid: 1}}
  end

  test "a patrolling creature stops for a player it notices, and walks on from there when they leave", %{zone: {world, instance} = zone, guid: guid} do
    Application.put_env(:bezgelor_world, :creature_awareness, grow_ms: 60_000)
    conn = connection(1)
    view(guid, conn)
    x = fn -> zone |> creature(guid) |> BezgelorWorld.Zone.CreatureCombat.current_position(System.monotonic_time(:millisecond)) |> elem(0) end

    # It walks to +x, towards the player.
    :sys.replace_state(BezgelorWorld.Zone.Instance.via_tuple(world, instance), fn state ->
      points = for px <- [1000.0, 1060.0], do: %{position: {px, 10.0, 1000.0}, pause_ms: 0}
      ai = BezgelorCore.AI.new(@at, patrol_waypoints: points, patrol_speed: 2.0)
      %{state | zone_creatures: Creatures.update(state.zone_creatures, guid, &%{&1 | ai: ai})}
    end)

    # (a creature with no player about does not patrol)
    player = enter_player(zone, 1, position: {1000.0, 10.0, 1045.0}, health: 100_000, connection: conn)
    eventually(fn -> x.() > 1000.5 end)
    refute CreatureAwareness.aware?(creature(zone, guid))
    move(zone, player, {1020.0, 10.0, 1000.0})
    assert_receive {:sent, 1, :server_entity_stand_state, _}, 3_000

    stopped = x.()
    assert stopped > 1000.5
    # It is told to stop and to face the player, and stays there.
    assert_receive {:sent, 1, :server_entity_command, _}, 100
    Process.sleep(2_300)
    assert x.() == stopped
    assert CreatureAwareness.aware?(creature(zone, guid))

    move(zone, player, {1000.0, 10.0, 1090.0})
    eventually(fn -> not CreatureAwareness.aware?(creature(zone, guid)) end)
    # On from where it stopped, not from where it would have been.
    assert_in_delta x.(), stopped, 1.0
    eventually(fn -> x.() > stopped + 1.0 end)
  end

  # The times of the creature's casts until it enters combat.
  defp eye_casts(started, casts) do
    receive do
      {:sent, 1, :server_spell_go, _} -> eye_casts(started, casts ++ [System.monotonic_time(:millisecond)])
      {:sent, 1, :server_unit_entered_combat, _} -> casts
    after
      4_000 -> flunk("it never attacked")
    end
  end

  test "the eye goes when the player steps into its aggro zone", %{zone: zone, guid: guid} do
    player = enter_player(zone, 1, position: @near, health: 100_000)
    eventually(fn -> eyes(creature(zone, guid)) != [] end)

    move(zone, player, @close)
    eventually(fn -> creature(zone, guid).ai.state == :combat end)
    no_eye_in_combat(zone, guid, 1_500)
  end

  test "an eye cast just before the fight began does not land in it", %{zone: zone, guid: guid} do
    {blue, red} = CreatureAwareness.eyes()
    enter_player(zone, 1, position: @near, health: 100_000)

    %{zone_creatures: cs} = eventually(fn ->
      state = zone_state(zone)
      if blue in eyes(state.zone_creatures.creatures[guid]), do: state
    end)

    now = System.monotonic_time(:millisecond)
    [%{} = aura] = for {_, %{spell4_id: ^blue} = a} <- cs.creatures[guid].auras, do: a
    fighting = Creatures.enter_combat(cs, guid, BezgelorCore.EntityId.player(1), now)
    fighting = if match?({_, %Creatures{}}, fighting), do: elem(fighting, 1), else: fighting

    assert eyes(fighting.creatures[guid]) == []

    for eye <- [blue, red] do
      late = Creatures.apply_aura(fighting, guid, %{aura | spell4_id: eye}, now)
      assert eyes(late.creatures[guid]) == [], "the eye #{eye} landed on a fighting creature"
    end
  end
end
