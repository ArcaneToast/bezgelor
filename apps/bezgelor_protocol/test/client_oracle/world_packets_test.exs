defmodule BezgelorProtocol.ClientOracle.WorldPacketsTest do
  @moduledoc """
  Server packets checked against the real client's parser (see
  `BezgelorProtocol.ClientOracle`). Skipped unless the client binary is present.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World.{ServerEntityCommand, ServerEntityDestroy, ServerQuestList}

  describe "ServerQuestInit (0x035F)" do
    test "empty quest log" do
      assert :ok =
               ClientOracle.accepts?(
                 :server_quest_list,
                 ClientOracle.encode(ServerQuestList, %ServerQuestList{})
               )
    end

    test "active and completed quests with objectives" do
      packet = %ServerQuestList{
        completed: [1177, 1178],
        active: [
          %{quest_id: 5861, state: :complete, objectives: [%{current: 3}, %{current: 1}]},
          %{quest_id: 7000, state: :accepted, objectives: []}
        ],
        daily_random_seed: 0xDEADBEEF
      }

      assert :ok =
               ClientOracle.accepts?(
                 :server_quest_list,
                 ClientOracle.encode(ServerQuestList, packet)
               )
    end
  end

  describe "ServerEntityCommand (0x0638)" do
    test "creature path movement as sent by the creature AI" do
      packet = %ServerEntityCommand{
        guid: 0x4000_0001,
        time: 123_456,
        server_controlled: true,
        commands: [
          %{type: :set_state, state: 0x02},
          %{type: :set_move_defaults, blend: false},
          %{type: :set_rotation_defaults, blend: false},
          %{
            type: :set_position_path,
            positions: [{1.0, 2.0, 3.0}, {4.0, 5.0, 6.0}, {7.0, 8.0, 9.0}],
            speed: 3.0,
            spline_type: :linear,
            spline_mode: :one_shot,
            offset: 0,
            blend: true
          }
        ]
      }

      assert :ok =
               ClientOracle.accepts?(
                 :server_entity_command,
                 ClientOracle.encode(ServerEntityCommand, packet)
               )
    end

    test "position, rotation and move commands" do
      packet = %ServerEntityCommand{
        guid: 0x2000_0001,
        time: 1,
        commands: [
          %{type: :set_position, position: {29.1, -853.9, -560.2}, blend: false},
          %{type: :set_rotation, rotation: {-2.75, 0.0, 0.0}, blend: false},
          %{type: :set_move, move: {0.0, 0.0, 1.0}, blend: false}
        ]
      }

      assert :ok =
               ClientOracle.accepts?(
                 :server_entity_command,
                 ClientOracle.encode(ServerEntityCommand, packet)
               )
    end
  end

  test "ServerEntityDestroy (0x0355)" do
    packet = %ServerEntityDestroy{guid: 0x4000_0001}

    assert :ok =
             ClientOracle.accepts?(
               :server_entity_destroy,
               ClientOracle.encode(ServerEntityDestroy, packet)
             )
  end
end
