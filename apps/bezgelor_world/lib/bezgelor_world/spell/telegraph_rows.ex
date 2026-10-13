defmodule BezgelorWorld.Spell.TelegraphRows do
  @moduledoc """
  Which of a cast's Spell4Telegraph rows are hit areas (select targets) and which are only drawn.

  A spell often has several rows: a hit area and decals for the client to draw. The client decides
  which rows to draw from `TelegraphDamage.telegraphDamageFlags` (WildStar64.exe 1.7.8.16042):

    * bit 0x40: the row is never drawn. The cast-time spawner's filter (FUN_140542d90) skips rows
      with 0x40 or 0x100 before reading `displayFlags`; both targeting previews (FUN_1405ca010 for
      `displayFlags` bit 0x1, FUN_1405ca390 for 0x2) skip rows with 0x40; the ground-placement
      preview (FUN_14053a210) skips 0x40 and draws only 0x100 rows. No other code in the client
      tests bit 0x40 of the field.
    * bit 0x100: the ground-placement reticle (drawn while placing, not during the cast).
    * `displayFlags` 0x4 / 0x8: drawn in the two stages of a cast (FUN_140542d90); 0x1 / 0x2: drawn
      in the two targeting previews.

  So a row with 0x40 exists only for the server: it is the hit area. The rule here: **among the rows
  of one execution (after the phase filter), if any has 0x40, those rows are the hit areas and the
  others are decals; otherwise every row is a hit area.** Telekinetic Strike's three rows (64, 1568,
  4640) and Mind Burst's two (64, 9760) hit once; a wave whose hidden segments advance phase by phase
  under one long decal (Ice Field, Trample, Pulse Blast's damage spell) hits with the segment of the
  phase, not with the decal in every phase. Per execution, not per spell: Trample's last phase has
  only its impact circle (a decal-like row without 0x40) and its damage runs in that phase.

  Spells without a 0x40 row sometimes still repeat one geometry (two preview rows for the two
  targeting previews, a placement reticle and its decal, duplicated data); there the rows of identical
  geometry stay one target (`geometry_key/1`), the stop-gap from before the flag rule, which no client
  code confirms (docs/research/2026-10-13-telegraph-rows.md).
  """

  import Bitwise

  alias BezgelorCore.Telegraph

  @hidden 0x40

  @doc "Is the TelegraphDamage row one the client never draws (telegraphDamageFlags 0x40)?"
  @spec hidden?(map()) :: boolean()
  def hidden?(td), do: band(Map.get(td, :telegraphDamageFlags) || 0, @hidden) != 0

  @doc """
  The telegraphs of one execution that select targets: the hidden ones when there are any, else all.
  """
  @spec hit_areas([Telegraph.t()]) :: [Telegraph.t()]
  def hit_areas(telegraphs) do
    case Enum.filter(telegraphs, &hidden?(&1.telegraph_damage)) do
      [] -> telegraphs
      hidden -> hidden
    end
  end

  @doc """
  What makes two hit areas the same area: shape, its parameters, placement and facing. Only used
  when an execution has no hidden row (`merge_identical?/1`).
  """
  @spec geometry_key(Telegraph.t()) :: term()
  def geometry_key(%Telegraph{telegraph_damage: td, position: position, yaw: yaw}) do
    {Map.get(td, :damageShapeEnum), for(i <- 0..5, do: Map.get(td, :"param0#{i}")), position, yaw}
  end

  @doc "Do the rows of identical geometry count as one target (no hidden row in the execution)?"
  @spec merge_identical?([Telegraph.t()]) :: boolean()
  def merge_identical?(hit_areas), do: not Enum.any?(hit_areas, &hidden?(&1.telegraph_damage))

  @doc """
  How the rule treats the TelegraphDamage rows of one execution (for the generalisation measure):
  `:single` (one row), `:flag_rule` (a hidden row decides), `:distinct` (no hidden row, every row a
  different area) or `:identical_geometry` (no hidden row, some rows repeat one area: the stop-gap).
  Geometry here is the row's own (shape, parameters, offsets, rotation, placement).
  """
  @spec classify([map()]) :: :single | :flag_rule | :distinct | :identical_geometry
  def classify([_]), do: :single
  def classify([]), do: :single

  def classify(rows) do
    cond do
      Enum.any?(rows, &hidden?/1) -> :flag_rule
      rows |> Enum.uniq_by(&row_geometry/1) |> length() == length(rows) -> :distinct
      true -> :identical_geometry
    end
  end

  defp row_geometry(td) do
    Map.take(td, [
      :damageShapeEnum,
      :param00,
      :param01,
      :param02,
      :param03,
      :param04,
      :param05,
      :xPositionOffset,
      :yPositionOffset,
      :zPositionOffset,
      :rotationDegrees,
      :targetTypeFlags
    ])
  end
end
