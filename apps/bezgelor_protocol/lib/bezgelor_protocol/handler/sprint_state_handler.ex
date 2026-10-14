defmodule BezgelorProtocol.Handler.SprintStateHandler do
  @moduledoc """
  Handles ClientSetSprintState (0x017E): the sprint key went down (true) or up
  (false).

  Layout: one bit (the client's pack function writes `value != 0`,
  WildStar64.exe 0x14007e610). The client sends true after checking the sprint
  spell it expects (0x1403980a0: Sprint 1316 in combat, Sprint - Tier 2 80529
  out of combat in Run mode), and false on release when it doesn't know the
  sprint cast (otherwise it cancels the cast with ClientSpellStopCast). The
  zone decides the same way (`BezgelorWorld.Zone.Mobility`).
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, pressed?} <- read(payload),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.mobility({world_id, session[:instance_id] || 1}, guid, {:sprint, pressed?})
    else
      {:error, reason} -> Logger.warning("[Mobility] Failed to parse ClientSetSprintState: #{inspect(reason)}")
      _ -> :ok
    end

    {:ok, state}
  end

  @doc "Parse ClientSetSprintState: pressed or released."
  @spec read(binary()) :: {:ok, boolean()} | {:error, term()}
  def read(payload) do
    with {:ok, bit, _reader} <- PacketReader.read_bit(PacketReader.new(payload)),
         do: {:ok, bit == 1}
  end
end
