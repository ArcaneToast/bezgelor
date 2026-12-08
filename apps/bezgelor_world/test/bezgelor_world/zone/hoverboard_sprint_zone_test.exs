defmodule BezgelorWorld.Zone.HoverboardSprintZoneTest do
  @moduledoc """
  A hoverboard rider's sprint and its flame trail in a zone instance, with
  `:hoverboard_sprint` on and off. Spells: 80531 Hoverboard Sprint - Tier 2,
  82298 its visual (while moving), 80530 Mount Sprint - Tier 2.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  # [PMOUNT] Summon Spell - Hoverboard - Flux (UnitVehicle 411, type 4); the ground Equivar.
  @flux 38_544
  @equivar 2823
  @guid EntityId.player(93)
  @pos {1000.0, 10.0, 1000.0}
  # Extra Gas: a speed pad's boost, MountSpeedMultiplier x1.5 for 1 s.
  @pad_boost 85_424

  setup do
    before = Application.get_env(:bezgelor_world, :hoverboard_sprint, false)
    Application.put_env(:bezgelor_world, :hoverboard_sprint, true)
    world_id = 970_000 + System.unique_integer([:positive])
    {:ok, _pid} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})

    on_exit(fn ->
      InstanceSupervisor.stop_instance(world_id, 1)
      Application.put_env(:bezgelor_world, :hoverboard_sprint, before)
    end)

    {:ok, zone: {world_id, 1}}
  end

  # A fake connection that reports the speeds the movement check is told.
  defp connection do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:speed_property, property, value} -> send(test, {:speed, property, value})
          _ -> :ok
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  defp enter(zone) do
    player = %Entity{
      guid: @guid,
      type: :player,
      name: "Rider",
      level: 14,
      position: @pos,
      rotation: {0.5, 0.0, 0.0},
      health: 100,
      max_health: 100
    }

    character = %{id: 93, name: "Rider", race: 1, sex: 0, class: 1, level: 14, faction_id: 167}
    :ok = Instance.enter(zone, player, character, connection())
  end

  defp auras(zone), do: Instance.spell_state(zone, @guid).auras |> MapSet.new(& &1.spell4_id)
  defp has?(zone, spell4_id), do: spell4_id in auras(zone)

  defp eventually(check, left \\ 5_000) do
    cond do
      check.() ->
        true

      left <= 0 ->
        false

      true ->
        Process.sleep(50)
        eventually(check, left - 50)
    end
  end

  # The last value of `property` the connection was told.
  defp speed(property, last \\ nil) do
    receive do
      {:speed, ^property, value} -> speed(property, value)
    after
      300 -> last
    end
  end

  defp mount(zone, spell4_id) do
    enter(zone)
    Instance.cast_spell(zone, @guid, %{spell4_id: spell4_id})
    # 52539, the riding skill, lands with every mount.
    assert eventually(fn -> has?(zone, 52_539) end)
  end

  # Ride for `ms`, a movement update every 100 ms, from step `from`.
  defp ride(zone, ms, from \\ 0) do
    {x, y, z} = @pos

    for i <- 1..div(ms, 100) do
      Instance.player_moved(zone, @guid, {x + (from + i) * 2.0, y, z}, nil)
      Process.sleep(100)
    end
  end

  test "Run mode: the board is at x1.0 until the sprint key, x1.5 while it is held", %{zone: zone} do
    mount(zone, @flux)
    Instance.mobility(zone, @guid, {:move_speed, 1})
    refute has?(zone, 80_530)
    refute has?(zone, 80_531)
    assert speed(191) == 1.0

    Instance.mobility(zone, @guid, {:sprint, true})
    assert eventually(fn -> has?(zone, 80_531) end)
    assert speed(191) == 1.5

    Instance.mobility(zone, @guid, {:sprint, false})
    assert eventually(fn -> not has?(zone, 80_531) end)
    assert speed(191) == 1.0
  end

  test "Sprint mode gives the board its free sprint, as fast as before", %{zone: zone} do
    mount(zone, @flux)
    Instance.mobility(zone, @guid, {:move_speed, 2})
    assert eventually(fn -> has?(zone, 80_531) end)
    assert speed(191) == 1.5
    refute has?(zone, 80_530)
  end

  test "the trail runs while a sprinting rider moves and stops when it stops", %{zone: zone} do
    mount(zone, @flux)
    Instance.mobility(zone, @guid, {:move_speed, 2})
    assert eventually(fn -> has?(zone, 80_531) end)
    refute has?(zone, 82_298)

    ride(zone, 1_000)
    assert has?(zone, 82_298)

    assert eventually(fn -> not has?(zone, 82_298) end, 3_000)
    assert has?(zone, 80_531)

    ride(zone, 1_000, 10)
    assert has?(zone, 82_298)
  end

  test "the key pressed while already moving starts the trail; releasing ends it", %{zone: zone} do
    mount(zone, @flux)
    Instance.mobility(zone, @guid, {:move_speed, 1})
    ride(zone, 500)
    refute has?(zone, 82_298)

    Instance.mobility(zone, @guid, {:sprint, true})
    ride(zone, 800, 5)
    assert has?(zone, 82_298)

    Instance.mobility(zone, @guid, {:sprint, false})
    ride(zone, 300, 13)
    refute has?(zone, 82_298)
    refute has?(zone, 80_531)
  end

  test "a speed pad's boost multiplies with the board's sprint and leaves it on", %{zone: zone} do
    mount(zone, @flux)
    Instance.mobility(zone, @guid, {:move_speed, 2})
    assert eventually(fn -> has?(zone, 80_531) end)
    assert speed(191) == 1.5

    Instance.cast_spell(zone, @guid, %{spell4_id: @pad_boost, target_id: @guid, user_initiated: false})
    assert_receive {:speed, 191, 2.25}, 2_000
    assert has?(zone, 80_531)
    assert eventually(fn -> not has?(zone, @pad_boost) end, 4_000)
    assert speed(191) == 1.5
  end

  test "dismounting leaves no board sprint or trail", %{zone: zone} do
    mount(zone, @flux)
    Instance.mobility(zone, @guid, {:move_speed, 2})
    ride(zone, 800)
    assert has?(zone, 82_298)

    Instance.dismount(zone, @guid)
    assert eventually(fn -> not has?(zone, 80_531) end)
    refute has?(zone, 82_298)
    refute has?(zone, 52_539)
  end

  test "a ground mount keeps Mount Sprint and ignores the key", %{zone: zone} do
    mount(zone, @equivar)
    Instance.mobility(zone, @guid, {:move_speed, 1})
    assert eventually(fn -> has?(zone, 80_530) end)
    Instance.mobility(zone, @guid, {:sprint, true})
    refute eventually(fn -> has?(zone, 80_531) end, 500)
    assert has?(zone, 80_530)
  end

  test "with the switch off a hoverboard is as before: Mount Sprint, no key, no trail", %{zone: zone} do
    Application.put_env(:bezgelor_world, :hoverboard_sprint, false)
    mount(zone, @flux)
    Instance.mobility(zone, @guid, {:move_speed, 2})
    Instance.mobility(zone, @guid, {:sprint, true})
    ride(zone, 800)
    assert has?(zone, 80_530)
    refute has?(zone, 80_531)
    refute has?(zone, 82_298)
  end
end
