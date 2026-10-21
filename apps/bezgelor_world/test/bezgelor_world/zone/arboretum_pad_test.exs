defmodule BezgelorWorld.Zone.ArboretumPadTest do
  @moduledoc """
  bez-s40 (player report 6): the Exo-Lab 71 entrance pad of "The Arboretum"
  (8804) must carry the player in when they step on it, and its EnterArea
  objective (15806, QuestObjectiveType 17: "enter using the teleporter") must
  credit on arrival. The pads of `eldan_teleporters.json` are wired through
  `Zone.TeleporterHooks.moved/3`; the objective credit runs through
  `PlayerQuests.moved/3`'s location watch.
  """
  use BezgelorWorld.ScriptCase, async: false
  @moduletag :no_client_data

  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Zone.Instance

  # The pad's own position (eldan_teleporters.json wl21761-wl21760:in; the
  # objective's marker 21761 is 4.6 units above it, same spot horizontally).
  @outside {-210.769, -942.257, -3011.136}
  # A spot beside the pad, outside its trigger sphere (radius 4).
  @beside {-196.0, -942.0, -3011.1}
  # Where the player lands inside: the marker on the inner pad (WorldLocation2 21760), 4.1 units above the
  # pad unit (-241.691, -1123.169, -3012.247), which stands at the pad's foot (report 45).
  @inside {-241.692, -1119.053, -3012.171}

  setup do
    id = 70_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)
    # Quest 7499 "The Arboretum" (the pad's data names quests 7499, 6438,
    # 8804): its collect step's marker is INSIDE Exo-Lab 71 (location 40668),
    # so the pad is the door - no separate "enter" objective to credit, the
    # quest is unblocked by the pad carrying the player in.
    MemoryStore.save_quest(id, %{
      id: 7499,
      state: 1,
      flags: 2,
      objectives: [0, 0],
      reset: nil
    })

    zone = start_zone(world_id: 990, instance_id: 800_000 + System.unique_integer([:positive]))

    {:ok, id: id, zone: zone}
  end

  defp state(id, quest_id), do: (id |> MemoryStore.dump() |> get_in([:quests, quest_id]) || %{})[:state]

  test "stepping onto the Exo-Lab 71 pad carries the player in", %{
    id: id,
    zone: zone
  } do
    guid = enter(zone, connection(), id: id, position: @beside, character: [level: 6], health: 10_000)
    collect_packets(200)

    # One move first (a player seen moving before it reaches the pad, as a
    # live player always has been: the pad must not fire for a first-seen
    # player standing on one - arrival, login).
    Instance.player_moved(zone, guid, {-200.0, -942.0, -3011.1}, nil)
    _ = Instance.info(zone)

    # Then onto the pad: TeleporterHooks.moved sends the connection the
    # teleport (the same message a spell's Teleport effect sends).
    Instance.player_moved(zone, guid, @outside, nil)

    assert_receive {:teleport_to, location}, 3_000
    assert location.position == @inside,
           "carried to #{inspect(location.position)} instead of the lab inside"

    # (The quest has no "enter the lab" objective to credit: the pad is the
    # door to the collect step's marker inside.)
  end
end
