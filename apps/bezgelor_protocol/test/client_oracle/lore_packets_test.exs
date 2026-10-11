defmodule BezgelorProtocol.ClientOracle.LorePacketsTest do
  @moduledoc """
  The datacube, Galactic Archive, tutorial and zone map messages against the
  client's own parser: accepted whole (reading exactly the bits sent), rejected
  when cut short; and the client messages read back from the layouts the
  client packs.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.{ClientOracle, Opcode, PacketReader, PacketWriter}
  alias BezgelorProtocol.Packets.World.Lore

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(module, packet, expected_bits) do
    payload = ClientOracle.encode(module, packet)
    assert byte_size(payload) == div(expected_bits + 7, 8)
    assert {:ok, %{consumed_bits: ^expected_bits}} = ClientOracle.unpack(module.opcode(), payload)
    assert :ok = ClientOracle.accepts?(module.opcode(), payload)
    if byte_size(payload) > 0, do: assert({:error, _} = ClientOracle.accepts?(module.opcode(), cut(payload)))
    payload
  end

  describe "datacubes" do
    test "ServerDatacubeUpdate (0x00E1): a 14-bit id and 32 progress bits" do
      assert Opcode.to_integer(Lore.Datacube.opcode()) == 0x00E1
      check(Lore.Datacube, %Lore.Datacube{datacube_id: 0x3FFF, progress: 0xFFFF_FFFF}, 46)
    end

    test "ServerDatacubeVolumeUpdate (0x00E2): the same layout" do
      assert Opcode.to_integer(Lore.DatacubeVolume.opcode()) == 0x00E2
      check(Lore.DatacubeVolume, %Lore.DatacubeVolume{datacube_id: 415, progress: 0b101}, 46)
    end

    test "ServerDatacubeUpdateList (0x00E0): a count and entries, twice" do
      assert Opcode.to_integer(Lore.DatacubeList.opcode()) == 0x00E0

      packet = %Lore.DatacubeList{
        datacubes: [%{datacube_id: 4, progress: 1}, %{datacube_id: 5, progress: 0x7FFF_FFFF}],
        volumes: [%{datacube_id: 39, progress: 3}]
      }

      check(Lore.DatacubeList, packet, 32 + 2 * 46 + 32 + 46)
    end

    test "an empty list is two zero counts" do
      payload = check(Lore.DatacubeList, %Lore.DatacubeList{}, 64)
      assert payload == <<0, 0, 0, 0, 0, 0, 0, 0>>
    end
  end

  describe "Galactic Archive" do
    test "ServerGalacticArchiveUpdate (0x0104): article id, unlocked flags, viewed flags" do
      assert Opcode.to_integer(Lore.ArchiveUpdate.opcode()) == 0x0104

      check(
        Lore.ArchiveUpdate,
        %Lore.ArchiveUpdate{article_id: 250, unlocked_flags: 0x8000_0003, viewed_flags: 1},
        78
      )
    end

    test "ServerGalacticArchiveRefresh (0x0102) has no fields" do
      assert Opcode.to_integer(Lore.ArchiveRefresh.opcode()) == 0x0102
      assert <<>> == ClientOracle.encode(Lore.ArchiveRefresh, %Lore.ArchiveRefresh{})
      assert {:ok, %{consumed_bits: 0}} = ClientOracle.unpack(:server_galactic_archive_refresh, <<>>)
    end

    test "ClientGalacticArchiveViewed (0x0105) and Unlock (0x0103) are a 14-bit article id" do
      for module <- [Lore.ClientArchiveViewed, Lore.ClientArchiveUnlock] do
        payload = PacketWriter.to_binary(PacketWriter.write_bits(PacketWriter.new(), 250, 14))
        assert {:ok, %{article_id: 250}, _} = module.read(PacketReader.new(payload))
        assert {:error, _} = module.read(PacketReader.new(<<>>))
      end

      assert Opcode.to_integer(Lore.ClientArchiveUnlock.opcode()) == 0x0103
      assert Opcode.to_integer(Lore.ClientArchiveViewed.opcode()) == 0x0105
    end
  end

  describe "tutorials" do
    test "ServerTutorial (0x0179) is a uint32 tutorial id" do
      assert Opcode.to_integer(Lore.Tutorial.opcode()) == 0x0179
      payload = check(Lore.Tutorial, %Lore.Tutorial{tutorial_id: 332}, 32)
      assert payload == <<76, 1, 0, 0>>
    end
  end

  describe "zone map" do
    test "ServerZoneMap (0x01B4): zone map id, byte count, the bitmap" do
      assert Opcode.to_integer(Lore.ZoneMap.opcode()) == 0x01B4
      bits = :binary.copy(<<0b10100101>>, 65)
      payload = check(Lore.ZoneMap, %Lore.ZoneMap{zone_map_id: 1, bits: bits}, 64 + 65 * 8)
      assert <<1, 0, 0, 0, 65, 0, 0, 0, 0b10100101, _::binary>> = payload
    end

    test "an empty bitmap" do
      check(Lore.ZoneMap, %Lore.ZoneMap{zone_map_id: 2, bits: <<>>}, 64)
    end
  end

  describe "activation" do
    test "ClientActivateUnit (0x00B3) is a uint32 unit id" do
      assert Opcode.to_integer(Lore.ClientActivateUnit.opcode()) == 0x00B3
      payload = PacketWriter.to_binary(PacketWriter.write_bits(PacketWriter.new(), 0x0100_0042, 32))
      assert {:ok, %{unit_id: 0x0100_0042}, _} = Lore.ClientActivateUnit.read(PacketReader.new(payload))
      assert {:error, _} = Lore.ClientActivateUnit.read(PacketReader.new(<<1, 2, 3>>))
    end
  end
end
