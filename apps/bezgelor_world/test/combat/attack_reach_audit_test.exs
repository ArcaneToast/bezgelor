defmodule BezgelorWorld.Combat.AttackReachAuditTest do
  @moduledoc """
  No creature of the first release's levels (1-15) can attack a player from farther than
  the player's client is shown it (owner reports 36, 37 and 51, "something invisible is
  hitting me"; `BezgelorWorld.Sight`).

  A client is sent a creature within the view range (`BezgelorProtocol.CreatureView`,
  200 units). A creature's farthest attack is the most of: its auto-attacks' reach and its
  encounter abilities' (Spell4 range or telegraph reach, `Script.EncounterSpec.cast_range/1`),
  its aggro range (15 units, or its encounter's), plus its hit radius, a player's (1) and the
  margin `Sight` allows a targeted hit (3). Every spawned creature of levels 1-15, captured,
  designed or in an instance of those levels, and every encounter of those instances, is
  held to the view range. (A zone's own Elixir scripts are not data and are not read here;
  `Sight` holds them at runtime.)
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.{DesignedSpawns, Sight}
  alias BezgelorWorld.Script.EncounterSpec
  alias BezgelorWorld.Zone.CreatureCombat

  @levels 1..15
  @level_stat 10
  @aggro_range 15.0
  @player_hit_radius 1.0

  test "no creature of levels 1-15 attacks from beyond the view range" do
    encounters = encounters_by_creature()
    view = Sight.view_range()

    reaches =
      (spawned_creature_ids() ++ Map.keys(encounters))
      |> Enum.uniq()
      |> Enum.map(&{&1, farthest_attack(&1, Map.get(encounters, &1, []))})

    flagged =
      for {id, {reach, why}} <- reaches, reach > view, do: {id, Float.round(reach, 1), why}

    assert length(reaches) > 1_000, "only #{length(reaches)} creatures audited"

    assert flagged == [],
           "#{length(flagged)} of #{length(reaches)} creatures attack from beyond the #{view} unit view range " <>
             "({creature, reach, from}): #{inspect(Enum.take(Enum.sort_by(flagged, &(-elem(&1, 1))), 40))}"
  end

  test "the Dominion lane's Daguns and Sim-Turrets reach well inside the view range" do
    encounters = encounters_by_creature()
    # The Dagun swings at 5 m (Spell4 372, 1616); the Sim-Turret's Charging line is 30 m.
    assert {reach, _} = farthest_attack(73_465, Map.get(encounters, 73_465, []))
    assert_in_delta reach, @aggro_range + 2.0 + @player_hit_radius + Sight.reach_margin(), 0.01
    assert {reach, _} = farthest_attack(74_862, Map.get(encounters, 74_862, []))
    assert_in_delta reach, 30.0 + 1.0 + @player_hit_radius + Sight.reach_margin(), 0.01
  end

  # The farthest the creature attacks from, and what sets it.
  defp farthest_attack(creature_id, specs) do
    attacks = CreatureCombat.auto_attacks(creature_id)

    auto =
      EncounterSpec.cast_range(%{abilities: Enum.map(attacks, &%{spell4_id: &1, hazard: nil})})

    candidates =
      [{auto, {:auto_attack, attacks}}, {@aggro_range, :aggro}] ++
        Enum.flat_map(specs, fn {source, spec} ->
          [
            {EncounterSpec.cast_range(spec), {:encounter, source}},
            {spec.aggro_range || 0.0, {:encounter_aggro, source}}
          ]
        end)

    {reach, why} = Enum.max_by(candidates, &elem(&1, 0))
    {reach / 1 + hit_radius(creature_id) + @player_hit_radius + Sight.reach_margin(), why}
  end

  defp hit_radius(creature_id) do
    with {:ok, %{model_info_id: model}} when is_integer(model) and model > 0 <-
           Store.get(:creatures, creature_id),
         r when is_float(r) <- Store.get_model_hit_radius(model) do
      r
    else
      _ -> 1.0
    end
  end

  # Creature ids spawned at levels 1-15: captured and designed spawns (the captured Level
  # stat, else the Creature2 row's levels), and the spawns of instances of those levels.
  defp spawned_creature_ids do
    world =
      for spawn <-
            Enum.flat_map(Store.get_all_spawn_zones(), &Map.get(&1, :creature_spawns, [])) ++
              Enum.concat(Map.values(DesignedSpawns.all())),
          creature_id = Map.get(spawn, :creature_id),
          is_integer(creature_id),
          Enum.any?(levels(creature_id, spawn), &(&1 in @levels)),
          do: creature_id

    instanced =
      for instance <- low_instances(),
          spawn <- List.wrap(instance["spawns"]),
          {_difficulty, creature_id} <- Map.to_list(spawn["creature_id"] || %{}),
          is_integer(creature_id),
          do: creature_id

    Enum.uniq(world ++ instanced)
  end

  # Encounter specs of instances of levels 1-15, by creature id.
  defp encounters_by_creature do
    files =
      MapSet.new(
        low_instances(),
        &(BezgelorData.Instances.source_file(&1["slug"]) || "#{&1["slug"]}.json")
      )

    for {source, spec} <- EncounterSpec.load_instance_encounters(),
        MapSet.member?(files, source |> String.split("#") |> hd()) do
      {spec.creature_id, {source, spec}}
    end
    |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
  end

  defp low_instances do
    for instance <- BezgelorData.Instances.all(),
        min = get_in(instance, ["level", "min"]),
        is_integer(min) and min <= 15,
        do: instance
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
end
