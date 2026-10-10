defmodule BezgelorWorld.CreatureViewTest do
  # Not async: uses the shared CreatureManager and viewer registry.
  use ExUnit.Case, async: false

  alias BezgelorProtocol.CreatureView
  alias BezgelorWorld.{CreatureManager, CreatureViewers}

  @world 910_001

  setup do
    on_exit(fn -> CreatureViewers.remove_all(self()) end)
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

  test "small moves within the throttle don't re-sync" do
    {_packets, session} = CreatureView.enter_world(%{}, @world, {14_000.0, 0.0, 14_000.0})
    state = %{session_data: Map.merge(state_at({14_001.0, 0.0, 14_000.0}).session_data, session)}

    assert CreatureView.maybe_sync(state) == state
  end
end
