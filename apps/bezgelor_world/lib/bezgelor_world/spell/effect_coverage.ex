defmodule BezgelorWorld.Spell.EffectCoverage do
  @moduledoc """
  Which Spell4Effects rows the spell system handles, and counters of the rows
  it ran, by effect type (for telemetry and the portal's coverage view).

  `outcome/1` is the one place that says whether a row is handled; the caster
  emits `[:bezgelor, :spell, :effect]` (measurements `%{count: 1}`, metadata
  `%{type: type, outcome: outcome}`) for every row it runs, plus
  `[:bezgelor, :spell, :effect, :unhandled]` for rows with no handler, and
  bumps the counters here (an ETS table, read by `stats/0`).

  Outcomes: `:handled` (the effect does what the data says), `:visual` (no
  server logic; listed in ServerSpellGo so the client plays it) and
  `:unhandled` (skipped, as NexusForever skips types it has no handler for).
  """

  alias BezgelorWorld.Spell.{AuraEffects, SupportEffects}

  @table :bezgelor_spell_effect_stats

  # Types the caster itself handles: VitalModifier, Damage (and DoTs), Proxy,
  # QuestAdvanceObjective, Teleport, RapidTransport, SummonMount, UnlockMount.
  @core [0x01, 0x08, 0x1A, 0x2A, 0x41, 0x8B, 0x24, 0x7D]
  @fluff 0x11

  @doc "Create the counters table. Called from `BezgelorWorld.Application.start/2`."
  @spec init_table() :: :ok
  def init_table do
    if :ets.whereis(@table) == :undefined do
      :ets.new(@table, [:set, :public, :named_table, write_concurrency: true])
    end

    :ok
  end

  @doc "How a Spell4Effects row is handled."
  @spec outcome(map()) :: :handled | :visual | :unhandled
  def outcome(effect) do
    type = Map.get(effect, :effectType, 0)

    cond do
      AuraEffects.handles?(effect) and type in AuraEffects.visual_types() -> :visual
      AuraEffects.handles?(effect) -> :handled
      type == @fluff -> :visual
      type in SupportEffects.types() and not (type == 0x0A and AuraEffects.periodic?(effect)) -> :handled
      type in @core -> :handled
      true -> :unhandled
    end
  end

  @doc "Count a row the caster ran (telemetry and the counters)."
  @spec record(map()) :: :ok
  def record(effect) do
    type = Map.get(effect, :effectType, 0)
    outcome = outcome(effect)
    :telemetry.execute([:bezgelor, :spell, :effect], %{count: 1}, %{type: type, outcome: outcome})

    if outcome == :unhandled,
      do: :telemetry.execute([:bezgelor, :spell, :effect, :unhandled], %{count: 1}, %{type: type})

    try do
      :ets.update_counter(@table, {type, outcome}, 1, {{type, outcome}, 0})
    rescue
      ArgumentError -> :ok
    end

    :ok
  end

  @doc "Rows run since start: `%{{type, outcome} => count}`."
  @spec stats() :: %{{non_neg_integer(), atom()} => non_neg_integer()}
  def stats do
    @table |> :ets.tab2list() |> Map.new()
  rescue
    ArgumentError -> %{}
  end

  @doc "Reset the counters (tests, the portal)."
  @spec reset() :: :ok
  def reset do
    :ets.delete_all_objects(@table)
    :ok
  rescue
    ArgumentError -> :ok
  end

  @doc """
  Coverage of a set of Spell4 ids (their effect rows): `%{rows, handled,
  visual, unhandled, by_type: %{type => %{outcome => n}}}`.
  """
  @spec coverage([non_neg_integer()]) :: map()
  def coverage(spell4_ids) do
    rows = Enum.flat_map(spell4_ids, &BezgelorData.Store.get_spell4_effects/1)

    by_type =
      Enum.reduce(rows, %{}, fn e, acc ->
        type = Map.get(e, :effectType, 0)
        Map.update(acc, type, %{outcome(e) => 1}, &Map.update(&1, outcome(e), 1, fn n -> n + 1 end))
      end)

    counts = Enum.frequencies_by(rows, &outcome/1)

    %{
      rows: length(rows),
      handled: Map.get(counts, :handled, 0),
      visual: Map.get(counts, :visual, 0),
      unhandled: Map.get(counts, :unhandled, 0),
      by_type: by_type
    }
  end
end
