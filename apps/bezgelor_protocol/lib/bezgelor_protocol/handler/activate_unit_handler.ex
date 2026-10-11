defmodule BezgelorProtocol.Handler.ActivateUnitHandler do
  @moduledoc """
  Handles ClientActivateUnit (0x00B3): the player used a unit that has no
  activate spell - a datacube, the plain "press F" objects. Layout: UnitId u32
  (NexusForever `ClientActivateUnit`).

  NexusForever calls `OnActivate` only, which is where datacubes are picked up.
  Quest and path objectives are credited by `ClientActivateUnitCast`
  (`BezgelorProtocol.Handler.ActivateUnitCastHandler`), as there; the zone
  instance does the same here for lore only (`mode: :plain`).
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.Lore.ClientActivateUnit
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, %ClientActivateUnit{unit_id: unit_id}, _reader} <- ClientActivateUnit.read(PacketReader.new(payload)),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.activate_unit({world_id, session[:instance_id] || 1}, guid, unit_id, :plain)
    else
      {:error, reason} -> Logger.warning("[Lore] Failed to parse ClientActivateUnit: #{inspect(reason)}")
      _ -> :ok
    end

    {:ok, state}
  end
end
