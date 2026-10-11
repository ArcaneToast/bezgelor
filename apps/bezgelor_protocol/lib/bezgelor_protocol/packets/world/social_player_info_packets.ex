defmodule BezgelorProtocol.Packets.World.PlayerInfo do
  @moduledoc """
  Who a character is, by identity: ClientPlayerInfoRequest (0x0597) and the
  two answers, ServerPlayerInfoBasicResponse (0x0598) and
  ServerPlayerInfoFullResponse (0x0599). The friends list, group and guild
  windows, mail and the loot log ask for the names and levels of characters
  they only know by id.

  Request: `type 4 bits` (0 default, 1 social, 2 friend, 3 rival, 4 neighbour,
  5 loot, 8 bank log, 9 maker, 10 pvp), identity (realm 14 bits, id uint64).
  NexusForever answers the types 0, 1, 5, 8, 9 and 10 with the basic response,
  the others with the full one.

  Basic: `result 3 bits` (0 ok, 1 not found, 5 deleted), identity, the name as
  a fixed string (uint16 length in characters including the terminator, then
  UTF-16 with the terminator) and `faction 14`. Full: the same, then
  `class and path set 1`, `path 3`, `class 14`, `level 32`,
  `last online set 1` and `days since last online` (float).
  """

  alias BezgelorProtocol.{PacketReader, PacketWriter}

  @basic_types [0, 1, 5, 8, 9, 10]

  @doc "Request types the server answers with the basic response."
  def basic_types, do: @basic_types

  @doc "Parse a ClientPlayerInfoRequest payload."
  @spec read(binary()) :: {:ok, map()} | {:error, term()}
  def read(payload) do
    r = PacketReader.new(payload)

    with {:ok, type, r} <- PacketReader.read_bits(r, 4),
         {:ok, realm, r} <- PacketReader.read_bits(r, 14),
         {:ok, id, _r} <- PacketReader.read_uint64(r) do
      {:ok, %{type: type, identity: {realm, id}}}
    end
  end

  @doc false
  def write_base(w, p) do
    {realm_id, id} = p.identity
    name = :unicode.characters_to_binary((p.name || "") <> <<0>>, :utf8, {:utf16, :little})

    w
    |> PacketWriter.write_bits(p.result, 3)
    |> PacketWriter.write_bits(realm_id, 14)
    |> PacketWriter.write_uint64(id)
    |> PacketWriter.write_uint16(div(byte_size(name), 2))
    |> PacketWriter.write_bytes(name)
    |> PacketWriter.write_bits(p.faction, 14)
  end

  defmodule Basic do
    @moduledoc "ServerPlayerInfoBasicResponse (0x0598)."
    @behaviour BezgelorProtocol.Packet.Writable
    defstruct result: 0, identity: {1, 0}, name: "", faction: 0

    @impl true
    def opcode, do: :server_player_info_basic_response

    @impl true
    def write(p, w), do: {:ok, BezgelorProtocol.Packets.World.PlayerInfo.write_base(w, p)}
  end

  defmodule Full do
    @moduledoc "ServerPlayerInfoFullResponse (0x0599); `last_online_days` is nil while the character is online."
    @behaviour BezgelorProtocol.Packet.Writable
    defstruct result: 0,
              identity: {1, 0},
              name: "",
              faction: 0,
              path: 0,
              class: 0,
              level: 1,
              last_online_days: nil

    @impl true
    def opcode, do: :server_player_info_full_response

    @impl true
    def write(p, w) do
      w =
        w
        |> BezgelorProtocol.Packets.World.PlayerInfo.write_base(p)
        |> PacketWriter.write_bits(if(p.result == 0, do: 1, else: 0), 1)
        |> PacketWriter.write_bits(p.path, 3)
        |> PacketWriter.write_bits(p.class, 14)
        |> PacketWriter.write_uint32(p.level)
        |> PacketWriter.write_bits(if(p.last_online_days == nil, do: 0, else: 1), 1)
        |> PacketWriter.write_float32((p.last_online_days || 0.0) * 1.0)

      {:ok, w}
    end
  end
end
