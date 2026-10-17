defmodule BezgelorProtocol.Packets.Realm.ServerPacketsTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Packets.Realm.{
    ServerAuthAccepted,
    ServerAuthDenied,
    ServerRealmMessages,
    ServerRealmInfo
  }

  alias BezgelorProtocol.{PacketReader, PacketWriter}

  describe "ServerAuthAccepted" do
    test "opcode/0 returns correct opcode" do
      assert ServerAuthAccepted.opcode() == :server_auth_accepted_realm
    end

    test "write/2 serializes packet correctly" do
      packet = %ServerAuthAccepted{disconnected_for_lag: 0}
      writer = PacketWriter.new()

      assert {:ok, writer} = ServerAuthAccepted.write(packet, writer)

      binary = PacketWriter.to_binary(writer)
      assert <<0::little-32>> = binary
    end

    test "write/2 handles non-zero lag flag" do
      packet = %ServerAuthAccepted{disconnected_for_lag: 1}
      writer = PacketWriter.new()

      assert {:ok, writer} = ServerAuthAccepted.write(packet, writer)

      binary = PacketWriter.to_binary(writer)
      assert <<1::little-32>> = binary
    end
  end

  describe "ServerAuthDenied" do
    test "opcode/0 returns correct opcode" do
      assert ServerAuthDenied.opcode() == :server_auth_denied_realm
    end

    test "write/2 serializes invalid_token denial" do
      packet = %ServerAuthDenied{
        result: :invalid_token,
        error_value: 0,
        suspended_days: 0.0
      }

      writer = PacketWriter.new()
      assert {:ok, writer} = ServerAuthDenied.write(packet, writer)

      binary = PacketWriter.to_binary(writer)
      <<result::little-32, error::little-32, days::little-float-32>> = binary
      assert result == 16
      assert error == 0
      assert days == 0.0
    end

    test "write/2 serializes account_suspended with days" do
      packet = %ServerAuthDenied{
        result: :account_suspended,
        error_value: 0,
        suspended_days: 7.5
      }

      writer = PacketWriter.new()
      assert {:ok, writer} = ServerAuthDenied.write(packet, writer)

      binary = PacketWriter.to_binary(writer)
      <<result::little-32, error::little-32, days::little-float-32>> = binary
      assert result == 21
      assert error == 0
      assert days == 7.5
    end

    test "write/2 serializes no_realms_available" do
      packet = %ServerAuthDenied{
        result: :no_realms_available,
        error_value: 0,
        suspended_days: 0.0
      }

      writer = PacketWriter.new()
      assert {:ok, writer} = ServerAuthDenied.write(packet, writer)

      binary = PacketWriter.to_binary(writer)
      <<result::little-32, error::little-32, days::little-float-32>> = binary
      assert result == 18
      assert error == 0
      assert days == 0.0
    end

    test "result_code/1 returns correct codes" do
      assert ServerAuthDenied.result_code(:unknown) == 0
      assert ServerAuthDenied.result_code(:invalid_token) == 16
      assert ServerAuthDenied.result_code(:no_realms_available) == 18
      assert ServerAuthDenied.result_code(:version_mismatch) == 19
      assert ServerAuthDenied.result_code(:account_banned) == 20
      assert ServerAuthDenied.result_code(:account_suspended) == 21
    end
  end

  describe "ServerRealmMessages" do
    test "opcode/0 returns correct opcode" do
      assert ServerRealmMessages.opcode() == :server_realm_messages
    end

    test "write/2 serializes empty message list" do
      packet = %ServerRealmMessages{messages: []}
      writer = PacketWriter.new()

      assert {:ok, writer} = ServerRealmMessages.write(packet, writer)

      binary = PacketWriter.to_binary(writer)
      assert <<0::little-32>> = binary
    end

    test "write/2 serializes single message" do
      packet = %ServerRealmMessages{
        messages: [
          %ServerRealmMessages.Message{index: 0, message: "Hi"}
        ]
      }

      writer = PacketWriter.new()
      assert {:ok, writer} = ServerRealmMessages.write(packet, writer)

      # Count and index are uint32, then the number of lines (8 bits), then each line as
      # a bit-packed wide string (1-bit "extended" flag, 7- or 15-bit length in
      # characters, UTF-16LE characters). Layout from the decompiled client (0x0763).
      reader = PacketReader.new(PacketWriter.to_binary(writer))
      assert {:ok, 1, reader} = PacketReader.read_uint32(reader)
      assert {:ok, 0, reader} = PacketReader.read_uint32(reader)
      assert {:ok, 1, reader} = PacketReader.read_bits(reader, 8)
      assert {:ok, "Hi", _reader} = PacketReader.read_wide_string(reader)
    end

    test "write/2 serializes a message with several lines" do
      packet = %ServerRealmMessages{
        messages: [%ServerRealmMessages.Message{index: 3, messages: ["one", "two"]}]
      }

      assert {:ok, writer} = ServerRealmMessages.write(packet, PacketWriter.new())

      reader = PacketReader.new(PacketWriter.to_binary(writer))
      assert {:ok, 1, reader} = PacketReader.read_uint32(reader)
      assert {:ok, 3, reader} = PacketReader.read_uint32(reader)
      assert {:ok, 2, reader} = PacketReader.read_bits(reader, 8)
      assert {:ok, "one", reader} = PacketReader.read_wide_string(reader)
      assert {:ok, "two", _reader} = PacketReader.read_wide_string(reader)
    end

    test "write/2 serializes multiple messages" do
      packet = %ServerRealmMessages{
        messages: [
          %ServerRealmMessages.Message{index: 0, message: "A"},
          %ServerRealmMessages.Message{index: 1, message: "B"}
        ]
      }

      writer = PacketWriter.new()
      assert {:ok, writer} = ServerRealmMessages.write(packet, writer)

      binary = PacketWriter.to_binary(writer)
      <<count::little-32, _rest::binary>> = binary
      assert count == 2
    end
  end

  describe "ServerRealmInfo" do
    test "opcode/0 returns correct opcode" do
      assert ServerRealmInfo.opcode() == :server_realm_info
    end

    test "write/2 serializes complete realm info" do
      session_key = :crypto.strong_rand_bytes(16)

      packet = %ServerRealmInfo{
        address: ServerRealmInfo.ip_to_uint32("127.0.0.1"),
        port: 24000,
        session_key: session_key,
        account_id: 42,
        realm_name: "Test",
        flags: 0,
        type: :pve,
        note_text_id: 0
      }

      writer = PacketWriter.new()
      assert {:ok, writer} = ServerRealmInfo.write(packet, writer)

      reader = PacketReader.new(PacketWriter.to_binary(writer))

      # The address is written as the little-endian uint32 built by ip_to_uint32/1.
      assert {:ok, 0x7F000001, reader} = PacketReader.read_uint32(reader)
      assert {:ok, 24000, reader} = PacketReader.read_uint16(reader)
      assert {:ok, ^session_key, reader} = PacketReader.read_bytes(reader, 16)
      assert {:ok, 42, reader} = PacketReader.read_uint32(reader)
      assert {:ok, "Test", reader} = PacketReader.read_wide_string(reader)
      assert {:ok, 0, reader} = PacketReader.read_uint32(reader)
      # Type (2 bits) and NoteTextId (21 bits) are bit-packed.
      assert {:ok, 0, reader} = PacketReader.read_bits(reader, 2)
      assert {:ok, 0, _reader} = PacketReader.read_bits(reader, 21)
    end

    test "write/2 serializes pvp realm type" do
      session_key = :crypto.strong_rand_bytes(16)

      packet = %ServerRealmInfo{
        address: 0,
        port: 24000,
        session_key: session_key,
        account_id: 1,
        realm_name: "X",
        flags: 0,
        type: :pvp,
        note_text_id: 0
      }

      writer = PacketWriter.new()
      assert {:ok, writer} = ServerRealmInfo.write(packet, writer)

      reader = PacketReader.new(PacketWriter.to_binary(writer))
      {:ok, _address, reader} = PacketReader.read_uint32(reader)
      {:ok, _port, reader} = PacketReader.read_uint16(reader)
      {:ok, _key, reader} = PacketReader.read_bytes(reader, 16)
      {:ok, _account, reader} = PacketReader.read_uint32(reader)
      {:ok, "X", reader} = PacketReader.read_wide_string(reader)
      {:ok, _flags, reader} = PacketReader.read_uint32(reader)

      # PvP is realm type 1
      assert {:ok, 1, _reader} = PacketReader.read_bits(reader, 2)
    end

    test "ip_to_uint32/1 converts IP correctly" do
      # 127.0.0.1 should be 0x7F000001 in big-endian
      assert ServerRealmInfo.ip_to_uint32("127.0.0.1") == 0x7F000001
      assert ServerRealmInfo.ip_to_uint32("192.168.1.1") == 0xC0A80101
      assert ServerRealmInfo.ip_to_uint32("0.0.0.0") == 0
    end

    test "realm_type_to_int/1 converts types correctly" do
      assert ServerRealmInfo.realm_type_to_int(:pve) == 0
      assert ServerRealmInfo.realm_type_to_int(:pvp) == 1
      assert ServerRealmInfo.realm_type_to_int(0) == 0
      assert ServerRealmInfo.realm_type_to_int(1) == 1
    end
  end
end
