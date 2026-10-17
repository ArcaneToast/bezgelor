defmodule BezgelorProtocol.Packets.World.ClientMatchingTest do
  @moduledoc "Reader tests for the matching family's client messages, built from the client's pack layouts."
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ClientMatching

  defp bits(fields) do
    fields
    |> Enum.reduce(PacketWriter.new(), fn {v, n}, w -> PacketWriter.write_bits(w, v, n) end)
    |> PacketWriter.to_binary()
  end

  test "ClientMatchingQueue and QueueParty: type, maps, game type, flags, roles, prime level" do
    payload = bits([{8, 5}, {2, 32}, {107, 32}, {106, 32}, {0, 14}, {0x80, 32}, {5, 32}, {3, 32}])

    expected = %{
      match_type: 8,
      map_ids: [107, 106],
      matching_game_type_id: 0,
      queue_flags: 0x80,
      roles: 5,
      prime_level: 3
    }

    assert {:ok, ^expected} = ClientMatching.read(:client_matching_queue, payload)
    assert {:ok, ^expected} = ClientMatching.read(:client_matching_queue_party, payload)
  end

  test "ClientMatchingQueue with a game type and no maps" do
    payload = bits([{3, 5}, {0, 32}, {4, 14}, {0x100, 32}, {1, 32}, {0, 32}])

    assert {:ok, %{match_type: 3, map_ids: [], matching_game_type_id: 4, queue_flags: 0x100, roles: 1}} =
             ClientMatching.read(:client_matching_queue, payload)
  end

  test "ClientMatchingQueue rejects a short payload and an absurd map count" do
    assert {:error, _} = ClientMatching.read(:client_matching_queue, bits([{8, 5}, {2, 32}, {107, 32}]))
    assert {:error, _} = ClientMatching.read(:client_matching_queue, bits([{8, 5}, {1_000_000, 32}]))
  end

  test "ClientMatchingQueueRandom and RandomParty" do
    payload = bits([{8, 5}, {0x80, 32}, {7, 32}])
    expected = %{match_type: 8, queue_flags: 0x80, roles: 7}
    assert {:ok, ^expected} = ClientMatching.read(:client_matching_queue_random, payload)
    assert {:ok, ^expected} = ClientMatching.read(:client_matching_queue_random_party, payload)
  end

  test "ClientMatchingQueueLeave and LeaveAsGroup" do
    assert {:ok, %{match_type: 1}} = ClientMatching.read(:client_matching_queue_leave, bits([{1, 5}]))
    assert {:ok, %{match_type: 2}} = ClientMatching.read(:client_matching_queue_leave_as_group, bits([{2, 5}]))
  end

  test "the empty messages" do
    for op <- [
          :client_matching_queue_leave_all,
          :client_matching_transfer_into_match,
          :client_matching_match_leave,
          :client_matching_stop_looking_for_replacements,
          :client_matching_match_initiate_vote_to_surrender
        ] do
      assert {:ok, %{}} = ClientMatching.read(op, <<>>)
    end
  end

  test "ClientMatchingRoleCheckResponse: roles are 32 bits" do
    assert {:ok, %{match_type: 1, roles: 6, response: true}} =
             ClientMatching.read(:client_matching_role_check_response, bits([{1, 5}, {6, 32}, {1, 1}]))

    assert {:ok, %{roles: 0, response: false}} =
             ClientMatching.read(:client_matching_role_check_response, bits([{1, 5}, {0, 32}, {0, 1}]))

    assert {:error, _} = ClientMatching.read(:client_matching_role_check_response, bits([{1, 5}]))
  end

  test "ClientMatchingMatchReadyResponse" do
    assert {:ok, %{accept: true}} = ClientMatching.read(:client_matching_match_ready_response, bits([{1, 1}]))
    assert {:ok, %{accept: false}} = ClientMatching.read(:client_matching_match_ready_response, bits([{0, 1}]))
  end

  test "ClientMatchingMatchInitiateLookingForReplacements" do
    assert {:ok, %{roles: 3}} =
             ClientMatching.read(:client_matching_match_initiate_looking_for_replacements, bits([{3, 32}]))
  end

  test "vote to kick: identity, then the vote" do
    id = 0x0102_0304_0506
    assert {:ok, %{target: %{realm_id: 1, character_id: ^id}}} =
             ClientMatching.read(:client_matching_match_initiate_vote_to_kick, bits([{1, 14}, {id, 64}]))

    assert {:ok, %{target: %{character_id: ^id}, vote: true}} =
             ClientMatching.read(:client_matching_match_cast_vote_kick, bits([{1, 14}, {id, 64}, {1, 1}]))

    assert {:ok, %{vote: false}} =
             ClientMatching.read(:client_matching_match_cast_vote_kick, bits([{1, 14}, {id, 64}, {0, 1}]))
  end

  test "ClientMatchingMatchCastVoteSurrender" do
    assert {:ok, %{vote: true}} = ClientMatching.read(:client_matching_match_cast_vote_surrender, bits([{1, 1}]))
  end

  test "an unknown message" do
    assert {:error, {:not_a_matching_message, :client_chat}} = ClientMatching.read(:client_chat, <<>>)
  end
end
