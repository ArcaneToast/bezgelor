defmodule BezgelorPortal.Holotable do
  @moduledoc """
  What the Holotable pages show (`docs/design/holotable.md`): the instances, an
  instance's map levels, and what the server places on them. Read from the
  static data (`BezgelorData.Instances`, `BezgelorData.InstanceMaps`); nothing
  is stored.

  Every spawn, door and objective position is placed on one level: the one
  `InstanceMaps.level_of/2` gives, else the top-level map, marked
  `unknown_level`.
  """

  alias BezgelorData.{InstanceMaps, Instances, Names, Store}
  alias BezgelorWorld.Why.Hidden

  @kinds [:dungeon, :raid, :adventure, :expedition]

  @typedoc "Something the server places, ready to draw: `u` and `v` are 0 to 1 across its level's image."
  @type item :: %{
          key: String.t(),
          kind: :spawn | :door | :objective,
          name: String.t(),
          level_id: non_neg_integer() | nil,
          unknown_level: boolean(),
          u: float() | nil,
          v: float() | nil,
          position: [number()],
          provenance: String.t() | nil,
          basis: String.t() | nil,
          role: String.t() | nil,
          creature_ids: [{String.t(), non_neg_integer()}],
          facts: [{String.t(), String.t()}]
        }

  @doc "The instances with a map page, dungeons first, each kind by name."
  @spec instances() :: [map()]
  def instances do
    for i <- Instances.all(), Instances.kind(i) in @kinds do
      %{
        slug: i["slug"],
        name: i["name"],
        kind: Instances.kind(i),
        levels: length(InstanceMaps.levels(i["world_id"])),
        spawns: length(i["spawns"] || [])
      }
    end
    |> Enum.sort_by(&{Enum.find_index(@kinds, fn kind -> kind == &1.kind end), &1.name})
  end

  @doc "One instance's page: its levels, what is placed on them and its objectives."
  @spec page(String.t()) :: {:ok, map()} | :error
  def page(slug) do
    instance = Instances.get(slug)

    if Instances.kind(instance) in @kinds do
      world_id = instance["world_id"]
      levels = Enum.map(InstanceMaps.levels(world_id), &level/1)
      objectives = Enum.map(instance["objectives"] || [], &objective/1)

      items =
        Enum.map(instance["spawns"] || [], &spawn_item/1) ++
          (Enum.with_index(instance["doors"] || []) |> Enum.map(&door_item/1)) ++
          Enum.flat_map(objectives, &objective_item/1)

      {:ok,
       %{
         slug: slug,
         name: instance["name"],
         kind: Instances.kind(instance),
         world_id: world_id,
         levels: levels,
         items: Enum.map(items, &place(&1, world_id, levels)),
         objectives: objectives
       }}
    else
      :error
    end
  end

  defp level(level) do
    %{
      id: level.id,
      folder: level.folder,
      name: Names.text(level.name_text_id) || spaced(level.folder),
      image?: match?({:ok, _}, InstanceMaps.image_path(level.folder)),
      map: level
    }
  end

  # "SkullcanoMoltenCavern" -> "Skullcano Molten Cavern", for a level without client text.
  defp spaced(folder), do: String.replace(folder, ~r/(?<=[a-z])(?=[A-Z0-9])/, " ")

  defp place(item, world_id, levels) do
    {x, y, z} = List.to_tuple(item.position)

    {level, unknown} =
      case InstanceMaps.level_of(world_id, {x, y, z}) do
        {:ok, id} -> {Enum.find(levels, &(&1.id == id)), false}
        :unknown -> {List.first(levels), true}
      end

    case level do
      nil ->
        Map.merge(item, %{level_id: nil, unknown_level: true, u: nil, v: nil})

      level ->
        {u, v} = InstanceMaps.to_image(level.map, {x, z})
        Map.merge(item, %{level_id: level.id, unknown_level: unknown, u: u, v: v})
    end
  end

  defp spawn_item(spawn) do
    ids = creature_ids(spawn["creature_id"])

    %{
      key: "spawn:#{spawn["id"]}",
      kind: :spawn,
      name: spawn["name"] || creature_name(ids),
      position: spawn["position"],
      provenance: spawn["provenance"],
      basis: spawn["basis"],
      role: spawn["role"],
      creature_ids: ids,
      facts:
        facts([
          {"Id", spawn["id"]},
          {"Facing", spawn["yaw"] && "#{spawn["yaw"]}°"},
          {"Encounter", spawn["encounter"]},
          {"Pack", spawn["pack"]},
          {"Phase", spawn["phase"]}
        ])
    }
  end

  defp door_item({door, index}) do
    ids = creature_ids(door["creature_id"])

    %{
      key: "door:#{index}",
      kind: :door,
      name: door["name"] || creature_name(ids),
      position: door["position"],
      provenance: door["provenance"],
      basis: door["basis"],
      role: nil,
      creature_ids: ids,
      facts: facts([{"Opens on objective", door["opens_on_objective"]}])
    }
  end

  defp objective(objective) do
    id = objective["objective_id"]

    %{
      key: "objective:#{id}",
      id: id,
      event_id: objective["event_id"],
      text: shown_text(objective["text"]) || shown_text(objective_text(id)) || "Objective #{id}",
      count: objective["count"],
      position: objective["position"],
      provenance: objective["provenance"],
      basis: objective["basis"],
      creature_ids: Enum.map(objective["creature_ids"] || [], &{"Creature", &1})
    }
  end

  defp objective_text(id) do
    case Store.get(:public_event_objectives, id) do
      {:ok, row} -> Names.text(Map.get(row, :localizedTextId))
      :error -> nil
    end
  end

  # Client text names things by markup (`$(creature=26072)`). `Why.Hidden.plain/1` names the
  # creatures; a spell or item keeps its id, which says more here than a gap would.
  # nil for a text with nothing to show: some objectives' client text is empty.
  defp shown_text(nil), do: nil

  defp shown_text(text) do
    case plain(text) do
      "" -> nil
      shown -> shown
    end
  end

  defp plain(text) do
    ~r/\$\w?\(\s*(creature|spell|vitem)\s*=\s*(\d+)\s*\)/
    |> Regex.replace(text, fn
      _, "creature", id -> "$(creature=#{id})"
      _, "vitem", id -> "item #{id}"
      _, kind, id -> "#{kind} #{id}"
    end)
    |> Hidden.plain()
  end

  defp objective_item(%{position: [_, _, _]} = objective) do
    [
      %{
        key: objective.key,
        kind: :objective,
        name: objective.text,
        position: objective.position,
        provenance: objective.provenance,
        basis: objective.basis,
        role: nil,
        creature_ids: objective.creature_ids,
        facts:
          facts([
            {"Event", objective.event_id},
            {"Objective", objective.id},
            {"Count", objective.count}
          ])
      }
    ]
  end

  defp objective_item(_objective), do: []

  defp creature_ids(id) when is_integer(id), do: [{"Creature", id}]

  defp creature_ids(%{} = ids) do
    for {label, key} <- [{"Normal creature", "normal"}, {"Veteran creature", "veteran"}],
        is_integer(ids[key]),
        do: {label, ids[key]}
  end

  defp creature_ids(_), do: []

  defp creature_name([{_, id} | _]), do: Names.name(:creature, id)
  defp creature_name([]), do: "Unnamed"

  defp facts(pairs),
    do: for({label, value} <- pairs, value not in [nil, ""], do: {label, to_string(value)})
end
