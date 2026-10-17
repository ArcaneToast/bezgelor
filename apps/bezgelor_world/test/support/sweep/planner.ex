defmodule BezgelorWorld.Sweep.Planner do
  @moduledoc """
  Part B of the coverage sweep: what a character has to be and have done before a quest can be
  accepted, solved from the quest's own Quest2 columns and its Prerequisite row.

  The server refuses a ClientQuestAccept with `:prerequisites` when `Spell.Prerequisite.met?/2`
  is false for `Quest2.prerequisiteId` (`QuestLog.meets_prerequisites?/3`). A real client gets
  there by having played the earlier quests and being the right race, class, path and zone; the
  planner reads the same rows and works out what that means, without naming a quest, creature or
  spell id.

  **Satisfaction is the server's own answer.** The planner builds the candidate character's spell
  unit (`BezgelorWorld.Spell.Unit.player_facts/2`) from the class, race, path, quest log,
  achievements, titles and zone it has planned and asks `BezgelorWorld.Spell.Prerequisite`
  (`met?/2` and `trace/2`) whether each entry holds. It never decides a condition itself: a type
  the evaluator handles is met or not exactly as the zone will see it, and the planner's own work
  is only to *seed* the conditions the trace reports unmet (`:class`, `:race`, `:path`, quest
  states and objective progress, achievements, titles, zone) and to give `{:cannot_plan, reason}`
  for the ones no client action can reach (UnderSpell (15), public events (117/118), RandomPercent
  (37), a faction/level/vital the sweep cannot choose, ...). An entry whose trace is `:unhandled`
  is unmet for the server too, so it is seeded where possible and `cannot_plan` otherwise.

  A Prerequisite entry holds up to three conditions combined AND (flags 0) or OR (bit 0). `plan/2`
  walks the tree (type 11 OtherPrerequisite is another entry, recursively) and returns what to set
  up:

    * `:class`, `:race` and `:path` - a `CharacterCreation` pair valid for the quest's faction
      (`BezgelorDb.Characters.valid_race_faction?/2`), plus the path a Path (52) condition wants;
    * `:quest_states` - earlier quests to write, `%{quest_id => 1 Accepted | 2 Achieved | 3 Completed}`;
    * `:objectives` - objective progress to write, `%{quest_id => %{index => progress}}` (the
      QuestObjective 68 and QuestObjective0-5 (22, 23, 33-36) conditions);
    * `:achievements` and `:titles` - ids the player must own (types 7 and 288);
    * `:complete_quests` - quests seeded Completed for the quest's own CompleteQuest (24) objectives;
    * `:reputations` - `{faction, amount}` the quest's reputation objectives need;
    * `:zone` - the WorldZone an InSubZone (26) condition wants the player standing in (or inside).

  An OR picks its first satisfiable branch; a not-equal condition avoids the named value.
  """

  import Bitwise

  alias BezgelorData.Store
  alias BezgelorWorld.Quest.{Info, ObjectiveRules, QuestLog}
  alias BezgelorWorld.Spell.{Prerequisite, Unit}

  @accepted 1
  @achieved 2
  @completed 3

  @type_level 1
  @type_race 2
  @type_class 3
  @type_quest_state 6
  @type_achievement_state 7
  @type_other 11
  @type_under_spell 15
  @type_quest_objective_progress [22, 23, 33, 34, 35, 36]
  @type_in_sub_zone 26
  @type_random_percent 37
  @type_objective_active 43
  @type_path 52
  @type_quest_objective 68
  @type_public_event 117
  @type_public_event_objective 118
  @type_purchased_title 288

  @equal 1
  @not_equal 2

  @doc """
  A plan for accepting `quest_id` as `faction` (`:exile` or `:dominion`): `{:ok, plan}` or
  `{:cannot_plan, reason}` (see the moduledoc).
  """
  @spec plan(non_neg_integer(), :exile | :dominion) :: {:ok, map()} | {:cannot_plan, String.t()}
  def plan(quest_id, faction) do
    with {:ok, info} <- Info.get(quest_id) do
      faction_id = faction_id(faction)
      root = Info.field(info, :prerequisiteId)

      state =
        info
        |> base_state()
        |> Map.put(:faction, faction_id)

      case solve_root(root, state, faction_id) do
        {:ok, state, class, race} ->
          if Prerequisite.met?(root, unit(state)) do
            {:ok, build(info, state, class, race)}
          else
            {:cannot_plan, "the planned character does not meet prerequisite #{inspect(root)}"}
          end

        {:cannot_plan, reason} ->
          {:cannot_plan, reason}
      end
    else
      :error -> {:cannot_plan, "quest #{quest_id} has no Quest2 row"}
    end
  end

  # Solve the prerequisite tree and then choose a CharacterCreation pair the faction offers.
  defp solve_root(root, state, faction_id) do
    case solve_entry(root, state) do
      {:ok, solved} ->
        case pick_character(solved, faction_id) do
          {:ok, class, race} -> {:ok, %{solved | class: class, race: race}, class, race}
          {:cannot_plan, reason} -> {:cannot_plan, reason}
        end

      {:cannot_plan, reason} ->
        {:cannot_plan, reason}
    end
  end

  # A faction's Faction2 id (Exile 167, Dominion 166).
  defp faction_id(:exile), do: 167
  defp faction_id(:dominion), do: 166
  defp faction_id(id) when is_integer(id), do: id

  # What the quest's own columns ask for (race, class, level) plus the quests its `preq_quest*`
  # columns name (the existing seeding wrote them Completed; an OR there is satisfied by any).
  defp base_state(info) do
    quests =
      for q <- info.prerequisite_quests, into: %{}, do: {q, @completed}

    %{
      empty_state()
      | race: nil_or(Info.field(info, :preq_race)),
        class: nil_or(Info.field(info, :preq_class)),
        level: nil_or(Info.field(info, :preq_level)),
        quests: quests
    }
  end

  # A state with nothing planned: a faction the caller sets, no race, class, path or progress.
  defp empty_state do
    %{
      race: nil,
      class: nil,
      level: nil,
      path: nil,
      quests: %{},
      objectives: %{},
      achievements: MapSet.new(),
      titles: MapSet.new(),
      complete_quests: [],
      reputations: [],
      zone: nil,
      faction: nil
    }
  end

  defp nil_or(0), do: nil
  defp nil_or(value), do: value

  # -- the quest's own objectives ---------------------------------------------------------------

  defp build(info, state, class, race) do
    {complete_quests, reputations} = own_objective_seeds(info)

    quest_states =
      Enum.reduce(complete_quests, state.quests, fn q, acc -> Map.put(acc, q, @completed) end)

    %{
      class: class,
      race: race,
      path: state.path || 0,
      level: state.level,
      quest_states: quest_states,
      objectives: state.objectives,
      achievements: state.achievements |> MapSet.to_list() |> Enum.sort(),
      titles: state.titles |> MapSet.to_list() |> Enum.sort(),
      complete_quests: complete_quests,
      reputations: reputations,
      zone: state.zone
    }
  end

  # The quest's own CompleteQuest (24) and reputation objectives: a sub-quest seeded Completed
  # (credited when the quest is accepted) and a standing a GM command sets.
  defp own_objective_seeds(info) do
    Enum.reduce(info.objectives, {[], []}, fn o, {quests, reps} ->
      cond do
        o.type == 24 and o.data != 0 ->
          {[o.data | quests], reps}

        ObjectiveRules.reputation_objective?(o) ->
          {quests, [{o.reputation_faction, Info.max_progress(o)} | reps]}

        true ->
          {quests, reps}
      end
    end)
    |> then(fn {quests, reps} -> {Enum.uniq(quests), Enum.uniq(reps)} end)
  end

  # -- the candidate character's unit ---------------------------------------------------------

  # The spell unit the server would evaluate the prerequisite against: the planned class, race,
  # path, quest log, achievements, titles and zone, built through `Spell.Unit.player_facts/2` so
  # every field `Spell.Prerequisite` reads is present (a clause never falls through for want of
  # data) and the evaluator, not the planner, decides each condition.
  defp unit(state) do
    character = %{
      id: nil,
      level: state.level || 1,
      race: state.race,
      class: state.class,
      faction_id: state.faction,
      active_path: state.path || 0
    }

    extra = %{
      quests: quest_log(state),
      achievements: state.achievements,
      titles: state.titles,
      world_zone_id: state.zone || 0,
      items: MapSet.new(),
      vitals: %{},
      auras: [],
      abilities: [],
      action_set: [],
      amps: [],
      tradeskills: %{},
      in_combat?: false,
      stealthed?: false,
      public_events: [],
      public_event_objectives: %{},
      public_event_teams: %{},
      creature_difficulty: nil
    }

    Unit.player_facts(character, extra)
  end

  # The planned quest states and objective progress as a real quest log, the way the zone has it.
  defp quest_log(state) do
    quests =
      for {q, st} <- state.quests, into: [] do
        count = objective_count(q)
        objectives = for index <- 0..(count - 1)//1, do: get_in(state.objectives, [q, index]) || 0
        %{id: q, state: st, flags: 0, objectives: objectives, reset: nil}
      end

    QuestLog.new(quests)
  end

  defp objective_count(quest_id) do
    with {:ok, info} <- Info.get(quest_id), do: length(info.objectives), else: (_ -> 0)
  end

  # -- solving the prerequisite tree ----------------------------------------------------------

  defp solve_entry(id, state) when id in [0, nil], do: {:ok, state}

  defp solve_entry(id, state) do
    case Prerequisite.trace(id, unit(state)) do
      {:ok, entry_flags, conditions} ->
        if Prerequisite.met?(id, unit(state)) do
          {:ok, state}
        else
          solve_unmet(id, flags(entry_flags), conditions, state)
        end

      :error ->
        {:cannot_plan, "prerequisite #{id} names no Prerequisite row"}
    end
  end

  defp flags(flags), do: band(flags, 1)

  # OR: the first branch the planner can seed into a state that meets the whole entry.
  defp solve_unmet(id, 1, conditions, state) do
    Enum.reduce_while(
      conditions,
      {:cannot_plan, "no branch of prerequisite #{id} is satisfiable"},
      fn {condition, _result}, _acc ->
        case seed_condition(condition, state) do
          {:ok, next} ->
            if Prerequisite.met?(id, unit(next)),
              do: {:halt, {:ok, next}},
              else: {:cont, {:cannot_plan, "no branch of prerequisite #{id} is satisfiable"}}

          {:cannot_plan, _} = no ->
            {:cont, no}
        end
      end
    )
  end

  # AND: seed every condition the trace reports unmet, then check the whole entry.
  defp solve_unmet(id, _and, conditions, state) do
    result =
      conditions
      |> Enum.with_index()
      |> Enum.reduce_while({:ok, state}, fn {{condition, _result}, index}, {:ok, acc} ->
        if condition_true?(id, index, acc) do
          {:cont, {:ok, acc}}
        else
          case seed_condition(condition, acc) do
            {:ok, next} -> {:cont, {:ok, next}}
            {:cannot_plan, _} = no -> {:halt, no}
          end
        end
      end)

    case result do
      {:ok, final} ->
        if Prerequisite.met?(id, unit(final)),
          do: {:ok, final},
          else: {:cannot_plan, "prerequisite #{id} is still unmet after seeding its conditions"}

      no ->
        no
    end
  end

  # The entry's current trace for condition `index` (re-read, since an earlier seed may have
  # changed the unit a later condition is judged against).
  defp condition_true?(id, index, state) do
    case Prerequisite.trace(id, unit(state)) do
      {:ok, _flags, fresh} -> match?({_, true}, Enum.at(fresh, index))
      :error -> false
    end
  end

  # -- seeding the gaps ------------------------------------------------------------------------

  # A condition the planned state does not meet yet: change the plan to meet it, or give the reason
  # it cannot be met by a client action.
  defp seed_condition({@type_quest_state, comparison, q, value}, state) do
    set_quest_state(state, q, comparison, value)
  end

  defp seed_condition({@type_quest_objective, @equal, q, index}, state) do
    {:ok, set_objective_complete(state, q, index)}
  end

  defp seed_condition({@type_quest_objective, @not_equal, q, index}, state) do
    # Avoid the objective: leave the quest absent unless something already completed it.
    if Map.get(state.quests, q) == @completed,
      do:
        {:cannot_plan, "objective #{index} of quest #{q} must stay incomplete but is completed"},
      else: {:ok, state}
  end

  defp seed_condition({type, comparison, q, value}, state)
       when type in @type_quest_objective_progress do
    set_objective_progress(state, q, progress_index(type), comparison, value)
  end

  defp seed_condition({@type_race, @equal, _o, race}, state),
    do: set_field(state, :race, race, "race #{race}")

  defp seed_condition({@type_race, @not_equal, _o, _race}, state), do: {:ok, state}

  defp seed_condition({@type_class, @equal, _o, class}, state),
    do: set_field(state, :class, class, "class #{class}")

  defp seed_condition({@type_class, @not_equal, _o, _class}, state), do: {:ok, state}

  defp seed_condition({@type_path, @equal, _o, path}, state),
    do: set_field(state, :path, path, "path #{path}")

  defp seed_condition({@type_path, @not_equal, _o, _path}, state), do: {:ok, state}

  # Faction243 / BaseFaction250: the unit's faction compared with the value (the evaluator). Seed the
  # faction when it differs, so a faction the evaluator reads is planned rather than refused.
  defp seed_condition({type, @equal, _o, value}, state) when type in [243, 250],
    do: set_field(state, :faction, value, "faction #{value}")

  defp seed_condition({type, @not_equal, _o, _value}, state) when type in [243, 250],
    do: {:ok, state}

  defp seed_condition({@type_level, comparison, _o, value}, state) do
    want = level_target(comparison, state.level || 1, value)
    set_field(state, :level, want, "level #{value}")
  end

  defp seed_condition({@type_achievement_state, @equal, id, _v}, state),
    do: {:ok, %{state | achievements: MapSet.put(state.achievements, id)}}

  defp seed_condition({@type_achievement_state, @not_equal, id, _v}, state) do
    if MapSet.member?(state.achievements, id),
      do: {:cannot_plan, "achievement #{id} must stay incomplete but is granted"},
      else: {:ok, state}
  end

  defp seed_condition({@type_purchased_title, @equal, id, _v}, state),
    do: {:ok, %{state | titles: MapSet.put(state.titles, id)}}

  defp seed_condition({@type_purchased_title, @not_equal, id, _v}, state) do
    if MapSet.member?(state.titles, id),
      do: {:cannot_plan, "title #{id} must not be owned but is granted"},
      else: {:ok, state}
  end

  defp seed_condition({@type_in_sub_zone, @equal, _o, zone}, state) do
    set_field(state, :zone, zone, "WorldZone #{zone}")
  end

  defp seed_condition({@type_in_sub_zone, @not_equal, _o, zone}, state) do
    if zone_inside?(state.zone, zone),
      do: {:cannot_plan, "must not be inside WorldZone #{zone} but the plan enters it"},
      else: {:ok, state}
  end

  # IsObjectiveActive (43): make the quest Accepted with its objective at index the one the player
  # is on. The evaluator's `objective_active?` decides whether that seed is enough (a sequential
  # step before it may still hold it back, in which case the whole plan is refused).
  defp seed_condition({@type_objective_active, @equal, q, index}, state) do
    case Map.get(state.quests, q) do
      @completed ->
        {:cannot_plan,
         "objective #{index} of quest #{q} must be active but the quest is completed"}

      _ ->
        state =
          state
          |> ensure_active(q)
          |> put_active_objective(q, index)

        {:ok, state}
    end
  end

  defp seed_condition({@type_objective_active, @not_equal, q, index}, state) do
    case Map.get(state.quests, q) do
      @accepted -> {:ok, set_objective_complete(state, q, index)}
      _ -> {:ok, state}
    end
  end

  defp seed_condition({@type_other, _comparison, id, _value}, state), do: solve_entry(id, state)

  defp seed_condition({@type_under_spell, _c, _o, _v}, _state),
    do: {:cannot_plan, "UnderSpell (15): an active aura has no client action"}

  defp seed_condition({@type_public_event, _c, id, _v}, _state),
    do: {:cannot_plan, "public event #{id} (117) is not run by the sweep"}

  defp seed_condition({@type_public_event_objective, _c, id, _v}, _state),
    do: {:cannot_plan, "public event objective #{id} (118) is not run by the sweep"}

  defp seed_condition({@type_random_percent, _c, _o, value}, _state),
    do: {:cannot_plan, "RandomPercent (37, #{value}%) is server-side state"}

  defp seed_condition({type, _c, _o, _v}, _state),
    do: {:cannot_plan, "prerequisite type #{type} has no client action"}

  defp set_field(state, _field, nil, _what), do: {:ok, state}

  defp set_field(state, field, value, what) do
    case Map.get(state, field) do
      nil -> {:ok, Map.put(state, field, value)}
      ^value -> {:ok, state}
      other -> {:cannot_plan, "needs #{what} but the plan already has #{field} #{inspect(other)}"}
    end
  end

  # A level target: an equal condition sets it exactly, a greater/at-least raises it, and a
  # less-than condition is met by the existing plan or not at all.
  defp level_target(@equal, _current, value), do: value
  defp level_target(4, current, value), do: max(current, value)
  defp level_target(3, current, value), do: max(current, value + 1)
  defp level_target(_c, current, _v), do: current

  defp set_quest_state(state, q, @equal, value) do
    current = client_state(q, state)

    cond do
      current == value ->
        {:ok, state}

      value in [@accepted, @achieved, @completed] ->
        raw = Map.get(state.quests, q)

        cond do
          raw == @completed ->
            {:cannot_plan, "quest #{q} is completed but must be state #{value}"}

          raw == @achieved and value == @accepted ->
            {:cannot_plan, "quest #{q} is achieved but must be accepted"}

          true ->
            {:ok, %{state | quests: Map.put(state.quests, q, value)}}
        end

      value == 0 ->
        {:cannot_plan, "quest #{q} must not be taken but the plan takes it"}

      true ->
        {:cannot_plan, "quest state comparison #{value} is not a state"}
    end
  end

  defp set_quest_state(state, q, @not_equal, value) do
    case Map.get(state.quests, q) do
      nil ->
        if value == 0,
          do: {:ok, %{state | quests: Map.put(state.quests, q, @accepted)}},
          else: {:ok, state}

      raw when raw == value ->
        other = avoid_state(value)
        {:ok, %{state | quests: Map.put(state.quests, q, other)}}

      @completed when value == @completed ->
        {:cannot_plan, "quest #{q} is completed and must not be"}

      _other ->
        {:ok, state}
    end
  end

  defp set_quest_state(_state, q, comparison, value),
    do:
      {:cannot_plan, "quest state #{q} with comparison #{comparison} value #{value} has no plan"}

  defp client_state(q, state) do
    case Map.get(state.quests, q) do
      @completed -> 3
      @achieved -> 2
      @accepted -> 1
      _ -> 0
    end
  end

  # A state different from `value` (the client's states: 0 absent, 1 accepted, 2 achieved, 3 completed).
  defp avoid_state(@accepted), do: @completed
  defp avoid_state(@achieved), do: @completed
  defp avoid_state(@completed), do: @accepted
  defp avoid_state(_), do: @accepted

  defp set_objective_complete(state, q, index) do
    state = ensure_active(state, q)
    progress = Map.get(state.objectives, q, %{})

    %{
      state
      | objectives: Map.put(state.objectives, q, Map.put(progress, index, max_progress(q, index)))
    }
  end

  defp put_active_objective(state, q, index) do
    progress = Map.get(state.objectives, q, %{})
    %{state | objectives: Map.put(state.objectives, q, Map.put(progress, index, 0))}
  end

  defp ensure_active(state, q) do
    case Map.get(state.quests, q) do
      s when s in [@accepted, @achieved, @completed] -> state
      _ -> %{state | quests: Map.put(state.quests, q, @accepted)}
    end
  end

  # Set objective `index`'s progress so the comparison holds, if the plan can.
  defp set_objective_progress(state, q, index, comparison, value) do
    max = max_progress(q, index)
    state = ensure_active(state, q)
    progress = objective_progress(q, index, state)

    cond do
      compare(comparison, progress, value) ->
        {:ok, state}

      comparison in [@equal, @not_equal] ->
        # Equal: exactly `value` (0 is "absent", already handled above); not-equal: anything else.
        target =
          if comparison == @equal do
            value
          else
            if progress == value, do: pick_progress(value, max), else: progress
          end

        if target != nil and target <= max,
          do: {:ok, put_objective_progress(state, q, index, target)},
          else: {:cannot_plan, "objective #{index} of quest #{q} cannot reach progress #{value}"}

      comparison in [4, 3] ->
        target = if comparison == 4, do: value, else: value + 1

        if target <= max,
          do: {:ok, put_objective_progress(state, q, index, target)},
          else: {:cannot_plan, "objective #{index} of quest #{q} cannot reach progress #{value}"}

      comparison in [5, 6] ->
        target = if comparison == 6, do: value, else: value - 1

        if target >= 0,
          do: {:ok, put_objective_progress(state, q, index, target)},
          else:
            {:cannot_plan, "objective #{index} of quest #{q} cannot be under progress #{value}"}

      true ->
        {:cannot_plan, "objective progress comparison #{comparison} has no plan"}
    end
  end

  defp objective_progress(q, index, state) do
    case Map.get(state.quests, q) do
      @completed -> max_progress(q, index)
      s when s in [@accepted, @achieved] -> get_in(state.objectives, [q, index]) || 0
      _ -> 0
    end
  end

  defp pick_progress(value, max) do
    cond do
      value > 0 -> 0
      value < max -> max
      true -> nil
    end
  end

  defp put_objective_progress(state, q, index, progress) do
    objs = Map.get(state.objectives, q, %{})
    %{state | objectives: Map.put(state.objectives, q, Map.put(objs, index, progress))}
  end

  defp max_progress(q, index) do
    with {:ok, info} <- Info.get(q),
         %{} = o <- Enum.at(info.objectives, index) do
      Info.max_progress(o)
    else
      _ -> 0
    end
  end

  defp progress_index(type), do: Enum.find_index(@type_quest_objective_progress, &(&1 == type))

  defp compare(comparison, actual, value) do
    case comparison do
      @equal -> actual == value
      @not_equal -> actual != value
      3 -> actual > value
      4 -> actual >= value
      5 -> actual < value
      6 -> actual <= value
      _ -> false
    end
  end

  defp zone_inside?(nil, _ancestor), do: false
  defp zone_inside?(zone, ancestor), do: zone_inside?(zone, ancestor, 0)
  defp zone_inside?(zone, ancestor, _d) when zone == ancestor, do: true
  defp zone_inside?(zone, _a, _d) when zone in [0, nil], do: false
  defp zone_inside?(_zone, _a, d) when d > 16, do: false

  defp zone_inside?(zone, ancestor, depth) do
    case Store.get(:zones, zone) do
      {:ok, %{parent_zone_id: parent}} when is_integer(parent) and parent > 0 ->
        zone_inside?(parent, ancestor, depth + 1)

      _ ->
        false
    end
  end

  # -- a CharacterCreation pair --------------------------------------------------------------

  # A {race, class} the client offers for the faction (Veteran start, sex 0), narrowed by whatever
  # the prerequisites named; prefers Exile/Dominion Human Warrior when free.
  defp pick_character(state, faction_id) do
    candidates =
      for {race, class} <- creation_pairs(faction_id),
          state.race == nil or state.race == race,
          state.class == nil or state.class == class,
          do: {race, class}

    case candidates do
      [] ->
        {:cannot_plan,
         "no CharacterCreation row for race #{inspect(state.race)}, class #{inspect(state.class)}, faction #{faction_id}"}

      _ ->
        {race, class} = preferred(candidates)
        {:ok, class, race}
    end
  end

  defp creation_pairs(faction_id) do
    for r <- Store.list(:character_creations),
        Map.get(r, :characterCreationStartEnum) == 3,
        Map.get(r, :sex) == 0,
        Map.get(r, :enabled) != false,
        Map.get(r, :factionId) == faction_id,
        race = Map.get(r, :raceId),
        class = Map.get(r, :classId),
        is_integer(race) and is_integer(class),
        uniq: true,
        do: {race, class}
  end

  defp preferred(candidates) do
    if {1, 1} in candidates, do: {1, 1}, else: hd(candidates)
  end
end
