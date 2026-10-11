defmodule BezgelorProtocol.Packets.World.Chat.ClientMessages do
  @moduledoc """
  Readers for the client's chat channel messages. Layouts are the client's own
  pack functions (`docs/community/protocol/families/chat.md`); a "channel" is
  type 14 bits + chat id uint64.

  | Opcode | Message | Fields |
  |---|---|---|
  | 0x01BA | ClientChatJoin | type 14, name, password, order uint32 |
  | 0x01BE | ClientChatLeave | channel |
  | 0x01D2 | ClientChatList | channel |
  | 0x01BD | ClientChatKick | channel, character name |
  | 0x01CF | ClientChatOwner | channel, character name |
  | 0x01CD | ClientChatModerator | channel, character name, make moderator 1 |
  | 0x01CE | ClientChatMute | channel, character name, muted 1 |
  | 0x01D0 | ClientChatPassword | channel, password |
  | 0x01D4 | ClientChatWhisper | to name, to realm, text, formats, message id, account whisper 1 |

  `read(opcode, payload)` returns `{:ok, map}`.
  """

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.Chat.ClientChat

  @spec read(atom(), binary()) :: {:ok, map()} | {:error, term()}
  def read(opcode, payload), do: do_read(opcode, PacketReader.new(payload))

  defp do_read(:client_chat_join, r) do
    with {:ok, type, r} <- PacketReader.read_bits(r, 14),
         {:ok, name, r} <- PacketReader.read_wide_string(r),
         {:ok, password, r} <- PacketReader.read_wide_string(r),
         {:ok, order, _r} <- PacketReader.read_uint32(r) do
      {:ok, %{type: type, name: name, password: password, order: order}}
    end
  end

  defp do_read(op, r) when op in [:client_chat_leave, :client_chat_list] do
    with {:ok, channel, _r} <- channel(r), do: {:ok, channel}
  end

  defp do_read(op, r) when op in [:client_chat_kick, :client_chat_owner] do
    with {:ok, channel, r} <- channel(r),
         {:ok, name, _r} <- PacketReader.read_wide_string(r) do
      {:ok, Map.put(channel, :character, name)}
    end
  end

  defp do_read(op, r) when op in [:client_chat_moderator, :client_chat_mute] do
    with {:ok, channel, r} <- channel(r),
         {:ok, name, r} <- PacketReader.read_wide_string(r),
         {:ok, flag, _r} <- PacketReader.read_bit(r) do
      {:ok, channel |> Map.put(:character, name) |> Map.put(:set, flag == 1)}
    end
  end

  defp do_read(:client_chat_password, r) do
    with {:ok, channel, r} <- channel(r),
         {:ok, password, _r} <- PacketReader.read_wide_string(r) do
      {:ok, Map.put(channel, :password, password)}
    end
  end

  defp do_read(:client_chat_whisper, r) do
    with {:ok, to_name, r} <- PacketReader.read_wide_string(r),
         {:ok, to_realm, r} <- PacketReader.read_wide_string(r),
         {:ok, line, r} <- ClientChat.read_text(r),
         {:ok, account, _r} <- PacketReader.read_bit(r) do
      {:ok,
       %{
         to_name: to_name,
         to_realm: to_realm,
         message: line.text,
         formats: line.formats,
         chat_message_id: line.chat_message_id,
         account_whisper: account == 1
       }}
    end
  end

  defp channel(r) do
    with {:ok, type, r} <- PacketReader.read_bits(r, 14),
         {:ok, chat_id, r} <- PacketReader.read_uint64(r) do
      {:ok, %{type: type, chat_id: chat_id}, r}
    end
  end
end
