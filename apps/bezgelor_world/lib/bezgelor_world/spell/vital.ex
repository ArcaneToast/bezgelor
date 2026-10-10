defmodule BezgelorWorld.Spell.Vital do
  @moduledoc """
  Class resources as spell vitals: a Warrior's Kinetic Energy, an Engineer's
  Volatile Energy and so on. NexusForever has no vitals ("Uncomment when Vitals
  are added"), so this is beyond the port, from the client's tables:

    * Spell effects of type VitalModifier change a vital: `dataBits00` is the
      Vital, `dataBits01` the amount as a signed 32-bit value (Relentless
      Strikes builds 180 Kinetic Energy; drain ticks are negative).
    * Each class resource Vital is a float Stat the client shows, capped by a
      ResourceMax property (Warrior: property 10 = 1000).
    * Spells and prerequisites test them (Rampage: Kinetic Energy >= 250).

  Vitals are kept per player as `%{vital => value}`; absent means 0.
  """

  # NexusForever Vital -> {Stat, Property capping it}: Resource0..Resource6.
  @resources %{
    5 => {2, 9},
    6 => {3, 10},
    7 => {4, 11},
    8 => {5, 12},
    9 => {6, 13},
    10 => {7, 14},
    11 => {8, 15}
  }

  @doc "Vital Resource1: Kinetic Energy, Psi Points, Volatile Energy, Medic Cores."
  def resource1, do: 6

  @doc "The Stat and ResourceMax property of a class resource Vital."
  @spec resource(non_neg_integer()) :: {:ok, non_neg_integer(), non_neg_integer()} | :error
  def resource(vital) do
    case Map.fetch(@resources, vital) do
      {:ok, {stat, max_property}} -> {:ok, stat, max_property}
      :error -> :error
    end
  end

  # NexusForever CastResult CasterVitalCostResource0..6 (0x32..0x38); other
  # vitals report the generic CasterVitalCost.
  @cast_result_vital_cost 0xAF

  @doc "The CastResult for a caster lacking `vital`."
  @spec cast_result(non_neg_integer()) :: non_neg_integer()
  def cast_result(vital) when vital in 5..11, do: 0x32 + vital - 5
  def cast_result(_vital), do: @cast_result_vital_cost

  # casterInnateRequirementEval: 2 is "at least" (Rampage needs Kinetic Energy
  # 2/250, and its prerequisite 19411 says the same with GreaterThanOrEqual,
  # failing with "Not enough Kinetic Energy"). The other evals (0, 1, 3-9) mix
  # with value ranges that aren't decoded yet; the client still checks them.
  @eval_at_least 2

  @doc """
  Does `unit` meet a spell's caster requirements (`[vital, value, eval]` rows)?
  `:ok` or `{:error, vital}`. Only eval 2 (at least) is enforced.
  """
  @spec check_requirements(map(), [list()]) :: :ok | {:error, non_neg_integer()}
  def check_requirements(unit, requirements) do
    Enum.find_value(requirements || [], :ok, fn
      [vital, required, @eval_at_least] ->
        if value(unit, vital) < required, do: {:error, vital}

      _other ->
        nil
    end)
  end

  @doc "A unit's value of `vital` (0 if it has none)."
  @spec value(map(), non_neg_integer()) :: float()
  def value(unit, vital), do: unit |> Map.get(:vitals, %{}) |> Map.get(vital, 0.0)

  @doc """
  Change `vital` by `delta`, clamped to 0..its ResourceMax property. Returns
  `{:changed, vitals, stat, value}` or `:unchanged` (no change, or not a class
  resource).
  """
  @spec modify(map(), map(), non_neg_integer(), number()) ::
          {:changed, map(), non_neg_integer(), float()} | :unchanged
  def modify(vitals, properties, vital, delta) do
    with {:ok, stat, max_property} <- resource(vital) do
      max = Map.get(properties, max_property, 0.0) / 1
      old = Map.get(vitals, vital, 0.0)
      new = (old + delta) |> max(0.0) |> min(max)

      if new == old,
        do: :unchanged,
        else: {:changed, Map.put(vitals, vital, new), stat, new}
    else
      :error -> :unchanged
    end
  end

  @doc "A VitalModifier amount: a uint32 data field read as signed."
  @spec signed(non_neg_integer() | nil) :: integer()
  def signed(nil), do: 0
  def signed(value) when value >= 0x8000_0000, do: value - 0x1_0000_0000
  def signed(value), do: value
end
