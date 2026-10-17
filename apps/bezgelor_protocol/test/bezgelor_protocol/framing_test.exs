defmodule BezgelorProtocol.FramingTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Framing

  describe "frame_packet/2" do
    test "frames payload with header" do
      payload = <<1, 2, 3, 4>>
      opcode = 0x0003

      framed = Framing.frame_packet(opcode, payload)

      # The size field counts the whole 6-byte header (size + opcode) plus the payload:
      # 6 + 4 = 10.
      assert framed == <<10, 0, 0, 0, 3, 0, 1, 2, 3, 4>>
    end
  end

  describe "parse_packets/1" do
    test "parses single complete packet" do
      data = <<10, 0, 0, 0, 3, 0, 1, 2, 3, 4>>

      assert {:ok, [{0x0003, <<1, 2, 3, 4>>}], <<>>} = Framing.parse_packets(data)
    end

    test "parses multiple packets" do
      packet1 = <<8, 0, 0, 0, 3, 0, 1, 2>>
      packet2 = <<7, 0, 0, 0, 4, 0, 0xFF>>
      data = packet1 <> packet2

      assert {:ok, packets, <<>>} = Framing.parse_packets(data)
      assert length(packets) == 2
      assert {0x0003, <<1, 2>>} in packets
      assert {0x0004, <<0xFF>>} in packets
    end

    test "returns remaining data for incomplete packet" do
      # Complete packet + incomplete
      complete = <<8, 0, 0, 0, 3, 0, 1, 2>>
      incomplete = <<10, 0, 0, 0, 4, 0>>  # Says 10 bytes (4 payload bytes) but only the 6 header bytes are present

      data = complete <> incomplete

      assert {:ok, [{0x0003, <<1, 2>>}], ^incomplete} = Framing.parse_packets(data)
    end

    test "returns all data when header incomplete" do
      data = <<6, 0, 0>>  # Only 3 bytes, the header needs 6

      assert {:ok, [], ^data} = Framing.parse_packets(data)
    end
  end
end
