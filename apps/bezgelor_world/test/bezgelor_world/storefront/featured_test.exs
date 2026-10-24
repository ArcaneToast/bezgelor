defmodule BezgelorWorld.Storefront.FeaturedTest do
  @moduledoc """
  The Featured Items selection (`Storefront.Featured`): one cheapest offer per kind, the two
  lowest-id jokes, bounded, stable, and independent of the order the offers come in. Built from
  plain maps, so it needs no client tables.
  """
  use ExUnit.Case, async: true

  @moduletag :no_client_data

  alias BezgelorWorld.Storefront.Featured

  defp offer(id, kind, price),
    do: %{id: id, kind: kind, premium_price: price, name: "#{kind} #{id}"}

  test "takes the cheapest offer of each kind, ties by the lowest id, in page order" do
    offers = [
      offer(30, :mount, 18),
      offer(10, :mount, 9),
      offer(11, :mount, 9),
      offer(20, :pet, 8),
      offer(40, :dye, 2),
      offer(41, :dye_bag, 5),
      offer(42, :toy, 6),
      # a kind the page does not take
      offer(50, :decor, 1)
    ]

    # page order is Featured.kinds/0: mount, pet, dye bag, costume kit, toy, ..., dye
    assert Enum.map(Featured.select(offers), & &1.id) == [10, 20, 41, 42, 40]
  end

  test "the same offers in another order give the same page" do
    kinds = Featured.kinds()
    offers = for id <- 1..60, do: offer(id, Enum.at(kinds, rem(id, 10)), rem(id * 7, 50) + 1)

    assert Featured.select(offers) == Featured.select(Enum.reverse(offers))
    assert Featured.select(offers) == Featured.select(Enum.shuffle(offers))
  end

  test "bounded: one offer per kind, and at most two jokes, the lowest ids" do
    kinds = Featured.kinds()
    real = for {kind, i} <- Enum.with_index(kinds), do: offer(100 + i, kind, 3)
    jokes = for id <- 900_005..900_001//-1, do: offer(id, :joke, 4_999)

    page = Featured.select(real ++ jokes)
    {page_jokes, page_real} = Enum.split_with(page, &(&1.kind == :joke))

    assert length(page) == length(kinds) + 2
    assert length(page) <= 12
    assert Enum.map(page_jokes, & &1.id) == [900_001, 900_002]
    assert page_real |> Enum.map(& &1.kind) |> Enum.uniq() |> length() == length(kinds)
  end

  test "no jokes in the page when there are no joke offers (the joke switch is off)" do
    real = for {kind, i} <- Enum.with_index(Featured.kinds()), do: offer(100 + i, kind, 3)

    assert Enum.all?(Featured.select(real), &(&1.kind != :joke))
    assert Featured.select([]) == []
  end
end
