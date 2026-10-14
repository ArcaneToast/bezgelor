defmodule BezgelorProtocol.Handler.ResurrectRequestHandler do
  @moduledoc """
  Handles ClientResurrectRequest (0x00E4, no fields): the player asked to
  resurrect its current target, a dead player (the "Resurrect" interaction).
  NexusForever `ClientResurrectRequestHandler`: the player casts its class's
  resurrection spell at the target; the spell's Resurrect effect sends the
  dead player the request. The zone instance does it
  (`BezgelorWorld.Zone.DeathHooks.resurrect_other/3`).
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  @impl true
  def handle(_payload, state) do
    session = state.session_data

    with world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.resurrect_other({world_id, session[:instance_id] || 1}, guid)
    end

    {:ok, state}
  end
end
