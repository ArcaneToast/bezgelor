defmodule BezgelorWorld.BugReport.TargetTest do
  @moduledoc """
  The target a report records: a creature is read from the zone's live creature state (not just
  the player entities), and a creature the zone no longer has is the only kind recorded as gone
  (docs/design/bug-reports.md).
  """
  use BezgelorDb.DataCase, async: false

  import BezgelorWorld.BugReportFixtures

  alias BezgelorWorld.BugReport.{Activity, Context}
  alias BezgelorWorld.CreatureManager
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}
  alias BezgelorWorld.TestHelpers

  @position {4125.596, -686.9635, -5246.481}

  setup do
    world_id = 952_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    {account, character} = account_with_character()

    on_exit(fn ->
      InstanceSupervisor.stop_instance(world_id, 1)
      Activity.forget(character.id)
    end)

    session = session(account, character, %{world_id: world_id, instance_id: 1})
    {:ok, session: session, character: character, zone: {world_id, 1}, world_id: world_id}
  end

  defp spawn_creature(world_id, health) do
    {:ok, guid} = CreatureManager.spawn_creature(1, @position, world_id)

    :ok =
      Instance.update_creature({world_id, 1}, guid, fn c ->
        c
        |> Map.put(:entity, %{c.entity | health: health, max_health: health})
        |> Map.put(:spawn_position, @position)
      end)

    guid
  end

  test "a live creature target records its health, AI state and threat (no name)", ctx do
    guid = spawn_creature(ctx.world_id, 250)
    Activity.target(ctx.character.id, guid)

    target = Context.capture(ctx.session)["target"]

    assert target["gone"] == false
    assert target["guid"] == guid
    assert target["kind"] == "creature"
    assert target["health"] == 250
    assert target["max_health"] == 250
    assert target["ai_state"] == "idle"
    assert target["in_combat"] == false
    assert target["evading"] == false
    assert target["leashing"] == false
    assert target["threat"] == []
    assert target["position"] == [4125.6, -687.0, -5246.5]
    refute Map.has_key?(target, "name")
  end

  test "a creature in combat records its state, its leash and the top of its threat list", ctx do
    guid = spawn_creature(ctx.world_id, 250)
    player_guid = 0x2000_0001
    Instance.creature_enter_combat(ctx.zone, guid, player_guid)
    Activity.target(ctx.character.id, guid)

    target = Context.capture(ctx.session)["target"]

    assert target["gone"] == false
    assert target["ai_state"] == "combat"
    assert target["in_combat"] == true
    assert target["leashing"] == true
    assert target["threat"] == [player_guid]
  end

  test "a despawned creature is the only target recorded as gone", ctx do
    guid = spawn_creature(ctx.world_id, 250)
    Activity.target(ctx.character.id, guid)
    incarnation = Map.get(Instance.get_creature(ctx.zone, guid), :incarnation, 0)

    {world_id, instance_id} = ctx.zone

    send(
      GenServer.whereis(Instance.via_tuple(world_id, instance_id)),
      {:despawn_unit, guid, incarnation}
    )

    TestHelpers.wait_until(fn ->
      case Instance.get_creature(ctx.zone, guid) do
        nil -> true
        creature -> Map.get(creature, :despawned, false)
      end
    end)

    assert Context.capture(ctx.session)["target"] == %{
             "guid" => guid,
             "name" => nil,
             "gone" => true
           }
  end
end
