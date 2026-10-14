defmodule BezgelorWorld.BindPoint do
  @moduledoc """
  Bind points: the Transmat Terminals a player can bind their recall point to,
  and where each one is.

  ## Where the data comes from

  BindPoint.tbl (62 rows) holds only a faction restriction and a name per
  bind point (`bindPointFactionEnum`: 0 anyone, 1 Exile, 2 Dominion;
  `localizedTextId`). A bind point's place comes from the world: a creature
  whose Creature2 has `bindPointId` set, spawned as an entity of type BindPoint
  (19) in NexusForever's world database. The 44 spawns we have cover 42 bind
  points; the others (mostly dungeon and event terminals) have no known place
  and can't be bound to or recalled to.

  ## Rules

    * Binding needs the terminal within reach (`BezgelorWorld.Interaction`)
      and the player's faction to fit the bind point's.
    * The character stores only the bind point's id (`characters.bind_point_id`;
      ServerPlayerCreate carries it, ServerBindPoint updates it in play).
    * Recall arrives next to the terminal, `@arrival_distance` units in front of
      it (the way it faces), looking the same way.

  Pure lookups over client data; the effects are `BezgelorWorld.Recall`.
  """

  alias BezgelorData.Store

  # EntityType.BindPoint
  @entity_type 19
  # Exile / Dominion faction ids (Faction2) and BindPoint.bindPointFactionEnum
  @exile 167
  @dominion 166
  # How far in front of the terminal a recall arrives (the terminal is a
  # collidable model; standing in it would trap the player). Designed.
  @arrival_distance 3.0

  @type t :: %{
          id: pos_integer(),
          creature_id: pos_integer(),
          world_id: pos_integer(),
          zone_id: non_neg_integer(),
          position: {float(), float(), float()},
          yaw: float(),
          name: String.t(),
          faction: 0..2
        }

  @doc "EntityType.BindPoint."
  def entity_type, do: @entity_type

  @doc "All bind points that have a known place, by id."
  @spec all() :: %{pos_integer() => t()}
  def all do
    case :persistent_term.get({__MODULE__, :index}, nil) do
      nil ->
        index = build()
        :persistent_term.put({__MODULE__, :index}, index)
        index

      index ->
        index
    end
  end

  @doc "A bind point by BindPoint.tbl id, or nil when it has no known place."
  @spec get(non_neg_integer()) :: t() | nil
  def get(id), do: Map.get(all(), id)

  @doc "The BindPoint.tbl id of a creature (Creature2.bindPointId), or nil."
  @spec for_creature(non_neg_integer() | nil) :: pos_integer() | nil
  def for_creature(creature_id) when is_integer(creature_id) do
    case Store.get_creature_full(creature_id) do
      {:ok, %{bindPointId: id}} when is_integer(id) and id > 0 -> id
      _ -> nil
    end
  end

  def for_creature(_), do: nil

  @doc "Can a player of this faction (Faction2 id) bind to the bind point?"
  @spec faction_allowed?(t(), non_neg_integer()) :: boolean()
  def faction_allowed?(%{faction: 0}, _faction_id), do: true
  def faction_allowed?(%{faction: 1}, faction_id), do: faction_id == @exile
  def faction_allowed?(%{faction: 2}, faction_id), do: faction_id == @dominion
  def faction_allowed?(_bind_point, _faction_id), do: false

  @doc """
  Where a recall to the bind point arrives, as a `BezgelorProtocol.Teleport`
  location (`%{world_id, zone_id, position, rotation}`).
  """
  @spec arrival(t()) :: map()
  def arrival(%{position: {x, y, z}, yaw: yaw} = bind_point) do
    # WildStar's yaw 0 faces +Z... the exact axis is unverified; the player is
    # at most `@arrival_distance` from the terminal either way.
    %{
      world_id: bind_point.world_id,
      zone_id: bind_point.zone_id,
      position:
        {x + :math.sin(yaw) * @arrival_distance, y, z + :math.cos(yaw) * @arrival_distance},
      rotation: {yaw, 0.0, 0.0}
    }
  end

  @doc """
  Find terminals by `name` among `terminals`, case-insensitively: an exact name
  first, then a name prefix, then a substring. Within the first tier that has
  any match, terminals the faction may use are preferred.

  Returns `{:ok, bind_point}` for one match, `{:several, bind_points}` (by id)
  when more than one remains, or `:none`.
  """
  @spec match_by_name([t()], String.t(), non_neg_integer() | nil) ::
          {:ok, t()} | {:several, [t()]} | :none
  def match_by_name(terminals, name, faction_id) do
    target = name |> Kernel.to_string() |> String.trim() |> String.downcase()
    terminals = Enum.filter(terminals, &is_binary(&1.name))

    tiers = [
      fn terminal -> String.downcase(terminal.name) == target end,
      fn terminal -> String.starts_with?(String.downcase(terminal.name), target) end,
      fn terminal -> String.contains?(String.downcase(terminal.name), target) end
    ]

    Enum.find_value(tiers, :none, fn tier ->
      case terminals |> Enum.filter(tier) |> prefer_faction(faction_id) do
        [] -> nil
        [terminal] -> {:ok, terminal}
        terminals -> {:several, Enum.sort_by(terminals, & &1.id)}
      end
    end)
  end

  @doc "Find a terminal by name among all located bind points (`match_by_name/3`)."
  @spec find_by_name(String.t(), non_neg_integer() | nil) ::
          {:ok, t()} | {:several, [t()]} | :none
  def find_by_name(name, faction_id), do: match_by_name(Map.values(all()), name, faction_id)

  defp prefer_faction(terminals, faction_id) do
    case Enum.filter(terminals, &faction_allowed?(&1, faction_id)) do
      [] -> terminals
      allowed -> allowed
    end
  end

  @doc "The bind point's name (BindPoint.localizedTextId), or `\"Transmat Terminal\"`."
  @spec name(non_neg_integer()) :: String.t()
  def name(id) do
    with {:ok, %{localizedTextId: text_id}} when text_id > 0 <- Store.get_bind_point(id),
         {:ok, text} <- BezgelorData.get_text(text_id) do
      text
    else
      _ -> "Transmat Terminal"
    end
  end

  @doc "Every BindPoint.tbl row with whether its place is known: for the portal."
  @spec rows() :: [map()]
  def rows do
    index = all()

    Store.list(:bind_points)
    |> Enum.sort_by(& &1.id)
    |> Enum.map(fn row ->
      id = row.id

      case Map.get(index, id) do
        nil ->
          %{id: id, name: name(id), faction: row.bindPointFactionEnum, located?: false}

        bind_point ->
          Map.put(bind_point, :located?, true)
      end
    end)
  end

  defp build do
    for zone <- Store.get_all_spawn_zones(),
        spawn <- Map.get(zone, :object_spawns, []),
        Map.get(spawn, :entity_type) == @entity_type,
        id = for_creature(spawn.creature_id),
        id != nil,
        into: %{} do
      [x, y, z] = spawn.position
      yaw = spawn |> Map.get(:rotation, [0.0]) |> List.first() |> Kernel.||(0.0)

      {id,
       %{
         id: id,
         creature_id: spawn.creature_id,
         world_id: zone.world_id,
         zone_id: Map.get(spawn, :area_id) || nearest_zone(zone, x, z),
         position: {x / 1, y / 1, z / 1},
         yaw: yaw / 1,
         name: name(id),
         faction: faction_enum(id)
       }}
    end
  end

  # Object spawns don't keep their NexusForever Area (the WorldZone id), so a
  # bind point takes the Area of the closest creature spawn of its world.
  defp nearest_zone(zone, x, z) do
    zone
    |> Map.get(:creature_spawns, [])
    |> Enum.min_by(
      fn %{position: [sx, _sy, sz]} -> (sx - x) * (sx - x) + (sz - z) * (sz - z) end,
      fn -> nil end
    )
    |> case do
      %{area_id: area} when is_integer(area) -> area
      _ -> 0
    end
  end

  defp faction_enum(id) do
    case Store.get_bind_point(id) do
      {:ok, %{bindPointFactionEnum: enum}} when enum in 0..2 -> enum
      _ -> 0
    end
  end
end
