defmodule BezgelorWorld.Quest.EscortRoutesTest do
  @moduledoc """
  bez-yvb, the data: every escort and tour objective of the 1-15 quests resolves to a route, a client
  Spline2 (derived) or a designed line (a guess) for a unit that walks, the quest vehicle's route for a
  ride (`priv/data/escort_routes.json`, `tools/escort_routes/generate.py`, `BezgelorWorld.Escorts`).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.{Names, Store}
  alias BezgelorWorld.{Escorts, VehicleRoutes}
  alias BezgelorWorld.Quest.{Info, QuestLog}
  alias BezgelorWorld.Zone.VehicleSeats

  @objective_keys [
    :objective0,
    :objective01,
    :objective02,
    :objective03,
    :objective04,
    :objective05
  ]

  test "every escort, watch and ride resolves to a route" do
    records = Store.escort_routes()
    assert length(records) >= 20

    for %{objective_id: id, quest_id: quest_id, kind: kind, provenance: provenance} = record <-
          records do
      assert {:ok, %{objectives: objectives}} = Info.get(quest_id)
      assert Enum.any?(objectives, &(&1.id == id)), "#{id} is an objective of #{quest_id}"
      assert provenance in ["derived", "guess"], "#{id}: #{provenance}"
      assert is_binary(record.basis) and record.basis != ""

      case kind do
        "ride" ->
          vehicle = record.vehicle_creature_id

          assert {:ok, %{at: [x, y, z], world_id: world_id} = route} =
                   Store.get_vehicle_route(vehicle)

          %{unit_vehicle_id: vehicle_id} = VehicleSeats.vehicle(vehicle)
          unit = %{position: {x, y, z}, rotation: nil, display_info: 0, faction: 0}

          assert %{splines: [_ | _]} = VehicleRoutes.flight(world_id, vehicle, vehicle_id, unit),
                 "#{id}: ride on #{vehicle}"

          assert provenance == route.provenance

        kind when kind in ["escort", "watch"] ->
          assert {:ok, route} = Escorts.route(id),
                 "#{id} (#{quest_id}) has no route: #{record.basis}"

          assert length(route.points) >= 2
          assert route.speed > 0
          assert {:ok, _} = Store.get_creature_full(route.creature_id)
          assert Escorts.escort?(id)
          # A client spline is derived; a designed line is a guess, and says so.
          if record[:spline_ids],
            do: assert(provenance == "derived"),
            else: assert(provenance == "guess")
      end
    end
  end

  test "the quests of bez-yvb: 6878, 5101 and 4762 walk a client spline, the tours of 9898 and 9902 ride theirs" do
    kinds =
      Map.new(
        Store.escort_routes(),
        &{&1.objective_id, {&1.kind, &1[:spline_ids], &1[:vehicle_creature_id]}}
      )

    assert kinds[12_598] == {"escort", [9681], nil}
    assert kinds[7305] == {"escort", [5447], nil}
    assert kinds[7116] == {"watch", [5038], nil}
    assert kinds[18_896] == {"ride", nil, 69_653}
    assert kinds[18_913] == {"ride", nil, 69_791}
  end

  test "a tour is done when the ride ends, not by using the Grinder or one of the tour's sights" do
    {:ok, %{objectives: [hop_on, tour]}} = Info.get(9898)

    for creature_id <- [69_653, 69_710, 69_717] do
      groups = BezgelorWorld.Quest.Relations.target_groups(creature_id)

      for kind <- [:activate, :interact, :kill],
          do:
            refute(BezgelorWorld.Quest.ObjectiveRules.matches?(tour, {kind, creature_id}, groups))
    end

    # Boarding the Grinder (an activation of it) still counts the hop on.
    assert BezgelorWorld.Quest.ObjectiveRules.matches?(
             hop_on,
             {:activate, 69_653},
             BezgelorWorld.Quest.Relations.target_groups(69_653)
           )

    assert Escorts.on_arrival?(tour.id) and not Escorts.on_arrival?(hop_on.id)
  end

  test "the unit is the NPC's copy the player's quest state shows" do
    # "Touring Woodhaven" (9087): the giver's Rogum (53147) is hidden from a player on the tour
    # (visibility prerequisite 36825), his "Escort Target" copy (53295, 36826) is the one shown.
    {:ok, route} = Escorts.route(16_462)
    assert Escorts.creatures(route) == [53_147, 53_295]

    log =
      QuestLog.new([%{id: 9087, state: 1, flags: 0, objectives: [0, 0, 0, 0, 0, 0], reset: nil}])

    assert Escorts.walker(route, log) == 53_295

    # A unit with no gate walks as it is: the Exile Tank's "Personal" unit (5101).
    {:ok, tank} = Escorts.route(7305)

    assert Escorts.walker(
             tank,
             QuestLog.new([%{id: 5101, state: 1, flags: 0, objectives: [1, 1, 0], reset: nil}])
           ) == 20_035
  end

  test "no 1-15 objective that says to escort someone, or to take a tour, is left without a route" do
    covered = MapSet.new(Store.escort_routes(), & &1.objective_id)

    boarding =
      for creature_id <- Enum.map(Store.list(:vehicle_routes), & &1.creature_id),
          {:ok, %{objective_id: id}} <- [Store.get_vehicle_route(creature_id)],
          into: MapSet.new(),
          do: id

    said =
      for quest <- Store.list(:quests),
          (quest[:conLevel] || 0) in 1..15,
          key <- @objective_keys,
          id = quest[key] || 0,
          id != 0,
          {:ok, o} <- [Store.get_quest_objective(id)],
          # ActivateEntity and SucceedCSI: the shapes an escort comes in (the others are done by
          # arriving, talking or killing).
          o.type in [5, 12],
          text = "#{Names.text(o[:localizedTextIdFull])} #{Names.text(o[:localizedTextIdShort])}",
          Regex.match?(~r/\bescort (the )?\$|\btake the \w+ tour\b/i, text),
          not MapSet.member?(boarding, id),
          do: {quest[:ID] || quest[:id], id, String.slice(text, 0, 80)}

    # Calidor, the Exile Tank, the Pack Kurg, Myyn Longweed, the six city tours.
    assert MapSet.subset?(
             MapSet.new([
               12_598,
               7305,
               6604,
               15_832,
               18_896,
               18_898,
               18_900,
               18_913,
               18_915,
               18_917
             ]),
             MapSet.new(said, &elem(&1, 1))
           )

    assert Enum.reject(said, &MapSet.member?(covered, elem(&1, 1))) == []
  end
end
