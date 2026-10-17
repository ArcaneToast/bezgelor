defmodule BezgelorWorld.Sweep.Planner do
  @moduledoc """
  Part B of the coverage sweep: what a character has to be and have done before a quest can be
  accepted, solved from the quest's own Quest2 columns and its Prerequisite row.

  The server refuses a ClientQuestAccept with `:prerequisites` when `Spell.Prerequisite.met?/2`
  is false for `Quest2.prerequisiteId` (`QuestLog.meets_prerequisites?/3`). A real client gets
  there by having played the earlier quests and being the right race, class, path and zone; the
  planner reads the same rows and works out what that means, without naming a quest, creature or
  spell id.

  A Prerequisite entry holds up to three conditions combined AND (flags 0) or OR (bit 0), each
  `{type, comparison, objectId, value}`. `plan/2` walks the tree (type 11 OtherPrerequisite is
  another entry, recursively) and returns what to set up:

    * `:class`, `:race` and `:path` - a `CharacterCreation` pair valid for the quest's faction
      (`BezgelorDb.Characters.valid_race_faction?/2`), plus the path a Path (52) condition wants;
    * `:quest_states` - earlier quests to write, `%{quest_id => 1 Accepted | 2 Achieved | 3 Completed}`;
    * `:objectives` - objective progress to write, `%{quest_id => %{index => progress}}` (the
      QuestObjective 68 and QuestObjective0-5 (22, 23, 33-36) conditions);
    * `:achievements` - achievement ids the player must have completed (type 7);
    * `:complete_quests` - quests seeded Completed for the quest's own CompleteQuest (24) objectives;
    * `:reputations` - `{faction, amount}` the quest's reputation objectives need;
    * `:zone` - the WorldZone an InSubZone (26) condition wants the player standing in (or inside).

  Conditions that need server-side state a client action cannot reach - UnderSpell (15), a public
  event (117/118), RandomPercent (37) - make the whole answer `{:cannot_plan, reason}`, and so does
  a class/race pair with no `CharacterCreation` row. An OR picks its first satisfiable branch; a
  not-equal condition avoids the named value.
  """

  import Bitwise

  alias BezgelorData.Store
  alias BezgelorWorld.Quest.{Info, ObjectiveRules}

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
  @type_path 52
  @type_quest_objective 68
  @type_public_event 117
  @type_public_event_objective 118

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

      state =
        base_state(info)

      case solve_entry(Info.field(info, :prerequisiteId), state) do
        {:ok, state} ->
          case pick_character(state, faction_id) do
            {:ok, class, race} ->
              {:ok, build(info, state, class, race)}

            {:cannot_plan, reason} ->
              {:cannot_plan, reason}
          end

        {:cannot_plan, reason} ->
          {:cannot_plan, reason}
      end
    else
      :error -> {:cannot_plan, "quest #{quest_id} has no Quest2 row"}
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
      race: nil_or(Info.field(info, :preq_race)),
      class: nil_or(Info.field(info, :preq_class)),
      level: nil_or(Info.field(info, :preq_level)),
      path: nil,
      quests: quests,
      objectives: %{},
      achievements: MapSet.new(),
      complete_quests: [],
      reputations: [],
      zone: nil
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

  # -- solving the prerequisite tree --------------------------------------------------------

  defp solve_entry(id, state) when id in [0, nil], do: {:ok, state}

  defp solve_entry(id, state) do
    case Store.get_prerequisite(id) do
      {:ok, entry} -> solve_conditions(conditions(entry), flags(entry), state, id)
      :error -> {:cannot_plan, "prerequisite #{id} names no Prerequisite row"}
    end
  end

  defp solve_conditions([], _flags, state, _id), do: {:ok, state}

  defp solve_conditions(conds, 1, state, id) do
    # OR: the first satisfiable branch.
    Enum.reduce_while(conds, {:cannot_plan, "no branch of prerequisite #{id} is satisfiable"}, fn c,
                                                                                                  _acc ->
      case solve_condition(c, state) do
        {:ok, next} -> {:halt, {:ok, next}}
        {:cannot_plan, _} = no -> {:cont, no}
      end
    end)
  end

  defp solve_conditions(conds, _and, state, _id) do
    Enum.reduce_while(conds, {:ok, state}, fn c, {:ok, acc} ->
      case solve_condition(c, acc) do
        {:ok, next} -> {:cont, {:ok, next}}
        {:cannot_plan, _} = no -> {:halt, no}
      end
    end)
  end

  defp conditions(entry) do
    for i <- 0..2,
        type = Map.get(entry, :"prerequisiteTypeId#{i}", 0),
        type != 0,
        do:
          {type, Map.get(entry, :"prerequisiteComparisonId#{i}", 0),
           Map.get(entry, :"objectId#{i}", 0), Map.get(entry, :"value#{i}", 0)}
  end

  defp flags(entry), do: band(Map.get(entry, :flags, 0), 1)

  # A condition already met by the planned state: no seed needed.
  defp solve_condition(cond, state) do
    if satisfied?(cond, state) do
      {:ok, state}
    else
      seed(cond, state)
    end
  end

  # -- what the planned state already meets (mirrors Spell.Prerequisite) --------------------

  @doc false
  def satisfied?({@type_other, @not_equal, id, _value}, state), do: not entry_met?(id, state)

  def satisfied?({@type_other, _comparison, id, _value}, state), do: entry_met?(id, state)
  def satisfied?({@type_quest_state, @equal, q, value}, state), do: client_state(q, state) == value
  def satisfied?({@type_quest_state, @not_equal, q, value}, state), do: client_state(q, state) != value

  def satisfied?({@type_race, @equal, _o, value}, state), do: state.race == value
  def satisfied?({@type_race, @not_equal, _o, value}, state), do: state.race != value
  def satisfied?({@type_class, @equal, _o, value}, state), do: state.class == value
  def satisfied?({@type_class, @not_equal, _o, value}, state), do: state.class != value
  def satisfied?({@type_path, @equal, _o, value}, state), do: state.path == value
  def satisfied?({@type_path, @not_equal, _o, value}, state), do: state.path != value

  def satisfied?({@type_level, comparison, _o, value}, state),
    do: compare(comparison, state.level || 0, value)

  def satisfied?({@type_achievement_state, @equal, id, _v}, state),
    do: MapSet.member?(state.achievements, id)

  def satisfied?({@type_achievement_state, @not_equal, id, _v}, state),
    do: not MapSet.member?(state.achievements, id)

  def satisfied?({@type_in_sub_zone, @equal, _o, zone}, state), do: zone_inside?(state.zone, zone)
  def satisfied?({@type_in_sub_zone, @not_equal, _o, zone}, state), do: not zone_inside?(state.zone, zone)

  def satisfied?({@type_quest_objective, @equal, q, index}, state),
    do: objective_complete?(q, index, state)

  def satisfied?({@type_quest_objective, @not_equal, q, index}, state),
    do: not objective_complete?(q, index, state)

  def satisfied?({type, comparison, q, value}, state) when type in @type_quest_objective_progress do
    compare(comparison, objective_progress(q, progress_index(type), state), value)
  end

  def satisfied?(_cond, _state), do: false

  defp entry_met?(id, _state) when id in [0, nil], do: false

  defp entry_met?(id, state) do
    case Store.get_prerequisite(id) do
      {:ok, entry} ->
        conds = conditions(entry)

        case flags(entry) do
          1 -> Enum.any?(conds, &satisfied?(&1, state))
          _ -> conds != [] and Enum.all?(conds, &satisfied?(&1, state))
        end

      :error ->
        false
    end
  end

  defp client_state(q, state) do
    case Map.get(state.quests, q) do
      @completed -> 3
      @achieved -> 2
      @accepted -> 1
      _ -> 0
    end
  end

  # objective_progress/3 of the quest log for the planned state.
  defp objective_progress(q, index, state) do
    case Map.get(state.quests, q) do
      @completed ->
        max_progress(q, index)

      s when s in [@accepted, @achieved] ->
        Map.get(state.objectives, q, %{}) |> Map.get(index, 0)

      _ ->
        0
    end
  end

  defp objective_complete?(q, index, state) do
    case Map.get(state.quests, q) do
      @completed -> true
      s when s in [@accepted, @achieved] -> objective_progress(q, index, state) >= max_progress(q, index)
      _ -> false
    end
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

  # -- seeding the gaps ------------------------------------------------------------------------

  # A condition the planned state does not meet yet: change the plan to meet it, or give the reason
  # it cannot be met by a client action.
  defp seed({@type_quest_state, comparison, q, value}, state) do
    set_quest_state(state, q, comparison, value)
  end

  defp seed({@type_quest_objective, @equal, q, index}, state) do
    {:ok, set_objective_complete(state, q, index)}
  end

  defp seed({@type_quest_objective, @not_equal, q, index}, state) do
    # Avoid the objective: leave the quest absent unless something already completed it.
    if Map.get(state.quests, q) == @completed,
      do: {:cannot_plan, "objective #{index} of quest #{q} must stay incomplete but is completed"},
      else: {:ok, state}
  end

  defp seed({type, comparison, q, value}, state) when type in @type_quest_objective_progress do
    set_objective_progress(state, q, progress_index(type), comparison, value)
  end

  defp seed({@type_race, @equal, _o, race}, state), do: set_field(state, :race, race, "race #{race}")
  defp seed({@type_race, @not_equal, _o, _race}, state), do: {:ok, state}
  defp seed({@type_class, @equal, _o, class}, state), do: set_field(state, :class, class, "class #{class}")
  defp seed({@type_class, @not_equal, _o, _class}, state), do: {:ok, state}
  defp seed({@type_path, @equal, _o, path}, state), do: set_field(state, :path, path, "path #{path}")
  defp seed({@type_path, @not_equal, _o, _path}, state), do: {:ok, state}

  defp seed({@type_level, comparison, _o, value}, state) do
    want = level_target(comparison, state.level || 1, value)
    set_field(state, :level, want, "level #{value}")
  end

  defp seed({@type_achievement_state, @equal, id, _v}, state),
    do: {:ok, %{state | achievements: MapSet.put(state.achievements, id)}}

  defp seed({@type_achievement_state, @not_equal, id, _v}, state) do
    if MapSet.member?(state.achievements, id),
      do: {:cannot_plan, "achievement #{id} must stay incomplete but is granted"},
      else: {:ok, state}
  end

  defp seed({@type_in_sub_zone, @equal, _o, zone}, state) do
    set_field(state, :zone, zone, "WorldZone #{zone}")
  end

  defp seed({@type_in_sub_zone, @not_equal, _o, zone}, state) do
    if zone_inside?(state.zone, zone),
      do: {:cannot_plan, "must not be inside WorldZone #{zone} but the plan enters it"},
      else: {:ok, state}
  end

  defp seed({@type_other, _comparison, id, _value}, state), do: solve_entry(id, state)

  defp seed({@type_under_spell, _c, _o, _v}, _state),
    do: {:cannot_plan, "UnderSpell (15): an active aura has no client action"}

  defp seed({@type_public_event, _c, id, _v}, _state),
    do: {:cannot_plan, "public event #{id} (117) is not run by the sweep"}

  defp seed({@type_public_event_objective, _c, id, _v}, _state),
    do: {:cannot_plan, "public event objective #{id} (118) is not run by the sweep"}

  defp seed({@type_random_percent, _c, _o, value}, _state),
    do: {:cannot_plan, "RandomPercent (37, #{value}%) is server-side state"}

  defp seed({type, _c, _o, _v}, _state), do: {:cannot_plan, "prerequisite type #{type} has no client action"}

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
          raw == @completed -> {:cannot_plan, "quest #{q} is completed but must be state #{value}"}
          raw == @achieved and value == @accepted -> {:cannot_plan, "quest #{q} is achieved but must be accepted"}
          true -> {:ok, %{state | quests: Map.put(state.quests, q, value)}}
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
        if value == 0, do: {:ok, %{state | quests: Map.put(state.quests, q, @accepted)}}, else: {:ok, state}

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
    do: {:cannot_plan, "quest state #{q} with comparison #{comparison} value #{value} has no plan"}

  # A state different from `value` (the client's states: 0 absent, 1 accepted, 2 achieved, 3 completed).
  defp avoid_state(@accepted), do: @completed
  defp avoid_state(@achieved), do: @completed
  defp avoid_state(@completed), do: @accepted
  defp avoid_state(_), do: @accepted

  defp set_objective_complete(state, q, index) do
    state = ensure_active(state, q)
    progress = Map.get(state.objectives, q, %{})
    %{state | objectives: Map.put(state.objectives, q, Map.put(progress, index, max_progress(q, index)))}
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
          else: {:cannot_plan, "objective #{index} of quest #{q} cannot be under progress #{value}"}

      true ->
        {:cannot_plan, "objective progress comparison #{comparison} has no plan"}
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

  # -- a CharacterCreation pair --------------------------------------------------------------

  # A {race, class} the client offers for the faction (Veteran start, sex 0), narrowed by whatever
  # the prerequisites named; prefers Exile/Dominion Human Warrior when free.
  defp pick_character(state, faction_id) do
    pairs = creation_pairs(faction_id)

    candidates =
      for {race, class} <- pairs,
          (state.race == nil or state.race == race),
          (state.class == nil or state.class == class),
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
