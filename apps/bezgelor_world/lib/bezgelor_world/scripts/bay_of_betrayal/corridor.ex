defmodule BezgelorWorld.Scripts.BayOfBetrayal.Corridor do
  @moduledoc """
  The corridors of the Bay of Betrayal that hurt until their machines are controlled, pure: the thumper sets of Sublevel Theta and the red floors of the
  security room in the Elder Vault. A corridor is its pulse points and a `control` (`creature`, the `at` places of its machines, `need: "all"`): it is held
  off while every machine has a controller whose charge has not run out (`controlled`: unit id => until, in ms). Data: the `corridors` of the adventure.
  """

  @near 6.0

  @doc "Whether every machine of the corridor is controlled at `now`. `units` are the creature views of the control creature id."
  @spec held?(map(), [map()], %{non_neg_integer() => integer()}, integer()) :: boolean()
  def held?(%{"control" => %{"at" => ats}}, units, controlled, now) do
    Enum.all?(ats, fn at ->
      case nearest(units, at) do
        nil -> false
        unit -> Map.get(controlled, unit.guid, now) > now
      end
    end)
  end

  def held?(_corridor, _units, _controlled, _now), do: false

  @doc "The unit nearest to a place within #{@near} units, or nil."
  @spec nearest([map()], [number()]) :: map() | nil
  def nearest(units, [x, y, z]) do
    units
    |> Enum.map(fn u -> {u, dist(u.position, {x, y, z})} end)
    |> Enum.filter(fn {_u, d} -> d <= @near end)
    |> Enum.min_by(&elem(&1, 1), &<=/2, fn -> nil end)
    |> case do
      nil -> nil
      {u, _} -> u
    end
  end

  defp dist({x1, y1, z1}, {x2, y2, z2}), do: :math.sqrt((x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2) + (z1 - z2) * (z1 - z2))
end
