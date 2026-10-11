defmodule BezgelorWorld.Spell.DamageCalculator do
  @moduledoc """
  Spell damage, ported from NexusForever `DamageCalculator`.

  Order: deflect roll -> base damage (stat parameters + entity parameters, scaled
  by the effect's multiplier and the attacker's damage-dealt multiplier) ->
  variance (95-102%) -> armor mitigation -> crit -> glance -> shield absorb.

  Units are maps:

      %{level: 3, health: 500, max_health: 500, shield: 0, max_shield: 0,
        properties: %{property_id => value}}

  Properties missing from `:properties` take their UnitProperty2 default.

  Ratings become chances with the client's own formula (`rating_value/3`,
  decompiled from the client's shared rating routine at 0x140453b60, see
  docs/research/2026-10-11-combat-audit.md): linear up to the GameFormula's
  soft cap (datafloat02), then a diminishing curve set by datafloat03, plus
  the base property, capped at dataint01 percent.

  Deviations from NexusForever, each a fix to an evident bug there or a
  retail rule it lacks:

    * The rating formula: NF treats the rating's percentage as a fraction
      (100x too large: 1500 crit rating at level 50 gave +375% instead of
      +3.75%) and has no soft cap. Armor (GameFormula 1234) is on the curve
      from the first point, with resists added, as the client computes it.
    * Physical damage uses DamageMitigationPctOffsetPhysical (NF reads the
      Magic offset for both Physical and Magic).
    * Crit severity starts from CriticalHitSeverityMultiplier (UnitProperty2
      default 1.5); NF's base is 0, so a crit would deal no damage.
    * Strikethrough (1230) takes from the victim's deflect, and what is left
      over becomes armor pierce (Reloaded "Deep Dive: Combat Stat Revamp");
      armor pierce (1269) cuts mitigation: `1 - resist * (1 - pierce)`.
    * Deflect critical hit (1236) takes from the attacker's crit chance;
      critical mitigation (1242) shrinks the crit bonus (designed reading:
      bonus x (1 - mitigation)).
    * A victim under Vulnerability (CCState 9, Moment of Opportunity) takes
      50% more damage (the MoO spells' tooltip: "takes 50% extra damage"),
      and the combat log says so (`target_vulnerable`).
  """

  alias BezgelorData.Store

  # SpellEffectType
  @transference 0x05
  @damage 0x08
  @heal 0x0A
  @distance_dependent_damage 0x0C
  @distributed_damage 0x21
  @heal_shields 0x76
  @damage_shields 0x8A
  @absorption 0x1D

  # SpellEffectParameterType
  @brutality 1
  @finesse 2
  @tech 3
  @moxie 4
  @insight 5
  @target_max_health 7
  @caster_max_health 8
  @per_level 10
  @grit 11
  @assault_power 12
  @support_power 13
  @caster_shield_capacity 14
  @target_shield_capacity 15
  @caster_max_shield_capacity 16
  @target_max_shield_capacity 17
  @item_budget 18
  @target_current_health 19
  @target_missing_health 21
  @target_missing_shields 22
  @caster_current_health 23
  @caster_missing_health 25
  @caster_missing_shields 26

  # Property
  @strength 0
  @dexterity 1
  @technology 2
  @magic 3
  @wisdom 4
  @rating_lifesteal 25
  @resist_physical 26
  @resist_tech 27
  @resist_magic 28
  @rating_avoid_reduce 32
  @rating_avoid_increase 33
  @rating_crit_chance_increase 34
  @assault_rating 35
  @support_rating 36
  @stamina 40
  @rating_critical_mitigation 37
  @armor 42
  @rating_crit_chance_decrease 43
  @rating_crit_severity_increase 47
  @rating_armor_pierce 59
  @rating_glance_chance 58
  @rating_glance_amount 61
  @base_avoid_chance 101
  @base_crit_chance 102
  @damage_mitigation_pct_offset 103
  @base_avoid_reduce_chance 104
  @base_avoid_crit_chance 105
  @ignore_armor_base 122
  @critical_hit_severity_multiplier 127
  @base_lifesteal 137
  @base_critical_mitigation 157
  @damage_mitigation_physical 144
  @damage_mitigation_tech 145
  @damage_mitigation_magic 146
  @base_glance_chance 164
  @shield_mitigation_max 175
  @base_glance_amount 195

  # DamageType
  @physical 1
  @tech_damage 2
  @magic_damage 3

  # CombatResult
  @critical 1
  @hit 2

  # CCState Vulnerability (Moment of Opportunity): +50% damage taken.
  @cc_vulnerability 9
  @vulnerability_multiplier 1.5

  @type unit :: map()
  @type description :: %{
          damage_type: non_neg_integer(),
          combat_result: non_neg_integer(),
          raw_damage: non_neg_integer(),
          raw_scaled_damage: non_neg_integer(),
          adjusted_damage: non_neg_integer(),
          shield_absorb_amount: non_neg_integer(),
          absorbed_amount: non_neg_integer(),
          glance_amount: non_neg_integer()
        }

  @doc """
  Damage `effect` (a Spell4Effects row) from `attacker` deals to `victim`.

  Returns `:deflect` or `{:hit, description}`. `opts[:random]` is
  `fn low, high -> integer end` with C# `Random.Next` semantics (high
  exclusive); tests pass a fixed one.
  """
  @spec calculate(unit(), unit(), map(), keyword()) :: :deflect | {:hit, description()}
  def calculate(attacker, victim, effect, opts \\ []) do
    random = Keyword.get(opts, :random, &next/2)
    damage_type = field(effect, :damageType)

    deflect = rating_percent(victim, @rating_avoid_increase)
    strikethrough = rating_percent(attacker, @rating_avoid_reduce)

    if success?(max(deflect - strikethrough, 0.0), random) do
      :deflect
    else
      base = base_damage(attacker, victim, effect)
      damage = trunc(base * (random.(95, 103) / 100))
      # Strikethrough beyond the victim's deflect pierces armor.
      pierce = min(rating_percent(attacker, @rating_armor_pierce) + max(strikethrough - deflect, 0.0), 1.0)
      damage = round(damage * (1 - mitigation(victim, damage_type) * (1 - pierce)))
      vulnerable? = vulnerable?(victim)
      damage = if vulnerable?, do: round(damage * @vulnerability_multiplier), else: damage
      {damage, result} = crit(attacker, victim, damage, random)
      {damage, glance} = glance(victim, damage, random)

      # ShieldMitigationMax is a share of the hit: kept within 0-100%, so a
      # debuffed (negative) or over-stacked value never adds damage or takes
      # more than the hit (found by the damage property tests).
      share = property(victim, @shield_mitigation_max) |> max(0.0) |> min(1.0)
      shielded = min(max(field(victim, :shield), 0), trunc(damage * share))

      {:hit,
       %{
         damage_type: damage_type,
         combat_result: result,
         raw_damage: base,
         raw_scaled_damage: base,
         adjusted_damage: damage - shielded,
         shield_absorb_amount: shielded,
         absorbed_amount: 0,
         glance_amount: glance,
         target_vulnerable: vulnerable?
       }}
    end
  end

  @doc "Is the unit under Vulnerability (CCState 9, a Moment of Opportunity)?"
  @spec vulnerable?(map()) :: boolean()
  def vulnerable?(unit), do: @cc_vulnerability in (Map.get(unit, :cc_states) || [])

  @doc """
  What a hit (`calculate/4`'s description) does to `victim`: an absorb
  shield (`victim.absorb`, Spell.SupportEffects' Absorption) takes the damage
  first, then health takes what is left, never more than the victim has.

  Returns `{description, dealt}`: the description with `adjusted_damage` after
  the absorb, `absorbed_amount`, `overkill_amount` (damage beyond the health
  left) and `killed_target`; `dealt` is the health actually lost, so
  `dealt + overkill_amount == adjusted_damage`.
  """
  @spec land(map(), description()) :: {map(), non_neg_integer()}
  def land(victim, d) do
    absorb = max(Map.get(victim, :absorb, 0) || 0, 0)
    health = max(Map.get(victim, :health, 0) || 0, 0)
    absorbed = min(absorb, d.adjusted_damage)
    adjusted = d.adjusted_damage - absorbed
    dealt = min(adjusted, health)

    {Map.merge(d, %{
       adjusted_damage: adjusted,
       absorbed_amount: absorbed,
       overkill_amount: adjusted - dealt,
       killed_target: health > 0 and adjusted >= health
     }), dealt}
  end

  # DamageType Heal (NexusForever DamageType.Heal = 4).
  @heal_damage_type 4

  @doc """
  What a Heal (or Absorption) effect restores, from NexusForever's damage
  formula (CalculateBaseDamage covers Heal; the Spell4Effects rows use the same
  multiplier and base columns, dataBits00 / dataBits01, and parameters such as
  SupportPower): base -> variance (95-102%) -> crit (the healer's crit chance
  and severity). Nothing mitigates a heal: no deflect, armor, glance or shield.
  NexusForever has no heal handler; WildStar heals could crit.

  Returns a description like `calculate/4`'s, with damage type Heal and the
  amount in `adjusted_damage`. Absorption effects pass `crit: false`.
  """
  @spec heal(unit(), unit(), map(), keyword()) :: description()
  def heal(caster, target, effect, opts \\ []) do
    random = Keyword.get(opts, :random, &next/2)
    base = base_damage(caster, target, effect)
    amount = trunc(base * (random.(95, 103) / 100))

    {amount, result} =
      if Keyword.get(opts, :crit, true), do: crit(caster, %{}, amount, random), else: {amount, @hit}

    %{
      damage_type: @heal_damage_type,
      combat_result: result,
      raw_damage: base,
      raw_scaled_damage: base,
      adjusted_damage: amount,
      shield_absorb_amount: 0,
      absorbed_amount: 0,
      glance_amount: 0
    }
  end

  @doc "Base damage before variance and mitigation (NexusForever CalculateBaseDamage)."
  @spec base_damage(unit(), unit(), map()) :: non_neg_integer()
  def base_damage(attacker, victim, effect) do
    property_damage = property_damage(attacker, effect)
    entity_damage = entity_damage(attacker, victim, effect)

    {multiplier, type_base} =
      case field(effect, :effectType) do
        @transference ->
          {bits_to_float(field(effect, :dataBits02)), field(effect, :dataBits03)}

        type
        when type in [
               @damage,
               @heal,
               @distance_dependent_damage,
               @distributed_damage,
               @heal_shields,
               @damage_shields,
               @absorption
             ] ->
          {bits_to_float(field(effect, :dataBits00)), field(effect, :dataBits01)}

        _ ->
          {1.0, 0}
      end

    base = property_damage + (type_base + entity_damage) * multiplier
    dealt_multiplier = property(attacker, field(effect, :damageType) + 140)
    max(trunc(dealt_multiplier * base), 0)
  end

  # NexusForever CalculateBasePropertyDamage: primary stats and power ratings.
  defp property_damage(caster, effect) do
    {ap_scale, sp_scale} =
      case Store.get_game_formula(1266) do
        {:ok, f} -> {f.datafloat0, f.datafloat01}
        :error -> {0.25, 0.25}
      end

    value =
      parameters(effect)
      |> Enum.reduce(0.0, fn {type, scale}, acc ->
        stat =
          case type do
            @brutality -> property(caster, @strength)
            @finesse -> property(caster, @dexterity)
            @tech -> property(caster, @technology)
            @moxie -> property(caster, @magic)
            @insight -> property(caster, @wisdom)
            @grit -> property(caster, @stamina)
            @assault_power -> property(caster, @assault_rating) * ap_scale
            @support_power -> property(caster, @support_rating) * sp_scale
            _ -> 0.0
          end

        acc + stat * scale
      end)

    if value >= 0, do: Float.ceil(value), else: Float.floor(value)
  end

  # NexusForever CalculateBaseEntityDamage: health, shields, level, item budget.
  defp entity_damage(caster, target, effect) do
    parameters(effect)
    |> Enum.reduce(0.0, fn {type, scale}, acc ->
      value =
        case type do
          @target_max_health -> field(target, :max_health)
          @caster_max_health -> field(caster, :max_health)
          @caster_shield_capacity -> field(caster, :shield)
          @target_shield_capacity -> field(target, :shield)
          @caster_max_shield_capacity -> field(caster, :max_shield)
          @target_max_shield_capacity -> field(target, :max_shield)
          @item_budget -> scale
          @target_current_health -> field(target, :health)
          @target_missing_health -> field(target, :max_health) - field(target, :health)
          @target_missing_shields -> field(target, :max_shield) - field(target, :shield)
          @caster_current_health -> field(caster, :health)
          @caster_missing_health -> field(caster, :max_health) - field(caster, :health)
          @caster_missing_shields -> field(caster, :max_shield) - field(caster, :shield)
          @per_level -> level(caster)
          _ -> 0
        end

      acc + value * scale
    end)
  end

  @doc """
  The share of a hit of `damage_type` the victim's armor mitigates (0 to the
  75% cap): the client's armor routine, rating Armor + the school's Resist,
  base DamageMitigationPctOffset + the school's offset, through GameFormula
  1234 (soft cap 0, so on the diminishing curve from the first point).
  """
  @spec mitigation(map(), non_neg_integer()) :: float()
  def mitigation(victim, damage_type) do
    {resist, offset} =
      case damage_type do
        @physical -> {@resist_physical, @damage_mitigation_physical}
        @tech_damage -> {@resist_tech, @damage_mitigation_tech}
        @magic_damage -> {@resist_magic, @damage_mitigation_magic}
        _ -> {nil, nil}
      end

    rating = property(victim, @armor) + if(resist, do: property(victim, resist), else: 0.0)
    base = property(victim, @damage_mitigation_pct_offset) + if(offset, do: property(victim, offset), else: 0.0)
    rating_value(1234, level(victim), rating, base)
  end

  defp crit(attacker, victim, damage, random) do
    rate = rating_percent(attacker, @rating_crit_chance_increase) - rating_percent(victim, @rating_crit_chance_decrease)

    if rate > 0 and success?(rate, random) do
      # A crit never deals less than the hit (severity at least 100%);
      # critical mitigation shrinks the bonus.
      severity = max(rating_percent(attacker, @rating_crit_severity_increase), 1.0)
      bonus = (severity - 1.0) * (1.0 - rating_percent(victim, @rating_critical_mitigation))
      {round(damage * (1.0 + bonus)), @critical}
    else
      {damage, @hit}
    end
  end

  defp glance(victim, damage, random) do
    chance = rating_percent(victim, @rating_glance_chance)

    if chance > 0 and success?(chance, random) do
      glanced = round(damage * (1 - rating_percent(victim, @rating_glance_amount)))
      {glanced, damage - glanced}
    else
      {damage, 0}
    end
  end

  # {GameFormula, base property} per rating property (the client's per-stat
  # functions; NexusForever GetRatingPercentMod / GetBasePercentMod, with
  # critical mitigation at 1242 as the client has it, not 1236).
  @rating_formulas %{
    @rating_avoid_reduce => {1230, @base_avoid_reduce_chance},
    @rating_crit_chance_increase => {1231, @base_crit_chance},
    @rating_crit_severity_increase => {1232, @critical_hit_severity_multiplier},
    @rating_lifesteal => {1233, @base_lifesteal},
    @rating_avoid_increase => {1235, @base_avoid_chance},
    @rating_crit_chance_decrease => {1236, @base_avoid_crit_chance},
    @rating_critical_mitigation => {1242, @base_critical_mitigation},
    @rating_glance_chance => {1245, @base_glance_chance},
    @rating_armor_pierce => {1269, @ignore_armor_base},
    @rating_glance_amount => {1271, @base_glance_amount}
  }

  @doc "A unit's chance or amount (a fraction) for a rating property (`@rating_formulas`)."
  @spec rating_percent(map(), non_neg_integer()) :: float()
  def rating_percent(unit, rating) do
    {formula_id, base_property} = Map.fetch!(@rating_formulas, rating)
    rating_value(formula_id, level(unit), property(unit, rating), property(unit, base_property))
  end

  @doc """
  The client's rating routine (0x140453b60) for GameFormula `formula_id`: with
  `k = datafloat0 / level * datafloat01` percent per rating point and the soft
  cap starting at `t = (datafloat02 - dataint0) / k` rating,

      pct = dataint0 + k * rating                          (rating < t)
      pct = datafloat02 + k * e * cos(e / (e + datafloat03) * pi / 2),  e = rating - t

  and the value is `min(pct / 100 + base, dataint01 / 100)`, never below 0.
  `level` is the unit's own level (the client has no attacker-versus-victim term).
  """
  @spec rating_value(non_neg_integer(), pos_integer(), number(), number()) :: float()
  def rating_value(formula_id, level, rating, base) do
    {:ok, f} = Store.get_game_formula(formula_id)
    offset = (f.dataint0 || 0) / 1
    soft_cap = (f.datafloat02 || 0.0) / 1
    k = (f.datafloat0 || 0.0) / max(level, 1) * (f.datafloat01 || 0.0)

    pct =
      cond do
        k <= 0 ->
          offset

        rating < (soft_cap - offset) / k ->
          offset + k * rating

        true ->
          e = rating - (soft_cap - offset) / k
          denominator = e + ((f.datafloat03 || 0.0) / 1)
          scale = if denominator > 0, do: :math.cos(e / denominator * :math.pi() / 2), else: 1.0
          soft_cap + k * e * scale
      end

    (pct / 100 + base / 1) |> min((f.dataint01 || 0) / 100) |> max(0.0)
  end

  # NexusForever IsSuccessfulChance: Random.Next(1, 10000) <= pct * 10000.
  defp success?(pct, random), do: random.(1, 10_000) <= pct * 10_000

  defp next(low, high), do: low + :rand.uniform(high - low) - 1

  defp parameters(effect) do
    for i <- 0..3,
        type = field(effect, :"parameterType0#{i}"),
        type != 0,
        do: {type, field(effect, :"parameterValue0#{i}") / 1}
  end

  defp property(unit, id) do
    case unit |> Map.get(:properties, %{}) |> Map.fetch(id) do
      {:ok, value} -> value / 1
      :error -> Store.unit_property_default(id)
    end
  end

  # Spell4Effects rows are sparse (absent = 0); units may omit vitals too.
  defp field(map, key), do: Map.get(map, key) || 0

  defp level(unit), do: max(field(unit, :level), 1)

  # DataBits hold a float's raw bits; NaN/Infinity patterns count as 0.
  defp bits_to_float(bits) do
    case <<bits::unsigned-32>> do
      <<value::float-32>> -> value
      _ -> 0.0
    end
  end
end
