defmodule BezgelorWorld.Combat.DamagePropertiesTest do
  @moduledoc """
  Property-based tests of the damage pipeline (`BezgelorWorld.Spell.DamageCalculator`):
  whatever the stats, damage is never negative, mitigation is monotonic and
  capped, the chance rolls stay within their bounds and happen as often as
  their percentages say, overkill and absorbs add up, and heals never go
  negative or past their caps.

  Units and effects are generated over realistic ranges (levels 1-60, stats
  up to retail level-50 sizes, debuffs as negative values) plus edges.
  """
  use ExUnit.Case, async: true
  use ExUnitProperties

  alias BezgelorWorld.Spell.DamageCalculator

  # -- generators -------------------------------------------------------------------

  defp float_bits(f), do: <<f::float-32>> |> :binary.decode_unsigned(:big)

  # A Damage (8) effect row: multiplier (dataBits00, a float), base (dataBits01),
  # up to three parameters (stat scaling and per-level).
  defp damage_effect do
    gen all(
          multiplier <- StreamData.float(min: 0.0, max: 20.0),
          base <- StreamData.integer(0..5_000),
          damage_type <- StreamData.member_of([1, 2, 3]),
          ap <- StreamData.float(min: 0.0, max: 2.0),
          sp <- StreamData.float(min: 0.0, max: 2.0),
          per_level <- StreamData.float(min: 0.0, max: 40.0)
        ) do
      %{
        effectType: 8,
        damageType: damage_type,
        dataBits00: float_bits(multiplier),
        dataBits01: base,
        parameterType00: 12,
        parameterValue00: ap,
        parameterType01: 13,
        parameterValue01: sp,
        parameterType02: 10,
        parameterValue02: per_level
      }
    end
  end

  # Ratings and percentages, including debuffs (negative) and caps.
  defp properties do
    gen all(
          armor <- StreamData.float(min: -500.0, max: 20_000.0),
          deflect_rating <- StreamData.float(min: -200.0, max: 8_000.0),
          base_deflect <- StreamData.float(min: -0.2, max: 1.2),
          crit_rating <- StreamData.float(min: -200.0, max: 8_000.0),
          base_crit <- StreamData.float(min: -0.2, max: 1.2),
          severity_rating <- StreamData.float(min: 0.0, max: 8_000.0),
          glance_rating <- StreamData.float(min: 0.0, max: 8_000.0),
          base_glance <- StreamData.float(min: -0.2, max: 1.2),
          glance_amount <- StreamData.float(min: -0.5, max: 1.5),
          assault <- StreamData.float(min: 0.0, max: 20_000.0),
          offset <- StreamData.float(min: -1.0, max: 1.0),
          shield_mitigation <- StreamData.float(min: -0.5, max: 2.0),
          dealt_multiplier <- StreamData.float(min: 0.0, max: 3.0)
        ) do
      %{
        42 => armor,
        33 => deflect_rating,
        101 => base_deflect,
        34 => crit_rating,
        102 => base_crit,
        47 => severity_rating,
        58 => glance_rating,
        164 => base_glance,
        195 => glance_amount,
        35 => assault,
        36 => assault,
        144 => offset,
        145 => offset,
        146 => offset,
        175 => shield_mitigation,
        141 => dealt_multiplier,
        142 => dealt_multiplier,
        143 => dealt_multiplier
      }
    end
  end

  defp unit do
    gen all(
          level <- StreamData.integer(1..60),
          max_health <- StreamData.integer(1..2_000_000),
          health_pct <- StreamData.float(min: 0.0, max: 1.0),
          max_shield <- StreamData.integer(0..200_000),
          shield_pct <- StreamData.float(min: 0.0, max: 1.0),
          absorb <- StreamData.integer(0..50_000),
          props <- properties()
        ) do
      %{
        level: level,
        max_health: max_health,
        health: max(round(max_health * health_pct), 1),
        max_shield: max_shield,
        shield: round(max_shield * shield_pct),
        absorb: absorb,
        properties: props
      }
    end
  end

  # C# Random.Next semantics (high exclusive), from a seed so StreamData can
  # shrink it.
  defp roller do
    gen all(seed <- StreamData.integer(1..1_000_000_000)) do
      state = :rand.seed_s(:exsss, {seed, seed * 7 + 1, seed * 13 + 5})
      key = make_ref()

      fn low, high ->
        s = Process.get(key, state)
        {n, s} = :rand.uniform_s(high - low, s)
        Process.put(key, s)
        low + n - 1
      end
    end
  end

  # Every chance roll fails (no deflect, crit or glance), variance 100%.
  defp no_rolls do
    fn
      95, 103 -> 100
      1, 10_000 -> 10_000
    end
  end

  # -- damage is never negative ---------------------------------------------------

  property "a hit's amounts are never negative and the shield takes no more than it has" do
    check all(
            attacker <- unit(),
            victim <- unit(),
            effect <- damage_effect(),
            random <- roller(),
            max_runs: 500
          ) do
      case DamageCalculator.calculate(attacker, victim, effect, random: random) do
        :deflect ->
          :ok

        {:hit, d} ->
          for key <- [:raw_damage, :adjusted_damage, :shield_absorb_amount, :absorbed_amount, :glance_amount] do
            value = Map.fetch!(d, key)
            assert is_integer(value) and value >= 0, "#{key} = #{inspect(value)} for #{inspect(d)}"
          end

          assert d.shield_absorb_amount <= victim.shield
          assert d.combat_result in [1, 2]
      end
    end
  end

  property "base damage is never negative, whatever the parameters" do
    check all(
            attacker <- unit(),
            victim <- unit(),
            values <- StreamData.list_of(StreamData.float(min: -50.0, max: 50.0), length: 4),
            types <- StreamData.list_of(StreamData.integer(0..26), length: 4),
            multiplier <- StreamData.float(min: -5.0, max: 5.0),
            max_runs: 300
          ) do
      effect =
        Enum.zip([0, 1, 2, 3], Enum.zip(types, values))
        |> Enum.reduce(%{effectType: 8, damageType: 1, dataBits00: float_bits(multiplier)}, fn {i, {t, v}}, acc ->
          acc |> Map.put(:"parameterType0#{i}", t) |> Map.put(:"parameterValue0#{i}", v)
        end)

      base = DamageCalculator.base_damage(attacker, victim, effect)
      assert is_integer(base) and base >= 0
    end
  end

  property "variance keeps an unmitigated hit within 95%-102% of its base" do
    check all(attacker <- unit(), effect <- damage_effect(), roll <- StreamData.integer(95..102)) do
      attacker = attacker |> put_in([:properties, 102], 0.0) |> put_in([:properties, 34], 0.0)
      victim = %{level: attacker.level, health: 1_000, max_health: 1_000, shield: 0, properties: %{42 => 0.0}}
      base = DamageCalculator.base_damage(attacker, victim, effect)

      random = fn
        95, 103 -> roll
        1, 10_000 -> 10_000
      end

      {:hit, d} = DamageCalculator.calculate(attacker, victim, effect, random: random)
      assert d.adjusted_damage == trunc(base * (roll / 100))
      assert d.adjusted_damage >= trunc(base * 0.95) and d.adjusted_damage <= base * 1.02
    end
  end

  # -- mitigation -----------------------------------------------------------------

  property "more armor never means more damage, and armor mitigates at most 75%" do
    check all(
            attacker <- unit(),
            victim <- unit(),
            effect <- damage_effect(),
            a <- StreamData.float(min: 0.0, max: 30_000.0),
            b <- StreamData.float(min: 0.0, max: 30_000.0),
            max_runs: 300
          ) do
      {low, high} = {min(a, b), max(a, b)}
      plain = put_in(victim.properties, %{42 => 0.0})
      light = put_in(victim.properties, %{42 => low})
      heavy = put_in(victim.properties, %{42 => high})

      {:hit, p} = DamageCalculator.calculate(attacker, %{plain | shield: 0}, effect, random: no_rolls())
      {:hit, l} = DamageCalculator.calculate(attacker, %{light | shield: 0}, effect, random: no_rolls())
      {:hit, h} = DamageCalculator.calculate(attacker, %{heavy | shield: 0}, effect, random: no_rolls())

      assert h.adjusted_damage <= l.adjusted_damage
      assert l.adjusted_damage <= p.adjusted_damage
      # The cap (GameFormula 1234 dataint01 = 75%), allowing for rounding.
      assert h.adjusted_damage >= floor(p.adjusted_damage * 0.25) - 1
    end
  end

  property "a higher level victim mitigates less with the same armor (50 / level scaling)" do
    check all(
            armor <- StreamData.float(min: 1.0, max: 5_000.0),
            l1 <- StreamData.integer(1..60),
            l2 <- StreamData.integer(1..60),
            effect <- damage_effect()
          ) do
      {low, high} = {min(l1, l2), max(l1, l2)}
      attacker = %{level: 50, health: 1, max_health: 1, properties: %{35 => 10_000.0}}
      v = fn level -> %{level: level, health: 1, max_health: 1, shield: 0, properties: %{42 => armor}} end

      {:hit, at_low} = DamageCalculator.calculate(attacker, v.(low), effect, random: no_rolls())
      {:hit, at_high} = DamageCalculator.calculate(attacker, v.(high), effect, random: no_rolls())
      assert at_low.adjusted_damage <= at_high.adjusted_damage
    end
  end

  # -- chances --------------------------------------------------------------------

  property "a crit never deals less than the same hit uncritted" do
    check all(attacker <- unit(), victim <- unit(), effect <- damage_effect(), max_runs: 300) do
      victim = %{victim | shield: 0, properties: Map.merge(victim.properties, %{101 => 0.0, 33 => 0.0, 164 => 0.0, 58 => 0.0})}
      attacker = attacker |> put_in([:properties, 102], 1.0) |> put_in([:properties, 34], 0.0)

      crit = fn
        95, 103 -> 100
        1, 10_000 -> 1
      end

      case DamageCalculator.calculate(attacker, victim, effect, random: crit) do
        {:hit, c} ->
          {:hit, h} = DamageCalculator.calculate(attacker, victim, effect, random: no_rolls())
          assert c.combat_result == 1
          assert c.adjusted_damage >= h.adjusted_damage

        :deflect ->
          flunk("a victim with no deflect deflected")
      end
    end
  end

  property "a glance never increases damage" do
    check all(attacker <- unit(), victim <- unit(), effect <- damage_effect(), max_runs: 300) do
      victim = %{victim | shield: 0, properties: Map.merge(victim.properties, %{101 => 0.0, 33 => 0.0, 164 => 1.0})}
      attacker = put_in(attacker.properties[102], 0.0) |> put_in([:properties, 34], 0.0)

      glance = fn
        95, 103 -> 100
        1, 10_000 -> 1
      end

      {:hit, g} = DamageCalculator.calculate(attacker, victim, effect, random: glance)
      no_glance = put_in(victim.properties[164], 0.0) |> put_in([:properties, 58], 0.0)
      {:hit, h} = DamageCalculator.calculate(attacker, no_glance, effect, random: no_rolls())

      assert g.adjusted_damage <= h.adjusted_damage
      assert g.adjusted_damage + g.glance_amount == h.adjusted_damage
    end
  end

  # Deflect happens as often as its percentage says: the empirical rate over
  # many rolls is within 5 standard deviations of it.
  property "deflects happen at the deflect chance" do
    check all(
            base <- StreamData.float(min: 0.0, max: 0.6),
            level <- StreamData.integer(1..60),
            seed <- StreamData.integer(1..1_000_000),
            max_runs: 25
          ) do
      victim = %{level: level, health: 100, max_health: 100, shield: 0, properties: %{101 => base, 33 => 0.0}}
      attacker = %{level: level, health: 1, max_health: 1, properties: %{102 => 0.0}}
      effect = %{effectType: 8, damageType: 1, dataBits00: float_bits(1.0), dataBits01: 10}
      :rand.seed(:exsss, {seed, seed, seed})

      n = 4_000
      deflects = Enum.count(1..n, fn _ -> DamageCalculator.calculate(attacker, victim, effect) == :deflect end)
      p = min(base, 1.0)
      sigma = :math.sqrt(n * p * (1 - p)) + 1
      assert abs(deflects - n * p) <= 5 * sigma, "#{deflects}/#{n} deflects, expected #{p}"
    end
  end

  property "chances outside 0-100% behave as their bound" do
    check all(base <- StreamData.float(min: 1.0, max: 5.0), neg <- StreamData.float(min: -5.0, max: -0.0001)) do
      effect = %{effectType: 8, damageType: 1, dataBits00: float_bits(1.0), dataBits01: 10}
      attacker = %{level: 10, health: 1, max_health: 1, properties: %{102 => 0.0}}
      always = %{level: 10, health: 100, max_health: 100, shield: 0, properties: %{101 => base}}
      never = %{always | properties: %{101 => neg}}

      for _ <- 1..50 do
        assert DamageCalculator.calculate(attacker, always, effect) == :deflect
        assert {:hit, _} = DamageCalculator.calculate(attacker, never, effect)
      end
    end
  end

  # -- absorbs, shields and overkill ----------------------------------------------

  property "landing a hit: absorb first, then health; dealt + overkill = damage" do
    check all(
            attacker <- unit(),
            victim <- unit(),
            effect <- damage_effect(),
            random <- roller(),
            max_runs: 500
          ) do
      case DamageCalculator.calculate(attacker, victim, effect, random: random) do
        :deflect ->
          :ok

        {:hit, d} ->
          {landed, dealt} = DamageCalculator.land(victim, d)

          assert landed.absorbed_amount == min(victim.absorb, d.adjusted_damage)
          assert landed.adjusted_damage == d.adjusted_damage - landed.absorbed_amount
          assert dealt + landed.overkill_amount == landed.adjusted_damage
          assert dealt <= victim.health and dealt >= 0 and landed.overkill_amount >= 0
          assert landed.killed_target == (landed.adjusted_damage >= victim.health)
          # The absorb only takes damage when there is some; health only once
          # the absorb is used up.
          if dealt > 0, do: assert(landed.absorbed_amount == victim.absorb)
      end
    end
  end

  property "the shield takes the hit's ShieldMitigationMax share, never more than the hit" do
    check all(
            attacker <- unit(),
            victim <- unit(),
            effect <- damage_effect(),
            max_runs: 300
          ) do
      {:hit, d} =
        DamageCalculator.calculate(attacker, put_in(victim.properties[101], 0.0) |> put_in([:properties, 33], 0.0),
          effect,
          random: no_rolls()
        )

      before_shield = d.adjusted_damage + d.shield_absorb_amount
      share = victim.properties[175] |> max(0.0) |> min(1.0)
      assert d.shield_absorb_amount == min(victim.shield, trunc(before_shield * share))
      assert d.shield_absorb_amount <= before_shield
    end
  end

  # -- heals ----------------------------------------------------------------------

  property "heals are never negative and a crit heal is at least the plain heal" do
    check all(caster <- unit(), target <- unit(), effect <- damage_effect(), max_runs: 300) do
      heal_effect = %{effect | effectType: 10}
      h = DamageCalculator.heal(caster, target, heal_effect, random: no_rolls())
      assert is_integer(h.adjusted_damage) and h.adjusted_damage >= 0

      crit = fn
        95, 103 -> 100
        1, 10_000 -> 1
      end

      c = DamageCalculator.heal(put_in(caster.properties[102], 1.0), target, heal_effect, random: crit)
      assert c.adjusted_damage >= h.adjusted_damage

      a = DamageCalculator.heal(caster, target, %{effect | effectType: 0x1D}, random: crit, crit: false)
      assert a.combat_result == 2
    end
  end
end
