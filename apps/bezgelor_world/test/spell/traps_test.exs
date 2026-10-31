defmodule BezgelorWorld.Spell.TrapsTest do
  @moduledoc """
  The SummonTrap rows (type 106) of the two AMP-gated Medic and Esper abilities that were
  unhandled in the telemetry: Esper Mirage (Spell4 33366, level 16) and Medic Rejuvenator (40653,
  level 16). The rows come from the client table (`Spell4Effects`); the trap they place
  (`Spell.Traps`) and what the caster does with the row (`Spell.Caster.run_effect/6`) are checked
  here. The zone test (`summon_trap_zone_test.exs`) runs Mirage through a zone.

  What the row says is taken from the client table, not guessed: `dataBits00` is the trap's
  Creature2, `dataBits01` the Spell4 it casts for its owner, `dataBits04` the reach in metres
  (a float), `dataBits05` the Prerequisite the unit that sets it off must meet, `durationTime`
  how long it stays. `dataBits02`, `dataBits03`, `dataBits06` to `dataBits08` are not read.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.Spell.{Caster, EffectCoverage, Traps}

  @mirage 33_366
  @rejuvenator 40_653
  @caster_guid 9
  @target_guid 77

  defp summon_row(spell4_id) do
    [row] = for e <- Store.get_spell4_effects(spell4_id), e.effectType == Traps.type(), do: e
    row
  end

  defp caster, do: %{guid: @caster_guid, rotation: {0.0, 0.0, 0.0}, position: {100.0, 0.0, 100.0}}

  test "the Mirage row places a 28514 trap that casts 33368 for 30 s, and its prerequisite is 40682" do
    row = summon_row(@mirage)

    assert row.targetFlags == 2
    assert row.durationTime == 30_000

    trap = Traps.trap(row, %{position: {1.0, 2.0, 3.0}}, caster(), %{id: @mirage})

    assert trap.creature_id == 28_514
    assert trap.spell4_id == 33_368
    assert trap.duration_ms == 30_000
    assert trap.arm_ms == 0
    assert trap.prerequisite == 40_682
    assert trap.source_spell4_id == @mirage
    assert trap.position == {1.0, 2.0, 3.0}
    assert_in_delta trap.radius, 3.0, 0.001
  end

  test "the Rejuvenator row places a 37712 trap that casts 40664 for 60 s, and its prerequisite is 40653" do
    row = summon_row(@rejuvenator)

    assert row.targetFlags == 2
    assert row.durationTime == 60_000

    trap = Traps.trap(row, %{position: {1.0, 2.0, 3.0}}, caster(), %{id: @rejuvenator})

    assert trap.creature_id == 37_712
    assert trap.spell4_id == 40_664
    assert trap.duration_ms == 60_000
    assert trap.prerequisite == 40_653
    assert_in_delta trap.radius, 2.5, 0.001
  end

  test "running the Mirage row on its primary target yields one summon_trap action for the caster" do
    row = summon_row(@mirage)
    spell4 = %{id: @mirage}
    target = %{flags: 2, unit: %{guid: @target_guid, position: {100.0, 0.0, 100.0}}}

    {_targets, actions, proxies} =
      Caster.run_effect(row, spell4, caster(), {[target], [], []}, %{}, %{})

    assert proxies == []

    assert [{:summon_trap, @caster_guid, trap}] = actions
    assert trap.creature_id == 28_514
    assert trap.spell4_id == 33_368
    assert trap.duration_ms == 30_000
    assert trap.position == {100.0, 0.0, 100.0}
    assert trap.yaw == 0.0
  end

  test "the Rejuvenator row does the same with its own trap" do
    row = summon_row(@rejuvenator)
    target = %{flags: 2, unit: %{guid: @target_guid, position: {5.0, 0.0, 5.0}}}

    {_targets, actions, _proxies} =
      Caster.run_effect(row, %{id: @rejuvenator}, caster(), {[target], [], []}, %{}, %{})

    assert [
             {:summon_trap, @caster_guid,
              %{creature_id: 37_712, spell4_id: 40_664, duration_ms: 60_000}}
           ] =
             actions
  end

  test "a target outside the row's targetFlags gets no trap" do
    row = summon_row(@mirage)
    target = %{flags: 1, unit: %{guid: @target_guid, position: {5.0, 0.0, 5.0}}}

    assert {_, [], []} =
             Caster.run_effect(row, %{id: @mirage}, caster(), {[target], [], []}, %{}, %{})
  end

  test "SummonTrap rows count as handled, the Mirage and Rejuvenator rows included" do
    assert EffectCoverage.outcome(%{effectType: Traps.type(), dataBits00: 28_514}) == :handled

    for id <- [@mirage, @rejuvenator] do
      for row <- Store.get_spell4_effects(id), row.effectType == Traps.type() do
        assert EffectCoverage.outcome(row) == :handled
      end
    end
  end
end
