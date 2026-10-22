defmodule BezgelorWorld.Zone.PortalPadsTest do
  @moduledoc """
  Instance portals the client offers no click for are walked into (`BezgelorWorld.Zone.PortalPads`):
  the Combat Training Room teleporters (InstancePortal rows 230-233, type 0) and the room's way
  out (70970, no row). Owner report 2026-10-21: the Dominion Tanking teleporter 71103 took a
  player with 10037 nowhere; the client sent nothing for it.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Teleporters
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor, PortalPads}

  @character_id 4382

  # Bloodfire Village, Deradune: the Dominion Tanking teleporter (designed spawn at WorldLocation2
  # 50307) and where `/c tp quest 10037` put the owner, 6 units from it.
  @pad {-5629.34, -982.012, -870.078}
  @start {-5634.71, -982.09, -867.04}

  describe "walk_in?/1" do
    test "the training teleporters and the room's way out are walked into" do
      for id <- [71_103, 71_122, 71_123, 71_124, 70_970],
          do: assert(PortalPads.walk_in?(id), "#{id}")
    end

    test "so are Stormtalon's Lair's In and Out portals (rows 13 and 14, types 0 and 2)" do
      for id <- [23_700, 23_701], do: assert(PortalPads.walk_in?(id), "#{id}")
    end

    test "a portal the client clicks, one with an activate spell, and a person are not" do
      # Transport to Fragment Zero (InstancePortal 183, type 1, activate spell 78151); W1319 -
      # Transport to Steady Traveler (portal 15, type 1, spell 30475); M.A.C. the quest giver.
      for id <- [68_961, 23_765, 70_963], do: refute(PortalPads.walk_in?(id), "#{id}")
    end
  end

  test "Teleporters.step/4 takes the trigger's radius" do
    pad = %{id: 1, position: {0.0, 0.0, 0.0}}
    {nil, armed} = Teleporters.step([pad], {10.0, 0.0, 0.0}, nil, 3.0)
    assert {nil, _} = Teleporters.step([pad], {3.5, 0.0, 0.0}, armed, 3.0)
    assert {%{id: 1}, _} = Teleporters.step([pad], {2.5, 0.0, 0.0}, armed, 3.0)
  end

  describe "in Deradune" do
    setup do
      instance_id = 900 + rem(System.unique_integer([:positive]), 90_000)
      zone = {22, instance_id}
      {:ok, _} = InstanceSupervisor.start_instance(22, instance_id, %{id: 22, name: "Deradune"})
      MemoryStore.reset(@character_id)

      on_exit(fn ->
        InstanceSupervisor.stop_instance(22, instance_id)
        MemoryStore.reset(@character_id)
      end)

      wait_until(fn -> pad_unit(zone) != nil end)
      {:ok, zone: zone, pad: pad_unit(zone)}
    end

    test "with 10037 taken, walking beside the teleporter does nothing and stepping onto it uses it",
         %{zone: zone, pad: pad} do
      seed_10037()
      guid = enter(zone, @start)

      Instance.player_moved(zone, guid, {-5631.5, -982.0, -865.0}, nil)
      Instance.player_moved(zone, guid, {-5626.0, -982.0, -866.5}, nil)
      refute_receive {:use_portal, _}, 300

      Instance.player_moved(zone, guid, @pad, nil)
      assert_receive {:use_portal, ^pad}, 2_000

      # Standing on it, it does not fire again; off and on again, it does.
      Instance.player_moved(zone, guid, {-5629.0, -982.0, -870.5}, nil)
      refute_receive {:use_portal, _}, 300
      Instance.player_moved(zone, guid, @start, nil)
      Instance.player_moved(zone, guid, @pad, nil)
      assert_receive {:use_portal, ^pad}, 2_000
    end

    test "without 10037 the teleporter is not in view and does not fire", %{zone: zone} do
      guid = enter(zone, @start)
      Instance.player_moved(zone, guid, {-5631.5, -982.0, -865.0}, nil)
      Instance.player_moved(zone, guid, @pad, nil)
      refute_receive {:use_portal, _}, 500
    end

    test "a player who arrives on it is not sent through", %{zone: zone} do
      seed_10037()
      guid = enter(zone, @pad)
      Instance.player_moved(zone, guid, {-5629.0, -982.0, -870.5}, nil)
      refute_receive {:use_portal, _}, 500
    end
  end

  defp pad_unit(zone) do
    zone
    |> Instance.creatures_in_range(@pad, 5.0, true)
    |> Enum.find_value(&(&1.entity.creature_id == 71_103 && &1.entity.guid))
  end

  defp wait_until(fun, tries \\ 100) do
    cond do
      fun.() ->
        :ok

      tries == 0 ->
        flunk("timed out")

      true ->
        Process.sleep(50)
        wait_until(fun, tries - 1)
    end
  end

  defp seed_10037,
    do:
      MemoryStore.save_quest(@character_id, %{
        id: 10_037,
        state: 1,
        flags: 2,
        objectives: [0, 0, 0],
        reset: nil
      })

  # The test process is the player's connection: it receives `{:use_portal, unit}`.
  defp enter(zone, position) do
    player = %Entity{
      guid: EntityId.player(@character_id),
      type: :player,
      name: "Zala",
      level: 13,
      position: position,
      rotation: {0.0, 0.0, 0.0},
      health: 2000,
      max_health: 2000
    }

    character = %{
      id: @character_id,
      class: 5,
      race: 5,
      level: 13,
      total_xp: 30_000,
      faction_id: 166,
      name: "Zala"
    }

    :ok = Instance.enter(zone, player, character, self())
    EntityId.player(@character_id)
  end
end
