defmodule BezgelorProtocol.Packets.World.Chat.ClientChat do
  @moduledoc """
  ClientChat (0x01C3): a chat line typed by the player. Layout from the
  client's own pack function (`docs/community/protocol/families/chat.md`);
  NexusForever reads the same bits.

    * `channel_type` 14 bits (ChatChannelType), `chat_id` uint64 (0 except for
      server-side channels: custom, trade, nexus, zone...)
    * `message` wide string
    * format count 5 bits, then that many `Chat.Formats` (item and quest links)
    * `chat_message_id` uint16 (incremented by the client; echoed in
      ServerChatAccept / ServerChatResult / ServerChatWhisperFail)

  (An earlier `BezgelorProtocol.Packets.World.ClientChat` with an invented layout
  was removed in the F1 cleanup.)
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.Chat.Formats

  defstruct channel_type: 0, chat_id: 0, message: "", formats: [], chat_message_id: 0

  @impl true
  def opcode, do: :client_chat

  @impl true
  def read(reader) do
    with {:ok, channel_type, reader} <- PacketReader.read_bits(reader, 14),
         {:ok, chat_id, reader} <- PacketReader.read_uint64(reader),
         {:ok, text, reader} <- read_text(reader) do
      {:ok,
       %__MODULE__{
         channel_type: channel_type,
         chat_id: chat_id,
         message: text.text,
         formats: text.formats,
         chat_message_id: text.chat_message_id
       }, reader}
    end
  end

  @doc """
  The text, formats and message id shared by ClientChat and ClientChatWhisper
  (client struct 140085e30).
  """
  def read_text(reader) do
    with {:ok, text, reader} <- PacketReader.read_wide_string(reader),
         {:ok, count, reader} <- PacketReader.read_bits(reader, 5),
         {:ok, formats, reader} <- Formats.read_list(reader, count),
         {:ok, chat_message_id, reader} <- PacketReader.read_uint16(reader) do
      {:ok, %{text: text, formats: formats, chat_message_id: chat_message_id}, reader}
    end
  end
end
