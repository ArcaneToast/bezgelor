defmodule BezgelorProtocol.Handler.ActivateUnitCastHandler do
  @moduledoc """
  Handles ClientActivateUnitCast (0x0097): the player used a unit with an
  activate spell (a quest object such as a Trapped Survivor). Layout
  (NexusForever): ClientSpellCastUniqueId u32, UnitId u32. The zone instance
  starts the unit's activate spell as the player's cast and credits the quest
  objectives when it succeeds. The cast id is the id of the client's own spell object
  (the same field ClientCastSpell carries): a refused cast answers it
  (ServerSpellCastResult). Whether the client also wants ServerSpellConfirmCast for a
  successful one is unverified (see docs/research/2026-10-16-unit-activation.md).
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, %{unit_id: unit_id, client_cast_id: cast_id}} <- read(payload),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.activate_unit({world_id, session[:instance_id] || 1}, guid, unit_id, :cast, cast_id)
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
