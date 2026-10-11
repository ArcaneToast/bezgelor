defmodule BezgelorData.Lore do
  @moduledoc """
  Static lore and exploration data (client tables Datacube, DatacubeVolume,
  ZoneCompletion, Archive*, Tutorial*, MapZone*), as the server uses it.

  ## Datacubes

  A `Datacube` row has a type: 0 datacube, 1 chronicle (a "Tale from Beyond
  the Fringe": needs `unlockCount` parts), 2 journal entry (a member of a
  `DatacubeVolume`, up to 16 per volume). Creature2 rows with `datacubeId` or
  `datacubeVolumeId` are the world objects that unlock them
  (`creature_datacube/1`).

  `datacubeFactionEnum` and `ZoneCompletion.zoneCompletionFactionEnum`:
  0 both factions, 1 Exile, 2 Dominion.

  ## Zone completion

  `ZoneCompletion.tbl` has one row per (map zone, faction) with the goal
  counts the client shows: datacubes (type 0), tales (type 1) and journal
  entries (type 2) match the Datacube table exactly (`zone_totals/2`).

  ## Zone map

  `MapZone` rows are the maps the world map shows; a zone map is a grid of
  hexes (`hexMinX..hexLimX` by `hexMinY..hexLimY`), grouped into
  `MapZoneHexGroup`s that are revealed together.
  """

  alias BezgelorData.Store

  @type_datacube 0
  @type_tale 1
  @type_journal_entry 2

  @faction_exile 167
  @faction_dominion 166

  # NexusForever MapDefines: WorldGridCount 128 grids of GridSize 512
  @zone_map_boundary 64 * 512

  def type_datacube, do: @type_datacube
  def type_tale, do: @type_tale
  def type_journal_entry, do: @type_journal_entry

  @doc "The ZoneCompletion / Datacube faction enum of a player's Faction2 id (1 Exile, 2 Dominion, 0 unknown)."
  @spec faction_enum(integer() | nil) :: 0..2
  def faction_enum(@faction_exile), do: 1
  def faction_enum(@faction_dominion), do: 2
  def faction_enum(_), do: 0

  # ---------------------------------------------------------------------------
  # Datacubes
  # ---------------------------------------------------------------------------

  @doc "A Datacube row (`:id`, `:datacubeTypeEnum`, `:worldZoneId`, `:unlockCount`, ...) or nil."
  @spec datacube(non_neg_integer()) :: map() | nil
  def datacube(id), do: fetch(:datacubes, id)

  @doc "A DatacubeVolume row (`:id`, `:datacubes` - the entry ids in order) or nil."
  @spec volume(non_neg_integer()) :: map() | nil
  def volume(id), do: fetch(:datacube_volumes, id)

  @doc """
  What a creature unlocks when activated: `%{datacube_id, volume_id, spell4_id,
  cast_time, description}` (0 where it has none), or nil for any other creature.
  """
  @spec creature_datacube(non_neg_integer()) :: map() | nil
  def creature_datacube(creature_id) do
    case fetch(:creature_datacubes, creature_id) do
      nil ->
        nil

      row ->
        %{
          creature_id: creature_id,
          datacube_id: row.datacubeId,
          volume_id: row.datacubeVolumeId,
          spell4_id: row.spell4IdActivate,
          cast_time: row.activateSpellCastTime,
          description: row.description
        }
    end
  end

  @doc "Every Datacube row."
  @spec datacubes() :: [map()]
  def datacubes, do: cached(:datacubes, fn -> Store.list(:datacubes) |> Enum.sort_by(& &1.id) end)

  @doc "Every DatacubeVolume row."
  @spec volumes() :: [map()]
  def volumes, do: cached(:volumes, fn -> Store.list(:datacube_volumes) |> Enum.sort_by(& &1.id) end)

  @doc "The volume a journal entry (a type 2 Datacube) belongs to, or nil."
  @spec volume_of_entry(non_neg_integer()) :: map() | nil
  def volume_of_entry(datacube_id) do
    index = cached(:volume_of_entry, fn -> for v <- volumes(), d <- v.datacubes, into: %{}, do: {d, v} end)
    Map.get(index, datacube_id)
  end

  @doc "Does a player of `faction_enum` (1 Exile / 2 Dominion) see this row (its faction is 0 or theirs)?"
  @spec for_faction?(map(), 0..2) :: boolean()
  def for_faction?(%{datacubeFactionEnum: f}, faction_enum), do: f == 0 or faction_enum == 0 or f == faction_enum

  # ---------------------------------------------------------------------------
  # Zone completion
  # ---------------------------------------------------------------------------

  @doc "Every ZoneCompletion row (`mapZoneId`, `zoneCompletionFactionEnum`, goal counts)."
  @spec zone_completions() :: [map()]
  def zone_completions, do: cached(:zone_completions, fn -> Store.list(:zone_completions) |> Enum.sort_by(& &1.id) end)

  @doc "The ZoneCompletion row of a map zone for a faction enum, or nil."
  @spec zone_completion(non_neg_integer(), 0..2) :: map() | nil
  def zone_completion(map_zone_id, faction_enum) do
    rows = Enum.filter(zone_completions(), &(&1.mapZoneId == map_zone_id))
    Enum.find(rows, &(&1.zoneCompletionFactionEnum == faction_enum)) || (faction_enum == 0 && List.first(rows)) || nil
  end

  @doc """
  The map zone a WorldZone belongs to (the zone or its closest ancestor that
  is a MapZone's world zone; top-level map zones win over their sub-maps), or
  nil.
  """
  @spec map_zone_of_world_zone(non_neg_integer() | nil) :: non_neg_integer() | nil
  def map_zone_of_world_zone(zone_id) when is_integer(zone_id) and zone_id > 0 do
    index = cached(:map_zone_by_world_zone, &map_zone_index/0)
    zone_and_parents(zone_id) |> Enum.find_value(&Map.get(index, &1))
  end

  def map_zone_of_world_zone(_), do: nil

  defp map_zone_index do
    Store.list(:map_zones)
    |> Enum.filter(&(&1.worldZoneId != 0))
    # sub-maps (mapZoneIdParent != 0) first, so a top-level map overwrites them
    |> Enum.sort_by(&{&1.mapZoneIdParent == 0, -&1.id})
    |> Enum.reduce(%{}, fn m, acc -> Map.put(acc, m.worldZoneId, m.id) end)
  end

  @doc """
  The goals the Datacube table itself sets for a map zone and faction enum:
  `%{datacube: n, tale: n, journal: n}` (rows of those types in the zone's
  world zones that the faction sees). These match ZoneCompletion's
  datacubeCount / taleCount / journalCount for the zones whose world zones
  nest cleanly.
  """
  @spec zone_totals(non_neg_integer(), 0..2) :: %{datacube: non_neg_integer(), tale: non_neg_integer(), journal: non_neg_integer()}
  def zone_totals(map_zone_id, faction_enum) do
    rows = datacubes_in_zone(map_zone_id)

    count = fn type ->
      Enum.count(rows, &(&1.datacubeTypeEnum == type and for_faction?(&1, faction_enum)))
    end

    %{datacube: count.(@type_datacube), tale: count.(@type_tale), journal: count.(@type_journal_entry)}
  end

  @doc "The Datacube rows whose world zone is in the map zone."
  @spec datacubes_in_zone(non_neg_integer()) :: [map()]
  def datacubes_in_zone(map_zone_id) do
    index =
      cached(:datacubes_by_map_zone, fn ->
        datacubes()
        |> Enum.group_by(&map_zone_of_world_zone(&1.worldZoneId))
      end)

    Map.get(index, map_zone_id, [])
  end

  # ---------------------------------------------------------------------------
  # Galactic Archive
  # ---------------------------------------------------------------------------

  @doc "An ArchiveArticle row (`:id`, `:entries` - 16 entry ids, 0 for none, in bit order, `:worldZoneId`, `:characterTitleIdReward`) or nil."
  @spec article(non_neg_integer()) :: map() | nil
  def article(id), do: fetch(:archive_articles, id)

  @doc "Every ArchiveArticle."
  @spec articles() :: [map()]
  def articles, do: cached(:articles, fn -> Store.list(:archive_articles) |> Enum.sort_by(& &1.id) end)

  @doc "An ArchiveEntry row or nil."
  @spec entry(non_neg_integer()) :: map() | nil
  def entry(id), do: fetch(:archive_entries, id)

  @doc """
  The article an entry belongs to and its bit index there: `{article_id,
  index}` or nil. An entry is in one article in the table.
  """
  @spec article_of_entry(non_neg_integer()) :: {non_neg_integer(), 0..15} | nil
  def article_of_entry(entry_id) do
    index =
      cached(:article_of_entry, fn ->
        for a <- articles(), {entry_id, i} <- Enum.with_index(a.entries), entry_id != 0, into: %{}, do: {entry_id, {a.id, i}}
      end)

    Map.get(index, entry_id)
  end

  @doc """
  The unlock rules that open archive entries, grouped by what they test:

    * `:achievement` - (rule 0) an Achievement id
    * `:path_mission` - (rule 1) a PathMission id
    * `:quest` - (rule 2) a Quest2 id

  Returns `[{entry_id, [id, ...]}]` for the kind: the entry opens when any of
  its ids is met. Rule ids were identified by matching every row's objects to
  the tables (rule 2: 425 of 425 object00 values are Quest2 ids, rule 1: 195
  of 196 are PathMission ids, rule 0: 224 of 230 are Achievement ids).
  """
  @spec entries_unlocked_by(:achievement | :path_mission | :quest, non_neg_integer()) :: [non_neg_integer()]
  def entries_unlocked_by(kind, id) do
    index =
      cached(:unlock_index, fn ->
        for rule <- Store.list(:archive_unlock_rules),
            kind <- [rule_kind(rule.rule)],
            kind != nil,
            object <- rule.objects,
            reduce: %{} do
          acc -> Map.update(acc, {kind, object}, [rule.archiveEntryId], &[rule.archiveEntryId | &1])
        end
      end)

    Map.get(index, {kind, id}, []) |> Enum.uniq()
  end

  defp rule_kind(0), do: :achievement
  defp rule_kind(1), do: :path_mission
  defp rule_kind(2), do: :quest
  defp rule_kind(_), do: nil

  # ---------------------------------------------------------------------------
  # Tutorials
  # ---------------------------------------------------------------------------

  @doc "A Tutorial row (`:id`, `:tutorialCategoryEnum`, `:requiredLevel`, `:prerequisiteId`, ...) or nil."
  @spec tutorial(non_neg_integer()) :: map() | nil
  def tutorial(id), do: fetch(:tutorials, id)

  @doc "Every Tutorial row."
  @spec tutorials() :: [map()]
  def tutorials, do: cached(:tutorials, fn -> Store.list(:tutorials) |> Enum.sort_by(& &1.id) end)

  @doc "The title text id of a tutorial's first page, or 0."
  @spec tutorial_title_text_id(non_neg_integer()) :: non_neg_integer()
  def tutorial_title_text_id(tutorial_id) do
    index =
      cached(:tutorial_titles, fn ->
        Store.list(:tutorial_pages)
        |> Enum.sort_by(&{&1.tutorialId, &1.page})
        |> Enum.reduce(%{}, fn p, acc -> Map.put_new(acc, p.tutorialId, p.localizedTextIdTitle) end)
      end)

    Map.get(index, tutorial_id, 0)
  end

  @doc """
  The tutorials triggered by entering any of `zone_ids` (the zone and its
  parents) for a player of `faction_enum` (1 Exile / 2 Dominion). See the
  extractor's `transform_zone_tutorials` for how the zone mapping is derived.
  """
  @spec zone_tutorials([non_neg_integer()], 0..2) :: [non_neg_integer()]
  def zone_tutorials(zone_ids, faction_enum) do
    index =
      cached(:zone_tutorial_index, fn ->
        for t <- Store.list(:zone_tutorials), zone <- t.zones, reduce: %{} do
          acc -> Map.update(acc, zone, [{t.id, t.faction}], &[{t.id, t.faction} | &1])
        end
      end)

    zone_ids
    |> Enum.flat_map(&Map.get(index, &1, []))
    |> Enum.filter(fn {_id, faction} -> faction == 0 or faction_enum == 0 or faction == faction_enum end)
    |> Enum.map(&elem(&1, 0))
    |> Enum.uniq()
    |> Enum.sort()
  end

  # ---------------------------------------------------------------------------
  # Zone map (fog of war)
  # ---------------------------------------------------------------------------

  @doc "A MapZone row or nil."
  @spec map_zone(non_neg_integer()) :: map() | nil
  def map_zone(id), do: fetch(:map_zones, id)

  @doc "Every MapZone row."
  @spec map_zones() :: [map()]
  def map_zones, do: cached(:map_zones, fn -> Store.list(:map_zones) |> Enum.sort_by(& &1.id) end)

  @doc "The MapZone that covers a world (MapZoneWorldJoin), or nil."
  @spec map_zone_of_world(non_neg_integer() | nil) :: non_neg_integer() | nil
  def map_zone_of_world(world_id) when is_integer(world_id) do
    index =
      cached(:map_zone_by_world, fn ->
        Store.list(:map_zone_world_joins) |> Enum.sort_by(& &1.id) |> Enum.reduce(%{}, &Map.put_new(&2, &1.worldId, &1.mapZoneId))
      end)

    Map.get(index, world_id)
  end

  def map_zone_of_world(_), do: nil

  @doc """
  The hex groups of a zone map: `%{group_id => [{hex_x, hex_y}, ...]}`.
  Walking within one hex of any of a group's hexes reveals the whole group.
  """
  @spec hex_groups(non_neg_integer()) :: %{non_neg_integer() => [{integer(), integer()}]}
  def hex_groups(map_zone_id) do
    index =
      cached(:hex_groups, fn ->
        zone_of_group = Map.new(Store.list(:map_zone_hex_groups), &{&1.id, &1.mapZoneId})

        Store.list(:map_zone_hex_group_entries)
        |> Enum.reduce(%{}, fn e, acc ->
          case Map.get(zone_of_group, e.mapZoneHexGroupId) do
            nil -> acc
            zone -> Map.update(acc, zone, %{e.mapZoneHexGroupId => [{e.hexX, e.hexY}]}, fn groups ->
              Map.update(groups, e.mapZoneHexGroupId, [{e.hexX, e.hexY}], &[{e.hexX, e.hexY} | &1])
            end)
          end
        end)
      end)

    Map.get(index, map_zone_id, %{})
  end

  @doc """
  Which hex groups have a hex at each coordinate of a zone map:
  `%{{hex_x, hex_y} => [group_id]}` (what `BezgelorWorld.Lore.ZoneMap.explore/3` looks up).
  """
  @spec hex_index(non_neg_integer()) :: %{{integer(), integer()} => [non_neg_integer()]}
  def hex_index(map_zone_id) do
    cached({:hex_index, map_zone_id}, fn ->
      for {group, hexes} <- hex_groups(map_zone_id), hex <- hexes, reduce: %{} do
        acc -> Map.update(acc, hex, [group], &[group | &1])
      end
    end)
  end

  @doc """
  The hex a world position is in (NexusForever `ZoneMapManager.Points2ZoneMapCoordinate`,
  which reproduces the client's own conversion): `{hex_x, hex_y}`.
  """
  @spec hex_of({number(), number(), number()}) :: {non_neg_integer(), non_neg_integer()}
  def hex_of({x, _y, z}) do
    a = (@zone_map_boundary + z) / 27.712812 + 1.0
    b = (@zone_map_boundary + x) / 32.0 + 0.5
    c = a * 0.5 + b
    d = c - a * 2.0
    e = d * 0.33333334 + 0.0000099999997
    {max(trunc(e * 2.0 + a), 0), max(trunc(a * 0.5), 0)}
  end

  defp zone_and_parents(zone_id), do: zone_and_parents(zone_id, [], 0)
  defp zone_and_parents(nil, acc, _), do: Enum.reverse(acc)
  defp zone_and_parents(0, acc, _), do: Enum.reverse(acc)
  defp zone_and_parents(_id, acc, depth) when depth > 12, do: Enum.reverse(acc)

  defp zone_and_parents(id, acc, depth) do
    case Store.get(:zones, id) do
      {:ok, zone} -> zone_and_parents(Map.get(zone, :parent_zone_id), [id | acc], depth + 1)
      :error -> Enum.reverse([id | acc])
    end
  end

  defp fetch(table, id) do
    case Store.get(table, id) do
      {:ok, row} -> row
      :error -> nil
    end
  end

  defp cached(key, build) do
    case :persistent_term.get({__MODULE__, key}, :none) do
      :none ->
        value = build.()
        # Static data not loaded yet: don't cache an empty answer.
        if value not in [[], %{}], do: :persistent_term.put({__MODULE__, key}, value)
        value

      value ->
        value
    end
  end
end
