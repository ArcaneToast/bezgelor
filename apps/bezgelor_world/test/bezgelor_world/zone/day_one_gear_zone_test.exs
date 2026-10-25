defmodule BezgelorWorld.Zone.DayOneGearZoneTest do
  @moduledoc """
  The overkill gear mode of the day-one run (`BezgelorWorld.DayOne.Gear`) in a real zone instance:
  a player one hit from death is killed by a hostile Famished Boreal Snowstalker (Creature2 11441)
  as a levelling character, and survives the same creature once made overkill; the zone's own
  properties for the player carry the boost, and re-applying it after the properties were
  recomputed (a level-up or a gear change does that) restores it.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{AI, Entity, EntityId}
  alias BezgelorWorld.DayOne.Gear
  alias BezgelorWorld.{CreatureManager, CreatureViewers}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @snowstalker 11441
  @player EntityId.player(92)
  @player_pos {1000.0, 10.0, 1000.0}

  setup do
    world_id = 950_000 + System.unique_integer([:positive])
    {:ok, _zone_pid} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    on_exit(fn -> InstanceSupervisor.stop_instance(world_id, 1) end)
    {:ok, zone: {world_id, 1}, world_id: world_id}
  end

  # A hostile creature (faction 171 vs the player's 166) at `position`, standing still.
  defp snowstalker(world_id, position) do
    {:ok, guid} = CreatureManager.spawn_creature(1, position, world_id)

    :ok =
      Instance.update_creature({world_id, 1}, guid, fn c ->
        %{
          c
          | entity: %{c.entity | creature_id: @snowstalker, level: 3},
            ai: AI.new(position, wander_enabled: false)
        }
        |> Map.put(:spawn_def, %{faction1: 171, faction2: 171, entity_type: 0})
      end)

    guid
  end

  # A connection that swallows what the zone sends it.
  defp connection do
    spawn_link(fn ->
      loop = fn loop ->
        receive do
          _ -> loop.(loop)
        end
      end

      loop.(loop)
    end)
  end

  defp enter(zone, conn) do
    player = %Entity{
      guid: @player,
      type: :player,
      name: "Bait",
      level: 3,
      position: @player_pos,
      rotation: {0.0, 0.0, 0.0},
      health: 100,
      max_health: 100
    }

    character = %{id: 92, name: "Bait", race: 1, sex: 0, class: 1, level: 3, faction_id: 166}
    :ok = Instance.enter(zone, player, character, conn)
  end

  defp player(zone) do
    {:ok, entity} = Instance.get_entity(zone, @player)
    entity
  end

  defp properties(zone) do
    {world, instance} = zone
    %{player_info: players} = :sys.get_state(Instance.via_tuple(world, instance))
    players[@player].properties
  end

  defp eventually(fun, timeout) do
    deadline = System.monotonic_time(:millisecond) + timeout
    wait = fn wait ->
      cond do
        fun.() -> true
        System.monotonic_time(:millisecond) > deadline -> false
        true -> Process.sleep(50) && wait.(wait)
      end
    end

    wait.(wait)
  end

  test "a levelling character one hit from death is killed by the creature", %{zone: zone, world_id: w} do
    conn = connection()
    enter(zone, conn)
    :ok = Instance.update_entity(zone, @player, &%{&1 | health: 1})
    guid = snowstalker(w, {1004.0, 10.0, 1000.0})
    CreatureViewers.add(guid, conn)

    assert eventually(fn -> player(zone).health == 0 end, 8_000)
    CreatureViewers.remove(guid, conn)
  end

  test "an overkill character is hit by the same creature and does not die", %{zone: zone, world_id: w} do
    conn = connection()
    enter(zone, conn)
    :ok = Instance.update_entity(zone, @player, &%{&1 | health: 1})
    assert :ok = Gear.apply(zone, @player)

    assert player(zone).max_health == Gear.health()
    assert player(zone).health == Gear.health()

    guid = snowstalker(w, {1004.0, 10.0, 1000.0})
    CreatureViewers.add(guid, conn)

    # The creature lands a hit (health below full) and the player is still standing after more.
    assert eventually(fn -> player(zone).health < Gear.health() end, 8_000)
    Process.sleep(1_500)
    assert player(zone).health > 0
    refute player(zone).is_dead
    CreatureViewers.remove(guid, conn)
  end

  test "the boost is in the zone's properties for the player and is restored after a recompute", %{zone: zone} do
    conn = connection()
    enter(zone, conn)
    plain = properties(zone)
    refute Gear.boosted?(plain)

    assert :ok = Gear.apply(zone, @player)
    boosted = properties(zone)
    assert Gear.boosted?(boosted)
    assert boosted[35] == plain[35] * Gear.power_factor()

    # A second apply changes nothing more (the power is not multiplied again).
    assert :ok = Gear.apply(zone, @player)
    assert properties(zone) == boosted

    # A level-up recomputes the properties from the character: the boost is gone until the next apply.
    {world, instance} = zone
    :sys.replace_state(Instance.via_tuple(world, instance), fn state ->
      put_in(state.player_info[@player].properties, plain)
    end)

    refute Gear.boosted?(properties(zone))
    assert :ok = Gear.apply(zone, @player)
    assert properties(zone) == boosted
  end

  test "a zone that does not exist is an error, not a crash" do
    assert Gear.apply({999_999_999, 1}, @player) == :error
  end
end
