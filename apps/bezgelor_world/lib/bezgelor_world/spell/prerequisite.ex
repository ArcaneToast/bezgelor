defmodule BezgelorWorld.Spell.Prerequisite do
  @moduledoc """
  Prerequisite.tbl evaluation for the spell pipeline, ported from NexusForever
  `PrerequisiteManager.Meets`: each entry has up to three conditions (type,
  comparison, objectId, value), combined with AND (flags 0) or OR (flags 1).
  Conditions of type 0 are skipped; unhandled types and comparisons fail, as in
  NexusForever.

  Conditions are checked against a `BezgelorWorld.Spell.Unit` map. Handled types:

    * 1 Level, 2 Race, 3 Class, 11 OtherPrerequisite, 6 QuestState
      (NexusForever's checks; race, class and the quest log (`:quests`) are on
      the units quest checks build).

    * 214 SpellBaseId - the unit knows the Spell4Base `objectId` (`:abilities`).
    * 221 - the Spell4Base `objectId` is on the unit's Limited Action Set
      (`:action_set`). NexusForever doesn't handle it ("Spell221 ... could be
      SpellBase"). The LAS reading comes from the Warrior auto-attack (Spell4 55543):
      its proxies cast Relentless Strikes if 221 holds for it, else Menacing Strike,
      else a plain strike. Every Warrior knows Relentless Strikes from level 1, so
      a "known" check (that's type 214) would make the other two unreachable.
    * 73 Vital - the unit's Vital `objectId` compared with `value` (Rampage:
      Kinetic Energy >= 250). NexusForever has the check but disabled until it
      has vitals; this enables it (`BezgelorWorld.Spell.Vital`).
    * 15 UnderSpell - the unit is under (has an active) Spell4 `value`.
      NexusForever doesn't handle it. Units have no auras yet, so it's never
      Equal and always NotEqual: Relentless Strikes' Kinetic Energy grant is
      gated on "not under 42908".
    * 28 InCombat - the unit is in combat (Equal) or not (NotEqual), from its
      `:in_combat?` (the zone sets it for players: on a creature's threat
      list). NexusForever has the type but no handler. It gates resource
      builders: Flak Cannon's and Pulse Blast's Volatility (903), Mind Over
      Body's Psi Point (5060), so they build only in combat as in WildStar.
    * 19 TradeSkillProfession ("You must have the correct tradeskill tier") -
      `objectId` is a TradeskillTier row; the condition's value is 1 when the
      unit's tier in that row's tradeskill (`:tradeskills`, `%{tradeskill_id =>
      tier}`) is at least the row's tier, else 0, compared with `value` (the
      harvest nodes use "> 0"). NexusForever names the type but has no check.
    * 179 - the unit's Creature2Difficulty id compared with `objectId`
      (NexusForever "Unknown179"). Prerequisites of this type test exactly the
      ids 1-12 of Creature2Difficulty, and they gate creature auto-attack damage
      (e.g. "[AUTO-ATTACK](ct) Yeti": 0.55 scaling below difficulty 6, 0.8
      above 7). Players have no difficulty, so it never holds for them.
    * 133 Item2Family, 134 Item2Category and 137 item level (the item's power level)
      on a unit that carries an `:item` - the achievements for salvaging items of
      some family, category and level hold such a prerequisite as their objective.
      NexusForever names none of them.
  """

  alias BezgelorData.Store
  alias BezgelorWorld.Spell.Vital

  require Logger

  @type_level 1
  @type_tradeskill_profession 19
  @type_race 2
  @type_class 3
  @type_quest_state 6
  @type_other_prerequisite 11
  @type_achievement_state 7
  @type_path 52
  @type_world 109
  @type_base_faction 250
  @type_purchased_title 288
  @type_under_spell 15
  @type_in_combat 28
  @type_unknown50 50
  @type_unknown64 64
  @type_stealth 116
  @type_faction 243
  @type_base_faction 250
  @type_vital 73
  @type_spell_base_id 214
  @type_action_set_spell_base 221
  @type_creature_difficulty 179
  @type_item_family 133
  @type_item_category 134
  @type_item_level 137

  @equal 1
  @not_equal 2
  @greater_or_equal 3
  @greater 4
  @less_or_equal 5
  @less 6

  @eval_and 0
  @eval_or 1

  @doc "Does `unit` meet prerequisite `id`? 0 (no prerequisite) always does."
  @spec met?(non_neg_integer() | nil, map()) :: boolean()
  def met?(id, _unit) when id in [0, nil], do: true

  def met?(id, unit) do
    case Store.get_prerequisite(id) do
      {:ok, entry} ->
        conditions =
          for i <- 0..2,
              type = Map.get(entry, :"prerequisiteTypeId#{i}", 0),
              type != 0,
              do:
                {type, Map.get(entry, :"prerequisiteComparisonId#{i}", 0),
                 Map.get(entry, :"objectId#{i}", 0), Map.get(entry, :"value#{i}", 0)}

        case Map.get(entry, :flags, 0) do
          @eval_and -> Enum.all?(conditions, &condition_met?(&1, unit))
          @eval_or -> Enum.any?(conditions, &condition_met?(&1, unit))
          _ -> false
        end

      :error ->
        false
    end
  end

  defp condition_met?({@type_spell_base_id, comparison, object_id, _value}, unit),
    do: compare_membership(comparison, object_id, Map.get(unit, :abilities, []))

  defp condition_met?({@type_action_set_spell_base, comparison, object_id, _value}, unit),
    do: compare_membership(comparison, object_id, Map.get(unit, :action_set, []))

  defp condition_met?({@type_vital, comparison, vital, value}, unit),
    do: compare_value(comparison, Vital.value(unit, vital), value)

  defp condition_met?({@type_under_spell, comparison, _object_id, spell4_id}, unit),
    do: compare_membership(comparison, spell4_id, Map.get(unit, :auras, []))

  # Unknown50 (NexusForever's name): every use names a Spell4 (Spell Surge's
  # 20118 "not 47439", Stealth's 16152/16153 the AMP 59389); read as
  # UnderSpell (designed).
  defp condition_met?({@type_unknown50, comparison, _object_id, spell4_id}, unit),
    do: compare_membership(comparison, spell4_id, Map.get(unit, :auras, []) ++ Map.get(unit, :amps, []))

  # Unknown64: objectId a resource slot (0..7, Vital Resource0 = 5 + slot),
  # value the amount: Spell Surge's buff persists while Spell Power (slot 4)
  # is above 25 (36425). Designed reading.
  defp condition_met?({@type_unknown64, comparison, slot, value}, unit),
    do: compare_value(comparison, Vital.value(unit, 5 + slot), value)

  # Faction243 / BaseFaction250 (NexusForever names): the unit's faction
  # (Exile 166, Dominion 167) equal to the value. The Engineer's bots pick
  # their faction's model this way (30100 Dominion, 30101 Exile).
  defp condition_met?({type, comparison, _object_id, value}, unit) when type in [@type_faction, @type_base_faction],
    do: compare_value(comparison, Map.get(unit, :faction), value)

  # Stealth (116): the unit is (not) stealthed.
  defp condition_met?({@type_stealth, comparison, _object_id, _value}, unit) do
    stealthed? = Map.get(unit, :stealthed?, false)

    case comparison do
      @equal -> stealthed?
      @not_equal -> not stealthed?
      _ -> false
    end
  end

  defp condition_met?({@type_in_combat, comparison, _object_id, _value}, unit) do
    in_combat? = Map.get(unit, :in_combat?, false)

    case comparison do
      @equal -> in_combat?
      @not_equal -> not in_combat?
      _ -> false
    end
  end

  # Prerequisites about an item (the salvage achievements' objectives): the item is
  # on the unit as `:item`, a row of the items table
  defp condition_met?({@type_item_family, comparison, family, _value}, %{item: item}),
    do: compare_value(comparison, item.family_id, family)

  defp condition_met?({@type_item_category, comparison, category, _value}, %{item: item}),
    do: compare_value(comparison, item.category_id, category)

  defp condition_met?({@type_item_level, comparison, _object_id, value}, %{item: item}),
    do: compare_value(comparison, item.power_level || 0, value)

  defp condition_met?({@type_creature_difficulty, comparison, difficulty, _value}, unit) do
    case Map.get(unit, :creature_difficulty) do
      nil -> false
      actual -> compare_value(comparison, actual, difficulty)
    end
  end

  defp condition_met?({@type_tradeskill_profession, comparison, tier_id, value}, unit) do
    known = Map.get(unit, :tradeskills, %{})

    actual =
      case BezgelorData.Tradeskills.tier_row(tier_id) do
        %{tradeSkillId: ts, tier: tier} -> if Map.get(known, ts, 0) >= tier, do: 1, else: 0
        nil -> 0
      end

    compare_value(comparison, actual, value)
  end

  # NexusForever PrerequisiteCheckLevel / Race / Class (race and class are on
  # the units quest checks build, see Zone.PlayerQuests).
  defp condition_met?({@type_level, comparison, _object_id, value}, %{level: level})
       when is_integer(level),
       do: compare_value(comparison, level, value)

  defp condition_met?({@type_race, comparison, _object_id, value}, %{race: race})
       when comparison in [@equal, @not_equal] and is_integer(race),
       do: compare_value(comparison, race, value)

  defp condition_met?({@type_class, comparison, _object_id, value}, %{class: class})
       when comparison in [@equal, @not_equal] and is_integer(class),
       do: compare_value(comparison, class, value)

  # NexusForever PrerequisiteCheckOtherPrerequisite: another entry (not) met.
  defp condition_met?({@type_other_prerequisite, @equal, id, _value}, unit), do: met?(id, unit)
  defp condition_met?({@type_other_prerequisite, @not_equal, id, _value}, unit), do: not met?(id, unit)

  # NexusForever PrerequisiteCheckQuestState: the quest's state (nil when the
  # player doesn't have it) equal / not equal to the value. Needs the player's
  # quest log on the unit (`:quests`, a `BezgelorWorld.Quest.QuestLog`).
  defp condition_met?({@type_quest_state, comparison, quest_id, value}, %{quests: log})
       when comparison in [@equal, @not_equal] do
    state = BezgelorWorld.Quest.QuestLog.quest_state(log, quest_id)
    if comparison == @equal, do: state == value, else: state != value
  end

  # The checks achievements read (the unit is `BezgelorWorld.Progress.Engine`'s):

  # NexusForever PrerequisiteCheckBaseFaction: the player's base faction
  # (Dominion 166, Exile 167) equal / not equal to `value`.
  defp condition_met?({@type_base_faction, comparison, _object_id, value}, %{faction: faction})
       when comparison in [@equal, @not_equal] and is_integer(faction),
       do: compare_value(comparison, faction, value)

  # NexusForever PrerequisiteCheckPath: the active path (`value`) equals the unit's.
  defp condition_met?({@type_path, @equal, _object_id, value}, %{path: path}) when is_integer(path),
    do: path == value

  # NexusForever PrerequisiteCheckAchievementState: the achievement `objectId`
  # is (not) completed.
  defp condition_met?({@type_achievement_state, comparison, achievement_id, _value}, %{achievements: done})
       when comparison in [@equal, @not_equal],
       do: compare_membership(comparison, achievement_id, done)

  # NexusForever PrerequisiteCheckPurchasedTitle: the title `objectId` is (not) owned.
  defp condition_met?({@type_purchased_title, comparison, title_id, _value}, %{titles: titles})
       when comparison in [@equal, @not_equal],
       do: compare_membership(comparison, title_id, titles)

  # WorldRequirement (not in NexusForever): the unit is (not) in the World
  # `objectId`. Achievements use it to keep a kill count out of instances and
  # battlegrounds; only the first world of an entry is read.
  defp condition_met?({@type_world, comparison, world_id, _value}, %{world_id: current})
       when comparison in [@equal, @not_equal] and is_integer(current),
       do: compare_value(comparison, current, world_id)

  defp condition_met?({type, _comparison, _object_id, _value}, _unit) do
    Logger.debug("Unhandled prerequisite type #{type}")
    false
  end

  defp compare_membership(@equal, object_id, set), do: object_id in set
  defp compare_membership(@not_equal, object_id, set), do: object_id not in set
  defp compare_membership(_comparison, _object_id, _set), do: false

  defp compare_value(@equal, actual, value), do: actual == value
  defp compare_value(@not_equal, actual, value), do: actual != value
  defp compare_value(@greater_or_equal, actual, value), do: actual >= value
  defp compare_value(@greater, actual, value), do: actual > value
  defp compare_value(@less_or_equal, actual, value), do: actual <= value
  defp compare_value(@less, actual, value), do: actual < value
  defp compare_value(_comparison, _actual, _value), do: false
end
