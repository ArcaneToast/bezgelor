defmodule BezgelorWorld.Combat.CreatureAttackDamageTest do
  @moduledoc """
  Every spawned creature of the first release's levels (1-15) that attacks at all hits
  for more than 0 before mitigation.

  A creature's auto-attack is its model family's spell (`CreatureCombat.auto_attacks/1`,
  tools/tbl_extractor `transform_creature_auto_attacks`). Some families' only spells are
  old rows whose Damage effects carry no value: no stat parameters, no base, a 1.0
  multiplier of nothing. The client's own formula (`DamageCalculator.base_value/3`) gives
  them 0, so the Darkloam Moodies of Celestion hit players for 0 every swing (owner
  reports 55 and 56, bez-52o and bez-p97). This audit computes each attack's base value
  for each spawned creature at its level, the way `Spell.Caster` does.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.CreatureProperties
  alias BezgelorWorld.Spell.DamageCalculator
  alias BezgelorWorld.Zone.CreatureCombat

  # SpellEffectType: Transference, Damage, DistanceDependentDamage, DistributedDamage.
  @damage_effects [0x05, 0x08, 0x0C, 0x21]
  @levels 1..15
  @level_stat 10
  @non_player 0

  test "no creature of levels 1-15 that can attack hits for 0 raw damage" do
    zero =
      for {creature_id, level} <- spawned_creatures(),
          spell4_id <- CreatureCombat.auto_attacks(creature_id),
          damage = base_damage(creature_id, level, spell4_id),
          damage != nil and damage <= 0,
          uniq: true,
          do: {creature_id, level, spell4_id}

    assert zero == [],
           "#{zero |> Enum.uniq_by(&elem(&1, 0)) |> length()} creatures " <>
             "(#{zero |> Enum.map(&elem(&1, 2)) |> Enum.uniq() |> length()} spells) hit for 0 before mitigation " <>
             "({creature, level, spell4}): #{inspect(Enum.take(zero, 40))}"
  end

  test "the Darkloam Moodies of report 56 hit for more than 0" do
    # Darkloam Spirit Kin (30252, level 9) and Darkloam Moodie (30242, level 8-9),
    # model 926 (Moodie).
    for creature_id <- [30252, 30242] do
      [spell4_id | _] = CreatureCombat.auto_attacks(creature_id)
      assert base_damage(creature_id, 8, spell4_id) > 0
    end
  end

  # {creature_id, level} of every non-player creature spawn whose level is 1-15: the
  # captured Level stat, else the Creature2 row's minLevel..maxLevel.
  defp spawned_creatures do
    for zone <- Store.get_all_spawn_zones(),
        spawn <- Map.get(zone, :creature_spawns, []),
        (Map.get(spawn, :entity_type) || @non_player) == @non_player,
        creature_id = Map.get(spawn, :creature_id),
        is_integer(creature_id),
        level <- levels(creature_id, spawn),
        level in @levels,
        uniq: true,
        do: {creature_id, level}
  end

  defp levels(creature_id, spawn) do
    captured =
      Enum.find_value(Map.get(spawn, :stat_overrides) || [], fn
        %{stat_id: @level_stat, value: level} when level > 0 -> trunc(level)
        _ -> nil
      end)

    case {captured, Store.get_creature_full(creature_id)} do
      {level, _} when is_integer(level) ->
        [level]

      {nil, {:ok, %{minLevel: lo, maxLevel: hi}}}
      when is_integer(lo) and lo > 0 and is_integer(hi) and hi >= lo ->
        Enum.to_list(lo..hi)

      {nil, {:ok, %{minLevel: lo}}} when is_integer(lo) and lo > 0 ->
        [lo]

      _ ->
        []
    end
  end

  # The spell's base value summed over its damage effects (nil when it has none), from a
  # creature unit with its default properties at `level` on a level-matched player.
  defp base_damage(creature_id, level, spell4_id) do
    effects =
      for e <- Store.get_spell4_effects(spell4_id),
          Map.get(e, :effectType) in @damage_effects,
          do: e

    if effects != [] do
      properties = CreatureProperties.properties(creature_id, level)

      attacker = %{
        type: :creature,
        entity_type: @non_player,
        level: level,
        health: properties[7],
        max_health: properties[7],
        shield: 0,
        max_shield: 0,
        properties: properties
      }

      victim = %{
        type: :player,
        level: level,
        health: 1000,
        max_health: 1000,
        shield: 200,
        max_shield: 200,
        properties: %{}
      }

      effects |> Enum.map(&DamageCalculator.base_value(attacker, victim, &1)) |> Enum.sum()
    end
  end
end
