defmodule BezgelorProtocol.Handler.CancelEffectHandler do
  @moduledoc """
  Handles ClientCancelEffect (0x0802): the player right-clicked one of its
  buffs to cancel it. Layout (NexusForever, the client's 4-byte struct):
  ServerUniqueId uint32, the cast that applied the buff.

  The zone removes the player's auras of that cast when its spell may be
  cancelled (`BezgelorWorld.Spell.Auras.cancellable?/1`: Spell4Base
  spellClass BuffDispellable or BuffNonDispelRightClickOk) and sends
  ServerSpellBuffRemove. NexusForever answers with ServerSpellFinish and
  removes nothing.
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
      ZoneInstance.cancel_effect({world_id, session[:instance_id] || 1}, guid, cast_id)
    else
      {:error, reason} ->
        Logger.warning("[Auras] Failed to parse ClientCancelEffect: #{inspect(reason)}")

      _ ->
        :ok
    end

    {:ok, state}
  end

  @doc "Parse ClientCancelEffect."
  @spec read(binary()) :: {:ok, map()} | {:error, term()}
  def read(payload) do
    with {:ok, cast_id, _reader} <- PacketReader.read_uint32(PacketReader.new(payload)),
         do: {:ok, %{server_unique_id: cast_id}}
  end
end
