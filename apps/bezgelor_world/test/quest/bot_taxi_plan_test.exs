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

  test "routes are followed in one direction only" do
    # Routes 2 -> 1 and 3 -> 2 lead back from a vendor at node 1: none is used from there.
    routes = [%{id: 20, from: 2, to: 1}, %{id: 21, from: 3, to: 2}]
    assert nil == Taxis.plan(@nodes, routes, @vendors, {10.0, 0.0, 0.0}, {4000.0, 0.0, 10.0})
  end
end
