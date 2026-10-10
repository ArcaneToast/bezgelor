defmodule BezgelorProtocol.Handler.SpellStopCastHandler do
  @moduledoc """
  Handles ClientSpellStopCast (0x0801): the player cancelled a cast.

  Layout (NexusForever): ServerUniqueId uint32, CastResult 9 bits, Cancelled bit.
  Like NexusForever, the client's CastResult (SpellCancelled or SpellInterrupted)
  isn't used yet; the cast is cancelled with SpellCancelled.
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, %{server_unique_id: cast_id}} <- read(payload),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.stop_cast({world_id, session[:instance_id] || 1}, guid, cast_id)
    else
      {:error, reason} ->
        Logger.warning("[Cast] Failed to parse ClientSpellStopCast: #{inspect(reason)}")

      _ ->
        :ok
    end

    {:ok, state}
  end

  @doc "Parse ClientSpellStopCast."
  @spec read(binary()) :: {:ok, map()} | {:error, term()}
  def read(payload) do
    reader = PacketReader.new(payload)

    with {:ok, cast_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, cast_result, reader} <- PacketReader.read_bits(reader, 9),
         {:ok, cancelled, _reader} <- PacketReader.read_bit(reader) do
      {:ok, %{server_unique_id: cast_id, cast_result: cast_result, cancelled: cancelled == 1}}
    end
  end
end
