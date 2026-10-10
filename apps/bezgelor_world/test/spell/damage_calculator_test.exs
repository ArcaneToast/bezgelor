defmodule BezgelorWorld.Spell.DamageCalculatorTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.DamageCalculator

  # Kick's damage effect (Spell4Effects 140383): multiplier 1.0 (dataBits00 =
  # 1.0f), AssaultPower x 0.0656 + SupportPower x 0.0656 + PerLevel x 4.16.
  @kick_damage %{
    id: 140_383,
    spellId: 58591,
    targetFlags: 4,
    effectType: 8,
    damageType: 1,
    dataBits00: 1_065_353_216,
    parameterType00: 12,
    parameterType01: 13,
    parameterType02: 10,
    parameterValue00: 0.0656,
    parameterValue01: 0.0656,
    parameterValue02: 4.16
  }

  @player %{level: 3, health: 300, max_health: 300, properties: %{}}
  @mob %{level: 3, health: 250, max_health: 250, shield: 0, max_shield: 0, properties: %{}}

  # Variance roll 100% and every chance roll fails.
  defp fixed(variance \\ 100, chance_roll \\ 9_999) do
    fn
      95, 103 -> variance
      1, 10_000 -> chance_roll
    end
  end

  test "base damage follows the effect's parameters" do
    # ceil(0 AP + 0 SP) + (0 + 3 x 4.16) x 1.0 = 12.48 -> 12
    assert DamageCalculator.base_damage(@player, @mob, @kick_damage) == 12

    strong = %{@player | properties: %{35 => 1_000.0}}
    # ceil(1000 x 0.25 x 0.0656) = 17; 17 + 12.48 = 29.48 -> 29
    assert DamageCalculator.base_damage(strong, @mob, @kick_damage) == 29
  end

  test "a plain hit" do
    assert {:hit, d} = DamageCalculator.calculate(@player, @mob, @kick_damage, random: fixed())

    assert d == %{
             damage_type: 1,
             combat_result: 2,
             raw_damage: 12,
             raw_scaled_damage: 12,
             adjusted_damage: 12,
             shield_absorb_amount: 0,
             absorbed_amount: 0,
             glance_amount: 0
           }
  end

  test "variance scales the damage between 95% and 102%" do
    attacker = %{@player | properties: %{35 => 10_000.0}}
    base = DamageCalculator.base_damage(attacker, @mob, @kick_damage)

    {:hit, low} = DamageCalculator.calculate(attacker, @mob, @kick_damage, random: fixed(95))
    {:hit, high} = DamageCalculator.calculate(attacker, @mob, @kick_damage, random: fixed(102))

    assert low.adjusted_damage == trunc(base * 0.95)
    assert high.adjusted_damage == trunc(base * 1.02)
  end

  test "armor mitigates (50 / level x 0.008 x armor / 100, capped at 75%)" do
    armored = %{@mob | properties: %{42 => 300.0}}
    attacker = %{@player | properties: %{35 => 10_000.0}}
    base = DamageCalculator.base_damage(attacker, armored, @kick_damage)

    {:hit, d} = DamageCalculator.calculate(attacker, armored, @kick_damage, random: fixed())
    # 50 / 3 x 0.008 x 300 / 100 = 0.4
    assert d.adjusted_damage == round(base * 0.6)

    tank = %{@mob | properties: %{42 => 100_000.0}}
    {:hit, d} = DamageCalculator.calculate(attacker, tank, @kick_damage, random: fixed())
    assert d.adjusted_damage == round(base * 0.25)
  end

  test "deflect" do
    dodgy = %{@mob | properties: %{101 => 0.5}}

    assert :deflect ==
             DamageCalculator.calculate(@player, dodgy, @kick_damage, random: fixed(100, 1))
  end

  test "crit uses the 150% severity multiplier" do
    critter = %{@player | properties: %{102 => 0.5, 35 => 10_000.0}}
    base = DamageCalculator.base_damage(critter, @mob, @kick_damage)

    assert {:hit, %{combat_result: 1, adjusted_damage: dmg}} =
             DamageCalculator.calculate(critter, @mob, @kick_damage, random: fixed(100, 1))

    assert dmg == round(base * 1.5)
  end

  test "shields absorb up to ShieldMitigationMax of the damage" do
    shielded = %{@mob | shield: 5, properties: %{175 => 0.5}}

    {:hit, d} = DamageCalculator.calculate(@player, shielded, @kick_damage, random: fixed())
    assert d.shield_absorb_amount == 5
    assert d.adjusted_damage == 7
  end

  test "effects without a damage multiplier deal only their stat damage" do
    effect = %{effectType: 4, damageType: 1}
    assert DamageCalculator.base_damage(@player, @mob, effect) == 0
  end
end
