defmodule BezgelorProtocol.Packets.World.ICCommPacketsTest do
  @moduledoc """
  The ICComm client messages read from bytes in the client's layout (the pack functions
  0x1400877a0 and 0x1400875e0: bit-packed, narrow message text, wide names), and the server
  messages written field by field.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.{PacketReader, PacketWriter}
  alias BezgelorProtocol.Packets.World.ICComm

  alias BezgelorProtocol.Packets.World.ICComm.{
    ClientChannelJoin,
    ClientChannelNotJoined,
    ClientMessage,
    ServerDirectedMessage
  }

  test "ClientICCommChannelJoin: type, guild id, name" do
    bytes =
      PacketWriter.new()
      |> PacketWriter.write_bits(1, 3)
      |> PacketWriter.write_bits(0, 64)
      |> PacketWriter.write_wide_string("BezgelorFieldKit")
      |> PacketWriter.to_binary()

    assert {:ok, %ClientChannelJoin{type: 1, guild_id: 0, name: "BezgelorFieldKit"}, _} =
             ClientChannelJoin.read(PacketReader.new(bytes))
  end

  test "ClientICCommMessage: channel, message id, narrow text, recipient" do
    text = ~s({"v":1,"id":3,"op":"hello"})

    bytes =
      PacketWriter.new()
      |> PacketWriter.write_bits(0x2000_0000_0000_0007, 64)
      |> PacketWriter.write_bits(42, 32)
      |> PacketWriter.write_string(text)
      |> PacketWriter.write_wide_string("")
      |> PacketWriter.to_binary()

    assert {:ok,
            %ClientMessage{
              channel_id: 0x2000_0000_0000_0007,
              message_id: 42,
              message: ^text,
              recipient: ""
            }, _} =
             ClientMessage.read(PacketReader.new(bytes))
  end

  test "ClientICCommMessage: a text longer than 127 bytes uses the 15-bit length" do
    text = String.duplicate("x", 3000)

    bytes =
      PacketWriter.new()
      |> PacketWriter.write_bits(9, 64)
      |> PacketWriter.write_bits(1, 32)
      |> PacketWriter.write_string(text)
      |> PacketWriter.write_wide_string("")
      |> PacketWriter.to_binary()

    assert {:ok, %ClientMessage{message: ^text}, _} = ClientMessage.read(PacketReader.new(bytes))
  end

  test "a cut-short ClientICCommMessage is an error, not a crash" do
    bytes =
      PacketWriter.new()
      |> PacketWriter.write_bits(9, 64)
      |> PacketWriter.write_bits(1, 32)
      |> PacketWriter.write_string("hello world")
      |> PacketWriter.to_binary()

    assert {:error, _} = ClientMessage.read(PacketReader.new(binary_part(bytes, 0, 14)))
  end

  test "ClientICCommChannelNotJoined: the channel id" do
    bytes = PacketWriter.new() |> PacketWriter.write_bits(77, 64) |> PacketWriter.to_binary()

    assert {:ok, %ClientChannelNotJoined{channel_id: 77}, _} =
             ClientChannelNotJoined.read(PacketReader.new(bytes))
  end

  test "ServerICCommDirectedMessage refuses a text the 15-bit length cannot carry" do
    long = String.duplicate("y", ServerDirectedMessage.max_bytes() + 1)

    assert {:error, :message_too_long} =
             ServerDirectedMessage.write(
               %ServerDirectedMessage{channel_id: 1, message: long},
               PacketWriter.new()
             )
  end

  # The server's join replies, read back in the order the client's parsers read them
  # (ServerICCommChannelJoin 0x140087990: type 3 bits, channel id uint64, name wide string;
  # ServerICCommChannelJoinResult 0x140087a10: type 3 bits, result 4 bits, name wide string).
  test "ServerICCommChannelJoin: type, channel id, name, in the client's order" do
    packet = %ICComm.ServerChannelJoin{
      type: 1,
      channel_id: 0x464B_0000_0000_0007,
      name: "BezgelorFieldKit"
    }

    {:ok, writer} = ICComm.ServerChannelJoin.write(packet, PacketWriter.new())
    r = PacketReader.new(PacketWriter.to_binary(writer))

    assert {:ok, 1, r} = PacketReader.read_bits(r, 3)
    assert {:ok, 0x464B_0000_0000_0007, r} = PacketReader.read_bits(r, 64)
    assert {:ok, "BezgelorFieldKit", _} = PacketReader.read_wide_string(r)
  end

  test "ServerICCommChannelJoinResult: type, result 4 bits, name, in the client's order" do
    packet = %ICComm.ServerChannelJoinResult{
      type: 1,
      result: ICComm.join_result(:bad_name),
      name: "Other"
    }

    {:ok, writer} = ICComm.ServerChannelJoinResult.write(packet, PacketWriter.new())
    r = PacketReader.new(PacketWriter.to_binary(writer))

    assert {:ok, 1, r} = PacketReader.read_bits(r, 3)
    assert {:ok, 4, r} = PacketReader.read_bits(r, 4)
    assert {:ok, "Other", _} = PacketReader.read_wide_string(r)
  end

  test "the result codes are NexusForever's" do
    assert ICComm.channel_type(:global) == 1
    assert ICComm.join_result(:join) == 5
    assert ICComm.join_result(:bad_name) == 4
    assert ICComm.message_result(:sent) == 1
    assert ICComm.message_result(:throttled) == 2
  end
end
