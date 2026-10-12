defmodule BezgelorProtocol.ClientOracle.MatchingPacketsTest do
  @moduledoc """
  Matching (group finder): the family's server messages checked against the
  client's parser (accepted whole, rejected when cut short, values found in
  the struct the client unpacked).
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

  defp no_payload(packet) do
    module = packet.__struct__
    payload = ClientOracle.encode(module, packet)
    assert payload == <<>>
    assert {:ok, %{consumed_bits: 0}} = ClientOracle.unpack(module.opcode(), payload)
  end

  describe "queue" do
    test "ServerMatchingQueueJoin (0x05DF): two maps, a party, roles" do
      {payload, struct} =
        check(%W.ServerMatchingQueueJoin{
          match_type: 8,
          map_ids: [107, 106],
          matching_game_type: 78,
          queue_flags: 0x80,
          is_party: true,
          queue_time_ms: 12_345,
          average_wait_ms: 600_000,
          queued_roles: 5
        })

      # 5 + 32 + 64 + 14 + 32 + 5 + 1 + 32 + 32 + 32 = 249 bits
      assert byte_size(payload) == 32
      assert String.contains?(struct, hex32(12_345))
      assert String.contains?(struct, hex32(600_000))
    end

    test "ServerMatchingQueueJoin with no maps (random queue)" do
      check(%W.ServerMatchingQueueJoin{match_type: 1, queue_flags: 0, queued_roles: 7})
    end

    test "ServerMatchingQueueResultAnnounce (0x05E1)" do
      {payload, _} = check(%W.ServerMatchingQueueResultAnnounce{result: 12, status: 0})
      assert byte_size(payload) == 2
      check(%W.ServerMatchingQueueResultAnnounce{result: 63, status: 15})
    end

    test "ServerMatchingQueueStatus (0x05E3): 16 single bits" do
      {payload, _} = check(%W.ServerMatchingQueueStatus{status: 1, joined_match_type: 16, ready_match_type: 16, queues_joined: [1, 8]})
      # 4 + 5 + 5 + 16 = 30 bits
      assert byte_size(payload) == 4
      check(%W.ServerMatchingQueueStatus{queues_joined: []})
      check(%W.ServerMatchingQueueStatus{status: 6, joined_match_type: 8, ready_match_type: 8, queues_joined: Enum.to_list(0..15)})
    end

    test "ServerMatchingRoleCheckStarted (0x05F1)" do
      {payload, _} = check(%W.ServerMatchingRoleCheckStarted{roles_required: true})
      assert payload == <<1>>
      check(%W.ServerMatchingRoleCheckStarted{roles_required: false})
    end

    test "ServerMatchingGroupMemberRoleSelection (0x0600)" do
      {payload, _} = check(%W.ServerMatchingGroupMemberRoleSelection{realm_id: 1, character_id: 4242, role: 2})
      assert byte_size(payload) == 14
    end

    test "ServerMatchingAverageWaitTimeUpdate (0x0628)" do
      {_payload, struct} = check(%W.ServerMatchingAverageWaitTimeUpdate{type: 8, average_wait_time_ms: 90_000})
      assert String.contains?(struct, hex32(90_000))
    end

    test "ServerMatchingPenaltyUpdated (0x05D9): 64 bytes" do
      {payload, _} = check(%W.ServerMatchingPenaltyUpdated{penalty_times_ms: [0, 300_000]})
      assert byte_size(payload) == 64
      {_, struct} = check(%W.ServerMatchingPenaltyUpdated{})
      assert is_binary(struct)
    end

    test "ServerMatchingEligibilityChanged (0x05B8)" do
      {payload, _} = check(%W.ServerMatchingEligibilityChanged{flags: 0x12})
      assert byte_size(payload) == 4
    end

    test "ServerMatchingManager0x5B0 (0x05B0)" do
      check(%W.ServerMatchingManager0x5B0{unknown: 1})
    end

    test "ServerMatchingListPlayersQueuedForMap (0x060A)" do
      check(%W.ServerMatchingListPlayersQueuedForMap{map_id: 107, players: []})

      check(%W.ServerMatchingListPlayersQueuedForMap{
        map_id: 107,
        players: [
          %{realm_id: 1, character_id: 77, name: "Tester", faction: 166, race: 1, class: 1, gender: 1, level: 23, path: 2},
          %{
            realm_id: 1,
            character_id: 78,
            name: "Zorg the Longnamed",
            faction: 167,
            race: 4,
            class: 3,
            gender: 0,
            level: 50,
            path: 0,
            stats: [{1, 2}, {3, 4}],
            prime_levels: [{1462, 5}, {382, 15}],
            unknown_3c: 1.5
          }
        ]
      })
    end
  end

  describe "match" do
    test "ServerMatchingMatchReady (0x05CA)" do
      {payload, struct} = check(%W.ServerMatchingMatchReady{match_type: 8, pending_allies: 5, pending_enemies: 0})
      assert byte_size(payload) == 9
      assert String.contains?(struct, hex32(5))
    end

    test "ServerMatchingMatchInProgressReady (0x05C4)" do
      {payload, _} = check(%W.ServerMatchingMatchInProgressReady{match_type: 1, pending_allies: 1, current_allies: 4})
      assert byte_size(payload) == 9
    end

    test "ServerMatchingMatchParticipantCountUpdate (0x05CC)" do
      check(%W.ServerMatchingMatchParticipantCountUpdate{ally: true})
      check(%W.ServerMatchingMatchParticipantCountUpdate{ally: false})
    end

    test "ServerMatchingMatchJoined (0x05C6): the map id is 14 bits" do
      {payload, _} = check(%W.ServerMatchingMatchJoined{matching_game_map_id: 107})
      assert byte_size(payload) == 2
    end

    test "ServerMatchingMatchEntered (0x05BF): the map id is 32 bits" do
      {payload, struct} = check(%W.ServerMatchingMatchEntered{matching_game_map_id: 107})
      assert byte_size(payload) == 4
      assert String.contains?(struct, hex32(107))
    end

    test "ServerMatchingMatchLeft (0x05DC)" do
      {payload, _} = check(%W.ServerMatchingMatchLeft{type: 8})
      assert byte_size(payload) == 1
    end

    test "the messages without a payload" do
      no_payload(%W.ServerMatchingMatchReadyCancel{})
      no_payload(%W.ServerMatchingMatchExited{})
      no_payload(%W.ServerMatchingMatchFinished{})
      no_payload(%W.ServerMatchingGroupIsQueued{})
      no_payload(%W.ServerMatchingLeftQueue{})
      no_payload(%W.ServerMatchingMatchVoteKickCancelled{})
      no_payload(%W.ServerMatchingMatchVoteKickFailed{})
      no_payload(%W.ServerMatchingMatchVoteKickSucceeded{})
      no_payload(%W.ServerMatchingMatchVoteSurrenderBegin{})
      no_payload(%W.ServerMatchingMatchVoteSurrenderFailed{})
    end
  end

  describe "votes" do
    test "ServerMatchingMatchVoteKickBegin (0x0614)" do
      {payload, _} =
        check(%W.ServerMatchingMatchVoteKickBegin{initiator_realm_id: 1, initiator_id: 10, target_realm_id: 1, target_id: 11})

      # 156 bits
      assert byte_size(payload) == 20
    end

    test "ServerMatchingMatchKickCooldownUpdate (0x0616) and OperationResult (0x0623)" do
      {payload, struct} = check(%W.ServerMatchingMatchKickCooldownUpdate{result: 20, wait_time_ms: 60_000})
      assert byte_size(payload) == 5
      assert String.contains?(struct, hex32(60_000))
      {_, struct} = check(%W.ServerMatchingMatchOperationResult{result: 30, wait_time_ms: 120_000})
      assert String.contains?(struct, hex32(120_000))
    end
  end

  describe "PvP (battlegrounds: pvp_packets_test.exs checks the values a match sends)" do
    test "pool, inactivity alert, rating, state" do
      check(%W.ServerMatchingMatchPvpPoolUpdated{lives_team1: 3, lives_team2: 5})
      {_, struct} = check(%W.ServerMatchingPvpInactivityAlert{remaining_time_ms: 30_000})
      assert String.contains?(struct, hex32(30_000))
      check(%W.ServerMatchingPvpRatingUpdated{rating: 1500, wins: 3, losses: 2, draws: 1, type: 2})
      check(%W.ServerMatchingMatchPvpStateInitial{team: 1, state: 2, time_elapsed_ms: 1000})
      check(%W.ServerMatchingMatchPvpStateUpdated{state: 3, time_elapsed_ms: 5000})
      check(%W.ServerMatchingMatchPvpFinished{winner: 1, reason: 2, results: 99})
    end

    test "kill notification variants" do
      check(%W.ServerMatchingPvpKillNotification{
        killer: {:player, 1, 10, 3},
        victim: {:creature, 7, 8},
        victim_team: 1,
        death_reason: 1
      })

      check(%W.ServerMatchingPvpKillNotification{killer: {:other, 1}, victim: {:player, 1, 11, 0}})
    end

    test "team info and war party results" do
      check(%W.ServerMatchingPvpTeamInfoUpdate{names: ["Red Team", "Blue"], info: 5})
      check(%W.ServerWarPartyMatchResults{entries: [[1, 2, 3, 4], [5, 6, 7, 8]]})
    end
  end
end
