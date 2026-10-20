defmodule BezgelorWorld.Travel.TaxiRulesTest do
  @moduledoc "The client's taxi rules (`BezgelorWorld.Taxi`) over the real tables."
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.Taxi

  @exile 167
  @dominion 166

  defp ctx(level, faction \\ @exile), do: %{level: level, faction_id: faction, unlocked: MapSet.new()}
  defp tn(id), do: elem(Store.get_taxi_node(id), 1)

  test "Flight Master Markus is the vendor of Gallow (TaxiNode 5)" do
    assert Taxi.vendor_node(3107) == 5
    # A yeti isn't a taxi vendor.
    assert Taxi.vendor_node(11945) == nil
    assert Taxi.vendor_node(nil) == nil
  end

  test "the taxi interaction types" do
    assert Enum.filter(0..0x7F, &Taxi.interaction?/1) == [0x2E, 0x2F, 0x30]
  end

  describe "unlocked?/2 (client IsTaxiNodeUnlocked)" do
    test "autoUnlockLevel: Gallow (type 0, level 3)" do
      refute Taxi.unlocked?(tn(5), ctx(2))
      assert Taxi.unlocked?(tn(5), ctx(3))
    end

    test "flags 0x1 with type <= 1: Thayd Prosperity is always unlocked" do
      assert tn(6).flags == 57
      assert Taxi.unlocked?(tn(6), ctx(1))
    end

    test "autoUnlockLevel 0 without flags 0x1 needs the server's set (test node 1)" do
      refute Taxi.unlocked?(tn(1), ctx(50))
      assert Taxi.unlocked?(tn(1), %{ctx(1) | unlocked: MapSet.new([1])})
    end
  end

  test "faction_allowed?/2 (taxiNodeFactionEnum 0 any, 1 Exile, 2 Dominion)" do
    assert Taxi.faction_allowed?(tn(1), @dominion)
    assert Taxi.faction_allowed?(tn(5), @exile)
    refute Taxi.faction_allowed?(tn(5), @dominion)
    # Bloodfire, Deradune (Dominion)
    refute Taxi.faction_allowed?(tn(68), @exile)
  end

  test "hop_price/1: destination contentTier^2 x GameFormula 952 (132.75), truncated" do
    assert Taxi.hop_price(tn(6)) == 132
    assert Taxi.hop_price(tn(5)) == 531
    assert Taxi.hop_price(tn(7)) == 1194
  end

  describe "plan/3" do
    test "one hop from Gallow to Tremor Ridge" do
      assert {:ok, plan} = Taxi.plan([114], 5, ctx(3))
      assert %{origin: 5, destination: 80, world_id: 51, price: 531} = plan
      assert [%{route_id: 114, from: 5, to: 80, spline_id: 10458}] = plan.hops
    end

    test "two hops, priced per hop" do
      assert {:ok, %{destination: 88, price: 663, hops: [_, _]}} = Taxi.plan([7, 124], 5, ctx(3))
    end

    test "refusals" do
      assert {:error, :empty_route} = Taxi.plan([], 5, ctx(3))
      assert {:error, {:not_connected, 8, 5}} = Taxi.plan([8], 5, ctx(3))
      assert {:error, {:unknown_route, 999_999}} = Taxi.plan([999_999], 5, ctx(3))
      assert {:error, {:locked, 5}} = Taxi.plan([114], 5, ctx(2))
      assert {:error, {:faction, 5}} = Taxi.plan([114], 5, ctx(3, @dominion))
      # Back to where it started.
      assert {:error, {:revisits, 5}} = Taxi.plan([114, 113], 5, ctx(3))
      # Prosperity -> Tempest Refuge: Tempest Refuge unlocks at level 11.
      assert {:error, {:locked, 7}} = Taxi.plan([10], 6, ctx(10))
      # Cross-world route (test nodes 8 -> 9, worlds 625 -> 170).
      assert {:error, {:other_world, 9}} =
               Taxi.plan([11], 8, %{ctx(1) | unlocked: MapSet.new([8, 9])})
    end

    test "settler taxis: settler nodes count as unlocked from a settler node" do
      # Gallow Speeder Vendor (10) -> Grim Valley Speeder Vendor (11): type 1,
      # flags 0x4, autoUnlockLevel 0.
      refute Taxi.unlocked?(tn(11), ctx(14))
      assert {:ok, %{destination: 11}} = Taxi.plan([16], 10, ctx(14))
    end
  end

  test "flight/1: one spline per hop at the taxi speed, then the destination node" do
    {:ok, plan} = Taxi.plan([7, 124], 5, ctx(3))
    assert {:ok, %{splines: [a, b], destination: destination}} = Taxi.flight(plan)
    assert {a.spline_id, b.spline_id} == {1435, 10512}
    assert a.speed == 30.0 and a.mode == 0
    # About 3 km at 30 u/s.
    assert_in_delta a.cycle_ms, 3083 / 30 * 1000, 5_000
    assert %{world_id: 51, position: {x, _, _}} = destination
    assert_in_delta x, 2618.4, 0.1
    # The pad the taxi takes off from: Gallow's WorldLocation2.
    assert {:ok, %{origin: %{world_id: 51, position: {4203.118164, -1044.34436, -4006.735107}}}} =
             Taxi.flight(plan)
  end

  test "flight/1: a hop without a spline is EmbarkNoSplineForTaxi" do
    plan = %{hops: [%{route_id: 44, spline_id: 0}], destination: 29}
    assert {:error, {:no_spline, 44}} = Taxi.flight(plan)
  end

  test "flight/1: without an origin node there is no pad" do
    plan = %{hops: [%{route_id: 114, spline_id: 10458}], destination: 80}
    assert {:ok, %{origin: nil, splines: [%{spline_id: 10458}]}} = Taxi.flight(plan)
  end
end
