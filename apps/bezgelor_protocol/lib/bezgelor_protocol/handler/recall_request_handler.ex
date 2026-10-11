defmodule BezgelorProtocol.Handler.RecallRequestHandler do
  @moduledoc """
  ClientCastBindPointSpell (0x0098, `BindPoint`) and ClientStuck (0x0831,
  `Stuck`): recall requests NexusForever doesn't handle. They're decoded
  (layouts from the client's pack functions) and logged, nothing else: what
  the client expects in reply, which spell a recall casts and where a bind
  point is aren't known yet (see docs/research/2026-10-10-travel.md).
  """

  require Logger

  @doc false
  def log(module, payload, state) do
    case module.read(BezgelorProtocol.PacketReader.new(payload)) do
      {:ok, packet, _} ->
        Logger.info("Recall request not handled (not in NexusForever): #{inspect(packet)}")

      {:error, reason} ->
        Logger.warning("Could not parse #{inspect(module)} #{Base.encode16(payload)}: #{inspect(reason)}")
    end

    {:ok, state}
  end

  defmodule BindPoint do
    @moduledoc "ClientCastBindPointSpell: logged (see `BezgelorProtocol.Handler.RecallRequestHandler`)."
    @behaviour BezgelorProtocol.Handler

    @impl true
    def handle(payload, state),
      do:
        BezgelorProtocol.Handler.RecallRequestHandler.log(
          BezgelorProtocol.Packets.World.ClientCastBindPointSpell,
          payload,
          state
        )
  end

  defmodule Stuck do
    @moduledoc "ClientStuck: logged (see `BezgelorProtocol.Handler.RecallRequestHandler`)."
    @behaviour BezgelorProtocol.Handler

    @impl true
    def handle(payload, state),
      do:
        BezgelorProtocol.Handler.RecallRequestHandler.log(
          BezgelorProtocol.Packets.World.ClientStuck,
          payload,
          state
        )
  end
end
