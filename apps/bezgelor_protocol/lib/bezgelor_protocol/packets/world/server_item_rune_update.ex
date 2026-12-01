defmodule BezgelorProtocol.Packets.World.ServerItemRuneUpdate do
  @moduledoc """
  ServerItemRuneUpdate (0x056D): the rune slots of an item the client already holds changed.

  Layout: `ItemGuid u64, RandomGlyphData u32, Glyphs 4 bits + u32[]`, the same two fields as
  `ServerItemAdd` (`BezgelorProtocol.Packets.World.NetworkItem.rune_fields/1` builds them).

  The client's handler (0x1403eef96, found with the message table and the `ItemModified` trace of
  `docs/community/lua-api/events/I.md`) looks the item up by guid and keeps the object: it stores
  RandomGlyphData at item+0xdc and the installed runes at item+0xb8 (count) / item+0xbc, rebuilds
  the glyph block from RandomGlyphData (0x14056a430: slot types, the bought-slot count of bits 3-5)
  and raises `ItemModified` with that same item. The Runecrafting window redraws only for the item
  object it was opened with, so this is the message that updates an open window without closing
  it; a delete and add builds a new object and leaves the window stale
  (`docs/research/2026-12-01-item-rune-update.md`).

  The name is ours: NexusForever has no entry for 0x056D.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct item_guid: 0, random_glyph_data: 0, glyphs: []

  @impl true
  def opcode, do: :server_item_rune_update

  @impl true
  def write(%__MODULE__{} = p, writer) do
    # the client copies the runes into a field with room for eight (item+0xbc up to +0xdc)
    glyphs = Enum.take(p.glyphs, 8)

    writer =
      writer
      |> PacketWriter.write_uint64(p.item_guid)
      |> PacketWriter.write_uint32(p.random_glyph_data)
      |> PacketWriter.write_bits(length(glyphs), 4)

    {:ok, Enum.reduce(glyphs, writer, &PacketWriter.write_uint32(&2, &1))}
  end
end
