defmodule BezgelorProtocol.Packets.World.ServerEntityVisualUpdate do
  @moduledoc """
  ServerEntityVisualUpdate (0x0905): an entity's complete visual set changed
  (NexusForever `WorldEntity.BuildVisualUpdate`, emitted to the entity and
  everyone who sees it after `AddVisual`/`RemoveVisual`, e.g. on equip).

  NexusForever layout:
  ```
  UnitId u32, Race 5, Sex 2, CreatureId 18, DisplayInfo 17, OutfitInfo 15,
  ItemColorSetId u32, Unknown6 bool, ItemVisuals count u32,
  ItemVisual[] {Slot 7 (ItemSlot), DisplayId 15, ColourSetId 14, DyeData u32}
  ```

  `item_visuals` are `{slot, display_id, colour_set_id, dye_data}` tuples, as in
  `ServerEntityCreate`; the list replaces the entity's visuals, so it includes
  the body (appearance) visuals as well as gear.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0,
            race: 0,
            sex: 0,
            creature_id: 0,
            display_info: 0,
            outfit_info: 0,
            item_color_set_id: 0,
            unknown6: false,
            item_visuals: []

  @type t :: %__MODULE__{}

  @impl true
  def opcode, do: :server_entity_visual_update

  @impl true
  def write(%__MODULE__{} = p, writer) do
    writer =
      writer
      |> PacketWriter.write_uint32(p.unit_id)
      |> PacketWriter.write_bits(p.race, 5)
      |> PacketWriter.write_bits(p.sex, 2)
      |> PacketWriter.write_bits(p.creature_id, 18)
      |> PacketWriter.write_bits(p.display_info, 17)
      |> PacketWriter.write_bits(p.outfit_info, 15)
      |> PacketWriter.write_uint32(p.item_color_set_id)
      |> PacketWriter.write_bits(if(p.unknown6, do: 1, else: 0), 1)
      |> PacketWriter.write_uint32(length(p.item_visuals))

    writer =
      Enum.reduce(p.item_visuals, writer, fn {slot, display_id, colour_set_id, dye_data}, w ->
        w
        |> PacketWriter.write_bits(slot, 7)
        |> PacketWriter.write_bits(display_id, 15)
        |> PacketWriter.write_bits(colour_set_id, 14)
        |> PacketWriter.write_uint32(Bitwise.band(dye_data, 0xFFFFFFFF))
      end)

    {:ok, writer}
  end
end
