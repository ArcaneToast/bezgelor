defmodule BezgelorProtocol.Packets.Realm.ClientHelloAuthTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Packets.Realm.ClientHelloAuth
  alias BezgelorProtocol.{PacketReader, PacketWriter}

  describe "opcode/0" do
    test "returns the correct opcode" do
      assert ClientHelloAuth.opcode() == :client_hello_auth_realm
    end
  end

  describe "read/1" do
    test "parses a valid ClientHelloAuth packet" do
      email = "test@example.com"
      uuid_1 = :crypto.strong_rand_bytes(16)
      game_token = :crypto.strong_rand_bytes(16)

      payload = build_packet(16042, 0x1588, email, uuid_1, game_token)
      reader = PacketReader.new(payload)

      assert {:ok, packet, _reader} = ClientHelloAuth.read(reader)
      assert packet.build == 16042
      assert packet.crypt_key_integer == 0x1588
      assert packet.email == email
      assert packet.uuid_1 == uuid_1
      assert packet.game_token == game_token
    end

    test "parses packet with different build version" do
      payload = build_packet(99999, 0x1588, "user@test.com", random_uuid(), random_uuid())
      reader = PacketReader.new(payload)

      assert {:ok, packet, _reader} = ClientHelloAuth.read(reader)
      assert packet.build == 99999
    end

    test "parses email with special characters" do
      email = "test+special@example.com"
      payload = build_packet(16042, 0x1588, email, random_uuid(), random_uuid())
      reader = PacketReader.new(payload)

      assert {:ok, packet, _reader} = ClientHelloAuth.read(reader)
      assert packet.email == email
    end

    test "preserves game token bytes exactly" do
      game_token = <<1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16>>
      payload = build_packet(16042, 0x1588, "test@test.com", random_uuid(), game_token)
      reader = PacketReader.new(payload)

      assert {:ok, packet, _reader} = ClientHelloAuth.read(reader)
      assert packet.game_token == game_token
    end

    test "returns error on truncated data" do
      # Only build and partial crypt_key
      payload = <<16042::little-32, 0x1588::little-32>>
      reader = PacketReader.new(payload)

      assert {:error, :eof} = ClientHelloAuth.read(reader)
    end
  end

  # Builds the packet the way the client packs it (decompiled 0x0592 ClientHelloAuth):
  # the email is a fixed wide string (uint16 length in characters including the
  # terminating NUL, then UTF-16LE), and the hardware block is wide strings (bit-packed
  # length) and uint32s. Everything goes through one writer, as the client does.
  defp build_packet(build, crypt_key, email, uuid_1, game_token, opts \\ []) do
    inet_address = Keyword.get(opts, :inet_address, 0)
    language = Keyword.get(opts, :language, 0)
    game_mode = Keyword.get(opts, :game_mode, 0)
    unused = Keyword.get(opts, :unused, 0)
    datacenter_id = Keyword.get(opts, :datacenter_id, 0)

    utf16_email = :unicode.characters_to_binary(email <> <<0>>, :utf8, {:utf16, :little})

    writer =
      PacketWriter.new()
      |> PacketWriter.write_uint32(build)
      |> PacketWriter.write_uint64(crypt_key)
      |> PacketWriter.write_uint16(String.length(email) + 1)
      |> PacketWriter.write_bytes(utf16_email)
      |> PacketWriter.write_bytes(uuid_1)
      |> PacketWriter.write_bytes(game_token)
      |> PacketWriter.write_uint32(inet_address)
      |> PacketWriter.write_uint32(language)
      |> PacketWriter.write_uint32(game_mode)
      |> PacketWriter.write_uint32(unused)

    writer = write_hardware_info(writer)
    writer = PacketWriter.write_uint32(writer, datacenter_id)

    writer |> PacketWriter.flush_bits() |> PacketWriter.to_binary()
  end

  # CPU (3 wide strings, 5 uint32), memory, GPU (1 wide string, 5 uint32), 4 uint32 of OS info.
  defp write_hardware_info(writer) do
    writer =
      Enum.reduce(["Intel", "Core", "Test CPU"], writer, &PacketWriter.write_wide_string(&2, &1))

    writer = Enum.reduce(1..5, writer, fn n, w -> PacketWriter.write_uint32(w, n) end)
    writer = PacketWriter.write_uint32(writer, 16_384)
    writer = PacketWriter.write_wide_string(writer, "Test GPU")
    writer = Enum.reduce(1..5, writer, fn n, w -> PacketWriter.write_uint32(w, n) end)
    Enum.reduce(1..4, writer, fn n, w -> PacketWriter.write_uint32(w, n) end)
  end

  defp random_uuid, do: :crypto.strong_rand_bytes(16)
end
