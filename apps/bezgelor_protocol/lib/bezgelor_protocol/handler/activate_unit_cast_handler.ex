defmodule BezgelorProtocol.Handler.ActivateUnitCastHandler do
  @moduledoc """
  Handles ClientActivateUnitCast (0x0097): the player used a unit with an
  activate spell (a quest object such as a Trapped Survivor). Layout
  (NexusForever): ClientSpellCastUniqueId u32, UnitId u32. The zone instance
  credits the quest objectives (NexusForever `ClientActivateUnitCastHandler`).
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, %{unit_id: unit_id}} <- read(payload),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.activate_unit({world_id, session[:instance_id] || 1}, guid, unit_id, :cast)
    else
      {:error, reason} -> Logger.warning("Failed to parse ClientActivateUnitCast: #{inspect(reason)}")
      _ -> :ok
    end

    {:ok, state}
  end

  @doc "Parse ClientActivateUnitCast."
  @spec read(binary()) :: {:ok, map()} | {:error, term()}
  def read(payload) do
    reader = PacketReader.new(payload)

    with {:ok, cast_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, unit_id, _reader} <- PacketReader.read_uint32(reader) do
      {:ok, %{client_cast_id: cast_id, unit_id: unit_id}}
    end
  end
end
