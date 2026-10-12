defmodule BezgelorDb.Marketplace.MatchingTest do
  use ExUnit.Case, async: true

  alias BezgelorDb.Marketplace.{Matching, Settings}

  defp o(id, price, remaining), do: %{id: id, unit_price: price, remaining: remaining}

  describe "plan/4" do
    test "a buy takes the cheapest sells first, then the oldest, at the resting price" do
      book = [o(1, 120, 5), o(2, 100, 5), o(3, 100, 5), o(4, 90, 2)]
      plan = Matching.plan(:buy, 110, 9, book)

      assert [{4, 2, 90}, {2, 5, 100}, {3, 2, 100}] =
               Enum.map(plan.fills, &{&1.order.id, &1.quantity, &1.price})

      assert plan.filled == 9
      assert plan.left == 0
    end

    test "a sell takes the highest buys first, then the oldest" do
      book = [o(1, 100, 3), o(2, 120, 3), o(3, 120, 3), o(4, 80, 9)]
      plan = Matching.plan(:sell, 100, 7, book)

      assert [{2, 3, 120}, {3, 3, 120}, {1, 1, 100}] =
               Enum.map(plan.fills, &{&1.order.id, &1.quantity, &1.price})

      assert plan.left == 0
    end

    test "orders beyond the limit price are not touched" do
      assert %{fills: [], filled: 0, left: 5} = Matching.plan(:buy, 99, 5, [o(1, 100, 5)])
      assert %{fills: [], filled: 0, left: 5} = Matching.plan(:sell, 101, 5, [o(1, 100, 5)])
    end

    test "a book that is too small fills what it can" do
      plan = Matching.plan(:buy, 100, 10, [o(1, 100, 3), o(2, 100, 4)])
      assert plan.filled == 7
      assert plan.left == 3
    end

    test "an equal price crosses" do
      assert %{filled: 1} = Matching.plan(:buy, 100, 1, [o(1, 100, 1)])
      assert %{filled: 1} = Matching.plan(:sell, 100, 1, [o(1, 100, 1)])
    end

    test "empty orders are skipped" do
      assert %{filled: 2} = Matching.plan(:buy, 100, 2, [o(1, 50, 0), o(2, 60, 2)])
    end
  end

  describe "average_best/3 and top_prices/2" do
    test "the average price of the best n units, weighted by units" do
      sells = [o(1, 100, 1), o(2, 110, 4), o(3, 200, 100)]
      assert Matching.average_best(:sell, 1, sells) == 100
      # 1 x 100 + 4 x 110 + 5 x 200 = 1540 over 10
      assert Matching.average_best(:sell, 10, sells) == 154
      assert Matching.top_prices(:sell, sells) |> hd() == 100
    end

    test "buys: best is the highest" do
      buys = [o(1, 50, 2), o(2, 80, 2)]
      assert Matching.average_best(:buy, 1, buys) == 80
      assert Matching.average_best(:buy, 4, buys) == 65
    end

    test "fewer units than asked are averaged over what there is; none is 0" do
      assert Matching.average_best(:sell, 50, [o(1, 101, 1), o(2, 100, 1)]) == 101
      assert Matching.top_prices(:buy, []) == [0, 0, 0]
    end
  end

  describe "Settings" do
    test "the cut is rounded down and the buy tax has a minimum" do
      s = %Settings{}
      assert Settings.cut(s, 100) == 12
      assert Settings.cut(s, 99) == 11
      assert Settings.cut(s, 7) == 0
      assert Settings.buy_tax(s, 10) == 500
      assert Settings.buy_tax(s, 100_000) == 2_000
    end
  end
end
