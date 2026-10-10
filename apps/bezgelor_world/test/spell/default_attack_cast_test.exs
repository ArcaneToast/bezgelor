defmodule BezgelorWorld.Spell.DefaultAttackCastTest do
  @moduledoc """
  The Warrior auto-attack (Spell4 55543, Sword Strike) through the Caster: its
  proxy effects are gated by caster prerequisites on the Limited Action Set, and
  two of them name a Spell4Base (dataBits08 = 1) cast at the caster's tier.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.Caster

  @sword_strike 55543
  # Relentless Strikes: Spell4Base 18309, tier 1 = Spell4 32078.
  @relentless_base 18309
  @relentless 32078
  # Menacing Strike: Spell4Base 39339, tier 1 = Spell4 61053.
  @menacing_base 39339
  @menacing 61053

  defp player(action_set) do
    %{
      guid: 0x2000_0001,
      type: :player,
      entity_type: 20,
      position: {100.0, 0.0, 100.0},
      rotation: {0.0, 0.0, 0.0},
      hit_radius: 1.0,
      faction: 166,
      level: 3,
      health: 300,
      max_health: 300,
      properties: %{},
      abilities: [@relentless_base, @menacing_base],
      action_set: action_set
    }
  end

  # Cast and execute the auto-attack; return the caster's pending casts after it.
  defp auto_attack(unit) do
    {caster, [_start, {:schedule, 0, id}]} =
      Caster.cast(Caster.new(), %{spell4_id: @sword_strike}, unit, 0)

    {caster, actions} = Caster.execute(caster, id, unit, 0, %{})
    {Map.values(caster.pending), actions}
  end

  test "with Relentless Strikes on the action set it casts Relentless Strikes" do
    {[proxied], actions} = auto_attack(player([@relentless_base, @menacing_base]))

    assert proxied.spell4.id == @relentless
    assert proxied.root_spell4_id == @sword_strike
    # The proxied cast starts (and is scheduled) right after the auto-attack's SpellGo.
    assert [:server_spell_go, :server_spell_start] = for({:to_all, op, _} <- actions, do: op)
  end

  test "with only Menacing Strike on it, Menacing Strike" do
    {[proxied], _actions} = auto_attack(player([@menacing_base]))
    assert proxied.spell4.id == @menacing
  end

  test "with neither, only the target proxy (398) applies, so the caster casts nothing" do
    {[], actions} = auto_attack(player([]))
    assert [:server_spell_go] = for({:to_all, op, _} <- actions, do: op)
  end
end
