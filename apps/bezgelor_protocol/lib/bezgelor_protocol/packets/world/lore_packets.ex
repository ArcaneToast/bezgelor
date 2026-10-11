defmodule BezgelorProtocol.Packets.World.Lore do
  @moduledoc """
  The messages of datacubes, the Galactic Archive, tutorials and the zone map
  (fog of war). Layouts are the client's own
  (`docs/community/protocol/families/quests-story.md`, `world-map.md`); each is
  checked by the client oracle in `test/client_oracle/lore_packets_test.exs`.

  What the client does with them (from the decompiled handlers):

    * **ServerDatacubeUpdate / ServerDatacubeVolumeUpdate / ServerDatacubeUpdateList**
      (0x00E1, 0x00E2, 0x00E0): `progress` is a bit set. A plain datacube
      and a journal entry are complete as soon as the client has the row; a
      chronicle (tale, Datacube type 1) is complete once the bits set reach
      the row's `unlockCount`, and is kept as in progress until then. Each
      fires the UI event `DatacubeUpdated` and the zone-completion refresh
      (`ZoneCompletionUpdated`). The list replaces the client's set at login.
    * **ServerGalacticArchiveUpdate** (0x0104): `unlocked_flags` bit `i` (0-15) is
      entry `i` of the article, bit 31 the article itself. A newly set entry
      bit raises `GalacticArchiveEntryAdded` and the "new Galactic Archive
      entry" tutorial (id 111); a newly set bit 31 raises
      `GalacticArchiveArticleAdded`; flags going from non-zero to zero raise
      `GalacticArchiveRefresh`. `viewed_flags` is stored as sent.
    * **ServerTutorial** (0x0179) queues a tutorial popup; the client decides
      whether it was already viewed (its own `Tutorials.xml`, per character).
    * **ServerZoneMap** (0x01B4): the revealed hexes of a zone map, one bit per
      hex, row by row from `hexMinX`/`hexMinY`, least significant bit first.
  """

  import BezgelorProtocol.Packets.World.Fields, only: [packet: 3, client_packet: 3]

  # 0x00E1, 0x00E2: one datacube / journal volume and its progress bits
  packet Datacube, :server_datacube_update, datacube_id: {{:uint, 14}, 0}, progress: {{:uint, 32}, 0}

  packet DatacubeVolume, :server_datacube_volume_update,
    datacube_id: {{:uint, 14}, 0}, progress: {{:uint, 32}, 0}

  # 0x0104: an article's unlocked and viewed flags
  packet ArchiveUpdate, :server_galactic_archive_update,
    article_id: {{:uint, 14}, 0}, unlocked_flags: {{:uint, 32}, 0}, viewed_flags: {{:uint, 32}, 0}

  # 0x0102: forget the archive and ask for it again (the client refreshes)
  packet ArchiveRefresh, :server_galactic_archive_refresh, []

  # 0x0179: show a tutorial
  packet Tutorial, :server_tutorial, tutorial_id: {{:uint, 32}, 0}

  # 0x0103, 0x0105
  client_packet ClientArchiveUnlock, :client_galactic_archive_unlock, article_id: {{:uint, 14}, 0}
  client_packet ClientArchiveViewed, :client_galactic_archive_viewed, article_id: {{:uint, 14}, 0}

  # 0x00B3: the player used a unit that has no activate spell (a datacube).
  # ClientActivateUnitCast (0x0097) is the one for units with an activate spell.
  client_packet ClientActivateUnit, :client_activate_unit, unit_id: {{:uint, 32}, 0}

  defmodule DatacubeList do
    @moduledoc "ServerDatacubeUpdateList (0x00E0): every datacube and volume the player has, at login."
    @behaviour BezgelorProtocol.Packet.Writable

    alias BezgelorProtocol.PacketWriter

    defstruct datacubes: [], volumes: []

    @type entry :: %{datacube_id: non_neg_integer(), progress: non_neg_integer()}
    @type t :: %__MODULE__{datacubes: [entry()], volumes: [entry()]}

    @impl true
    def opcode, do: :server_datacube_update_list

    @impl true
    def write(%__MODULE__{} = packet, writer) do
      {:ok, writer |> put_all(packet.datacubes) |> put_all(packet.volumes)}
    end

    defp put_all(writer, entries) do
      Enum.reduce(entries, PacketWriter.write_bits(writer, length(entries), 32), fn e, w ->
        w |> PacketWriter.write_bits(e.datacube_id, 14) |> PacketWriter.write_bits(e.progress, 32)
      end)
    end
  end

  defmodule ZoneMap do
    @moduledoc """
    ServerZoneMap (0x01B4): `zone_map_id` (MapZone id) and the revealed-hex
    bitmap. NexusForever writes `size / 8` as the byte count but the whole
    buffer, which disagrees for sizes that are not a multiple of 8; here the
    count is the byte length of `bits`.
    """
    @behaviour BezgelorProtocol.Packet.Writable

    alias BezgelorProtocol.PacketWriter

    defstruct zone_map_id: 0, bits: <<>>

    @type t :: %__MODULE__{zone_map_id: non_neg_integer(), bits: binary()}

    @impl true
    def opcode, do: :server_zone_map

    @impl true
    def write(%__MODULE__{zone_map_id: id, bits: bits}, writer) do
      {:ok,
       writer
       |> PacketWriter.write_bits(id, 32)
       |> PacketWriter.write_bits(byte_size(bits), 32)
       |> PacketWriter.write_bytes(bits)}
    end
  end
end
