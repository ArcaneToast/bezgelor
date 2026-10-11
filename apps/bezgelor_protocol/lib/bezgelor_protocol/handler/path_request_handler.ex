defmodule BezgelorProtocol.Handler.PathRequestHandler do
  @moduledoc """
  ClientPathChangeRequest (0x06B2) and ClientPathUnlockRequest (0x06BD): the
  player asks to activate or unlock a path from the path log. The zone
  instance that owns the player answers (`BezgelorWorld.Zone.PlayerPaths`,
  NexusForever `ClientPathChangeRequestHandler` / `ClientPathUnlockHandler`).
  """

  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.{ClientPathChangeRequest, ClientPathUnlockRequest}
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  defmodule Change do
    @moduledoc "ClientPathChangeRequest (0x06B2)."
    @behaviour BezgelorProtocol.Handler

    @impl true
    def handle(payload, state) do
      BezgelorProtocol.Handler.PathRequestHandler.run(
        ClientPathChangeRequest,
        payload,
        state,
        &{:change, &1.path, &1.use_tokens}
      )
    end
  end

  defmodule Unlock do
    @moduledoc "ClientPathUnlockRequest (0x06BD)."
    @behaviour BezgelorProtocol.Handler

    @impl true
    def handle(payload, state) do
      BezgelorProtocol.Handler.PathRequestHandler.run(
        ClientPathUnlockRequest,
        payload,
        state,
        &{:unlock, &1.path}
      )
    end
  end

  @doc false
  def run(module, payload, state, to_request) do
    session = state.session_data

    with {:ok, packet, _reader} <- module.read(PacketReader.new(payload)),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.path({world_id, session[:instance_id] || 1}, guid, to_request.(packet))
    else
      {:error, reason} -> Logger.warning("Failed to parse #{inspect(module)}: #{inspect(reason)}")
      _ -> :ok
    end

    {:ok, state}
  catch
    :exit, _ -> {:ok, state}
  end
end
