defmodule BezgelorWorld.Tutorial.NpeLandingTest do
  @moduledoc """
  Where the New Player Experience puts a player after the hoverboard course,
  and where a death there wakes them. Owner report: an Exile finishing the
  hoverboard course was dropped among the combat simulation's Virtual Battle
  Beasts, killed at once, and the Holo-Crypt then sent them back to the cryo
  start of Rider's Reef.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.{Faction, HoloCrypt, Tutorial}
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

    # The Exile arrival: the spot the owner named (bez-shn8), facing Dorian (not the retail camera spot, 51615).
    assert exile.position == {-173.1, -879.5, 263.1}
  end

  # Every creature of the world as the retail capture placed it: {creature_id, faction, position}.
  defp captured(creature_ids) do
    {:ok, %{creature_spawns: spawns}} = BezgelorData.Store.get_creature_spawns(3460)

    for s <- spawns, s.creature_id in creature_ids do
      {s.creature_id, s.faction2, List.to_tuple(Enum.map(s.position, &(&1 / 1)))}
    end
  end

  defp dist({ax, ay, az}, {bx, by, bz}),
    do: :math.sqrt((ax - bx) ** 2 + (ay - by) ** 2 + (az - bz) ** 2)

  # What the creature server uses: the player view range (Zone.Instance) and the aggro range
  # plus the hit radii and margin (Zone.CreatureCombat), 15 + 2 + the two radii, with room to spare.
  @view_range 200.0
  @aggro_reach 25.0
  @dorian 73_491
  # Every creature of the lane that fights: beasts, mines (3), turrets, fire and mortar hazards.
  # Not the Target Dummies (75108): their faction 1277 is neutral to an Exile, and four stand
  # 19-23 m from the owner's arrival spot without ever aggroing.
  @fighters [73_464, 73_463, 73_667, 73_668, 73_494, 75_094, 75_096]

  test "the Exile arrival sees its own lane's hostile creatures and Dorian, and none can aggro it", %{spec: spec} do
    landing = combat_landing(spec, @exile)

    # Only the Exile lane's creatures (the Dominion lane is at x > -30, 150 m away).
    in_lane = fn {_, _, {x, _, _}} -> x < -70.0 end

    # The lane's captured Dorian is past the view range of the owner's spot (bez-rp7a), so the
    # spec stands another for the Exile beside the arrival.
    assert [_] = Enum.filter(captured([@dorian]), in_lane)

    dorian =
      for s <- spec.spawns, s.creature_id == @dorian, s.faction == "exile", do: s.position

    assert [dorian_at] = dorian

    beasts = Enum.filter(captured([73_464]), in_lane)

    hostile =
      for {_, faction, _} = b <- beasts,
          Faction.disposition(faction, @exile.faction) == :hostile,
          do: b

    assert length(hostile) >= 20, "the Exile lane has its hostile beasts"

    # In view: Dorian and a beast at least (the client is sent what is within the view range).
    assert dist(landing.position, dorian_at) <= @view_range
    assert Enum.any?(hostile, fn {_, _, at} -> dist(landing.position, at) <= @view_range end)

    # Nothing that fights stands within its aggro reach.
    nearest =
      @fighters
      |> captured()
      |> Enum.filter(in_lane)
      |> Enum.map(fn {_, _, at} -> dist(landing.position, at) end)
      |> Enum.min()

    assert nearest > @aggro_reach, "a fighter stands #{Float.round(nearest, 1)} units away"

    # It faces Dorian (the client's yaw is atan2(-dx, -dz)).
    {dx, _, dz} = dorian_at
    {x, _, z} = landing.position
    {yaw, _, _} = landing.rotation
    want = :math.atan2(-(dx - x), -(dz - z))
    # (compared on the circle: due south is +pi or -pi)
    turn = :math.fmod(abs(yaw - want), 2 * :math.pi())
    assert min(turn, 2 * :math.pi() - turn) < 0.05
  end

  test "the Exile arrival stands on the landing pad, 2 m above the terrain under it", %{spec: spec} do
    # The pad is an object on the terrain: the owner's retest (bez-shn8) put the character inside
    # it at the terrain height and on it at the height he stood (-879.5).
    {_, y, _} = position = combat_landing(spec, @exile).position
    {x, _, z} = position

    case BezgelorData.Terrain.height("NewPlayerExperience", x, z) do
      nil -> :ok
      ground -> assert_in_delta y - ground, 2.0, 0.5
    end
  end

  test "the Dominion arrival has Artemis Zin a few steps ahead, in view and facing it", %{spec: spec} do
    # The retail Artemis of the lane stands 338 m from the arrival, past the client's 200 m view range, so
    # no Dominion character saw her and "Accept the Quest from Artemis Zin" could not start.
    landing = combat_landing(spec, @dominion)

    near =
      for s <- spec.spawns,
          s.creature_id == 74_861,
          s.faction in ["dominion", "both"],
          dist(landing.position, s.position) < @view_range,
          do: s

    assert [artemis] = near
    d = dist(landing.position, artemis.position)

    # Past the talk range (she is not met on arrival), but a few steps away.
    assert d > Tutorial.talk_range() and d < 20.0

    # She faces the arrival (the client's yaw is atan2(-dx, -dz); the loaded spec holds radians).
    {ax, _, az} = artemis.position
    {px, _, pz} = landing.position
    want = :math.atan2(-(px - ax), -(pz - az))
    yaw = artemis.yaw
    turn = :math.fmod(abs(yaw - want), 2 * :math.pi())
    assert min(turn, 2 * :math.pi() - turn) < 0.05

    # The landing itself is unchanged.
    assert landing.position == {25.59, -877.18, 228.47}
  end

  test "the Dominion lane's beasts stand on the terrain, none below it", %{spec: spec} do
    # The anchor's flat height put some of the 16 Dagun up to 5 m underground: a player was attacked from
    # below the ground until the creature moved and took the terrain's height (owner report, Dominion lane).
    daguns = for s <- spec.spawns, s.creature_id == 73_465, s.faction in ["dominion", "both"], do: s
    assert length(daguns) == 16

    for %{position: {x, y, z}} = s <- daguns do
      case BezgelorData.Terrain.height("NewPlayerExperience", x, z) do
        nil -> :ok
        ground -> assert_in_delta y, ground, 0.5, "#{inspect(s.id)} stands #{Float.round(y - ground, 2)} m off the ground"
      end
    end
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
