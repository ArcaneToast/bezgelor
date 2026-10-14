defmodule BezgelorProtocol.Handler.MovementSpeedUpdateHandler do
  @moduledoc """
  Handles ClientPlayerMovementSpeedUpdate (0x063B): the player's movement mode,
  the Walk / Run / Sprint toggle (GameLib.CodeEnumMoveSpeed: 0 Walk, 1 Run,
  2 Sprint, registered at WildStar64.exe 0x14070c639; the client's default is
  Sprint, 0x14093de2e).

  Layout: the mode as a uint32 (the client's size function adds 32 bits,
  0x14007d000; its senders pass the mode integer, 0x1403b6a2e after
  ClientCombatOptions and 0x1404dafcd). An earlier version of this handler
  read the field as a float speed and checked it against speed limits; the
  client never sends a speed here, and movement isn't speed-checked anywhere
  else, so sprinting (+50% or +65% move speed) needs no allowance.

  The mode is kept in the session (the client reports it once, with its combat
  options, not on every zone change; `WorldEntryHandler` passes it to each
  zone the player enters) and given to the zone (`BezgelorWorld.Zone.Mobility`):
  out of combat in Sprint mode the player sprints.
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @modes 0..2

  @impl true
  def handle(payload, state) do
    case read(payload) do
      {:ok, mode} when mode in @modes ->
        session = state.session_data

        with world_id when not is_nil(world_id) <- session[:world_id],
             guid when not is_nil(guid) <- session[:entity_guid] do
          ZoneInstance.mobility({world_id, session[:instance_id] || 1}, guid, {:move_speed, mode})
        end

        {:ok, put_in(state.session_data[:move_speed_mode], mode)}

      {:ok, mode} ->
        Logger.warning("[Mobility] Unknown movement mode #{mode} (#{state.session_data[:character_name] || "?"})")
        {:ok, state}

      {:error, reason} ->
        Logger.warning("[Mobility] Failed to parse ClientPlayerMovementSpeedUpdate: #{inspect(reason)}")
        {:ok, state}
    end
  end

  @doc "Parse ClientPlayerMovementSpeedUpdate: the movement mode."
  @spec read(binary()) :: {:ok, non_neg_integer()} | {:error, term()}
  def read(payload) do
    with {:ok, mode, _reader} <- PacketReader.read_uint32(PacketReader.new(payload)),
         do: {:ok, mode}
  end
end
