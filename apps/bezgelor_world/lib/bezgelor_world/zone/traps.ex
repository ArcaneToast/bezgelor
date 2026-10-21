defmodule BezgelorWorld.Zone.Traps do
  @moduledoc """
  The traps a zone's players placed (SummonTrap, `BezgelorWorld.Spell.Traps` has the evidence):
  Tether Mine's mine.

    * **Placed** (`summon/4`): the trap's Creature2 where the effect landed, facing as its owner,
      on the owner's faction and level, as the entity type its Creature2 `CreationTypeEnum` names;
      it never wanders, aggroes or comes back.
    * **Armed** after the row's delay, it watches its reach every creature tick (`tick/3`): the
      first unit the owner may hurt within it (`Spell.Caster.damageable?/2`, the nearest) sets it
      off. The owner casts the trap's spell at that unit, placed at the trap
      (`ground_position`), parented to the spell that placed it; the trap is gone.
    * **Gone** when its duration runs out, when it goes off, and when its owner leaves the zone.

  Kept in the zone's state under `:traps` (`%{guid => trap}`). Designed where the data is silent
  (docs/design/designed-values.md, "Spells: auras and effects").
  """

  require Logger

  alias BezgelorProtocol.Packets.World.ServerEntityCreate
  alias BezgelorWorld.Zone.Creatures

  @doc "The zone's traps (`%{guid => trap}`)."
  @spec traps(map()) :: %{non_neg_integer() => map()}
  def traps(state), do: Map.get(state, :traps) || %{}

  @doc """
  Place `trap` (`Spell.Traps.trap/4`) for `owner` (a player of the zone, with `faction` and
  `level`). Returns the state and the trap unit's guid (nil when its creature can't be spawned).
  """
  @spec summon(map(), non_neg_integer(), map(), keyword()) :: {map(), non_neg_integer() | nil}
  def summon(state, owner, trap, opts) do
    now = Keyword.fetch!(opts, :now)
    faction = Keyword.get(opts, :faction)
    {x, y, z} = trap.position

    spawn_def =
      %{
        creature_id: trap.creature_id,
        position: [x, y, z],
        rotation: {trap.yaw, 0.0, 0.0},
        entity_type: entity_type(trap.creature_id),
        stat_overrides: [%{stat_id: 10, value: (Keyword.get(opts, :level) || 1) / 1}],
        respawn_time_ms: 0,
        trap: owner
      }
      |> then(&if(faction, do: Map.merge(&1, %{faction1: faction, faction2: faction}), else: &1))

    case Creatures.spawn_dynamic(state.zone_creatures, spawn_def) do
      {{:ok, guid}, zone_creatures} ->
        record =
          Map.merge(trap, %{
            guid: guid,
            owner: owner,
            armed_at: now + (trap.arm_ms || 0),
            expires_at: if((trap.duration_ms || 0) > 0, do: now + trap.duration_ms)
          })

        Logger.debug(
          "[Traps] #{owner} placed trap #{guid} (creature #{trap.creature_id}, spell #{trap.spell4_id}) " <>
            "at #{inspect(trap.position)}"
        )

        state = %{state | zone_creatures: zone_creatures}
        {Map.put(state, :traps, Map.put(traps(state), guid, record)), guid}

      {{:error, reason}, _} ->
        Logger.warning(
          "[Traps] #{owner}: trap creature #{trap.creature_id} not placed: #{inspect(reason)}"
        )

        {state, nil}
    end
  end

  @doc """
  Every trap's tick: an expired trap goes; an armed one whose reach holds a foe of its owner goes
  off. `foe.(owner, position, radius)` is the guid of the nearest unit the owner may hurt within
  `radius` of `position`, or nil. Returns the state and the casts (`{owner_guid, request}`) for the
  zone to run with the owners' casters.
  """
  @spec tick(map(), integer(), (non_neg_integer(), tuple(), float() -> non_neg_integer() | nil)) ::
          {map(), [{non_neg_integer(), map()}]}
  def tick(state, now, foe) do
    Enum.reduce(traps(state), {state, []}, fn {guid, trap}, {state, casts} ->
      cond do
        is_integer(trap.expires_at) and trap.expires_at <= now ->
          {remove(state, guid), casts}

        trap.armed_at > now ->
          {state, casts}

        target = foe.(trap.owner, trap.position, trap.radius) ->
          Logger.debug("[Traps] trap #{guid} of #{trap.owner} went off on #{target}")
          {remove(state, guid), casts ++ [{trap.owner, request(trap, target)}]}

        true ->
          {state, casts}
      end
    end)
  end

  @doc "The cast a trap that went off on `target` makes its owner cast."
  @spec request(map(), non_neg_integer()) :: map()
  def request(trap, target) do
    %{
      spell4_id: trap.spell4_id,
      target_id: target,
      ground_position: trap.position,
      user_initiated: false,
      parent_spell4_id: trap.source_spell4_id,
      root_spell4_id: trap.source_spell4_id
    }
  end

  @doc "Remove a trap and its unit."
  @spec remove(map(), non_neg_integer()) :: map()
  def remove(state, guid) do
    state = %{state | zone_creatures: Creatures.remove(state.zone_creatures, guid)}
    Map.put(state, :traps, Map.delete(traps(state), guid))
  end

  @doc "Its owner left the zone: its traps go."
  @spec left(map(), non_neg_integer()) :: map()
  def left(state, owner) do
    traps(state)
    |> Enum.filter(fn {_guid, trap} -> trap.owner == owner end)
    |> Enum.reduce(state, fn {guid, _trap}, state -> remove(state, guid) end)
  end

  # The trap's Creature2 CreationTypeEnum, when the creature pipeline spawns that kind (Tether
  # Mine's 26850: 0, a NonPlayer unit), else NonPlayer.
  defp entity_type(creature_id) do
    type =
      case BezgelorData.get_creature(creature_id) do
        {:ok, c} -> Map.get(c, :creation_type, 0) || 0
        _ -> 0
      end

    if type in ServerEntityCreate.unit_model_types(), do: type, else: 0
  end
end
