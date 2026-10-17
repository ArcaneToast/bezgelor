defmodule BezgelorWorld.Tutorial.NpeLandingTest do
  @moduledoc """
  Where the New Player Experience puts a player after the hoverboard course,
  and where a death there wakes them. Owner report: an Exile finishing the
  hoverboard course was dropped among the combat simulation's Virtual Battle
  Beasts, killed at once, and the Holo-Crypt then sent them back to the cryo
  start of Rider's Reef.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.{HoloCrypt, Tutorial}
  alias BezgelorWorld.Quest.Info

  @exile %{guid: 7, name: "Ex", faction: 167, position: {0.0, 0.0, 0.0}}
  @dominion %{guid: 8, name: "Dom", faction: 166, position: {0.0, 0.0, 0.0}}
  # Kill objectives (QuestObjectiveType 2).
  @kill 2
  # The creature aggro range plus the hit radius and margin (Zone.CreatureCombat).
  @clear 20.0

  setup_all do
    {:ok, spec: Tutorial.spec(3460), doc: BezgelorData.Instances.for_world(3460)}
  end

  # The player's teleport when "Navigating Nexus" (part two) completes at the Combat Projector.
  defp combat_landing(spec, player) do
    side = spec.factions[Tutorial.faction_key(player.faction)]
    navigate_2 = side.quests.navigate_2

    actions =
      Tutorial.quest_changed(spec, player, navigate_2, 3, fn id ->
        if id == navigate_2, do: {3, []}
      end)

    [location] = for {:teleport, guid, location} <- actions, guid == player.guid, do: location
    location
  end

  # The faction's Face of the Enemy kill objectives: their creatures and marker areas.
  defp kill_objectives(spec, player) do
    {:ok, info} = Info.get(spec.factions[Tutorial.faction_key(player.faction)].quests.combat)
    for o <- info.objectives, o.type == @kill, do: o
  end

  defp marker(objective) do
    {:ok, wl} = BezgelorData.Store.get_world_location(hd(objective.locations))
    {wl.position0 / 1, wl.position1 / 1, wl.position2 / 1}
  end

  # Where the lane's targets stand: the retail capture (Exile lane) and the map script's spawns (Dominion lane).
  defp target_positions(spec, player, creature_ids) do
    key = Tutorial.faction_key(player.faction)

    captured =
      case BezgelorData.Store.get_creature_spawns(3460) do
        {:ok, %{creature_spawns: spawns}} ->
          for s <- spawns,
              s.creature_id in creature_ids,
              do: List.to_tuple(Enum.map(s.position, &(&1 / 1)))

        _ ->
          []
      end

    scripted =
      for s <- spec.spawns,
          s.creature_id in creature_ids,
          s.faction in ["both", key],
          do: s.position

    captured ++ scripted
  end

  defp flat({ax, _, az}, {bx, _, bz}),
    do: :math.sqrt((ax - bx) * (ax - bx) + (az - bz) * (az - bz))

  test "an Exile and a Dominion player finishing the hoverboard course land in their own lane, clear of its targets",
       %{spec: spec} do
    landings =
      for player <- [@exile, @dominion] do
        landing = combat_landing(spec, player)
        assert landing.world_id == 3460 and landing.zone_id == 5967
        objectives = kill_objectives(spec, player)
        assert objectives != []

        targets = target_positions(spec, player, Enum.map(objectives, & &1.data))
        assert targets != [], "no spawns of #{inspect(Enum.map(objectives, & &1.data))}"
        nearest = targets |> Enum.map(&flat(&1, landing.position)) |> Enum.min()

        assert nearest > @clear,
               "#{player.name} lands #{Float.round(nearest, 1)} units from a target"

        {player, landing, marker(hd(objectives))}
      end

    [{_, exile, exile_area}, {_, dominion, dominion_area}] = landings

    # Each lands nearer its own lane's kill area than the other faction's.
    assert flat(exile.position, exile_area) < flat(exile.position, dominion_area)
    assert flat(dominion.position, dominion_area) < flat(dominion.position, exile_area)

    # The Exile arrival is the retail combat intro's player position (WorldLocation2 51615).
    assert exile.position == {-50.53, -861.4, 307.81}
  end

  test "a death in the combat lane wakes at the faction's lane arrival, not the cryo start", %{
    spec: spec,
    doc: doc
  } do
    start = BezgelorData.Instances.start(doc).position

    for player <- [@exile, @dominion] do
      landing = combat_landing(spec, player)
      fell = marker(hd(kill_objectives(spec, player)))
      ctx = %{world_id: 3460, position: fell, faction_id: player.faction, instance: doc}

      assert {:ok, wake, _label} = HoloCrypt.instance(ctx, fn _ -> false end)
      assert wake.position == landing.position
      assert wake.zone_id == 5967
      refute wake.position == start
    end

    # In Rider's Reef the cryo start stays the place.
    ctx = %{world_id: 3460, position: start, faction_id: 167, instance: doc}
    assert {:ok, %{position: ^start}, _} = HoloCrypt.instance(ctx, fn _ -> false end)
  end

  test "the other faction's lane and docking bay are never a Holo-Crypt", %{spec: spec, doc: doc} do
    for {player, other} <- [{@exile, @dominion}, {@dominion, @exile}] do
      other_landing = combat_landing(spec, other)

      ctx = %{
        world_id: 3460,
        position: other_landing.position,
        faction_id: player.faction,
        instance: doc
      }

      places =
        for {_p, location, _} <- HoloCrypt.tutorial_arrivals(doc, ctx), do: location.position

      refute other_landing.position in places
      assert combat_landing(spec, player).position in places

      other_docking =
        spec.locations[spec.factions[Tutorial.faction_key(other.faction)].docking_location].position

      refute other_docking in places
    end
  end
end
