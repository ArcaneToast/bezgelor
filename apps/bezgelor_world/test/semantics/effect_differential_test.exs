defmodule BezgelorWorld.Semantics.EffectDifferentialTest do
  @moduledoc """
  The client differential for spell effect values (docs/design/semantic-registry.md).

  `test/fixtures/semantics/effect_differential.json` holds the WildStar
  client's own values (its effect value formula and level budget, run under
  Unicorn by `tools/semantics/effect_differential.py`) for sampled
  Spell4Effects rows of the types the damage formula covers and sampled
  caster and target states. This replays every case through
  `BezgelorWorld.Spell.DamageCalculator.base_value/3` and
  `level_budget/1` and requires the same value (float32 against float64:
  within 0.02 plus 0.001%), except for the differences the registry records
  under `differential.known` in
  `apps/bezgelor_data/priv/semantics/spell_effects.json`. No client is needed.

  `DIFFERENTIAL_REPORT=1` prints the disagreements by effect type.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.DamageCalculator

  @fixture Path.expand("../fixtures/semantics/effect_differential.json", __DIR__)
  @registry Path.expand("../../../bezgelor_data/priv/semantics/spell_effects.json", __DIR__)

  # The client's unit holds every UnitProperty2 value; absent ones are 0 there.
  defp unit(u) do
    props = Map.new(u["props"], fn {k, v} -> {String.to_integer(k), v / 1} end)

    %{
      entity_type: u["type"],
      type: if(u["type"] == 20, do: :player, else: :creature),
      level: u["level"],
      health: u["health"],
      max_health: u["max_health"],
      shield: u["shield"],
      max_shield: u["max_shield"],
      properties: Map.merge(Map.new(0..196, &{&1, 0.0}), props)
    }
  end

  defp known do
    if File.exists?(@registry),
      do:
        @registry
        |> File.read!()
        |> Jason.decode!()
        |> get_in(["differential", "known"])
        |> List.wrap(),
      else: []
  end

  # A recorded difference explains a case by effect id, or by rule:
  # "int16_stat_part" = the client keeps the stat part in a signed 16-bit
  # integer (`movsx eax, r10w` after 0x140566d40), so stat parts beyond
  # +-32767 wrap there and not here.
  defp explained?(c, caster, effect, known) do
    Enum.any?(known, fn k ->
      c.id in List.wrap(k["ids"]) or
        (k["rule"] == "int16_stat_part" and
           abs(DamageCalculator.stat_part(caster, effect)) > 32_767)
    end)
  end

  defp close?(ours, client), do: abs(ours - client) <= 0.02 + 1.0e-5 * abs(client)

  test "our effect values agree with the client's on every recorded case" do
    doc = @fixture |> File.read!() |> Jason.decode!()
    casters = Enum.map(doc["casters"], &unit/1)
    targets = Enum.map(doc["targets"], &unit/1)
    effects = Map.new(BezgelorData.Store.list(:spell4_effects), &{&1.id, &1})
    known = known()

    results =
      for [id, ci, ti, client] <- doc["cases"] do
        effect = Map.fetch!(effects, id)
        caster = Enum.at(casters, ci)
        ours = DamageCalculator.base_value(caster, Enum.at(targets, ti), effect)

        c = %{
          id: id,
          type: Map.get(effect, :effectType),
          caster: ci,
          target: ti,
          ours: ours,
          client: client
        }

        Map.merge(c, %{ok: close?(ours, client), explained: explained?(c, caster, effect, known)})
      end

    disagreements = Enum.reject(results, & &1.ok)

    if System.get_env("DIFFERENTIAL_REPORT") do
      IO.puts("\n#{length(disagreements)} of #{length(results)} cases differ")

      for {type, cases} <- Enum.group_by(disagreements, & &1.type) |> Enum.sort() do
        total = Enum.count(results, &(&1.type == type))

        IO.puts(
          "type #{type}: #{length(cases)} of #{total}; e.g. #{inspect(Enum.take(cases, 3))}"
        )
      end
    end

    unexplained = Enum.reject(disagreements, & &1.explained)
    assert length(results) > 5000

    assert unexplained == [],
           "#{length(unexplained)} of #{length(results)} cases differ from the client " <>
             "(first: #{inspect(Enum.take(unexplained, 5))}); fix DamageCalculator or record the " <>
             "difference with its reason under differential.known in priv/semantics/spell_effects.json"
  end

  test "the level budget (parameter type 18) agrees with the client's" do
    doc = @fixture |> File.read!() |> Jason.decode!()

    for [level, client] <- doc["level_budget"] do
      ours = DamageCalculator.level_budget(level)

      assert abs(ours - client) <= 1.0e-3 * max(abs(client), 1.0),
             "level #{level}: ours #{ours}, client #{client}"
    end
  end
end
