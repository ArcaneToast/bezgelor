defmodule BezgelorWorld.Spell.PropertyModifiers do
  @moduledoc """
  UnitPropertyModifier auras applied to a unit's properties, as NexusForever's
  `SpellPropertyModifier` and `UnitEntity.CalculatePropertyValue`:

    * effect dataBits00 is the Property, dataBits01 a priority (higher first),
      dataBits02 a percentage (multiplier), dataBits03 a flat value and
      dataBits04 a per-level flat value (floats as raw bits);
    * a modifier is flat (plus level scaling) when dataBits03 is set, else a
      percentage when dataBits02 is; level scaling applies alongside either.

  Unlike NexusForever (whose removal is a TODO), modifiers end with their aura.
  """

  @doc "The modifier fields an aura needs, from its Spell4Effects row."
  @spec from_effect(map()) :: map()
  def from_effect(effect) do
    %{
      property: Map.get(effect, :dataBits00, 0),
      priority: Map.get(effect, :dataBits01, 0),
      percentage: float(Map.get(effect, :dataBits02, 0)),
      flat: float(Map.get(effect, :dataBits03, 0)),
      per_level: float(Map.get(effect, :dataBits04, 0))
    }
  end

  @doc """
  `properties` (`%{property => value}`) with the modifiers of `auras` applied
  for a unit at `level`. `default` gives a property's value when absent.
  """
  @spec apply(map(), [map()], pos_integer(), (non_neg_integer() -> number())) :: map()
  def apply(properties, auras, level, default \\ fn _ -> 0.0 end) do
    auras
    |> Enum.filter(&match?(%{modifier: %{}}, &1))
    |> Enum.map(& &1.modifier)
    |> Enum.sort_by(& &1.priority, :desc)
    |> Enum.reduce(properties, fn m, props ->
      value = Map.get_lazy(props, m.property, fn -> default.(m.property) end) / 1

      value =
        cond do
          m.flat != 0.0 -> value + m.flat
          m.percentage != 0.0 -> value * m.percentage
          true -> value
        end

      value = if m.per_level != 0.0, do: value + m.per_level * level, else: value
      Map.put(props, m.property, value)
    end)
  end

  defp float(bits) when is_integer(bits) do
    case <<bits::unsigned-32>> do
      <<f::float-32>> -> f
      _ -> 0.0
    end
  end

  defp float(_), do: 0.0
end
