defmodule BezgelorWorld.Quest.TravelRideArrivalTest do
  @moduledoc """
  Reports 1660, 1936, 1977: "On to Sylvan Glade" (7006), "Travel to Sylvan Glade" (QuestObjective
  16393, EnterArea) gave no credit to a player who got there without riding the Caravan Kurg to the
  end of its route. The objective is a ride in escort_routes.json, and a ride was the only thing that
  counted it; an EnterArea ride is also done by being at its marker (WorldLocation2 49466).
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorData.Store
  alias BezgelorWorld.Escorts
  alias BezgelorWorld.Quest.{Info, MemoryStore, ObjectiveRules}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @character_id 4386
  # Where report 1977 stood: on the marker, in Sylvan Glade.
  @at_marker {2713.7, -909.6, -2443.9}
  # The Kurg Caravan Dealer in Hijunga Village, 700 m away.
  @village {2172.5, -922.2, -1988.1}

  setup do
    instance_id = 910_000 + System.unique_integer([:positive])
    zone = {51, instance_id}
    {:ok, _} = InstanceSupervisor.start_instance(51, instance_id, %{id: 51, name: "Celestion"})
    MemoryStore.reset(@character_id)

    on_exit(fn ->
      InstanceSupervisor.stop_instance(51, instance_id)
      MemoryStore.reset(@character_id)
    end)

    {:ok, zone: zone}
  end

  test "walking to Sylvan Glade does 'Travel to Sylvan Glade' (16393)", %{zone: zone} do
    seed(7006, [1, 0])
    guid = enter(zone, @village)

    Instance.player_moved(zone, guid, @village, nil)
    refute_receive {:sent, :server_quest_objective_update, _}, 500
    assert objectives(7006) == [1, 0]

    Instance.player_moved(zone, guid, @at_marker, nil)
    assert_receive {:sent, :server_quest_objective_update, _}, 5_000
    assert objectives(7006) == [1, 1]
  end

  test "only the EnterArea ride is also a place; the other rides and the escorts stay as they were" do
    assert Enum.filter(rides(), &ObjectiveRules.location_objective?/1) |> Enum.map(& &1.id) ==
             [16_393]

    # The ride still ends it: the Kurg's route credits it as before.
    assert Escorts.on_arrival?(16_393)
    assert {7006, 16_393} in Escorts.rides(34_531)
  end

  defp rides do
    for %{kind: "ride", quest_id: q, objective_id: o} <- Store.escort_routes() do
      {:ok, info} = Info.get(q)
      Enum.find(info.objectives, &(&1.id == o))
    end
  end

  defp enter(zone, position) do
    player = %Entity{
      guid: EntityId.player(@character_id),
      type: :player,
      name: "Zala",
      level: 10,
      position: position,
      rotation: {0.0, 0.0, 0.0},
      health: 2000,
      max_health: 2000
    }

    character = %{id: @character_id, class: 3, race: 4, level: 10, total_xp: 20_000, faction_id: 167}
    :ok = Instance.enter(zone, player, character, fake_connection())
    EntityId.player(@character_id)
  end

  defp seed(quest_id, objectives),
    do:
      MemoryStore.save_quest(@character_id, %{
        id: quest_id,
        state: 1,
        flags: 2,
        objectives: objectives,
        reset: nil
      })

  defp objectives(quest_id) do
    case @character_id |> MemoryStore.dump() |> get_in([:quests, quest_id]) do
      %{objectives: objectives} -> objectives
      _ -> nil
    end
  end

  defp fake_connection do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, data}} -> send(test, {:sent, opcode, data})
          _other -> :ok
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end
end
