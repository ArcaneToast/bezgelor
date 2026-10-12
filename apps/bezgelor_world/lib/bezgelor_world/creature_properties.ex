defmodule BezgelorWorld.CreatureProperties do
  @moduledoc """
  A creature's default unit properties, ported from NexusForever
  `WorldEntity.CalculateDefaultProperty` and `NonPlayerEntity.CalculateDefaultProperty`.

  The client computes the same defaults itself (they aren't sent), so these are
  what its health bars and tooltips assume:

    * Static properties (UnitProperty2 flag 0x01) start from their UnitProperty2 default.
    * Properties below 100 come from the CreatureLevel row for the creature's
      level; properties 100 and up from the last row, at column `property - 100`.
    * The result is multiplied by the creature's Creature2ArcheType,
      Creature2Difficulty and Creature2Tier multipliers.

  Max health is property 7 (BaseHealth).
  """

  alias BezgelorData.Store

  @property_count 200
  @move_speed_multiplier 100
  @base_health 7
  @static 0x01

  @doc "Every default property (`%{property_id => value}`) for a Creature2 id at a level."
  @spec properties(non_neg_integer(), non_neg_integer()) :: %{non_neg_integer() => float()}
  def properties(creature_id, level) do
    {row, multipliers} = sources(creature_id, level)
    last_row = level_row(last_level())

    Map.new(0..(@property_count - 1), fn property ->
      {property, value(property, row, last_row, multipliers)}
    end)
  end

  @doc "One default property of a Creature2 id at a level."
  @spec property(non_neg_integer(), non_neg_integer(), non_neg_integer()) :: float()
  def property(creature_id, level, property) do
    row_level = if property >= @move_speed_multiplier, do: last_level(), else: level
    {row, multipliers} = sources(creature_id, row_level)
    value(property, row, row, multipliers)
  end

  @doc "A Creature2's factionId (nil when unknown or 0)."
  @spec faction(non_neg_integer()) :: non_neg_integer() | nil
  def faction(creature_id) do
    case Store.get_creature_full(creature_id) do
      {:ok, %{factionId: f}} when is_integer(f) and f > 0 -> f
      _ -> nil
    end
  end

  @doc "Max health (BaseHealth) of a Creature2 id at a level, as an integer."
  @spec max_health(non_neg_integer(), non_neg_integer()) :: non_neg_integer()
  def max_health(creature_id, level), do: trunc(property(creature_id, level, @base_health))

  defp sources(creature_id, level) do
    creature =
      case Store.get(:creatures, creature_id) do
        {:ok, c} -> c
        :error -> %{}
      end

    multipliers =
      [
        {:creature_archetypes, creature[:archetype_id]},
        {:creature_difficulties, creature[:difficulty_id]},
        {:creature_tiers, creature[:tier_id]}
      ]
      |> Enum.flat_map(fn {table, id} ->
        case id && Store.get(table, id) do
          {:ok, %{multipliers: m}} -> [List.to_tuple(m)]
          _ -> []
        end
      end)

    {level_row(level), multipliers}
  end

  defp value(property, row, last_row, multipliers) do
    {default, flags} =
      case Store.get(:unit_properties, property) do
        {:ok, entry} -> {Map.get(entry, :defaultValue, 0) / 1, Map.get(entry, :flags, 0)}
        :error -> {nil, 0}
      end

    if default == nil do
      0.0
    else
      base =
        cond do
          Bitwise.band(flags, @static) != 0 ->
            default

          property >= @move_speed_multiplier ->
            column(last_row, property - @move_speed_multiplier, default)

          true ->
            column(row, property, default)
        end

      # NonPlayerEntity multiplies every property, static ones included.
      Enum.reduce(multipliers, base, fn m, acc -> acc * column(m, property, 1.0) end)
    end
  end

  # NexusForever falls back to the UnitProperty2 default when the level has no row.
  defp column(nil, _index, default), do: default
  defp column(row, index, _default) when index < tuple_size(row), do: elem(row, index) / 1
  defp column(_row, _index, default), do: default

  defp level_row(level) do
    case Store.get(:creature_levels, level) do
      {:ok, %{values: values}} -> List.to_tuple(values)
      :error -> nil
    end
  end

  # CreatureLevel has one row per level, ids 1..N; N is the last row.
  defp last_level do
    case :persistent_term.get({__MODULE__, :last_level}, nil) do
      nil ->
        n = length(Store.list(:creature_levels))
        if n > 0, do: :persistent_term.put({__MODULE__, :last_level}, n)
        n

      n ->
        n
    end
  end
end
