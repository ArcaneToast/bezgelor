defmodule BezgelorProtocol.Packets.World.Chat.ServerChatAccept do
  @moduledoc """
  ServerChatAccept (0x01C2), NexusForever layout: the server accepted a
  ClientChat line (NexusForever sends it for every command before running it).

    * `chat_message_id` uint16 (the ClientChat's)
    * `gm` 1 bit
    * format count 5 bits (always 0 here; item links would be ChatFormatItemFull)
    * `sender_name`, `realm_name` wide strings
    * `unit_id` uint32
    * `premium_tier` 8 bits
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct chat_message_id: 0,
            gm: false,
            sender_name: "",
            realm_name: "",
            unit_id: 0,
            premium_tier: 1

  @impl true
  def opcode, do: :server_chat_accept

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.chat_message_id, 16)
     |> PacketWriter.write_bits(if(p.gm, do: 1, else: 0), 1)
     |> PacketWriter.write_bits(0, 5)
     |> PacketWriter.write_wide_string(p.sender_name)
     |> PacketWriter.write_wide_string(p.realm_name)
     |> PacketWriter.write_bits(p.unit_id, 32)
     |> PacketWriter.write_bits(p.premium_tier, 8)}
  end
end
