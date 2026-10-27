defmodule BezgelorWorld.Quest.HoldoutSpawnsLiveTest do
  @moduledoc """
  The Cartel holdouts of "The Justice Assembly" (4784, objective 6634: ActivateEntity on
  TargetGroup 7565 = creatures 17558, 17559, 17560) are designed spawns at the marker
  WorldLocation2 13034 of world 51. The server lists them there in a live instance, a player who
  has 4784 accepted is sent them as they walk up, and a killed holdout comes back after its respawn
  time. (In the drills and overnight lanes of b3095e60 the bot killed the holdouts in combat before
  it used them, then gave up while they were dead; the bot now waits for the respawn, see
  `BezgelorWorld.DayOne.RespawnWaitTest`.)
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorProtocol.CreatureView
  alias BezgelorWorld.{CreatureViewers}
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @world 51
  @character_id 4_784_001
  @marker {3858.13, -997.32, -3857.47}
  # The drill's walk began about 250 m away, at the marker of the previous step.
  @far {4084.0, -1052.0, -3954.0}
  @holdouts [17_558, 17_559, 17_560]

  setup do
    {:ok, _} = InstanceSupervisor.start_instance(@world, 1, %{id: @world, name: "Test"})
    MemoryStore.reset(@character_id)

    on_exit(fn ->
      InstanceSupervisor.stop_instance(@world, 1)
      MemoryStore.reset(@character_id)
    end)

    :ok
  end

  defp holdout_guids(zone, position) do
    for c <- Instance.creatures_in_range(zone, position, 150.0),
        c.entity.creature_id in @holdouts,
        do: c.entity.guid
  end

  test "the live instance of world 51 holds the three holdouts at the marker" do
    assert length(holdout_guids({@world, 1}, @marker)) == 3
  end

  test "holdouts the player kills come back at the marker after their respawn time" do
    zone = {@world, 1}
    BezgelorCore.TimeScale.put_factor!(100)
    on_exit(fn -> BezgelorCore.TimeScale.put_factor!(1) end)

    guids = holdout_guids(zone, @marker)
    assert length(guids) == 3

    # The overkill-gear bot kills them before it uses them (cace644e: 17559 died at 67 s).
    for guid <- guids,
        do: Instance.damage_creature(zone, guid, EntityId.player(@character_id), 10_000_000)

    Process.sleep(100)
    assert holdout_guids(zone, @marker) == [], "dead holdouts are still listed as alive"

    # 60 s respawn, scaled by 100: back well inside 5 s.
    deadline = System.monotonic_time(:millisecond) + 5_000
    wait_for_respawn(zone, deadline)

    assert length(holdout_guids(zone, @marker)) == 3, "holdouts did not respawn at the marker"
  end

  defp wait_for_respawn(zone, deadline) do
    cond do
      length(holdout_guids(zone, @marker)) == 3 -> :ok
      System.monotonic_time(:millisecond) > deadline -> :timeout
      true -> Process.sleep(50) && wait_for_respawn(zone, deadline)
    end
  end

  test "a player with 4784 accepted sees them after walking to the marker" do
    zone = {@world, 1}

    MemoryStore.save_quest(
      @character_id,
      %{id: 4784, state: 1, flags: 2, objectives: [0, 0, 0], reset: nil}
    )

    player = %Entity{
      guid: EntityId.player(@character_id),
      type: :player,
      name: "Holdout",
      level: 9,
      position: @far,
      rotation: {0.0, 0.0, 0.0},
      health: 600,
      max_health: 600
    }

    character = %{id: @character_id, class: 1, race: 1, level: 9, total_xp: 0, faction_id: 167}
    :ok = Instance.enter(zone, player, character, self())
    guid = EntityId.player(@character_id)

    session = %{world_id: @world, instance_id: 1, entity_guid: guid, entity: %{position: @far}}
    {_packets, session} = CreatureView.enter_world(session, @world, @far)

    # The walk: one move of the player to the marker, then the connection's view sync.
    :ok = Instance.update_entity_position(zone, guid, @marker)
    session = %{session | entity: %{position: @marker}, last_view_sync: nil}
    session = CreatureView.maybe_sync(%{session_data: session}).session_data

    guids = holdout_guids(zone, @marker)
    assert length(guids) == 3, "holdouts at the marker in the zone: #{length(guids)} of 3"

    viewed = for g <- guids, self() in CreatureViewers.viewers(g), do: g

    assert Enum.sort(viewed) == Enum.sort(guids),
           "holdouts this player is not sent: #{inspect(guids -- viewed)}, session #{inspect(Map.keys(session))}"
  end
end
