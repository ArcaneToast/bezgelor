defmodule BezgelorWorld.Semantics.GeneralisationTest do
  @moduledoc """
  The semantic registry's generalisation test (docs/design/semantic-registry.md):
  can the implementation handle data rows it was never explicitly shown?

  Every QuestObjective row and every Prerequisite condition is run through our
  implementation, without a zone or a player:

    * a quest objective is *handled generically* when one of our generic routes
      could complete it: an event `BezgelorWorld.Quest.ObjectiveRules.matches?/3`
      accepts for `data` or a member of its TargetGroups, a map marker that
      exists, a reputation threshold, a public event (run, stood in or paired),
      the item / quest / zone / spell / schematic hooks with an existing target,
      a QuestAdvanceObjective spell effect that names it, or the
      undriven-hidden rule;
    * a prerequisite condition is handled when
      `BezgelorWorld.Spell.Prerequisite.trace/2` evaluates it to true or false
      for a unit that carries every key the evaluator reads (not `:unhandled`).

  The counts are the registry's coverage (`apps/bezgelor_data/priv/semantics/coverage.json`).
  The test fails when the computed numbers differ from the committed file
  (regenerate with `SEMANTICS_WRITE=1 mix test test/semantics/generalisation_test.exs`,
  then `python3 -I tools/semantics/report.py`), and when a row of a type the
  registry calls established or probable raises.
  """
  use ExUnit.Case, async: false

  alias BezgelorData.Store
  alias BezgelorWorld.Quest.{Info, ObjectiveRules, QuestLog, Relations}
  alias BezgelorWorld.Spell.{Caster, EffectCoverage, Prerequisite}

  @semantics Path.expand("../../../bezgelor_data/priv/semantics", __DIR__)
  @coverage Path.join(@semantics, "coverage.json")
  @sample 25

  # QuestObjectiveType values with a non-event route (see the moduledoc).
  @collect [4, 38]
  @complete_quest 24
  @enter_zone 17
  @spell_success [11, 13, 35, 36]
  @craft_schematic 33
  @learn_tradeskill 37
  @complete_event 25
  @effect_quest_advance_objective 0x2A

  setup_all do
    Relations.warm()
    :ok
  end

  defp registry(name), do: @semantics |> Path.join(name) |> File.read!() |> Jason.decode!()

  # -- quest objectives ----------------------------------------------------------

  defp objectives do
    # Through the quests that hold them (Info adds the reputation faction); rows
    # no quest holds are built the same way without it.
    by_quest =
      for quest <- Store.list(:quests), {:ok, info} <- [Info.get(quest.id)], o <- info.objectives, into: %{}, do: {o.id, o}

    for row <- Store.list(:quest_objectives) do
      Map.get_lazy(by_quest, row.id, fn ->
        %{
          id: row.id,
          type: Map.get(row, :type, 0),
          data: Map.get(row, :data, 0),
          count: Map.get(row, :count, 0),
          flags: Map.get(row, :flags, 0),
          target_group: Map.get(row, :targetGroupIdRewardPane, 0),
          locations:
            for(i <- 0..3, l = Map.get(row, :"worldLocationsIdIndicator0#{i}", 0), l != 0, do: l)
        }
      end)
    end
  end

  defp group_members do
    for creature <- Store.list(:creatures_full),
        id = Map.get(creature, :ID) || Map.get(creature, :id),
        group <- Relations.target_groups(id),
        reduce: %{} do
      acc -> Map.update(acc, group, [id], &[id | &1])
    end
  end

  defp advanced_by_spell_effects do
    for e <- Store.list(:spell4_effects),
        Map.get(e, :effectType) == @effect_quest_advance_objective,
        o = Map.get(e, :dataBits00, 0),
        o != 0,
        into: MapSet.new(),
        do: o
  end

  defp exists?(table, id), do: id != 0 and match?({:ok, _}, Store.get(table, id))

  defp route(o, ctx) do
    cond do
      Info.undriven?(o) ->
        :undriven

      MapSet.member?(ctx.effects, o.id) ->
        :spell_effect

      ObjectiveRules.reputation_objective?(o) ->
        :reputation

      o.type == @complete_event and
          (Map.has_key?(ctx.events, o.data) or ObjectiveRules.event_stand_in?(o) or ObjectiveRules.paired_event?(o)) ->
        :public_event

      ObjectiveRules.location_objective?(o) and Enum.any?(o.locations, &exists?(:world_locations, &1)) ->
        :location

      o.type in @collect ->
        if (item = Info.collect_item(o)) && exists?(:items, item), do: :item

      o.type == @complete_quest ->
        if exists?(:quests, o.data), do: :quest

      o.type == @enter_zone ->
        if exists?(:zones, o.data), do: :zone

      o.type in @spell_success ->
        if exists?(:spells, o.data), do: :spell

      o.type == @craft_schematic ->
        if BezgelorData.Tradeskills.schematic(o.data), do: :craft

      o.type == @learn_tradeskill ->
        :learn

      true ->
        event_route(o, ctx)
    end
  end

  defp event_route(o, ctx) do
    candidates =
      ([o.data] ++ Map.get(ctx.members, o.data, []) ++ Map.get(ctx.members, Map.get(o, :target_group, 0), []))
      |> Enum.reject(&(&1 == 0))
      |> Enum.uniq()

    if Enum.any?(candidates, fn c ->
         groups = Relations.target_groups(c)
         Enum.any?([:kill, :activate, :interact], &ObjectiveRules.matches?(o, {&1, c}, groups))
       end),
       do: :event
  end

  defp objective_coverage do
    ctx = %{
      members: group_members(),
      effects: advanced_by_spell_effects(),
      events: BezgelorWorld.PublicEvent.Definitions.all()
    }

    objectives()
    |> Enum.group_by(& &1.type)
    |> Map.new(fn {type, rows} ->
      results =
        for o <- rows do
          try do
            {o.id, route(o, ctx)}
          rescue
            e -> {o.id, {:error, Exception.message(e)}}
          end
        end

      {Integer.to_string(type), summarise(results)}
    end)
  end

  defp summarise(results) do
    errors = for {id, {:error, msg}} <- results, do: %{"id" => id, "error" => msg}
    unhandled = for({id, nil} <- results, do: id) |> Enum.sort()

    routes =
      results
      |> Enum.flat_map(fn
        {_id, r} when is_atom(r) and not is_nil(r) -> [Atom.to_string(r)]
        _ -> []
      end)
      |> Enum.frequencies()

    %{
      "rows" => length(results),
      "handled" => Enum.sum(Map.values(routes)),
      "routes" => routes,
      "unhandled_count" => length(unhandled),
      "unhandled_sample" => Enum.take(unhandled, @sample),
      "errors" => errors
    }
  end

  # -- prerequisites --------------------------------------------------------------

  # A unit with every key the evaluator reads.
  defp full_unit do
    %{
      level: 20,
      race: 1,
      class: 1,
      faction: 167,
      path: 0,
      world_id: 426,
      quests: QuestLog.new(),
      achievements: [],
      titles: [],
      abilities: [],
      action_set: [],
      auras: [],
      amps: [],
      vitals: %{},
      tradeskills: %{},
      in_combat?: false,
      stealthed?: false,
      creature_difficulty: nil,
      item: %{family_id: 0, category_id: 0, power_level: 0}
    }
  end

  defp prerequisite_coverage do
    unit = full_unit()

    Store.list(:prerequisites)
    |> Enum.flat_map(fn row ->
      try do
        case Prerequisite.trace(row.id, unit) do
          {:ok, _flags, conditions} ->
            for {{type, _cmp, _obj, _val}, result} <- conditions,
                do: {type, {row.id, if(result == :unhandled, do: nil, else: :evaluated)}}

          :error ->
            []
        end
      rescue
        e ->
          for i <- 0..2, t = Map.get(row, :"prerequisiteTypeId#{i}", 0), t != 0,
              do: {t, {row.id, {:error, Exception.message(e)}}}
      end
    end)
    |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
    |> Map.new(fn {type, results} -> {Integer.to_string(type), summarise(results)} end)
  end

  # -- spell effects --------------------------------------------------------------

  @caster_guid 1
  @hostile_faction 171

  defp spell_unit(guid, type, faction, extra \\ %{}) do
    Map.merge(
      full_unit(),
      %{
        guid: guid,
        type: type,
        entity_type: if(type == :player, do: 20, else: 0),
        position: {0.0, 0.0, 0.0},
        rotation: {0.0, 0.0, 0.0},
        hit_radius: 1.0,
        faction: faction,
        level: 50,
        health: 20_000,
        max_health: 25_000,
        shield: 1_000,
        max_shield: 2_000,
        properties: %{35 => 2_000.0, 36 => 2_000.0},
        alive?: true,
        cc_states: [],
        spells: %{}
      }
    )
    |> Map.merge(extra)
  end

  # The caster (target flag 0x01), the primary target (0x02) and a unit in a
  # telegraph (0x04): hostile creatures, then friendly players.
  defp scenarios do
    caster = spell_unit(@caster_guid, :player, 166)

    for {primary, other} <- [
          {spell_unit(2, :creature, @hostile_faction), spell_unit(3, :creature, @hostile_faction)},
          {spell_unit(4, :player, 166, %{health: 10_000}), spell_unit(5, :player, 166, %{health: 10_000})}
        ] do
      {caster, [%{flags: 0x01, unit: caster, effects: []}, %{flags: 0x02, unit: primary, effects: []}, %{flags: 0x04, unit: other, effects: []}]}
    end
  end

  defp spell_effect_route(effect, scenarios, world) do
    spell4 =
      case Store.get(:spells, Map.get(effect, :spellId, 0)) do
        {:ok, s} -> s
        :error -> %{id: Map.get(effect, :spellId, 0), duration: 0}
      end

    routes =
      for {caster, targets} <- scenarios do
        # RapidTransport travels to the cast's TaxiNode (node 1 here).
        {after_targets, actions, proxies} =
          Caster.run_effect(effect, spell4, caster, {targets, [], []}, world, %{taxi_node: 1})

        cond do
          actions != [] -> :action
          proxies != [] -> :proxy
          after_targets != targets -> :listed
          true -> nil
        end
      end

    Enum.find(routes, & &1) ||
      if EffectCoverage.outcome(effect) != :unhandled and gated?(effect), do: :gated
  end

  # A caster, target or proxy prerequisite our synthetic units don't meet:
  # the route exists, the row's own gate stopped it.
  defp gated?(effect) do
    Map.get(effect, :prerequisiteIdCasterApply, 0) != 0 or Map.get(effect, :prerequisiteIdTargetApply, 0) != 0 or
      (Map.get(effect, :effectType) == 0x1A and Map.get(effect, :dataBits06, 0) != 0)
  end

  defp spell_effect_coverage do
    scenarios = scenarios()
    world = %{effect_id: fn -> 1 end, random: fn low, _high -> low end}

    Store.list(:spell4_effects)
    |> Enum.group_by(&Map.get(&1, :effectType, 0))
    |> Map.new(fn {type, rows} ->
      results =
        for e <- rows do
          try do
            {e.id, spell_effect_route(e, scenarios, world)}
          rescue
            ex -> {e.id, {:error, Exception.message(ex)}}
          end
        end

      static = Enum.count(rows, &(EffectCoverage.outcome(&1) != :unhandled))
      {Integer.to_string(type), Map.put(summarise(results), "static_handled", static)}
    end)
  end

  # -- the test -------------------------------------------------------------------------

  defp ordered(%{} = map),
    do: map |> Enum.sort_by(&elem(&1, 0)) |> Enum.map(fn {k, v} -> {k, ordered(v)} end) |> Jason.OrderedObject.new()

  defp ordered(list) when is_list(list), do: Enum.map(list, &ordered/1)
  defp ordered(other), do: other

  test "every data row runs through our implementation; coverage.json is current" do
    computed = %{
      "_comment" =>
        "Generated by apps/bezgelor_world/test/semantics/generalisation_test.exs (SEMANTICS_WRITE=1); read by tools/semantics/report.py. Do not edit.",
      "quest_objectives" => objective_coverage(),
      "prerequisites" => prerequisite_coverage(),
      "spell_effects" => spell_effect_coverage()
    }

    # No row of a type the registry calls established or probable may raise.
    for {subsystem, file} <- [
          {"quest_objectives", "quest_objectives.json"},
          {"prerequisites", "prerequisites.json"},
          {"spell_effects", "spell_effects.json"}
        ],
        {type, entry} <- registry(file)["values"],
        entry["status"] in ["established", "probable"],
        cov = get_in(computed, [subsystem, type]) do
      assert cov["errors"] == [], "#{subsystem} type #{type}: rows raise: #{inspect(Enum.take(cov["errors"], 3))}"
    end

    json = Jason.encode!(ordered(computed), pretty: true) <> "\n"

    if System.get_env("SEMANTICS_WRITE") == "1" do
      File.write!(@coverage, json)
    else
      committed = if File.exists?(@coverage), do: Jason.decode!(File.read!(@coverage)), else: %{}

      assert committed == Jason.decode!(json),
             "apps/bezgelor_data/priv/semantics/coverage.json is stale: run " <>
               "`SEMANTICS_WRITE=1 mix test test/semantics/generalisation_test.exs` in apps/bezgelor_world, " <>
               "then `python3 -I tools/semantics/report.py`"
    end
  end
end
