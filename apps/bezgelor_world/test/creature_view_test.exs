defmodule BezgelorWorld.CreatureViewTest do
  # Not async: uses the shared viewer registry and fixed world ids.
  use BezgelorDb.DataCase
  @moduletag no_client_data: :database

  alias BezgelorProtocol.CreatureView
  alias BezgelorWorld.{CreatureManager, CreatureViewers}

  @world 910_001

  setup do
    # The world's zone instance owns its creatures.
    alias BezgelorWorld.Zone.InstanceSupervisor

    for world <- [@world, @world + 1] do
      {:ok, _} = InstanceSupervisor.start_instance(world, 1, %{id: world, name: "Test"})
    end

    on_exit(fn ->
      CreatureViewers.remove_all(self())
      for world <- [@world, @world + 1], do: InstanceSupervisor.stop_instance(world, 1)
    end)

    :ok
  end

  defp state_at(position, session_data \\ %{}) do
    %{
      session_data:
        Map.merge(
          %{
            world_id: @world,
            entity: %BezgelorCore.Entity{guid: 1, type: :player, position: position}
          },
          session_data
        )
    }
  end

  defp receive_sent do
    receive do
      {:"$gen_cast", {:send_packet, opcode, _data}} -> [opcode | receive_sent()]
    after
      50 -> []
    end
  end

  test "creates creatures that come into view and destroys ones that leave it" do
    {:ok, near} = CreatureManager.spawn_creature(1, {10_000.0, 0.0, 10_000.0}, @world)
    {:ok, far} = CreatureManager.spawn_creature(1, {10_500.0, 0.0, 10_000.0}, @world)

    # Enter the world next to `near`.
    {packets, session} = CreatureView.enter_world(%{}, @world, {10_000.0, 0.0, 10_000.0})
    assert [{:server_entity_create, _}] = packets
    assert MapSet.equal?(session.visible_creatures, MapSet.new([near]))
    assert self() in CreatureViewers.viewers(near)
    refute self() in CreatureViewers.viewers(far)

    # Walk to `far`: `far` is created, `near` (500 units away) is destroyed.
    state = %{session_data: Map.merge(state_at({10_500.0, 0.0, 10_000.0}).session_data, session)}
    state = CreatureView.maybe_sync(state)

    assert Enum.sort(receive_sent()) == [:server_entity_create, :server_entity_destroy]
    assert MapSet.equal?(state.session_data.visible_creatures, MapSet.new([far]))
    assert self() in CreatureViewers.viewers(far)
    refute self() in CreatureViewers.viewers(near)
  end

  test "ignores creatures in other worlds" do
    {:ok, _other} = CreatureManager.spawn_creature(1, {12_000.0, 0.0, 12_000.0}, @world + 1)
    {packets, session} = CreatureView.enter_world(%{}, @world, {12_000.0, 0.0, 12_000.0})

    assert packets == []
    assert MapSet.size(session.visible_creatures) == 0
  end

  test "a creature following a table spline is sent the spline from where it is now" do
    nodes = for x <- [-10.0, 0.0, 30.0, 60.0, 70.0], do: %{position: {x, 0.0, 0.0}, delay: 0.0}
    {:ok, spline} = BezgelorCore.Spline.new(2903, nodes, 0, 2, 3.0)

    ai = BezgelorCore.AI.new({0.0, 0.0, 0.0}, patrol_spline: spline, patrol_spline_elapsed: 5_000)
    {:start_spline_patrol, ai, position} = BezgelorCore.AI.tick(ai, %{})

    creature = %{
      entity: %BezgelorCore.Entity{guid: 77, type: :creature, position: position, creature_id: 1},
      template: %{display_info: 0, max_health: 100, level: 1},
      ai: ai,
      spawn_def: %{}
    }

    assert [{:server_entity_create, _}, {:server_entity_command, command}] =
             CreatureView.packets_for(creature)

    {_elapsed, t} = BezgelorCore.AI.spline_progress(ai, System.monotonic_time(:millisecond))
    expected = BezgelorProtocol.CreatureMovement.spline_commands(spline, t)

    # Same commands the AI broadcast launches with (time and t may differ by a few ms)
    assert byte_size(command) == byte_size(BezgelorProtocol.CreatureMovement.encode(77, expected))
    assert_in_delta t, 5_000 / spline.cycle_ms, 0.01
  end

  test "a creature killed in view stays in view as a corpse" do
    {:ok, guid} = CreatureManager.spawn_creature(1, {15_000.0, 0.0, 15_000.0}, @world)
    {_packets, session} = CreatureView.enter_world(%{}, @world, {15_000.0, 0.0, 15_000.0})
    {:ok, :killed, _} = CreatureManager.damage_creature(@world, guid, 12_345, 100_000)
    # Its viewers (this "connection") are told it fought and died.
    # Each combat change comes with the combat stance (StandState, Sheathed).
    assert [
             :server_unit_entered_combat,
             :server_entity_stand_state,
             :server_entity_stat_update_integer,
             :server_entity_health_update,
             :server_entity_death_state,
             :server_unit_entered_combat,
             :server_entity_stand_state,
             :server_entity_stat_update_integer
           ] = receive_sent()

    # A later re-sync (in-client, a second after the kill) used to destroy it.
    state =
      %{
        session_data:
          Map.merge(state_at({15_000.0, 0.0, 15_000.0}).session_data, %{session | last_view_sync: nil})
      }
      |> CreatureView.maybe_sync()

    assert receive_sent() == []
    assert MapSet.member?(state.session_data.visible_creatures, guid)
  end

  test "small moves within the throttle don't re-sync" do
    {_packets, session} = CreatureView.enter_world(%{}, @world, {14_000.0, 0.0, 14_000.0})
    state = %{session_data: Map.merge(state_at({14_001.0, 0.0, 14_000.0}).session_data, session)}

    assert CreatureView.maybe_sync(state) == state
  end
end
