defmodule BezgelorWorld.Zone.StasisFieldsTest do
  @moduledoc """
  bez-6t8 (player report 11): "Jump through stasis fields to free the Dominion
  soldiers" — Stasis, Interrupted (8855), QuestObjective 15897 (type 5
  ActivateEntity, count 4, TargetGroup 6671 = the Dominion Soldiers 47687 and
  47688). The soldiers and their Exile Stasis Fields (47684) have no activate
  spell and no activation prompt: no press or cast exists to free them, so a
  live player could not advance the objective (the day-one bot "freed" them
  by killing them, which a client cannot target). The client's mechanic is
  movement — the field pops when jumped through. `inert_units_moved/3`
  credits the activation when the player comes within a few units of an
  inert scenery unit (Faction2 219, inert: `ObjectiveRules.inert_scenery?/1`).
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Zone.Instance

  # A Dominion Soldier spawn and its Exile Stasis Field in Crimson Isle
  # (creature_spawns.json, world 870): the field sits at the soldier.
  @soldier_spawn {-7853.1, -942.8, -349.0}
  @near {-7851.0, -942.8, -349.0}
  @far {-7800.0, -942.8, -349.0}

  setup do
    id = 70_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)
    # Quest 8855 accepted: objective 15897 at 0/4.
    MemoryStore.save_quest(id, %{
      id: 8855,
      state: 1,
      flags: 2,
      objectives: [0, 1],
      reset: nil
    })

    zone = start_zone(world_id: 870, instance_id: 800_000 + System.unique_integer([:positive]))

    {:ok, id: id, zone: zone}
  end

  defp objectives(id), do: (id |> MemoryStore.dump() |> get_in([:quests, 8855]) || %{})[:objectives]

  test "moving to the soldier frees it; far away does not", %{id: id, zone: zone} do
    guid = enter(zone, connection(), id: id, position: @far, character: [level: 3], health: 1_000)
    collect_packets(200)

    # Far away: nothing.
    Instance.player_moved(zone, guid, @far, nil)
    _ = Instance.info(zone)
    assert objectives(id) == [0, 1]

    # A jump through the field: within the credit radius of the soldier.
    Instance.player_moved(zone, guid, @near, nil)
    _ = Instance.info(zone)
    assert objectives(id) == [1, 1], "the soldier was not freed by the pass-through"

    # The same unit never counts twice (unit_key): a second pass adds nothing.
    Instance.player_moved(zone, guid, @far, nil)
    Instance.player_moved(zone, guid, @near, nil)
    _ = Instance.info(zone)
    assert objectives(id) == [1, 1]
  end
end
