defmodule BezgelorProtocol.Packets.World.PublicEventChallengeReadersTest do
  @moduledoc """
  Readers of the client's public event and challenge messages, fed payloads
  packed the way the client's pack functions pack them (layouts from
  `docs/community/protocol`: ClientPublicEventVote 0x06EE, ClientPublicEventRequestScoreboard
  0x06FA, ClientChallengeChoice 0x00C5 from pack function 0x14008a210).
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.{ClientChallengeChoice, ClientPublicEvent}

  defp pack(fields) do
    fields
    |> Enum.reduce(PacketWriter.new(), fn {v, bits}, w -> PacketWriter.write_bits(w, v, bits) end)
    |> PacketWriter.flush_bits()
    |> PacketWriter.to_binary()
  end

  test "ClientPublicEventVote: EventId 14, VoteId 14, TeamId 14, Choice 32 (74 bits)" do
    payload = pack([{154, 14}, {3, 14}, {1, 14}, {2, 32}])
    assert byte_size(payload) == 10

    assert {:ok, %{event_id: 154, vote_id: 3, team: 1, choice: 2}} =
             ClientPublicEvent.read(:client_public_event_vote, payload)

    assert {:error, _} = ClientPublicEvent.read(:client_public_event_vote, binary_part(payload, 0, 5))
  end

  test "ClientPublicEventRequestScoreboard: EventId 14, Subscribe 1" do
    assert {:ok, %{event_id: 169, subscribe: true}} =
             ClientPublicEvent.read(:client_public_event_request_scoreboard, pack([{169, 14}, {1, 1}]))

    assert {:ok, %{subscribe: false}} =
             ClientPublicEvent.read(:client_public_event_request_scoreboard, pack([{169, 14}, {0, 1}]))
  end

  test "ClientChallengeChoice: ChallengeId 14, Choice 5, Data 32" do
    for {value, choice} <- [{1, :activate}, {2, :abandon}, {14, :accept_shared}, {15, :reject_shared}] do
      assert {:ok, %{challenge_id: 103, choice: ^choice, data: 0}} =
               ClientChallengeChoice.read(pack([{103, 14}, {value, 5}, {0, 32}]))
    end

    assert {:ok, %{choice: 7}} = ClientChallengeChoice.read(pack([{103, 14}, {7, 5}, {0, 32}]))
    assert {:error, _} = ClientChallengeChoice.read(<<1, 2>>)
  end
end
