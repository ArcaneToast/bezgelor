defmodule BezgelorWorld.Zone.QuestFoes do
  @moduledoc """
  A zone's quest foes (`BezgelorWorld.Quest.Foes`): when a player's quest log comes to need a creature
  killed that the player cannot fight, the zone's live units of that creature turn to the hostile
  faction (`Quest.Foes.turned_faction/0`).

    * The unit's faction (its spawn definition, which ServerEntityCreate and the spell units read,
      and its entity) becomes 218 and its viewers get ServerEntityFaction (as a script's
      `set_faction`). It keeps what it had in `:turned_from`.
    * A unit within #{30} units of the player starts its fight with that player (the confrontation
      turns into the fight); one farther away aggroes like any hostile unit.
    * It stays turned until it dies. At its respawn it takes its own faction back (ServerEntityFaction
      again), unless a player in the zone still needs it turned.

  When: the player's quest log changes (`quests_changed/4`, from the zone's `update_quests`), the
  player enters the zone (`sync/2`), and a turned unit respawns (`respawned/2`). Every live unit of
  the creature in the zone turns, not only those near the player: the designed spawns these quests
  rely on are single units (Pyrius Octavian 51440). Designed (docs/design/designed-values.md, Quests).
  """

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerEntityFaction
  alias BezgelorWorld.CreatureViewers
  alias BezgelorWorld.Progress.ReputationCache
  alias BezgelorWorld.Quest.Foes
  alias BezgelorWorld.Spell.Unit
  alias BezgelorWorld.Zone.Creatures

  @engage_range 30.0

  @doc "The player's quest log changed: turn what it now needs."
  @spec quests_changed(map(), non_neg_integer(), term(), term()) :: map()
  def quests_changed(state, _guid, same, same), do: state
  def quests_changed(state, guid, _old_log, _new_log), do: sync(state, guid)

  @doc "Turn the zone's live units that player `guid`'s quests need turned."
  @spec sync(map(), non_neg_integer()) :: map()
  def sync(state, guid) do
    with %{} = info <- Map.get(state.player_info, guid),
         wanted = Foes.wanted(Map.get(info, :quests)),
         true <- MapSet.size(wanted) > 0 do
      player = player_unit(state, guid, info)

      state.zone_creatures
      |> Creatures.list()
      |> Enum.filter(fn c ->
        MapSet.member?(wanted, c.entity.creature_id) and alive?(c) and
          not Map.has_key?(c, :turned_from) and
          Foes.turn?(player, Unit.from_creature(c))
      end)
      |> Enum.reduce(state, &turn(&2, &1.entity.guid, guid, player))
    else
      _ -> state
    end
  end

  @doc """
  Creature `guid` respawned: a turned unit takes its own faction back unless a player in the zone
  still needs it turned (then it stays hostile).
  """
  @spec respawned(map(), non_neg_integer()) :: map()
  def respawned(state, guid) do
    case Map.get(state.zone_creatures.creatures, guid) do
      %{turned_from: _} = c ->
        if still_wanted?(state, c), do: state, else: restore(state, guid)

      _ ->
        state
    end
  end

  defp still_wanted?(state, c) do
    Enum.any?(state.player_info, fn {player_guid, info} ->
      MapSet.member?(Foes.wanted(Map.get(info, :quests)), c.entity.creature_id) and
        Foes.turn?(player_unit(state, player_guid, info), Unit.from_creature(restored(c)))
    end)
  end

  defp turn(state, guid, player_guid, player) do
    faction = Foes.turned_faction()

    cs =
      Creatures.update(state.zone_creatures, guid, fn c ->
        spawn_def = Map.get(c, :spawn_def) || %{}

        c
        |> Map.put(:turned_from, %{
          faction1: spawn_def[:faction1],
          faction2: spawn_def[:faction2],
          entity: c.entity.faction
        })
        |> Map.put(:spawn_def, Map.merge(spawn_def, %{faction1: faction, faction2: faction}))
        |> Map.put(:entity, %{c.entity | faction: faction})
      end)

    to_viewers(guid, %ServerEntityFaction{unit_id: guid, faction: faction})

    cs =
      if near?(cs.creatures[guid], player.position),
        do: Creatures.enter_combat(cs, guid, player_guid, System.monotonic_time(:millisecond)),
        else: cs

    %{state | zone_creatures: cs}
  end

  defp restore(state, guid) do
    cs = Creatures.update(state.zone_creatures, guid, &restored/1)

    {faction, _} =
      BezgelorProtocol.Packets.World.ServerEntityCreate.creature_factions(cs.creatures[guid])

    to_viewers(guid, %ServerEntityFaction{unit_id: guid, faction: faction})
    %{state | zone_creatures: cs}
  end

  # The unit as it was before it turned.
  defp restored(%{turned_from: from} = c) do
    spawn_def = Map.get(c, :spawn_def) || %{}

    c
    |> Map.delete(:turned_from)
    |> Map.put(
      :spawn_def,
      Map.merge(spawn_def, %{faction1: from.faction1, faction2: from.faction2})
    )
    |> Map.put(:entity, %{c.entity | faction: from.entity})
  end

  defp restored(c), do: c

  defp alive?(%{ai: %{state: :dead}}), do: false
  defp alive?(c), do: not Map.get(c, :despawned, false)

  defp near?(%{entity: %{position: {x, y, z}}}, {px, py, pz}),
    do: :math.sqrt((x - px) ** 2 + (y - py) ** 2 + (z - pz) ** 2) <= @engage_range

  defp near?(_c, _position), do: false

  # What `Faction.units_hostile?/2` reads of the player: faction, reputation, and the position for
  # the engage range.
  defp player_unit(state, guid, info) do
    character = Map.get(info, :character) || %{}
    entity = Map.get(state.entities, guid)

    %{
      guid: guid,
      type: :player,
      faction: Map.get(character, :faction_id) || 166,
      reputation: ReputationCache.get(Map.get(character, :id)),
      position: entity && entity.position
    }
  end

  defp to_viewers(guid, %module{} = packet) do
    case CreatureViewers.viewers(guid) do
      [] ->
        :ok

      viewers ->
        {:ok, writer} = module.write(packet, PacketWriter.new())
        data = PacketWriter.to_binary(writer)
        Enum.each(viewers, &BezgelorProtocol.Connection.send_packet(&1, module.opcode(), data))
    end
  end
end
