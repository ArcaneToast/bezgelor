defmodule BezgelorWorld.Spell.MultiHitTest do
  @moduledoc """
  Multi-Hit: the extra hit carries its own landed amounts and absorb, damage-over-time ticks do
  not roll one, and the packet carries it as the hit's one additional result.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.DamageCalculator

  defp hit(extra) do
    %{
      adjusted_damage: 100,
      absorbed_amount: 0,
      killed_target: false,
      multi_hit: %{raw_damage: 30, raw_scaled_damage: extra}
    }
  end

  test "the extra hit lands after the hit and shows its own amounts" do
    {d, dealt} = DamageCalculator.land(%{health: 1_000, absorb: 0}, hit(30))
    assert d.adjusted_damage == 100
    assert d.multi_hit.adjusted_damage == 30
    assert d.multi_hit.absorbed_amount == 0
    assert dealt == 130
  end

  test "an absorb's remainder is the extra hit's, not the main hit's" do
    {d, dealt} = DamageCalculator.land(%{health: 1_000, absorb: 110}, hit(30))
    assert d.absorbed_amount == 100
    assert d.multi_hit.absorbed_amount == 10
    assert d.multi_hit.adjusted_damage == 20
    assert dealt == 20
  end

  test "the extra hit can be the killing one, with its overkill" do
    {d, dealt} = DamageCalculator.land(%{health: 110, absorb: 0}, hit(30))
    assert dealt == 110
    assert d.killed_target
    assert d.multi_hit.overkill_amount == 20
  end

  test "a certain Multi-Hit chance rolls one on a hit and none on a damage-over-time tick" do
    attacker = %{level: 50, type: :player, properties: %{154 => 1.0, 112 => 0.3}}
    victim = %{level: 50, health: 1_000_000, properties: %{}}
    effect = %{damageType: 0, parameterType00: 10, parameterValue00: 100.0}
    random = fn _low, high -> high end

    assert {:hit, %{multi_hit: %{raw_scaled_damage: extra}}} =
             DamageCalculator.calculate(attacker, victim, effect, random: random)

    assert extra >= 0

    assert {:hit, tick} = DamageCalculator.calculate(attacker, victim, effect, random: random, periodic: true)
    refute Map.has_key?(tick, :multi_hit)
  end
end
