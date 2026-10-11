defmodule BezgelorProtocol.ClientOracle.PlayerCreateProficiencyTest do
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World.ServerPlayerCreate

  test "a Warrior's ServerPlayerCreate carries its class item proficiencies" do
    character = %{class: 1, total_xp: 1400, rest_bonus_xp: 0, active_spec: 0, faction_id: 167, active_costume_index: -1}
    packet = ServerPlayerCreate.from_character(character)
    # Class.StartingItemProficiencies (NexusForever GetItemProficiencies)
    assert packet.item_proficiencies == 18
    assert :ok = ClientOracle.accepts?(:server_player_create, ClientOracle.encode(ServerPlayerCreate, packet))
  end
end
