defmodule BezgelorProtocol.Handler.ActionSetChangesHandler do
  @moduledoc """
  Handles ClientRequestActionSetChanges (0x00B1): the player rearranged a
  Limited Action Set (NexusForever `ClientRequestActionSetChangesHandler`).

  Each action names the Spell4Base for UI slot 0, 1, ... (0 empties it); only
  abilities the character knows are kept. The set is saved, the client gets
  the resulting ServerActionSet back, and the zone instance learns the active
  set (spell prerequisites such as the Warrior auto-attack read it).

  Not yet handled: ability tiers (ActionTiers, which spend ability points) and
  AMPs.
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorDb.ActionSets
  alias BezgelorProtocol.{PacketReader, PacketWriter}
  alias BezgelorProtocol.Packets.World.{ClientRequestActionSetChanges, ServerActionSet}
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @active_spec 0

  @impl true
  def handle(payload, state) do
    case ClientRequestActionSetChanges.read(PacketReader.new(payload)) do
      {:ok, packet, _reader} ->
        {:ok, apply_changes(packet, state)}

      {:error, reason} ->
        Logger.warning("Failed to parse ClientRequestActionSetChanges: #{inspect(reason)}")
        {:ok, state}
    end
  end

  @doc "The slots a request results in: `%{slot => spell4_base_id}` of known abilities."
  @spec slots([non_neg_integer()], [non_neg_integer()]) :: %{non_neg_integer() => non_neg_integer()}
  def slots(actions, known) do
    known = MapSet.new(known)

    for {base, slot} <- Enum.with_index(actions),
        base != 0,
        MapSet.member?(known, base),
        into: %{},
        do: {slot, base}
  end

  defp apply_changes(packet, state) do
    session = state.session_data
    slots = slots(packet.actions, session[:abilities] || [])
    spec = packet.action_set_index

    if character_id = session[:character_id] do
      case ActionSets.put(character_id, spec, slots) do
        {:ok, _} -> :ok
        error -> Logger.warning("Action set #{spec} not saved: #{inspect(error)}")
      end
    end

    {:ok, writer} =
      ServerActionSet.write(%ServerActionSet{spec_index: spec, spells: slots}, PacketWriter.new())

    send(self(), {:send_packet, :server_action_set, PacketWriter.to_binary(writer)})

    with @active_spec <- spec,
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.set_action_set({world_id, session[:instance_id] || 1}, guid, Map.values(slots))
    end

    put_in(state.session_data[:action_sets], Map.put(session[:action_sets] || %{}, spec, slots))
  rescue
    error ->
      Logger.warning("Action set change failed: #{Exception.message(error)}")
      state
  end
end
