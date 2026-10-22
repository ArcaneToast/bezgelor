defmodule BezgelorProtocol.ConnectionSessionMessagesTest do
  @moduledoc "Session updates the zone instance sends a player's connection."
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Connection

  test "abilities granted in play extend the Ability bag order" do
    state = %{session_data: %{abilities: [18309, 37968]}}

    assert {:noreply, %{session_data: %{abilities: [18309, 37968, 38017]}}} =
             Connection.handle_info({:abilities_added, [38017]}, state)
  end

  # The day-one Exile runs of 2026-10-22: a character that reached level 6 in Algoroc was
  # refused the level 6 training teleporters as level 5, its level at world entry.
  test "a level gained in play replaces the level of the character loaded at world entry" do
    state = %{session_data: %{character: %{id: 7, name: "Zala", level: 5}}}

    assert {:noreply, %{session_data: %{character: %{id: 7, name: "Zala", level: 6}}}} =
             Connection.handle_info({:level_changed, 6}, state)

    # Not in the world (no character): nothing to update.
    assert {:noreply, %{session_data: %{}}} =
             Connection.handle_info({:level_changed, 6}, %{session_data: %{}})
  end

  test "the unit a player controls (a dead player's ghost), then its own again" do
    state = %{session_data: %{entity_guid: 0x2000_0001}}
    {:noreply, state} = Connection.handle_info({:control_unit, 0x6000_0001}, state)
    assert state.session_data.control_guid == 0x6000_0001
    {:noreply, state} = Connection.handle_info({:control_unit, nil}, state)
    assert state.session_data.control_guid == nil
  end
end
