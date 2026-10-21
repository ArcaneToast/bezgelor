defmodule BezgelorWorld.Tutorial.ArkshipFlowTest do
  @moduledoc """
  The Gambler's Ruin (world 1537), extrapolated from the client tables
  (`exile-arkship.json`), run in a tutorial instance with the map script: the
  Cryo Awakening Protocol, the cryo bay, the tram, the Medbay, the
  teleporters to the Command Deck, the Greenhouse and the Docking Bay, the
  Eradicator Warbot, and the departure to Northern Wilds through the
  terminal's yes/no. Every packet is checked by the client's parser.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Scripts.TutorialMap

  @cap_start {4605.7, -7.6, 495.0}

  setup do
    id = 61_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)

    zone =
      start_zone(
        world_id: 1537,
        instance_id: 710_000 + System.unique_integer([:positive]),
        instance: %{kind: :tutorial, owner: {:solo, id}, difficulty: 0},
        scripts: [{:map, :all, TutorialMap, nil}]
      )

    {:ok, id: id, zone: zone}
  end

  defp state(id, q), do: ((id |> MemoryStore.dump() |> get_in([:quests, q])) || %{})[:state]

  defp await_state(id, q, expected) do
    eventually(fn -> state(id, q) == expected end, 3_000) ||
      flunk("quest #{q}: #{inspect(id |> MemoryStore.dump() |> get_in([:quests, q]))}, expected #{expected}")
  end

  defp move(zone, guid, p) do
    Instance.player_moved(zone, guid, p, nil)
    _ = Instance.info(zone)
  end

  defp unit(zone, creature_id, near, range \\ 30.0) do
    case creatures_of(zone, creature_id, near, range) do
      [c | _] -> c.entity.guid
      [] -> flunk("no creature #{creature_id} near #{inspect(near)}")
    end
  end

  defp kill(zone, guid, creature_id, near, n) do
    zone
    |> creatures_of(creature_id, near, 200.0)
    |> Enum.take(n)
    |> Enum.each(fn c ->
      move(zone, guid, c.entity.position)
      damage(zone, c.entity.guid, guid, 10_000_000)
    end)

    _ = Instance.info(zone)
  end

  defp teleported(zone, guid) do
    receive do
      {:teleport_to, %{position: p}} ->
        move(zone, guid, p)
        p
    after
      3_000 -> flunk("no teleport")
    end
  end

  defp turn_in(zone, guid, id, quest, at) do
    move(zone, guid, at)
    Instance.quest_complete(zone, guid, quest, 0, false)
    await_state(id, quest, 3)
  end

  defp take(zone, guid, id, quest, at) do
    move(zone, guid, at)
    Instance.quest_accept(zone, guid, quest)
    await_state(id, quest, 1)
  end

  test "the Gambler's Ruin from the Cryo Awakening Protocol to the Northern Wilds", %{id: id, zone: zone} do
    guid = enter(zone, connection(), id: id, position: @cap_start, character: [level: 1])
    assert_action(zone, {:tutorial, ^guid, 122})

    # The Cryo Awakening Protocol: Noelia's holobots, then the cryopod.
    noelia = {4605.7, 5.6, 353.5}
    take(zone, guid, id, 10_045, noelia)
    kill(zone, guid, 47_436, {4605.7, 9.6, 353.5}, 10)
    await_state(id, 10_045, 2)
    Instance.quest_complete(zone, guid, 10_045, 0, false)
    {x, _, _} = teleported(zone, guid)
    assert_in_delta x, 1412.2, 1.0

    # Cryo Crisis: follow Deadeye, the Cryo Controls, the bots, the tram.
    take(zone, guid, id, 6735, {1422.6, 71.9, 741.3})
    move(zone, guid, {1429.8, 72.0, 756.2})
    move(zone, guid, {1423.9, 73.2, 746.8})
    Instance.activate_unit(zone, guid, unit(zone, 54_818, {1423.9, 73.2, 746.8}, 10.0))
    Process.sleep(2_300)
    kill(zone, guid, 70_943, {1510.0, 75.0, 710.0}, 3)
    move(zone, guid, {1550.2, 87.6, 669.9})
    teleported(zone, guid)
    await_state(id, 6735, 2)
    turn_in(zone, guid, id, 6735, {1437.8, 85.5, -106.8})

    # Medbay Mayhem: investigate, the saboteurs and medbots, the teleporter to the Command Deck.
    take(zone, guid, id, 6832, {1437.8, 85.5, -106.8})
    move(zone, guid, {1365.3, 85.5, -104.9})
    kill(zone, guid, 70_955, {1321.2, 85.9, -104.5}, 2)
    kill(zone, guid, 30_869, {1321.2, 85.9, -104.5}, 1)
    move(zone, guid, {1298.7, 86.4, -130.3})
    {x, _, _} = teleported(zone, guid)
    assert x < -1300
    await_state(id, 6832, 2)
    turn_in(zone, guid, id, 6832, {-1356.2, 335.4, -15.2})

    # Deck Sweeper: the Draken and Mechari, the teleporter to the Greenhouse.
    take(zone, guid, id, 6758, {-1356.2, 335.4, -15.2})
    kill(zone, guid, 45_915, {-1340.0, 320.0, -60.0}, 2)
    kill(zone, guid, 45_929, {-1390.0, 320.0, -60.0}, 2)
    move(zone, guid, {-1356.3, 320.4, -77.0})
    teleported(zone, guid)
    await_state(id, 6758, 2)
    turn_in(zone, guid, id, 6758, {-917.9, -28.1, -1301.1})

    # Green Thumb: three veggies to the planters.
    take(zone, guid, id, 6742, {-917.9, -28.1, -1301.1})

    for {creature, near} <- [{49_039, {-956.7, -36.2, -1362.3}}, {49_051, {-879.5, -31.3, -1361.7}}, {49_052, {-956.7, -36.2, -1362.3}}] do
      c = unit(zone, creature, near, 20.0)
      Instance.activate_unit(zone, guid, c)
      # (The credit comes when the activate spell succeeds; moving on would cancel a cast.)
      Process.sleep(2_300)
    end

    move(zone, guid, {-980.1, -33.9, -1424.4})
    move(zone, guid, {-856.0, -33.9, -1424.4})
    move(zone, guid, {-917.9, -28.1, -1301.1})
    await_state(id, 6742, 2)
    turn_in(zone, guid, id, 6742, {-917.9, -28.1, -1301.1})

    # Warbot Worries: Dominion troops, the Eradicator Warbot, the teleporter to the Docking Bay.
    take(zone, guid, id, 8913, {-918.3, -34.8, -1458.5})
    kill(zone, guid, 45_913, {-973.6, -34.9, -1514.9}, 2)
    kill(zone, guid, 45_914, {-872.3, -34.9, -1435.0}, 2)
    kill(zone, guid, 45_934, {-917.0, -34.5, -1688.4}, 1)
    move(zone, guid, {-863.1, -32.0, -1671.4})
    teleported(zone, guid)
    await_state(id, 8913, 2)
    turn_in(zone, guid, id, 8913, {-991.0, 84.6, 768.1})

    # Nexus, Ho!: Rhoda's briefing, the Northern Wilds terminal's yes/no, Nexus.
    take(zone, guid, id, 6760, {-991.0, 84.6, 768.1})
    move(zone, guid, {-986.5, 83.6, 846.4})
    Instance.entity_interact(zone, guid, unit(zone, 62_232, {-986.5, 83.6, 846.4}, 10.0))
    move(zone, guid, {-852.9, 78.8, 811.4})
    collect_packets(100)
    Instance.activate_unit(zone, guid, unit(zone, 33_710, {-852.9, 78.8, 811.4}, 5.0))
    r = BezgelorProtocol.PacketReader.new(await_packet(:server_spell_start))
    {:ok, cast_id, _} = BezgelorProtocol.PacketReader.read_uint32(r)
    Instance.client_side_interaction(zone, guid, cast_id, 3)
    Instance.client_side_interaction(zone, guid, cast_id, 1)

    receive do
      {:teleport_to, %{world_id: 426}} -> :ok
    after
      3_000 -> flunk("no departure")
    end

    await_state(id, 6760, 2)
  end
end
