defmodule BezgelorProtocol.Packets.World.ClientFriendship do
  @moduledoc """
  Readers for the client's friendship messages. Layouts are the client's own
  pack functions (`docs/community/protocol/families/friendship.md`); where
  NexusForever differs the client wins (`ClientFriendshipInviteMarkSeen`'s
  count is 8 bits, NexusForever reads 16). An identity is realm 14 bits +
  character id uint64; the readers return `{realm_id, id}`.

  | Opcode | Message | Fields |
  |---|---|---|
  | 0x00B8 | ClientFriendshipBlock | block friend requests 1 |
  | 0x03B4 | ClientFriendshipAddByName | name, realm name, type 4, note |
  | 0x03B3 | ClientFriendshipAccountAddByIdentity | identity, type 4, note |
  | 0x03BC | ClientFriendshipInviteResponse | invite id u64, response 3 (0 mutual, 1 accept, 2 decline, 3 ignore) |
  | 0x03BD | ClientFriendshipInviteMarkSeen | count 8, invite ids u64 |
  | 0x03C1 | ClientFriendshipRemoveByIdentity | identity, type 4 |
  | 0x03C2 | ClientFriendshipRemoveByName | name, realm name, type 4 |
  | 0x03C7 | ClientFriendshipSetNoteByIdentity | identity, note |
  | 0x03C8 | ClientFriendshipSetNoteByName | name, realm name, note |
  | 0x03BF | ClientFriendshipGetLocations | count 8, identities; count 8, account friend ids u64 |
  | 0x03B7 | ClientFriendshipSetAutoResponseMessage | away message, busy message |
  | 0x039E | ClientFriendshipIgnoreStrangersState | ignore stranger invites 1 |
  | 0x03A7 | ClientFriendshipAccountPersonalPresenceChange | presence 3 |
  | 0x0397 | ClientFriendshipAccountAddByEmail | email, note |
  | 0x0398 | ClientFriendshipAccountUpgradeFromFriend | identity, note |
  | 0x039B | ClientFriendshipAccountSetPublicDisplayName | name |
  | 0x039D | ClientFriendshipAccountSetPrivateData | account friend id u64, unused u32, text |
  | 0x03A1 | ClientFriendshipAccountInviteResponse | invite id u64, accept 1 |
  | 0x03A2 | ClientFriendshipAccountInviteMarkSeen | invite id u64 |
  | 0x03AC | ClientFriendshipAccountSetPublicNote | note |
  | 0x03AF | ClientFriendshipAccountRemove | account friend id u64 |

  `read(opcode, payload)` returns `{:ok, map}`.
  """

  alias BezgelorProtocol.PacketReader

  @spec read(atom(), binary()) :: {:ok, map()} | {:error, term()}
  def read(opcode, payload), do: do_read(opcode, PacketReader.new(payload))

  defp do_read(:client_friendship_block, r) do
    with {:ok, bit, _r} <- PacketReader.read_bit(r), do: {:ok, %{block: bit == 1}}
  end

  defp do_read(:client_friendship_ignore_strangers_state, r) do
    with {:ok, bit, _r} <- PacketReader.read_bit(r), do: {:ok, %{ignore: bit == 1}}
  end

  defp do_read(:client_friendship_add_by_name, r) do
    with {:ok, name, r} <- PacketReader.read_wide_string(r),
         {:ok, realm, r} <- PacketReader.read_wide_string(r),
         {:ok, type, r} <- PacketReader.read_bits(r, 4),
         {:ok, note, _r} <- PacketReader.read_wide_string(r) do
      {:ok, %{name: name, realm_name: realm, type: type, note: note}}
    end
  end

  defp do_read(:client_friendship_account_add_by_identity, r) do
    with {:ok, identity, r} <- identity(r),
         {:ok, type, r} <- PacketReader.read_bits(r, 4),
         {:ok, note, _r} <- PacketReader.read_wide_string(r) do
      {:ok, %{identity: identity, type: type, note: note}}
    end
  end

  defp do_read(:client_friendship_invite_response, r) do
    with {:ok, id, r} <- PacketReader.read_uint64(r),
         {:ok, response, _r} <- PacketReader.read_bits(r, 3) do
      {:ok, %{invite_id: id, response: response}}
    end
  end

  defp do_read(:client_friendship_invite_mark_seen, r) do
    with {:ok, count, r} <- PacketReader.read_bits(r, 8),
         {:ok, ids, _r} <- read_n(r, count, &PacketReader.read_uint64/1) do
      {:ok, %{invite_ids: ids}}
    end
  end

  defp do_read(:client_friendship_remove_by_identity, r) do
    with {:ok, identity, r} <- identity(r),
         {:ok, type, _r} <- PacketReader.read_bits(r, 4) do
      {:ok, %{identity: identity, type: type}}
    end
  end

  defp do_read(:client_friendship_remove_by_name, r) do
    with {:ok, name, r} <- PacketReader.read_wide_string(r),
         {:ok, realm, r} <- PacketReader.read_wide_string(r),
         {:ok, type, _r} <- PacketReader.read_bits(r, 4) do
      {:ok, %{name: name, realm_name: realm, type: type}}
    end
  end

  defp do_read(:client_friendship_set_note_by_identity, r) do
    with {:ok, identity, r} <- identity(r),
         {:ok, note, _r} <- PacketReader.read_wide_string(r) do
      {:ok, %{identity: identity, note: note}}
    end
  end

  defp do_read(:client_friendship_set_note_by_name, r) do
    with {:ok, name, r} <- PacketReader.read_wide_string(r),
         {:ok, realm, r} <- PacketReader.read_wide_string(r),
         {:ok, note, _r} <- PacketReader.read_wide_string(r) do
      {:ok, %{name: name, realm_name: realm, note: note}}
    end
  end

  defp do_read(:client_friendship_get_locations, r) do
    with {:ok, count, r} <- PacketReader.read_bits(r, 8),
         {:ok, identities, r} <- read_n(r, count, &identity/1),
         {:ok, account_count, r} <- PacketReader.read_bits(r, 8),
         {:ok, account_ids, _r} <- read_n(r, account_count, &PacketReader.read_uint64/1) do
      {:ok, %{identities: identities, account_friend_ids: account_ids}}
    end
  end

  defp do_read(:client_friendship_set_auto_response_message, r) do
    with {:ok, away, r} <- PacketReader.read_wide_string(r),
         {:ok, busy, _r} <- PacketReader.read_wide_string(r) do
      {:ok, %{away: away, busy: busy}}
    end
  end

  defp do_read(:client_friendship_account_personal_presence_change, r) do
    with {:ok, presence, _r} <- PacketReader.read_bits(r, 3), do: {:ok, %{presence: presence}}
  end

  defp do_read(:client_friendship_account_add_by_email, r) do
    with {:ok, email, r} <- PacketReader.read_wide_string(r),
         {:ok, note, _r} <- PacketReader.read_wide_string(r) do
      {:ok, %{email: email, note: note}}
    end
  end

  defp do_read(:client_friendship_account_upgrade_from_friend, r) do
    with {:ok, identity, r} <- identity(r),
         {:ok, note, _r} <- PacketReader.read_wide_string(r) do
      {:ok, %{identity: identity, note: note}}
    end
  end

  defp do_read(op, r)
       when op in [:client_friendship_account_set_public_display_name, :client_friendship_account_set_public_note] do
    with {:ok, text, _r} <- PacketReader.read_wide_string(r), do: {:ok, %{text: text}}
  end

  defp do_read(:client_friendship_account_set_private_data, r) do
    with {:ok, id, r} <- PacketReader.read_uint64(r),
         {:ok, _unused, r} <- PacketReader.read_uint32(r),
         {:ok, text, _r} <- PacketReader.read_wide_string(r) do
      {:ok, %{account_friend_id: id, text: text}}
    end
  end

  defp do_read(:client_friendship_account_invite_response, r) do
    with {:ok, id, r} <- PacketReader.read_uint64(r),
         {:ok, accept, _r} <- PacketReader.read_bit(r) do
      {:ok, %{invite_id: id, accept: accept == 1}}
    end
  end

  defp do_read(:client_friendship_account_invite_mark_seen, r) do
    with {:ok, id, _r} <- PacketReader.read_uint64(r), do: {:ok, %{invite_id: id}}
  end

  defp do_read(:client_friendship_account_remove, r) do
    with {:ok, id, _r} <- PacketReader.read_uint64(r), do: {:ok, %{account_friend_id: id}}
  end

  defp identity(r) do
    with {:ok, realm, r} <- PacketReader.read_bits(r, 14),
         {:ok, id, r} <- PacketReader.read_uint64(r) do
      {:ok, {realm, id}, r}
    end
  end

  defp read_n(r, count, fun), do: read_n(r, count, fun, [])
  defp read_n(r, 0, _fun, acc), do: {:ok, Enum.reverse(acc), r}

  defp read_n(r, n, fun, acc) do
    with {:ok, v, r} <- fun.(r), do: read_n(r, n - 1, fun, [v | acc])
  end
end
