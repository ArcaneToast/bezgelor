defmodule BezgelorProtocol.Packets.World.ClientMatching do
  @moduledoc """
  The matching family's client messages (layouts from the client's pack
  functions, docs/community/protocol/families/matching-pvp.md and
  messages.json):

  | Message | Payload |
  |---|---|
  | ClientMatchingQueue 0x05EF, ClientMatchingQueueParty 0x05F3 | MatchType 5, MapCount u32 + that many u32 MatchingGameMap ids, MatchingGameTypeId 14, QueueFlags 32, Roles 32, PrimeLevel 32 |
  | ClientMatchingQueueRandom 0x05F8, ClientMatchingQueueRandomParty 0x05F9 | MatchType 5, Flags 32, Roles 32 |
  | ClientMatchingQueueLeave 0x05B5, ClientMatchingQueueLeaveAsGroup 0x05B6 | MatchType 5 |
  | ClientMatchingQueueLeaveAll 0x05B4, ClientMatchingTransferIntoMatch 0x0606, ClientMatchingMatchLeave 0x05DA, ClientMatchingStopLookingForReplacements 0x0602, ClientMatchingMatchInitiateVoteToSurrender 0x05D3 | none |
  | ClientMatchingRoleCheckResponse 0x05B2 | MatchType 5, Roles **32** (NexusForever: 64), Response 1 |
  | ClientMatchingMatchReadyResponse 0x05C8 | Response 1 (true = accept) |
  | ClientMatchingMatchInitiateLookingForReplacements 0x05D5 | Roles 32 |
  | ClientMatchingMatchInitiateVoteToKick 0x05D1 | Identity (RealmId 14, Id 64) |
  | ClientMatchingMatchCastVoteKick 0x0617 | Identity, Vote 1 |
  | ClientMatchingMatchCastVoteSurrender 0x0624 | Vote 1 |

  Roles are bit flags (Tank 1, Healer 2, DPS 4); queue flags are
  `MatchingQueueFlags` (GroupIsQueued 0x04, AsMercenary 0x20, SoloMatch 0x80,
  Veteran 0x100).
  """

  alias BezgelorProtocol.PacketReader

  @empty [
    :client_matching_queue_leave_all,
    :client_matching_transfer_into_match,
    :client_matching_match_leave,
    :client_matching_stop_looking_for_replacements,
    :client_matching_match_initiate_vote_to_surrender
  ]

  @doc "Read a matching message: `{:ok, map}` or `{:error, reason}`."
  @spec read(atom(), binary()) :: {:ok, map()} | {:error, term()}
  def read(opcode, _payload) when opcode in @empty, do: {:ok, %{}}

  def read(opcode, payload) when opcode in [:client_matching_queue, :client_matching_queue_party] do
    r = PacketReader.new(payload)

    with {:ok, match_type, r} <- PacketReader.read_bits(r, 5),
         {:ok, count, r} <- PacketReader.read_bits(r, 32),
         true <- count <= 256 || {:error, :too_many_maps},
         {:ok, ids, r} <- read_ids(r, count, []),
         {:ok, game_type, r} <- PacketReader.read_bits(r, 14),
         {:ok, flags, r} <- PacketReader.read_bits(r, 32),
         {:ok, roles, r} <- PacketReader.read_bits(r, 32),
         {:ok, prime, _r} <- PacketReader.read_bits(r, 32) do
      {:ok,
       %{
         match_type: match_type,
         map_ids: ids,
         matching_game_type_id: game_type,
         queue_flags: flags,
         roles: roles,
         prime_level: prime
       }}
    end
  end

  def read(opcode, payload) when opcode in [:client_matching_queue_random, :client_matching_queue_random_party] do
    r = PacketReader.new(payload)

    with {:ok, match_type, r} <- PacketReader.read_bits(r, 5),
         {:ok, flags, r} <- PacketReader.read_bits(r, 32),
         {:ok, roles, _r} <- PacketReader.read_bits(r, 32) do
      {:ok, %{match_type: match_type, queue_flags: flags, roles: roles}}
    end
  end

  def read(opcode, payload) when opcode in [:client_matching_queue_leave, :client_matching_queue_leave_as_group] do
    with {:ok, match_type, _r} <- PacketReader.read_bits(PacketReader.new(payload), 5),
         do: {:ok, %{match_type: match_type}}
  end

  def read(:client_matching_role_check_response, payload) do
    r = PacketReader.new(payload)

    with {:ok, match_type, r} <- PacketReader.read_bits(r, 5),
         {:ok, roles, r} <- PacketReader.read_bits(r, 32),
         {:ok, response, _r} <- PacketReader.read_bits(r, 1) do
      {:ok, %{match_type: match_type, roles: roles, response: response == 1}}
    end
  end

  def read(:client_matching_match_ready_response, payload) do
    with {:ok, response, _r} <- PacketReader.read_bits(PacketReader.new(payload), 1),
         do: {:ok, %{accept: response == 1}}
  end

  def read(:client_matching_match_initiate_looking_for_replacements, payload) do
    with {:ok, roles, _r} <- PacketReader.read_bits(PacketReader.new(payload), 32),
         do: {:ok, %{roles: roles}}
  end

  def read(:client_matching_match_initiate_vote_to_kick, payload) do
    with {:ok, identity, _r} <- read_identity(PacketReader.new(payload)),
         do: {:ok, %{target: identity}}
  end

  def read(:client_matching_match_cast_vote_kick, payload) do
    with {:ok, identity, r} <- read_identity(PacketReader.new(payload)),
         {:ok, vote, _r} <- PacketReader.read_bits(r, 1) do
      {:ok, %{target: identity, vote: vote == 1}}
    end
  end

  def read(:client_matching_match_cast_vote_surrender, payload) do
    with {:ok, vote, _r} <- PacketReader.read_bits(PacketReader.new(payload), 1),
         do: {:ok, %{vote: vote == 1}}
  end

  def read(opcode, _payload), do: {:error, {:not_a_matching_message, opcode}}

  defp read_ids(r, 0, acc), do: {:ok, Enum.reverse(acc), r}

  defp read_ids(r, n, acc) do
    with {:ok, id, r} <- PacketReader.read_bits(r, 32), do: read_ids(r, n - 1, [id | acc])
  end

  defp read_identity(r) do
    with {:ok, realm_id, r} <- PacketReader.read_bits(r, 14),
         {:ok, character_id, r} <- PacketReader.read_bits(r, 64) do
      {:ok, %{realm_id: realm_id, character_id: character_id}, r}
    end
  end
end
