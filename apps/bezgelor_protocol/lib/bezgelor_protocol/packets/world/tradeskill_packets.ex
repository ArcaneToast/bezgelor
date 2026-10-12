defmodule BezgelorProtocol.Packets.World.Tradeskills.Macros do
  @moduledoc false

  # `packet Name, :opcode, fields do body end`: the body sees the struct as `p`
  # and the writer as `w` and returns the writer.
  defmacro packet(name, opcode, fields, do: body) do
    quote do
      defmodule unquote(name) do
        @moduledoc false
        @behaviour BezgelorProtocol.Packet.Writable
        import BezgelorProtocol.Packets.World.Tradeskills.Codec
        alias BezgelorProtocol.PacketWriter
        defstruct unquote(fields)

        @impl true
        def opcode, do: unquote(opcode)

        @impl true
        def write(var!(p), var!(w)), do: {:ok, unquote(body)}
      end
    end
  end
end

defmodule BezgelorProtocol.Packets.World.Tradeskills.Codec do
  @moduledoc false
  alias BezgelorProtocol.PacketWriter

  @talent_slots 10

  def talent_slots, do: @talent_slots

  def u32(writer, value), do: PacketWriter.write_bits(writer, trunc(value || 0), 32)

  def f32(writer, value), do: PacketWriter.write_float32_bits(writer, (value || 0) / 1)

  def bits(writer, value, count), do: PacketWriter.write_bits(writer, trunc(value || 0), count)

  def u32s(writer, values, count) do
    values |> Enum.concat(List.duplicate(0, count)) |> Enum.take(count) |> Enum.reduce(writer, &u32(&2, &1))
  end

  def profession(w, prof) do
    w
    |> u32(prof.tradeskill_id)
    |> u32(Map.get(prof, :xp, 0))
    |> u32(if(Map.get(prof, :active, true), do: 1, else: 0))
    |> u32(Map.get(prof, :proficiency_flags, 0))
    |> u32(Map.get(prof, :talent_points, 0))
    |> u32s(Map.get(prof, :talents, []), @talent_slots)
  end
end

defmodule BezgelorProtocol.Packets.World.Tradeskills do
  @moduledoc """
  The server's tradeskill, crafting and supply satchel messages. Layouts are
  the client's own unpack functions (`docs/community/protocol/families/tradeskills.md`,
  `families/items.md` for the satchel); NexusForever has none of them. Every
  message is checked by the client oracle in
  `test/client_oracle/tradeskill_packets_test.exs`.

  | Opcode | Message | Fields |
  |---|---|---|
  | 0x084C | ServerProfessionModifiers | count u32, count x modifier (type, tradeskill, item type, item material u32, coefficient f32, fixed value u32) |
  | 0x0853 | ServerCraftingFinish | pass 1, schematic 15, item 18, unused u32, hot/cold u32, direction 4, earned xp u32, count u32, count x material returned u32 |
  | 0x0854 | ServerCraftingCurrentCraft | schematic 15, temp u64, glyph data u32, schematic count u32, additive count u32, unused u32, 5 x u32 item modifiers, item 18, discovery x/y f32, vector multiplier x/y f32, radius multiplier f32 |
  | 0x0856 | ServerProfessionsLoad | count u32, count x profession, learned count u32 + ids, discovered count u32 + (schematic u32, x f32, y f32), flags count u32 + u32s, relearn cooldown u32 |
  | 0x085D | ServerTradeskillSigilResult | result 4 |
  | 0x085E | ServerSchematicRemoveLearned | tradeskill u32, schematic u32 |
  | 0x085F | ServerSchematicAddLearned | tradeskill u32, schematic u32, discovery x/y f32 |
  | 0x0860 | ServerProfessionUpdate | profession |
  | 0x0861 | ServerTradeskillRelearnCooldown | cooldown u32 |
  | 0x0199 | ServerSupplySatchelUpdate | material 14, stack count 16 |

  A profession (480 bits): tradeskill u32, xp u32, active u32, proficiency
  flags u32, talent points u32, 10 x u32 talent picks (the TradeskillBonus id
  chosen in each TradeskillTalentTier, in tier order). As a map: `%{tradeskill_id,
  xp, active, proficiency_flags, talent_points, talents}`.
  """

  import BezgelorProtocol.Packets.World.Tradeskills.Macros

  alias BezgelorProtocol.Packets.World.Tradeskills.Codec

  @doc "Talent pick slots in a profession (10)."
  def talent_slots, do: Codec.talent_slots()

  packet ServerProfessionModifiers, :server_profession_modifiers, modifiers: [] do
    w = u32(w, length(p.modifiers))

    Enum.reduce(p.modifiers, w, fn m, w ->
      w
      |> u32(m.type)
      |> u32(m.tradeskill_id)
      |> u32(Map.get(m, :item_type_id, 0))
      |> u32(Map.get(m, :item_material_id, 0))
      |> f32(Map.get(m, :coefficient, 0.0))
      |> u32(Map.get(m, :fixed_value, 0))
    end)
  end

  packet ServerCraftingFinish, :server_crafting_finish,
    pass: true,
    schematic_id: 0,
    item_id: 0,
    hot_or_cold: 0,
    direction: 0,
    earned_xp: 0,
    materials_returned: [] do
    w
    |> bits(if(p.pass, do: 1, else: 0), 1)
    |> bits(p.schematic_id, 15)
    |> bits(p.item_id, 18)
    |> u32(0)
    |> u32(p.hot_or_cold)
    |> bits(p.direction, 4)
    |> u32(p.earned_xp)
    |> u32(length(p.materials_returned))
    |> u32s(p.materials_returned, length(p.materials_returned))
  end

  packet ServerCraftingCurrentCraft, :server_crafting_current_craft,
    schematic_id: 0,
    temp: 0,
    glyph_data: 0,
    schematic_count: 0,
    additive_count: 0,
    item_modifiers: [],
    item_id: 0,
    discovery_x: 0.0,
    discovery_y: 0.0,
    vector_multiplier_x: 1.0,
    vector_multiplier_y: 1.0,
    radius_multiplier: 1.0 do
    w
    |> bits(p.schematic_id, 15)
    |> bits(p.temp, 64)
    |> u32(p.glyph_data)
    |> u32(p.schematic_count)
    |> u32(p.additive_count)
    |> u32(0)
    |> u32s(p.item_modifiers, 5)
    |> bits(p.item_id, 18)
    |> f32(p.discovery_x)
    |> f32(p.discovery_y)
    |> f32(p.vector_multiplier_x)
    |> f32(p.vector_multiplier_y)
    |> f32(p.radius_multiplier)
  end

  packet ServerProfessionsLoad, :server_professions_load,
    professions: [],
    learned: [],
    discovered: [],
    discovered_flags: [],
    relearn_cooldown: 0 do
    w = u32(w, length(p.professions))
    w = Enum.reduce(p.professions, w, &profession(&2, &1))

    w =
      w
      |> u32(length(p.learned))
      |> u32s(p.learned, length(p.learned))
      |> u32(length(p.discovered))

    w =
      Enum.reduce(p.discovered, w, fn {schematic_id, x, y}, w ->
        w |> u32(schematic_id) |> f32(x) |> f32(y)
      end)

    w
    |> u32(length(p.discovered_flags))
    |> u32s(p.discovered_flags, length(p.discovered_flags))
    |> u32(p.relearn_cooldown)
  end

  packet ServerTradeskillSigilResult, :server_tradeskill_sigil_result, result: 0 do
    bits(w, p.result, 4)
  end

  packet ServerSchematicRemoveLearned, :server_schematic_remove_learned, tradeskill_id: 0, schematic_id: 0 do
    w |> u32(p.tradeskill_id) |> u32(p.schematic_id)
  end

  packet ServerSchematicAddLearned, :server_schematic_add_learned,
    tradeskill_id: 0,
    schematic_id: 0,
    discovery_x: 0.0,
    discovery_y: 0.0 do
    w |> u32(p.tradeskill_id) |> u32(p.schematic_id) |> f32(p.discovery_x) |> f32(p.discovery_y)
  end

  packet ServerProfessionUpdate, :server_profession_update, profession: nil do
    profession(w, p.profession)
  end

  packet ServerTradeskillRelearnCooldown, :server_tradeskill_relearn_cooldown, cooldown: 0 do
    u32(w, p.cooldown)
  end

  packet ServerSupplySatchelUpdate, :server_supply_satchel_update, material_id: 0, stack_count: 0 do
    w |> bits(p.material_id, 14) |> bits(p.stack_count, 16)
  end
end
