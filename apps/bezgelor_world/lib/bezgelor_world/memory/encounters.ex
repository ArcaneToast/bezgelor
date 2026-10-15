defmodule BezgelorWorld.Memory.Encounters do
  @moduledoc """
  The boss or encounter nearest to a player, from the instance data
  (`BezgelorData.Instances`), for `/c remember` (what the player recalls is about a boss
  fight more often than not) and `/c progress`.

  In an instanced world every boss and miniboss spawn of the instance counts and the nearest
  wins; in an open world only a boss within `@open_world_radius` units counts (a world boss
  stands in a zone, and a remembered fight is about the boss the player is near). A
  target that is the creature of an encounter wins over distance: the player is looking at
  it. Pure over the data; no process is asked.
  """

  alias BezgelorData.Instances

  # Designed: far enough to cover an arena, near enough that a bystander at the far end of a
  # zone is not tied to a fight (docs/design/designed-values.md, "Player commands").
  @open_world_radius 300.0

  @type t :: %{
          id: String.t() | nil,
          name: String.t() | nil,
          creature_id: non_neg_integer(),
          instance: String.t(),
          distance: float() | nil
        }

  @doc "The radius around a boss in an open world that counts as 'near'."
  def open_world_radius, do: @open_world_radius

  @doc """
  The encounter a player at `position` in `world_id` is nearest to, or nil. `target_creature_id`
  (the player's target) is matched against every encounter's creatures first.
  """
  @spec nearest(non_neg_integer() | nil, {number(), number(), number()} | nil, non_neg_integer() | nil) :: t() | nil
  def nearest(world_id, position, target_creature_id \\ nil) do
    instances = instances(world_id)

    by_target(instances, target_creature_id) || by_distance(instances, world_id, position)
  end

  @doc "The encounter whose creature (either difficulty) is `creature_id`, in any instance or world boss; or nil."
  @spec for_creature(non_neg_integer() | nil) :: t() | nil
  def for_creature(creature_id), do: by_target(Instances.all(), creature_id)

  defp instances(nil), do: []

  defp instances(world_id) do
    own = Instances.for_world(world_id)
    bosses = Enum.filter(Instances.world_bosses(), &(&1["world_id"] == world_id))
    Enum.reject([own | bosses], &is_nil/1)
  end

  defp by_target(_instances, nil), do: nil

  defp by_target(instances, creature_id) do
    Enum.find_value(instances, fn instance ->
      case Map.get(Instances.encounter_creatures(instance), creature_id) do
        nil -> nil
        encounter_id -> build(instance, encounter_id, creature_id, nil)
      end
    end)
  end

  defp by_distance(_instances, _world_id, nil), do: nil

  defp by_distance(instances, world_id, {px, py, pz}) do
    open? = BezgelorWorld.Instances.Rules.kind(world_id) == :open

    instances
    |> Enum.flat_map(fn instance ->
      for %{role: role, position: {x, y, z}} = spawn <- Instances.spawns(instance, :normal),
          role in ["boss", "miniboss"] do
        {distance(px, py, pz, x, y, z), instance, spawn}
      end
    end)
    |> Enum.filter(fn {d, _, _} -> not open? or d <= @open_world_radius end)
    |> Enum.min_by(fn {d, _, _} -> d end, fn -> nil end)
    |> case do
      nil -> nil
      {d, instance, spawn} -> build(instance, spawn.encounter, spawn.creature_id, d)
    end
  end

  defp by_distance(_instances, _world_id, _position), do: nil

  defp distance(ax, ay, az, bx, by, bz),
    do: :math.sqrt(:math.pow(ax - bx, 2) + :math.pow(ay - by, 2) + :math.pow(az - bz, 2))

  defp build(instance, encounter_id, creature_id, distance) do
    encounter = Enum.find(instance["encounters"] || [], &((&1["id"] || &1["name"]) == encounter_id))

    %{
      id: encounter_id,
      name: (encounter && encounter["name"]) || creature_name(creature_id),
      creature_id: creature_id,
      instance: instance["slug"],
      distance: distance && Float.round(distance, 1)
    }
  end

  defp creature_name(creature_id) do
    with {:ok, creature} <- BezgelorData.get_creature(creature_id),
         id when is_integer(id) and id > 0 <- Map.get(creature, :localizedTextIdName) || Map.get(creature, :name_text_id),
         {:ok, name} <- BezgelorData.get_text(id) do
      name
    else
      _ -> nil
    end
  end
end
