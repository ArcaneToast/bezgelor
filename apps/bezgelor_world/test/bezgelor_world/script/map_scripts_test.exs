defmodule BezgelorWorld.Script.MapScriptsTest do
  @moduledoc """
  NexusForever's map scripts, ported: the zone intro cinematics (Northern
  Wilds, Everstar Grove, Crimson Isle, Levian Bay) for players without the
  zone's first quest, the New Player Experience's on the first entry, and the cinematic
  queue (ClientCinematicState Ended plays the next). Every packet is checked by
  the client's parser.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorWorld.Script.Registry

  alias BezgelorWorld.Scripts.{
    CrimsonIsleMapScript,
    EverstarGroveMapScript,
    LevianBayMapScript,
    NorthernWildsMapScript,
    TutorialMap
  }

  @intro_scripts [
    {NorthernWildsMapScript, 426, 3480},
    {EverstarGroveMapScript, 990, 6296},
    {CrimsonIsleMapScript, 870, 5593},
    {LevianBayMapScript, 1387, 6780}
  ]

  test "the registry binds each map script to its world (NF ScriptFilterOwnerId)" do
    for {module, world, _quest} <- @intro_scripts ++ [{TutorialMap, 3460, nil}] do
      assert {module, nil} in Registry.lookup(:map, world), "#{inspect(module)} not bound to #{world}"
    end
  end

  test "Northern Wilds: a player without Reporting for Duty gets the arrival cinematic, whole and accepted" do
    zone = start_zone(scripts: [{:map, :all, NorthernWildsMapScript, nil}])
    guid = enter(zone, connection(), position: {4110.0, -660.0, -5145.0})

    notify = await_packet(:server_cinematic_notify)
    # Flags 7 (EndImmediate | Unknown2 | NotifyServer), cancel 2, 11 s, CinematicId 35.
    assert <<7::little-16, 2::little-16, 11_000::little-32, _::binary>> = notify
    assert await_packet(:server_cinematic_complete) == <<>>
    assert_action(zone, {:cinematic, ^guid, BezgelorWorld.Cinematic.NorthernWildsOnCreate})
  end

  test "Northern Wilds: a player who has Reporting for Duty gets no cinematic" do
    zone = start_zone(scripts: [{:map, :all, NorthernWildsMapScript, nil}])
    id = 7_000 + System.unique_integer([:positive])
    BezgelorWorld.Quest.MemoryStore.save_quest(id, %{id: 3480, state: 3, flags: 0, objectives: [], reset: nil})

    enter(zone, connection(), id: id)
    refute_packet(:server_cinematic_notify, 500)
    refute Enum.any?(actions(zone), &match?({_, {:cinematic, _, _}}, &1))
  end

  test "every intro script plays its cinematic only without its quest" do
    for {module, _world, quest} <- @intro_scripts do
      assert module.quest() == quest
      zone = start_zone(scripts: [{:map, :all, module, nil}])
      enter(zone, connection())
      await_packet(:server_cinematic_notify)
      await_packet(:server_cinematic_complete)
    end
  end

  test "the tutorial cinematic plays on the first entry; a second cinematic waits for ClientCinematicState Ended" do
    zone =
      start_zone(
        world_id: 3460,
        instance_id: 900_000 + System.unique_integer([:positive]),
        scripts: [{:map, :all, TutorialMap, nil}, {:map, :all, NorthernWildsMapScript, nil}]
      )

    guid = enter(zone, connection())

    # Both scripts queue a cinematic: the tutorial's (50 s) plays, Northern Wilds' waits.
    <<_::16, _::16, duration::little-32, _::binary>> = await_packet(:server_cinematic_notify)
    assert duration in [50_000, 11_000]
    await_packet(:server_cinematic_complete)
    refute_packet(:server_cinematic_notify, 300)

    # The client reports the first cinematic ended: the second plays.
    Instance.cinematic_state(zone, guid, 3)
    <<_::16, _::16, second::little-32, _::binary>> = await_packet(:server_cinematic_notify)
    assert second != duration
    await_packet(:server_cinematic_complete)
  end
end
