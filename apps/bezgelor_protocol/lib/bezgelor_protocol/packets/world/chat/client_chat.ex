defmodule BezgelorProtocol.Packets.World.Chat.ClientChat do
  @moduledoc """
  ClientChat (0x01C3), NexusForever layout: a chat line typed by the player.

    * Channel: `channel_type` 14 bits (ChatChannelType), `chat_id` uint64
    * `message` wide string (1 bit extended, 7/15 bits length in characters, UTF-16LE)
    * format count 5 bits, then that many ChatClientFormat
    * `chat_message_id` uint16 (incremented by the client; echoed in ServerChatAccept)

  Formats (item/quest links) aren't parsed: when a line has any, `formats` is
  their count and `chat_message_id` is nil. Commands are plain text.

  (An earlier `BezgelorProtocol.Packets.World.ClientChat` with an invented layout
  was removed in the F1 cleanup.)
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct channel_type: 0, chat_id: 0, message: "", formats: 0, chat_message_id: nil

  @impl true
  def opcode, do: :client_chat

  @impl true
  def read(reader) do
    with {:ok, channel_type, reader} <- PacketReader.read_bits(reader, 14),
         {:ok, chat_id, reader} <- PacketReader.read_uint64(reader),
         {:ok, message, reader} <- PacketReader.read_wide_string(reader),
         {:ok, formats, reader} <- PacketReader.read_bits(reader, 5),
         {:ok, chat_message_id, reader} <- read_message_id(reader, formats) do
      {:ok,
       %__MODULE__{
         channel_type: channel_type,
         chat_id: chat_id,
         message: message,
         formats: formats,
         chat_message_id: chat_message_id
       }, reader}
    end
  end

  defp read_message_id(reader, 0), do: PacketReader.read_uint16(reader)
  defp read_message_id(reader, _formats), do: {:ok, nil, reader}
end
