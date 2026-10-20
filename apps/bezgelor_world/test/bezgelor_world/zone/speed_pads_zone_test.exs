defmodule BezgelorWorld.Zone.SpeedPadsZoneTest do
  @moduledoc """
  A hoverboard speed pad in the New Player Experience, end to end in a zone
  instance: a mounted player crossing pad creature 73461 gets its boost spell
  85424's aura (MountSpeedMultiplier x1.5; 3000 ms, a designed change to the
  client's 1000 ms in spell_effect_overrides.json), the client sees the new
  speed, and the boost expires after 3 s. The holorings (73416) fire on a
  rider who flies through the ring, raise the Power Boost tier ring by ring,
  and a rider who passes one closely logs a near-miss debug line.
  """
  use BezgelorDb.DataCase

  import ExUnit.CaptureLog

  alias BezgelorCore.{AI, Entity, EntityId}
  alias BezgelorWorld.Zone.{Creatures, Instance, InstanceSupervisor, SpeedPads}

  # The New Player Experience's riding course.
  @world 3460
  @pad 73_461
  # The pads' boost: MountSpeedMultiplier x1.5 for 3000 ms (designed; the client row says 1000).
  @boost 85_424
  @mount_speed 191

  # Pad spawn 40 of world 3460 (`creature_spawns.json`): the first 73461 pad.
  @pad_position {-56.15104, -873.442, -272.94214}
  @before_pad {-70.0, -873.442, -272.94214}
  @after_pad {0.0, -873.442, -272.94214}
  # 12 units to the side: the segment misses the pad's 2 m radius.
  @miss_before {-70.0, -885.0, -272.94214}
  @miss_after {0.0, -885.0, -272.94214}

  # Two holorings of world 3460 61.6 m apart (spawns 89 and 90 in
  # `creature_spawns.json`), both facing along z (yaw about 0); their trigger
  # is centred on the spawn point (`center_height` 0) with radius 8.8.
  @ring 73_416
  @ring_a {48.37097, -823.3889, 92.35774}
  @ring_b {43.445217, -824.4088, 31.00625}
  # The proxy's Power Boost tiers: x1.3, then x1.5 while the first is on.
  @tier1 84_387
  @tier2 85_479

  @rider EntityId.player(71)
  @character %{id: 71, name: "Rider", race: 1, sex: 0, class: 1, level: 3, faction_id: 167}

  setup do
    {:ok, _pid} =
      InstanceSupervisor.start_instance(@world, 1, %{id: @world, name: "Rider's Reef"})

    on_exit(fn -> InstanceSupervisor.stop_instance(@world, 1) end)
    {:ok, zone: {@world, 1}}
  end

  defp connection do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, data}} -> send(test, {:sent, opcode, data})
          _ -> :ok
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  defp enter(zone, conn, position, mounted?) do
    player = %Entity{
      guid: @rider,
      type: :player,
      name: "Rider",
      level: 3,
      position: position,
      rotation: {0.0, 0.0, 0.0},
      health: 100,
      max_health: 100
    }

    :ok = Instance.enter(zone, player, @character, conn)
    if mounted?, do: put_mount(zone, position)
  end

  # Ride a hoverboard: `info.mount` is what `Zone.SpeedPads` reads (a summoned
  # mount would do the same through the riding spells).
  defp put_mount(_zone, position) do
    mount = %{
      guid: 1_000_071,
      owner: @rider,
      spell4_id: 28_223,
      creature_id: 8_725,
      vehicle_id: 411,
      item_display_id: 0,
      display_info: 0,
      position: position,
      rotation: {0.0, 0.0, 0.0},
      faction: 167
    }

    :sys.replace_state(Instance.via_tuple(@world, 1), fn s ->
      put_in(s.player_info[@rider].mount, mount)
    end)
  end

  defp auras(zone), do: Instance.spell_state(zone, @rider)[:auras] || []

  defp boost_auras(zone), do: Enum.filter(auras(zone), &(&1.spell4_id == @boost))

  # ServerEntityPropertiesUpdate with only MountSpeedMultiplier (191): unit 32 bits,
  # one entry, property, base float32, value float32.
  defp mount_speed(
         {:server_entity_properties_update,
          <<_unit::little-32, 1, @mount_speed, _base::little-float-32, value::little-float-32,
            _::binary>>}
       ),
       do: value

  defp mount_speed(_packet), do: nil

  test "a mounted rider crossing a pad gets its boost aura; MountSpeedMultiplier rises and expires after 3 s",
       %{zone: zone} do
    conn = connection()
    enter(zone, conn, @before_pad, true)

    # The segment passes through the pad (both ends are off it, the pad midway).
    Instance.player_moved(zone, @rider, @after_pad, {0.0, 0.0, 0.0})

    # The boost's aura, with the spell's own x1.5 modifier, lasts 3000 ms.
    assert [aura] = wait_for_boost(zone, 3_000)
    assert_in_delta aura.remaining_ms, 3_000, 1_000

    spell_boost =
      for effect <- BezgelorData.Store.get_spell4_effects(@boost),
          effect.effectType == 0x0B,
          do: BezgelorWorld.Spell.PropertyModifiers.from_effect(effect)

    assert [%{property: @mount_speed, percentage: 1.5}] = spell_boost

    # The client is told the new MountSpeedMultiplier: the riding spells' 1.5
    # times the boost's 1.5 (both are UnitPropertyModifiers on property 191).
    assert wait_for_property(conn, 2.25, 3_000), "no MountSpeedMultiplier update from the boost"

    # It expires after its three seconds.
    assert wait_until(fn -> boost_auras(zone) == [] end, 5_000)

    assert wait_for_property(conn, 1.5, 3_000),
           "MountSpeedMultiplier did not fall back when the boost expired"
  end

  test "an unmounted player crossing a pad gets nothing", %{zone: zone} do
    conn = connection()
    enter(zone, conn, @before_pad, false)

    Instance.player_moved(zone, @rider, @after_pad, {0.0, 0.0, 0.0})
    refute_receive {:sent, :server_spell_start, _}, 500
    assert boost_auras(zone) == []
  end

  test "a mounted rider whose movement misses the pad gets nothing", %{zone: zone} do
    enter(zone, connection(), @miss_before, true)

    Instance.player_moved(zone, @rider, @miss_after, {0.0, 0.0, 0.0})
    assert boost_auras(zone) == []
  end

  test "the zone indexes all 22 holorings, live, with the ring's trigger", %{zone: zone} do
    state = wait_for_pads(zone)
    rings = Enum.filter(state.speed_pads, &(&1.creature_id == @ring))

    assert length(rings) == 22
    assert Enum.all?(rings, &(&1.radius == 8.8 and &1.spell4_id == 85_483))
    assert Enum.any?(rings, &(&1.position == @ring_a))

    now = System.monotonic_time(:millisecond)

    for ring <- rings do
      creature = Creatures.get(state.zone_creatures, ring.guid, now)
      assert creature != nil
      refute AI.dead?(creature.ai)
      refute Map.get(creature, :despawned, false)
    end
  end

  test "flying through a ring 2 m off its centre fires it; the next ring raises the tier",
       %{zone: zone} do
    wait_for_pads(zone)
    conn = connection()
    # 2 m to the side of ring A's centre, through the ring along z. The old
    # 1 m rule (model 3344's hitRadius) would miss it.
    enter(zone, conn, offset(@ring_a, 2.0, 18.0), true)
    Instance.player_moved(zone, @rider, offset(@ring_a, 2.0, -18.0), {0.0, 0.0, 0.0})

    assert wait_until(fn -> has_aura?(zone, @tier1) end, 3_000), "ring A cast no Power Boost"

    # Ring B within the tier's 6 s: the proxy casts the next tier.
    Instance.player_moved(zone, @rider, offset(@ring_b, 2.0, 18.0), {0.0, 0.0, 0.0})
    Instance.player_moved(zone, @rider, offset(@ring_b, 2.0, -18.0), {0.0, 0.0, 0.0})

    assert wait_until(fn -> has_aura?(zone, @tier2) end, 3_000), "ring B did not raise the tier"
  end

  test "a rider passing a ring closely, not through it, logs one near-miss line", %{zone: zone} do
    wait_for_pads(zone)
    Logger.put_module_level(SpeedPads, :debug)
    on_exit(fn -> Logger.delete_module_level(SpeedPads) end)

    enter(zone, connection(), offset(@ring_a, 15.0, 18.0), true)

    log =
      capture_log([level: :debug], fn ->
        # 15 m from the centre (radius 8.8, near-miss band 26.4), twice within 1 s.
        Instance.player_moved(zone, @rider, offset(@ring_a, 15.0, -18.0), {0.0, 0.0, 0.0})
        Instance.player_moved(zone, @rider, offset(@ring_a, 15.0, -30.0), {0.0, 0.0, 0.0})
        _ = Instance.spell_state(zone, @rider)
      end)

    assert [_] = Regex.scan(~r/\[SpeedPad\] \d+ near miss #{@ring} at 15\.0 m/, log)
    refute log =~ "crosses #{@ring}"
    refute has_aura?(zone, @tier1)
  end

  test "the pad's radius and its spawn are as the data says" do
    assert BezgelorWorld.Zone.SpeedPads.radius(@pad) == 2.0
    assert {_x, _y, _z} = @pad_position
    assert BezgelorData.Store.get_speed_pad(@pad) |> elem(0) == :ok
  end

  defp has_aura?(zone, spell4_id), do: Enum.any?(auras(zone), &(&1.spell4_id == spell4_id))

  # `{x, y, z}` moved `dx` along x and `dz` along z.
  defp offset({x, y, z}, dx, dz), do: {x + dx, y, z + dz}

  # The instance indexes its pads once its spawns are loaded.
  defp wait_for_pads(zone) do
    via = Instance.via_tuple(elem(zone, 0), elem(zone, 1))
    assert wait_until(fn -> :sys.get_state(via).speed_pads != [] end, 10_000)
    :sys.get_state(via)
  end

  defp wait_for_boost(zone, timeout) do
    if boost_auras(zone) != [] do
      boost_auras(zone)
    else
      case wait_until(fn -> boost_auras(zone) != [] end, timeout) do
        true -> boost_auras(zone)
        false -> []
      end
    end
  end

  defp wait_for_property(conn, expected, timeout) do
    deadline = System.monotonic_time(:millisecond) + timeout
    do_wait_property(conn, expected, deadline)
  end

  defp do_wait_property(conn, expected, deadline) do
    remaining = max(deadline - System.monotonic_time(:millisecond), 0)

    receive do
      {:sent, :server_entity_properties_update, data} ->
        if match = mount_speed({:server_entity_properties_update, data}) do
          if Float.round(match / 1, 2) == expected,
            do: true,
            else: do_wait_property(conn, expected, deadline)
        else
          do_wait_property(conn, expected, deadline)
        end

      {:sent, _op, _data} ->
        do_wait_property(conn, expected, deadline)
    after
      remaining -> false
    end
  end

  defp wait_until(fun, timeout) do
    deadline = System.monotonic_time(:millisecond) + timeout
    do_wait(fun, deadline)
  end

  defp do_wait(fun, deadline) do
    cond do
      fun.() ->
        true

      System.monotonic_time(:millisecond) > deadline ->
        false

      true ->
        Process.sleep(20)
        do_wait(fun, deadline)
    end
  end
end
