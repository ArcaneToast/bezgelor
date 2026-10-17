defmodule BezgelorProtocol.PacketWriterTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.PacketWriter

  describe "new/0" do
    test "creates empty writer" do
      writer = PacketWriter.new()
      assert is_struct(writer, PacketWriter)
    end
  end

  describe "write_byte/2" do
    test "writes single byte" do
      writer = PacketWriter.new()
      writer = PacketWriter.write_byte(writer, 0xAB)
      assert PacketWriter.to_binary(writer) == <<0xAB>>
    end
  end

  describe "write_uint16/2" do
    test "writes little-endian uint16" do
      writer = PacketWriter.new()
      writer = PacketWriter.write_uint16(writer, 0x1234)
      assert PacketWriter.to_binary(writer) == <<0x34, 0x12>>
    end
  end

  describe "write_uint32/2" do
    test "writes little-endian uint32" do
      writer = PacketWriter.new()
      writer = PacketWriter.write_uint32(writer, 0x12345678)
      assert PacketWriter.to_binary(writer) == <<0x78, 0x56, 0x34, 0x12>>
    end
  end

  describe "write_uint64/2" do
    test "writes little-endian uint64" do
      writer = PacketWriter.new()
      writer = PacketWriter.write_uint64(writer, 0x0123456789ABCDEF)
      assert PacketWriter.to_binary(writer) == <<0xEF, 0xCD, 0xAB, 0x89, 0x67, 0x45, 0x23, 0x01>>
    end
  end

  describe "write_bytes/2" do
    test "writes raw bytes" do
      writer = PacketWriter.new()
      writer = PacketWriter.write_bytes(writer, <<1, 2, 3>>)
      assert PacketWriter.to_binary(writer) == <<1, 2, 3>>
    end
  end

  describe "write_wide_string/2" do
    test "writes UTF-16LE string with length prefix" do
      writer = PacketWriter.new()
      writer = PacketWriter.write_wide_string(writer, "hello")
      binary = PacketWriter.to_binary(writer)

      # NF WriteStringWide: 1 bit extended=0 + 7 bits length=5 (= byte 0x0A), then UTF-16LE
      assert byte_size(binary) == 11
      <<0x0A, utf16::binary>> = binary
      assert :unicode.characters_to_binary(utf16, {:utf16, :little}, :utf8) == "hello"
    end
  end

  describe "write_bits/3" do
    test "writes specified number of bits" do
      writer = PacketWriter.new()
      # 0b10110
      writer = PacketWriter.write_bits(writer, 22, 5)
      # 0b110
      writer = PacketWriter.write_bits(writer, 6, 3)
      writer = PacketWriter.flush_bits(writer)
      # Combined: 0b110_10110 = 0xD6
      assert PacketWriter.to_binary(writer) == <<0xD6>>
    end
  end

  describe "bit continuity (matches NexusForever GamePacketWriter)" do
    test "uint32 after a single bit continues the bit stream" do
      binary =
        PacketWriter.new()
        |> PacketWriter.write_bits(1, 1)
        |> PacketWriter.write_uint32(0xFFFFFFFF)
        |> PacketWriter.flush_bits()
        |> PacketWriter.to_binary()

      assert binary == <<0xFF, 0xFF, 0xFF, 0xFF, 0x01>>
    end

    test "typed writes equal write_bits of the same width" do
      for {fun, value, bits} <- [
            {:write_byte, 0xA5, 8},
            {:write_uint16, 0xBEEF, 16},
            {:write_uint32, 0xDEADBEEF, 32},
            {:write_uint64, 0x0123456789ABCDEF, 64}
          ] do
        typed =
          PacketWriter.new()
          |> PacketWriter.write_bits(3, 2)
          |> then(&apply(PacketWriter, fun, [&1, value]))
          |> PacketWriter.flush_bits()
          |> PacketWriter.to_binary()

        raw =
          PacketWriter.new()
          |> PacketWriter.write_bits(3, 2)
          |> PacketWriter.write_bits(value, bits)
          |> PacketWriter.flush_bits()
          |> PacketWriter.to_binary()

        assert typed == raw, "#{fun} differs from write_bits(#{bits})"
      end
    end
  end

  test "to_binary includes a pending partial byte" do
    binary =
      PacketWriter.new()
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.write_bits(0b101, 3)
      |> PacketWriter.to_binary()

    assert binary == <<0, 0, 0, 0, 0b101>>
  end
end
