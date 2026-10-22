defmodule BezgelorWorld.Quest.TurnInNpcTest do
  @moduledoc """
  Report 35 (bez-af5): with Nature's Uprising (6296) achieved, the map's "1" pointed the
  player to Lucy Lazarin, and the player found no one there.

  The "1" is the quest's receiver location (Quest2 WorldLocation2IdReceiver 28979, world 990,
  zone 1415). Lucy Lazarin (Creature2 45639, the receiver of 6296 and 6297) is captured there
  (spawn 924, 0.6 m from the location), with no visibility prerequisite. The player's logged
  positions were 139 to 244 m away; units are sent within 200 m. Here, in the real world 990
  (its static spawns loaded), a player with the quest achieved has Lucy in view at the
  marker and not from where the report was filed, and hands the quest in to her.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorProtocol.CreatureView
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Zone.Instance

  @quest 6296
  @lucy 45_639
  # WorldLocation2 28979, the quest's receiver location (the map's "1").
  @marker {-474.945, -988.967, -2716.188}
  # Where the report was filed: 244 m from her.
  @report_position {-652.7, -959.1, -2551.9}

  setup do
    id = 71_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)

    MemoryStore.save_quest(id, %{
      id: @quest,
      state: 2,
      flags: 2,
      objectives: [1000, 4, 1],
      reset: nil
    })

    zone = start_zone(world_id: 990, instance_id: 810_000 + System.unique_integer([:positive]))
    {:ok, id: id, zone: zone}
  end

  test "Lucy Lazarin stands at the map's 1 and is in view of a player there, not 244 m away", %{
    id: id,
    zone: zone
  } do
    assert [%{entity: %{guid: lucy, position: position}}] =
             creatures_of(zone, @lucy, @marker, 20.0)

    assert distance(position, @marker) < 1.0

    guid =
      enter(zone, connection(),
        id: id,
        position: @report_position,
        character: [level: 3, race: 16, class: 7]
      )

    # The connection's own view of the zone (`CreatureView`, with the units the zone hides from
    # this player's quest state left out), as at the report's position and at the marker.
    {world_id, instance_id} = zone
    session = %{instance_id: instance_id, entity_guid: guid}

    in_view = fn at ->
      at
      |> then(&CreatureView.enter_world(session, world_id, &1))
      |> elem(1)
      |> Map.fetch!(:visible_creatures)
    end

    refute MapSet.member?(in_view.(@report_position), lucy),
           "sent from 244 m: the view range is 200 m"

    assert MapSet.member?(in_view.(@marker), lucy),
           "Lucy Lazarin is not in view of a player at her marker"

    # And she takes the hand-in from a player beside her.
    Instance.player_moved(zone, guid, @marker, nil)
    Instance.quest_complete(zone, guid, @quest, 0, false)

    assert eventually(
             fn -> get_in(MemoryStore.dump(id), [:quests, @quest, :state]) == 3 end,
             5_000
           ),
           "the quest was not handed in to her"
  end

  defp distance({x1, y1, z1}, {x2, y2, z2}),
    do: :math.sqrt((x1 - x2) ** 2 + (y1 - y2) ** 2 + (z1 - z2) ** 2)
end
