defmodule BezgelorWorld.DayOne.TaxiPlanTest do
  @moduledoc """
  The day-one bot's flight choice (`BezgelorWorld.DayOne.Taxis.plan/6`, pure): a flight is taken when it
  saves time over walking, by the routes from a vendor's node to a node near the target, and never by a
  vendor out of reach or a route through a node that is not unlocked.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Taxis

  # Three nodes in a line, 2000 units apart; routes 1 -> 2 -> 3 (the flight is 2 x 2000 x 1.3 m at 30 m/s).
  @nodes [%{id: 1, position: {0.0, 0.0, 0.0}}, %{id: 2, position: {2000.0, 0.0, 0.0}}, %{id: 3, position: {4000.0, 0.0, 0.0}}]
  @routes [%{id: 10, from: 1, to: 2}, %{id: 11, from: 2, to: 3}]
  @vendors [%{node: 1, creature: 5, position: {5.0, 0.0, 0.0}}]

  test "flies the route to the node next to a far target when the flight is quicker than the walk" do
    from = {10.0, 0.0, 0.0}
    target = {4000.0, 0.0, 10.0}

    plan = Taxis.plan(@nodes, @routes, @vendors, from, target)

    assert plan.origin == 1
    assert plan.destination == 3
    assert plan.route_ids == [10, 11]
    assert plan.vendor_creature == 5
    assert plan.est_s < plan.direct_s
  end

  test "walks a short trip" do
    assert nil == Taxis.plan(@nodes, @routes, @vendors, {10.0, 0.0, 0.0}, {200.0, 0.0, 0.0})
  end

  test "does not fly from a vendor more than a walk away" do
    vendors = [%{node: 1, creature: 5, position: {1000.0, 0.0, 0.0}}]
    assert nil == Taxis.plan(@nodes, @routes, vendors, {10.0, 0.0, 0.0}, {4000.0, 0.0, 10.0})
  end

  test "uses only routes between unlocked nodes" do
    # Node 2 is not unlocked: nothing is reachable from node 1.
    nodes = [hd(@nodes), List.last(@nodes)]
    assert nil == Taxis.plan(nodes, @routes, @vendors, {10.0, 0.0, 0.0}, {4000.0, 0.0, 10.0})
  end

  test "a destination must be near the target" do
    # The only reachable node (2) is 500 units from the target: walking on from it is too far.
    assert nil == Taxis.plan(Enum.take(@nodes, 2), [hd(@routes)], @vendors, {10.0, 0.0, 0.0}, {2500.0, 0.0, 0.0})
  end

  test "decide/6 says why it walks" do
    from = {10.0, 0.0, 0.0}
    far = {4000.0, 0.0, 10.0}

    assert {:walk, :no_unlocked_nodes, _} = Taxis.decide([], @routes, @vendors, from, far)

    assert {:walk, :no_vendor_in_reach, _} =
             Taxis.decide(@nodes, @routes, [%{node: 1, creature: 5, position: {1000.0, 0.0, 0.0}}], from, far)

    assert {:walk, :no_route, _} = Taxis.decide(@nodes, [], @vendors, from, far)

    assert {:walk, :no_node_near_target, %{reachable: 1}} =
             Taxis.decide(Enum.take(@nodes, 2), [hd(@routes)], @vendors, from, {2500.0, 0.0, 0.0})

    # Node 2 is 300 units on: a 390 m flight (13 s, with the 12 s overhead) saves about 5 s over the walk.
    short_nodes = [%{id: 1, position: {0.0, 0.0, 0.0}}, %{id: 2, position: {300.0, 0.0, 0.0}}]
    near = {305.0, 0.0, 0.0}
    assert {:walk, :margin, %{est_s: _, direct_s: _}} = Taxis.decide(short_nodes, [hd(@routes)], @vendors, from, near)

    assert {:flight, %{destination: 3}} = Taxis.decide(@nodes, @routes, @vendors, from, far)
  end

  test "routes are followed in one direction only" do
    # Routes 2 -> 1 and 3 -> 2 lead back from a vendor at node 1: none is used from there.
    routes = [%{id: 20, from: 2, to: 1}, %{id: 21, from: 3, to: 2}]
    assert nil == Taxis.plan(@nodes, routes, @vendors, {10.0, 0.0, 0.0}, {4000.0, 0.0, 10.0})
  end
end
