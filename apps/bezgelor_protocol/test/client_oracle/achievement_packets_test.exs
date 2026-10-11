defmodule BezgelorProtocol.ClientOracle.AchievementPacketsTest do
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World.ServerAchievementList

  test "ServerAchievementInit, empty and with achievements" do
    for achievements <- [
          [],
          [
            %{achievement_id: 1234, progress: 3, completed_at: nil},
            %{achievement_id: 77, progress: 1, completed_at: ~U[2026-10-10 12:00:00Z]}
          ]
        ] do
      payload =
        ClientOracle.encode(ServerAchievementList, %ServerAchievementList{achievements: achievements})

      assert :ok = ClientOracle.accepts?(:server_achievement_init, payload)

      if achievements != [] do
        assert {:error, _} =
                 ClientOracle.accepts?(
                   :server_achievement_init,
                   binary_part(payload, 0, byte_size(payload) - 1)
                 )
      end
    end
  end
end
