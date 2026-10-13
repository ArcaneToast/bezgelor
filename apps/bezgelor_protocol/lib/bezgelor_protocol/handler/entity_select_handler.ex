defmodule BezgelorProtocol.Handler.EntitySelectHandler do
  @moduledoc """
  Handler for ClientEntitySelect packets.

  Called when the player selects/targets an entity in the game world.
  A GUID of 0 means the player has deselected their current target.

  The target goes to the player's zone instance (NexusForever
  `ClientEntityTargetHandler` -> `Player.SetTarget`), where casts such as the
  default attack use it as their primary target.
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance, BezgelorWorld.BugReport.Activity]}

  alias BezgelorProtocol.Packets.World.ClientEntitySelect
  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance


  @impl true
  def handle(payload, state) do
    reader = PacketReader.new(payload)
    {:ok, packet, _reader} = ClientEntitySelect.read(reader)

    session = state.session_data

    with world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.set_target({world_id, session[:instance_id] || 1}, guid, packet.guid)
      # The target, for a bug report's context (BezgelorWorld.BugReport.Activity).
      BezgelorWorld.BugReport.Activity.target(session[:character_id], packet.guid)
    end

    {:ok, state}
  end
end
