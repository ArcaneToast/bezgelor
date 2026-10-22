defmodule BezgelorWorld.Zone.StasisFieldsTest do
  @moduledoc """
  bez-6t8 (player report 11): "Jump through stasis fields to free the Dominion
  soldiers" — Stasis, Interrupted (8855), QuestObjective 15897 (type 5
  ActivateEntity, count 4, TargetGroup 6671 = the Dominion Soldiers 47687 and
  47688). The soldiers and their Exile Stasis Fields (47684) have no activate
  spell and no activation prompt: no press or cast exists to free them, so a
  live player could not advance the objective (the day-one bot "freed" them
  by killing them, which a client cannot target). The client's mechanic is
  movement — the field pops when jumped through. `inert_units_moved/4`
  credits the activation when the player's movement enters the column of a
  pass-through unit (inert scenery an objective says to move through:
  `ObjectiveRules.pass_through_unit?/1`; other inert units, `PassThroughTest`).
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Quest.{MemoryStore, ObjectiveRules}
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

  # bez-jcf (player report 44): "I can jump through and get credit ... but the NPCs don't
  # animate ... so they still appear trapped". The soldier floats inside an Exile
  # Abduction Beam (47714, the blue hologram column, captured at the soldier's spot) above
  # its Exile Stasis Field projector (47684, 3-6 m below).
  test "a freed soldier cheers, then it and its beam leave the player's view; the projector stays",
       %{id: id, zone: zone} do
    [soldier] = creatures_of(zone, 47687, @soldier_spawn, 1.0)
    [beam | _] = creatures_of(zone, 47714, @soldier_spawn, 1.5)
    projectors = creatures_of(zone, 47684, @soldier_spawn, 8.0)
    assert projectors != [], "no stasis field projector under the soldier"

    guid = enter(zone, connection(), id: id, position: @far, character: [level: 3], health: 1_000)
    collect_packets(200)
    flush_connection_messages()

    Instance.player_moved(zone, guid, @near, nil)
    _ = Instance.info(zone)
    assert objectives(id) == [1, 1]

    # The cheer (Emotes 28) from the soldier, to the player; the client reads it.
    reader = PacketReader.new(await_packet(:server_emote))
    {:ok, 28, reader} = PacketReader.read_bits(reader, 14)
    {:ok, _seed, reader} = PacketReader.read_bits(reader, 32)
    {:ok, source, _reader} = PacketReader.read_bits(reader, 32)
    assert source == soldier.entity.guid

    # A moment later the soldier and its beam are gone for the player; the projector is not.
    hidden = hidden_creatures(3_000, 2)
    assert soldier.entity.guid in hidden
    assert beam.entity.guid in hidden
    for p <- projectors, do: refute(p.entity.guid in hidden)

    # Moving through the spot again does nothing more: no second cheer.
    Instance.player_moved(zone, guid, @far, nil)
    Instance.player_moved(zone, guid, @near, nil)
    _ = Instance.info(zone)
    refute_packet(:server_emote, 300)
  end

  test "the soldiers' trap units are scenery objects, the soldiers are not" do
    # Exile Stasis Field (the projector), Exile Abduction Beam, a Whimfiber of "Out on a Whim"
    for creature_id <- [47684, 47714, 20875],
        do: assert(ObjectiveRules.scenery_object?(creature_id), "#{creature_id}")

    # The Dominion Soldiers (Chua, Draken)
    for creature_id <- [47687, 47688],
        do: refute(ObjectiveRules.scenery_object?(creature_id), "#{creature_id}")
  end

  defp flush_connection_messages do
    receive do
      {:connection_message, _} -> flush_connection_messages()
    after
      0 -> :ok
    end
  end

  # The units the zone hid from the player's view (`{:hide_creature, guid}`), up to `count`.
  defp hidden_creatures(timeout, count, acc \\ []) do
    if length(acc) >= count do
      acc
    else
      receive do
        {:connection_message, {:hide_creature, guid}} ->
          hidden_creatures(timeout, count, [guid | acc])

        {:connection_message, _} ->
          hidden_creatures(timeout, count, acc)
      after
        timeout -> acc
      end
    end
  end
end
