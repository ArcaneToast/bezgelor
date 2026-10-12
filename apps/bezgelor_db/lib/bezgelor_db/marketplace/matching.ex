defmodule BezgelorDb.Marketplace.Matching do
  @moduledoc """
  The commodity exchange's matching rule, pure: orders match by **price, then
  time** (the order id, which grows with the time of posting), and the trade
  happens at the **resting order's price**. An incoming buy order takes the
  cheapest sells up to its limit; an incoming sell order takes the highest buys
  down to its limit. A resting order is partially filled when the incoming one
  is smaller, and the incoming one rests with what is left (unless it is a
  Buy Now / Sell Now, which the caller refuses when it cannot fill whole).

  An order is a map with `:id`, `:unit_price` and `:remaining`.
  """

  @type order :: %{required(:id) => integer(), required(:unit_price) => integer(), required(:remaining) => integer(), optional(atom()) => term()}
  @type fill :: %{order: order(), quantity: pos_integer(), price: pos_integer()}

  @doc """
  The orders of `book` (the resting side opposite to `side`, in any order) an
  incoming `side` order of `quantity` units at limit price `limit` fills:
  `%{fills: [fill], filled: n, left: m}`.
  """
  @spec plan(:buy | :sell, pos_integer(), non_neg_integer(), [order()]) :: %{fills: [fill()], filled: non_neg_integer(), left: non_neg_integer()}
  def plan(side, limit, quantity, book) do
    {fills, left} =
      book
      |> crossing(side, limit)
      |> sort(side)
      |> Enum.reduce_while({[], quantity}, fn
        _order, {fills, 0} ->
          {:halt, {fills, 0}}

        order, {fills, left} ->
          take = min(order.remaining, left)
          {:cont, {[%{order: order, quantity: take, price: order.unit_price} | fills], left - take}}
      end)

    fills = Enum.reverse(fills)
    %{fills: fills, filled: quantity - left, left: left}
  end

  @doc "The resting orders (on the side opposite to `side`) priced so that an incoming `side` order at `limit` crosses them."
  def crossing(book, :buy, limit), do: Enum.filter(book, &(&1.unit_price <= limit and &1.remaining > 0))
  def crossing(book, :sell, limit), do: Enum.filter(book, &(&1.unit_price >= limit and &1.remaining > 0))

  # Best price first, oldest first.
  defp sort(book, :buy), do: Enum.sort_by(book, &{&1.unit_price, &1.id})
  defp sort(book, :sell), do: Enum.sort_by(book, &{-&1.unit_price, &1.id})

  @doc """
  The average price per unit of the best `n` units on one side of the book
  (`side` is the side of the *resting* orders: `:sell` best is cheapest, `:buy`
  best is highest), rounded to the nearest copper; fewer than `n` units are
  averaged over what there is; 0 when the side is empty.
  """
  @spec average_best(:buy | :sell, pos_integer(), [order()]) :: non_neg_integer()
  def average_best(side, n, orders) do
    sorted =
      case side do
        :sell -> Enum.sort_by(orders, &{&1.unit_price, &1.id})
        :buy -> Enum.sort_by(orders, &{-&1.unit_price, &1.id})
      end

    {sum, units, _} =
      Enum.reduce_while(sorted, {0, 0, n}, fn
        _o, {sum, units, 0} ->
          {:halt, {sum, units, 0}}

        o, {sum, units, need} ->
          take = min(o.remaining, need)
          {:cont, {sum + take * o.unit_price, units + take, need - take}}
      end)

    if units == 0, do: 0, else: div(sum * 2 + units, units * 2)
  end

  @doc "`[top 1, top 10, top 50]` average prices (the three numbers the client shows per side)."
  @spec top_prices(:buy | :sell, [order()]) :: [non_neg_integer()]
  def top_prices(side, orders), do: Enum.map([1, 10, 50], &average_best(side, &1, orders))
end
