defmodule BezgelorProtocol.Handler.ResurrectAcceptHandler do
  @moduledoc """
  Handles ClientResurrectAccept (0x015A): a dead player picked a resurrection
  option from ServerResurrectionShow. The zone instance resurrects it
  (NexusForever `ResurrectionManager.Resurrect`).
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientResurrectAccept
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, packet, _reader} <- ClientResurrectAccept.read(PacketReader.new(payload)),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.resurrect({world_id, session[:instance_id] || 1}, guid, packet.rez_type)
    else
      {:error, reason} ->
        Logger.warning("Failed to parse ClientResurrectAccept: #{inspect(reason)}")

      _ ->
        :ok
    end

    {:ok, state}
  end
end
