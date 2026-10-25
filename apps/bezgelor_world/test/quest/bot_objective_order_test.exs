defmodule BezgelorWorld.DayOne.ObjectiveOrderTest do
  @moduledoc """
  The order the day-one bot works a quest's open objectives (`BezgelorWorld.DayOne.Bot.order_nearest/3`):
  nearest first within the leading run of objectives that wait on no earlier one, so a sequential
  objective is never worked ahead of an open objective it waits for.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  # Entries are {objective, index}; the objective is only a label here.
  defp entry(i), do: {:objective, i}
  defp index({_, i}), do: i

  test "the leading run is worked nearest first, ties in list order" do
    open = [entry(0), entry(1), entry(2)]
    distances = %{0 => 30.0, 1 => 5.0, 2 => 5.0}

    ordered = Bot.order_nearest(open, fn _ -> false end, &Map.fetch!(distances, index(&1)))

    assert Enum.map(ordered, &index/1) == [1, 2, 0]
  end

  test "an objective with no distance goes after those with one, in list order" do
    open = [entry(0), entry(1), entry(2)]
    distances = %{0 => nil, 1 => 40.0, 2 => nil}

    ordered = Bot.order_nearest(open, fn _ -> false end, &Map.fetch!(distances, index(&1)))

    assert Enum.map(ordered, &index/1) == [1, 0, 2]
  end

  test "an objective that waits on an earlier one ends the run: it and those after keep the list order" do
    open = [entry(0), entry(1), entry(2)]
    # Objective 1 waits on an earlier open objective: 2 is nearer, but it stays behind 1.
    waits? = fn {_o, i} -> i == 1 end
    distances = %{0 => 50.0, 1 => 1.0, 2 => 1.0}

    ordered = Bot.order_nearest(open, waits?, &Map.fetch!(distances, index(&1)))

    assert Enum.map(ordered, &index/1) == [0, 1, 2]
  end

  test "an empty list stays empty" do
    assert [] == Bot.order_nearest([], fn _ -> false end, fn _ -> 1.0 end)
  end
end
