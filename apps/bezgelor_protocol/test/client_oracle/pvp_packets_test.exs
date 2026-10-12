defmodule BezgelorProtocol.ClientOracle.PvpPacketsTest do
  @moduledoc """
  The messages battlegrounds add or start sending, against the client's parser
  (accepted whole, rejected when cut short, values found in the struct the
  client unpacked): the LuaEvent that drives the mask tracker, the match state
  and result messages the matching family already defines (their own tests are
  in matching_packets_test.exs), and the entity faction a match team member is
  given.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World, as: W

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(packet) do
    module = packet.__struct__
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(module.opcode(), payload), "#{inspect(module)} rejected"
    if byte_size(payload) > 0, do: assert({:error, _} = ClientOracle.accepts?(module.opcode(), cut(payload)))
    {:ok, %{struct: struct}} = ClientOracle.unpack(module.opcode(), payload)
    {payload, struct || ""}
  end

  defp hex32(n), do: <<n::little-32>> |> Base.encode16(case: :lower)

  describe "what a battleground sends a player (the values of docs/research/2026-10-12-battlegrounds.md)" do
    test "PvpStateInitial: the team (2 bits), the state (3) and how long it has lasted (32): 37 bits" do
      for {team, state} <- [{0, 0}, {1, 1}, {0, 2}, {1, 3}] do
        {payload, _} = check(%W.ServerMatchingMatchPvpStateInitial{team: team, state: state, time_elapsed_ms: 12_345})
        assert byte_size(payload) == 5
      end
    end

    test "PvpStateUpdated: the state (3 bits) and the time (32): 35 bits" do
      for state <- 0..3 do
        {payload, _} = check(%W.ServerMatchingMatchPvpStateUpdated{state: state, time_elapsed_ms: 0})
        assert byte_size(payload) == 5
      end
    end

    test "PvpFinished: the winner (2 bits: Red, Blue, Draw), the reason (3) and the rating changes (a u64): 69 bits" do
      for {winner, reason} <- [{0, 0}, {1, 0}, {2, 2}, {0, 1}] do
        {payload, _} = check(%W.ServerMatchingMatchPvpFinished{winner: winner, reason: reason, results: 0})
        assert byte_size(payload) == 9
      end
    end

    test "PoolUpdated (an arena's respawns): the lives of Team 1 and Team 2, two u32, 64 bits" do
      for {red, blue} <- [{4, 4}, {0, 10}, {6, 1}] do
        {payload, struct} = check(%W.ServerMatchingMatchPvpPoolUpdated{lives_team1: red, lives_team2: blue})
        assert byte_size(payload) == 8
        assert payload == <<red::little-32, blue::little-32>>
        # The client copies the 8 bytes whole: both figures are in the struct it unpacked.
        assert String.contains?(struct, hex32(red)) and String.contains?(struct, hex32(blue))
      end
    end

    test "the kill notice between two players: ids, class (5 bits), the victim's team and the reason" do
      {payload, _} =
        check(%W.ServerMatchingPvpKillNotification{killer: {:player, 1, 17, 1}, victim: {:player, 1, 18, 5}, victim_team: 1, death_reason: 0})

      # 2 + 14 + 64 + 5, twice, then 2 + 3 bits
      assert byte_size(payload) == 22
    end

    test "the temporary team factions (Matching Team 1 and 2) in ServerEntityFaction" do
      for faction <- [391, 392] do
        check(%W.ServerEntityFaction{unit_id: 536_870_924, faction: faction})
      end
    end

    test "the inactivity alert and the deserter penalty list" do
      check(%W.ServerMatchingPvpInactivityAlert{remaining_time_ms: 120_000})
      {payload, _} = check(%W.ServerMatchingPenaltyUpdated{penalty_times_ms: [900_000] ++ List.duplicate(0, 15)})
      assert byte_size(payload) == 64
    end
  end

  describe "ServerQuestLuaEvent (0x0359), the client's LuaEvent" do
    test "PvP_CTF_FlagSocketed (56) with one int: the client has the event id and the count" do
      {payload, struct} = check(%W.ServerQuestLuaEvent{event_id: 56, args: [1]})
      # 14 + 32 + 32 (type) + 32 (value) = 110 bits
      assert byte_size(payload) == 14
      assert String.starts_with?(struct, hex32(56) <> hex32(1))
    end

    test "PvP_HTL_TimeToBeat (62): an int and a bool" do
      {payload, struct} = check(%W.ServerQuestLuaEvent{event_id: 62, args: [95_000, true]})
      # 14 + 32 + (32 + 32) + (32 + 1) = 143 bits
      assert byte_size(payload) == 18
      assert String.starts_with?(struct, hex32(62) <> hex32(2))
    end

    test "Halls of the Bloodsworn's PvP_HTL_PrepPhase (75, a bool) and PVP_BG_HALLS_ROUND_WINNER (106, the round and the winning team)" do
      for flag <- [true, false] do
        {payload, struct} = check(%W.ServerQuestLuaEvent{event_id: 75, args: [flag]})
        # 14 + 32 + (32 + 1) = 79 bits
        assert byte_size(payload) == 10
        assert String.starts_with?(struct, hex32(75) <> hex32(1))
      end

      for {round, winner} <- [{1, 6}, {2, 7}, {3, 0}] do
        {payload, struct} = check(%W.ServerQuestLuaEvent{event_id: 106, args: [round, winner]})
        # 14 + 32 + 2 * (32 + 32) = 174 bits
        assert byte_size(payload) == 22
        assert String.starts_with?(struct, hex32(106) <> hex32(2))
      end
    end

    test "no arguments" do
      {payload, struct} = check(%W.ServerQuestLuaEvent{event_id: 63, args: []})
      # 14 + 32 bits
      assert byte_size(payload) == 6
      assert String.starts_with?(struct, hex32(63) <> hex32(0))
    end

    test "every argument type is accepted, a string with one byte per character" do
      check(%W.ServerQuestLuaEvent{
        event_id: 13,
        args: [{:int, -5}, {:string, "Moodie"}, {:unit, 70_000}, {:bool, false}, {:item, 12_345}, {:quest, 3480}]
      })
    end

    test "the id is 14 bits: the largest id is accepted" do
      check(%W.ServerQuestLuaEvent{event_id: 16_383, args: [{:int, -1}]})
    end
  end
end
