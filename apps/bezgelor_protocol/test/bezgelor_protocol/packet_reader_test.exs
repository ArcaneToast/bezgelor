defmodule BezgelorProtocol.PacketReaderTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.{PacketReader, PacketWriter}

  describe "new/1" do
    test "creates reader from binary" do
      reader = PacketReader.new(<<1, 2, 3, 4>>)
      assert is_struct(reader, PacketReader)
    end
  end

  describe "read_byte/1" do
    test "reads single byte" do
      reader = PacketReader.new(<<0xAB, 0xCD>>)
      assert {:ok, 0xAB, reader} = PacketReader.read_byte(reader)
      assert {:ok, 0xCD, _reader} = PacketReader.read_byte(reader)
    end
  end

  describe "read_uint16/1" do
    test "reads little-endian uint16" do
      reader = PacketReader.new(<<0x34, 0x12>>)
      assert {:ok, 0x1234, _reader} = PacketReader.read_uint16(reader)
    end
  end

  describe "read_uint32/1" do
    test "reads little-endian uint32" do
      reader = PacketReader.new(<<0x78, 0x56, 0x34, 0x12>>)
      assert {:ok, 0x12345678, _reader} = PacketReader.read_uint32(reader)
    end
  end

  describe "read_uint64/1" do
    test "reads little-endian uint64" do
      reader = PacketReader.new(<<0xEF, 0xCD, 0xAB, 0x89, 0x67, 0x45, 0x23, 0x01>>)
      assert {:ok, 0x0123456789ABCDEF, _reader} = PacketReader.read_uint64(reader)
    end
  end

  describe "read_bytes/2" do
    test "reads specified number of bytes" do
      reader = PacketReader.new(<<1, 2, 3, 4, 5>>)
      assert {:ok, <<1, 2, 3>>, reader} = PacketReader.read_bytes(reader, 3)
      assert {:ok, <<4, 5>>, _reader} = PacketReader.read_bytes(reader, 2)
    end
  end

  describe "read_string/1" do
    test "reads bit-length-prefixed ASCII string" do
      # extended=0 (1 bit) + length 5 (7 bits) = 0x0A, then bytes
      reader = PacketReader.new(<<0x0A, "hello", "world">>)
      assert {:ok, "hello", _reader} = PacketReader.read_string(reader)
    end
  end

  describe "bit continuity (matches NexusForever GamePacketReader)" do
    test "uint32 after a single bit is read from the bit stream, not the next byte" do
      # 1 bit = 1, then uint32 0xFFFFFFFF -> 33 one-bits -> FF FF FF FF 01
      reader = PacketReader.new(<<0xFF, 0xFF, 0xFF, 0xFF, 0x01>>)
      assert {:ok, 1, reader} = PacketReader.read_bit(reader)
      assert {:ok, 0xFFFFFFFF, _reader} = PacketReader.read_uint32(reader)
    end

    test "round-trips mixed fields through the writer" do
      binary =
        PacketWriter.new()
        |> PacketWriter.write_bits(5, 3)
        |> PacketWriter.write_uint16(0xBEEF)
        |> PacketWriter.write_float32(1.5)
        |> PacketWriter.write_bytes(<<1, 2, 3>>)
        |> PacketWriter.write_uint64(0x0123456789ABCDEF)
        |> PacketWriter.flush_bits()
        |> PacketWriter.to_binary()

      # 3 + 16 + 32 + 24 + 64 = 139 bits -> 18 bytes, no padding between fields
      assert byte_size(binary) == 18

      reader = PacketReader.new(binary)
      assert {:ok, 5, reader} = PacketReader.read_bits(reader, 3)
      assert {:ok, 0xBEEF, reader} = PacketReader.read_uint16(reader)
      assert {:ok, 1.5, reader} = PacketReader.read_float32(reader)
      assert {:ok, <<1, 2, 3>>, reader} = PacketReader.read_bytes(reader, 3)
      assert {:ok, 0x0123456789ABCDEF, _reader} = PacketReader.read_uint64(reader)
    end
  end

  describe "read_wide_string/1" do
    test "reads UTF-16LE string with length prefix" do
      # NF ReadWideString: 1 bit extended=0 + 7 bits length=5 (= byte 0x0A), then UTF-16LE
      data = <<0x0A>> <> :unicode.characters_to_binary("hello", :utf8, {:utf16, :little})
      reader = PacketReader.new(data)
      assert {:ok, "hello", _reader} = PacketReader.read_wide_string(reader)
    end
  end

  describe "read_bits/2" do
    test "reads specified number of bits" do
      # Binary: 0b11010110 = 0xD6
      reader = PacketReader.new(<<0xD6>>)
      # Read 5 bits: should get 0b10110 = 22
      assert {:ok, 22, reader} = PacketReader.read_bits(reader, 5)
      # Read 3 bits: should get 0b110 = 6
      assert {:ok, 6, _reader} = PacketReader.read_bits(reader, 3)
    end
  end

  test "read_float32 rejects NaN/Infinity bit patterns instead of returning raw bytes" do
    assert {:error, :invalid_float} =
             PacketReader.read_float32(PacketReader.new(<<0, 0, 0xC0, 0x7F>>))

    assert {:error, :invalid_float} =
             PacketReader.read_float32(PacketReader.new(<<0, 0, 0x80, 0x7F>>))

    assert {:ok, 1.5, _} = PacketReader.read_float32(PacketReader.new(<<0, 0, 0xC0, 0x3F>>))
  end
end
