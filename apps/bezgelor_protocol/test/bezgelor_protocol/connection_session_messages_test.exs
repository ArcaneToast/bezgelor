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

  test "the unit a player controls (a dead player's ghost), then its own again" do
    state = %{session_data: %{entity_guid: 0x2000_0001}}
    {:noreply, state} = Connection.handle_info({:control_unit, 0x6000_0001}, state)
    assert state.session_data.control_guid == 0x6000_0001
    {:noreply, state} = Connection.handle_info({:control_unit, nil}, state)
    assert state.session_data.control_guid == nil
  end
end
