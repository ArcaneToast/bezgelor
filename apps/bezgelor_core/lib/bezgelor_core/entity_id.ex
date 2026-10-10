defmodule BezgelorCore.EntityId do
  @moduledoc """
  Entity (unit) ids.

  WildStar unit ids are uint32 on the wire: ServerEntityCreate, ServerEntityCommand
  and every client packet that names a unit (target selection, casts, interaction)
  carry 32 bits. Server-side ids must therefore be the same 32-bit values, otherwise
  ids the client sends back never match server keys.

  Each entity type gets its own range so the type can be recovered from the id:

  | Type      | Range                     |
  |-----------|---------------------------|
  | player    | 0x2000_0000 + character id |
  | creature  | 0x4000_0000 + n           |
  | object    | 0x6000_0000 + n           |
  | vehicle   | 0x7000_0000 + n           |
  | corpse    | 0x8000_0000 + n           |

  Players keep `0x2000_0000 + character_id`, the scheme already verified with the
  real client. Counters wrap within their range.
  """

  import Bitwise

  @range_size 0x1000_0000

  @bases %{
    player: 0x2000_0000,
    creature: 0x4000_0000,
    object: 0x6000_0000,
    vehicle: 0x7000_0000,
    corpse: 0x8000_0000
  }

  @type entity_type :: :player | :creature | :object | :vehicle | :corpse
  @type t :: non_neg_integer()

  @doc "Unit id for a player character."
  @spec player(non_neg_integer()) :: t()
  def player(character_id) when is_integer(character_id) and character_id > 0 do
    @bases.player + rem(character_id, @range_size)
  end

  @doc "Unit id for the `counter`th entity of a non-player type (counter wraps)."
  @spec build(entity_type(), non_neg_integer()) :: t()
  def build(type, counter) when type != :player and is_integer(counter) and counter >= 0 do
    # Skip 0 within each range so no id equals a bare range base.
    Map.fetch!(@bases, type) + rem(counter, @range_size - 1) + 1
  end

  @doc "Entity type encoded in a unit id, or `:unknown`."
  @spec type(term()) :: entity_type() | :unknown
  def type(id) when is_integer(id) and id > 0 and id <= 0xFFFF_FFFF do
    base = id &&& bnot(@range_size - 1)
    Enum.find_value(@bases, :unknown, fn {type, b} -> if b == base, do: type end)
  end

  def type(_), do: :unknown

  @doc "Is this a player unit id?"
  @spec player?(term()) :: boolean()
  def player?(id), do: type(id) == :player

  @doc "Is this a creature unit id?"
  @spec creature?(term()) :: boolean()
  def creature?(id), do: type(id) == :creature
end
