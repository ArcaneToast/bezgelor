defmodule BezgelorProtocol.ClientPackets do
  @moduledoc """
  Builds client-to-server payloads the way the real client packs them, for tests of
  the server side (readers, handlers, connections). Layouts are from the decompiled
  client's pack functions (ghidra `decomp/msgs`).
  """

  alias BezgelorProtocol.PacketWriter

  @doc """
  ClientHelloAuth (0x0592): build, crypt key, email (fixed wide string: uint16 length
  in characters including the NUL, then UTF-16LE), two 16-byte ids, four uint32, the
  hardware block, datacenter id.

  Options: `:build` (16042), `:crypt_key` (0x1588), `:email`, `:uuid_1`, `:game_token`
  (16 raw bytes each), `:inet_address`, `:language`, `:game_mode`, `:unused`,
  `:datacenter_id`.
  """
  @spec client_hello_auth(keyword()) :: binary()
  def client_hello_auth(opts \\ []) do
    email = Keyword.get(opts, :email, "test@example.com")
    utf16_email = :unicode.characters_to_binary(email <> <<0>>, :utf8, {:utf16, :little})

    PacketWriter.new()
    |> PacketWriter.write_uint32(Keyword.get(opts, :build, 16_042))
    |> PacketWriter.write_uint64(Keyword.get(opts, :crypt_key, 0x1588))
    |> PacketWriter.write_uint16(String.length(email) + 1)
    |> PacketWriter.write_bytes(utf16_email)
    |> PacketWriter.write_bytes(Keyword.get(opts, :uuid_1, :binary.copy(<<1>>, 16)))
    |> PacketWriter.write_bytes(Keyword.get(opts, :game_token, :binary.copy(<<2>>, 16)))
    |> PacketWriter.write_uint32(Keyword.get(opts, :inet_address, 0))
    |> PacketWriter.write_uint32(Keyword.get(opts, :language, 0))
    |> PacketWriter.write_uint32(Keyword.get(opts, :game_mode, 0))
    |> PacketWriter.write_uint32(Keyword.get(opts, :unused, 0))
    |> write_hardware_info()
    |> PacketWriter.write_uint32(Keyword.get(opts, :datacenter_id, 0))
    |> PacketWriter.flush_bits()
    |> PacketWriter.to_binary()
  end

  # CPU (3 wide strings, 5 uint32), memory, GPU (1 wide string, 5 uint32), 4 uint32 of
  # OS information.
  defp write_hardware_info(writer) do
    writer =
      Enum.reduce(["Intel", "Core", "Test CPU"], writer, &PacketWriter.write_wide_string(&2, &1))

    writer = Enum.reduce(1..5, writer, fn n, w -> PacketWriter.write_uint32(w, n) end)
    writer = PacketWriter.write_uint32(writer, 16_384)
    writer = PacketWriter.write_wide_string(writer, "Test GPU")
    writer = Enum.reduce(1..5, writer, fn n, w -> PacketWriter.write_uint32(w, n) end)
    Enum.reduce(1..4, writer, fn n, w -> PacketWriter.write_uint32(w, n) end)
  end
end
