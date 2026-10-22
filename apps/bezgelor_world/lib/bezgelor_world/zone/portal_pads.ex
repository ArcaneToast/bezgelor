defmodule BezgelorWorld.Zone.PortalPads do
  @moduledoc """
  Instance portals a player walks into: the zone's side of the portals the client offers no
  click for.

  The client gives a unit the "InstancePortal" activation (entry 0x24 of its activation table
  at 0x140c48150, cursor "Instance", range 6) only when the unit's Creature2
  `instancePortalId` names an InstancePortal.tbl row of `instancePortalTypeEnum` 1 or 3
  (WildStar64.exe 1.7.8.16042, 0x140479d06: `FUN_1402092a0`, the InstancePortal table, then
  `type - 1 & ~2 == 0`). A portal of type 0 (an entrance: Stormtalon's Lair In 23700, the
  Ruins of Kel Voreth, the four Combat Training Room teleporters 71103, 71122, 71123, 71124)
  or 2 (an exit: Stormtalon's Lair Out 23701) has none, so right-click and F send nothing, and
  neither does a portal object with no row (the Combat Training Room's way out, 70970). Those
  are used by stepping into them, as the Eldan Teleporters are (`BezgelorWorld.Teleporters`):
  the server sees the player arrive on the portal and takes it through
  (`BezgelorWorld.Instances.portal_interact/2`, sent to the player's connection as
  `{:use_portal, unit_id}`): in, out, or the game mode dialog.

  ## The rule

  A walk-in portal (`walk_in?/1`) is an InstancePortal object (Creature2 CreationTypeEnum 14)
  with no activate spell and no clickable portal row, whose destination the server knows
  (`Instances.portal/1`). It fires when the player steps within `radius/0` of it, under the
  Eldan Teleporters' rule (`Teleporters.step/4`): never for a player first seen inside it
  (arrival, login), armed again once the player has left it by the re-arm margin. A portal the
  player does not see (a quest-state gate, `Zone.VisibilityGates`: the Dominion Tanking
  teleporter 71103 shows only with 10037 or 10069 accepted) never fires, and one that appears
  under the player waits until it steps off and on again.

  Designed (docs/design/designed-values.md, "Instanced maps"): the radius, and that a portal
  of these types is used by walking into it. Logs `[Portal]`; telemetry
  `[:bezgelor, :portal_pad, :use]` with `creature_id` and `world_id`. Switch:
  `config :bezgelor_world, :portal_pads, false`.
  """

  require Logger

  alias BezgelorData.Store
  alias BezgelorWorld.{Instances, Teleporters}
  alias BezgelorWorld.Zone.Creatures

  @instance_portal 14
  # InstancePortal.tbl instancePortalTypeEnum the client offers a click for (0x140479d06).
  @clickable [1, 3]
  # The Dominion training teleporters' own WorldLocation2 (50307 Bloodfire Village, 50310
  # Lightreach Mission: the QuestDirection locations the pads stand on) have radius 3.
  @default_radius 3.0

  @type pad :: %{
          id: non_neg_integer(),
          guid: non_neg_integer(),
          creature_id: non_neg_integer(),
          position: {float(), float(), float()}
        }

  @doc "Is the feature on? `config :bezgelor_world, :portal_pads, false` turns it off."
  @spec enabled?() :: boolean()
  def enabled?, do: Application.get_env(:bezgelor_world, :portal_pads, true)

  @doc "The trigger radius of a walk-in portal; `config :bezgelor_world, :portal_pad_radius`."
  @spec radius() :: float()
  def radius, do: Application.get_env(:bezgelor_world, :portal_pad_radius, @default_radius) / 1

  @doc """
  Is Creature2 `creature_id` an instance portal a player uses by walking into it: an
  InstancePortal object with no activate spell, whose portal row (if any) is not one the
  client offers a click for, and whose destination the server knows.
  """
  @spec walk_in?(non_neg_integer()) :: boolean()
  def walk_in?(creature_id) do
    with {:ok, creature} <- Store.get_creature_full(creature_id),
         @instance_portal <- Map.get(creature, :CreationTypeEnum),
         true <- no_activate_spell?(creature),
         false <- clickable?(Map.get(creature, :instancePortalId) || 0),
         {:ok, _portal} <- Instances.portal(creature_id) do
      true
    else
      _ -> false
    end
  end

  defp no_activate_spell?(creature),
    do:
      Enum.all?(0..3, &((Map.get(creature, String.to_atom("spell4IdActivate0#{&1}")) || 0) == 0))

  defp clickable?(0), do: false

  defp clickable?(portal_id) do
    case Store.get_instance_portal(portal_id) do
      {:ok, %{instancePortalTypeEnum: type}} -> type in @clickable
      _ -> false
    end
  end

  @doc "The walk-in portals among a zone's creatures (empty when the feature is off)."
  @spec index(Creatures.t() | term()) :: [pad()]
  def index(%Creatures{} = creatures) do
    if enabled?() do
      walk_in =
        creatures
        |> Creatures.list()
        |> Enum.map(& &1.entity.creature_id)
        |> Enum.uniq()
        |> Enum.filter(&walk_in?/1)

      for creature <- Creatures.list(creatures), creature.entity.creature_id in walk_in do
        %{
          id: creature.entity.guid,
          guid: creature.entity.guid,
          creature_id: creature.entity.creature_id,
          position: Map.get(creature, :spawn_position) || creature.entity.position
        }
      end
    else
      []
    end
  end

  def index(_creatures), do: []

  @doc """
  Player `guid` moved to `position`: a walk-in portal it stepped into (and sees) is used, by
  its connection (`{:use_portal, unit_id}`). The per-player state is `:portal_pads` in its
  player info (`Teleporters.state()`).
  """
  @spec moved(map(), non_neg_integer(), {float(), float(), float()}) :: map()
  def moved(state, guid, position) do
    with [_ | _] = pads <- Map.get(state, :portal_pads, []),
         %{} = info <- state.player_info[guid] do
      {fired, disarmed} = Teleporters.step(pads, position, Map.get(info, :portal_pads), radius())
      state = put_in(state.player_info[guid], Map.put(info, :portal_pads, disarmed))

      if fired && not hidden?(info, fired.guid),
        do: use_pad(state, guid, info, fired),
        else: state
    else
      _ -> state
    end
  end

  @doc """
  Player `guid` was carried within the zone (an in-world teleport): the next move disarms the
  portals it stands in instead of using them, as at a world entry.
  """
  @spec arrived(map(), non_neg_integer()) :: map()
  def arrived(state, guid) do
    case state.player_info[guid] do
      %{} = info -> put_in(state.player_info[guid], Map.delete(info, :portal_pads))
      _ -> state
    end
  end

  # A unit the player's quest state does not show (Zone.VisibilityGates), or one it used up.
  defp hidden?(info, unit_id) do
    MapSet.member?(Map.get(info, :gated_units) || MapSet.new(), unit_id) or
      MapSet.member?(Map.get(info, :hidden_units) || MapSet.new(), unit_id)
  end

  defp use_pad(state, guid, info, pad) do
    case info do
      %{connection: connection} when is_pid(connection) ->
        name = Map.get(info.character || %{}, :name) || guid

        Logger.info(
          "[Portal] #{name} steps into portal #{pad.creature_id} (unit #{pad.guid}) in world #{state.zone_id}"
        )

        :telemetry.execute([:bezgelor, :portal_pad, :use], %{count: 1}, %{
          creature_id: pad.creature_id,
          world_id: state.zone_id
        })

        send(connection, {:use_portal, pad.guid})
        state

      _ ->
        state
    end
  end
end
