defmodule BezgelorProtocol.Handler.DefaultAttackHandler do
  @moduledoc """
  Handles ClientCastDefaultAttack (0x00E3): the player's default attack (left click).

  Layout (NexusForever): one bit, which NexusForever calls ButtonPressed. The client
  (`FUN_140397850`) sets it when the attack should keep repeating, and sends the
  packet on every attempt (repeating while held), so each packet is one cast
  whatever the bit says. NexusForever has no handler; see
  `BezgelorWorld.Spell.DefaultAttack` for the spell it casts.
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, _packet} <- read(payload),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.default_attack({world_id, session[:instance_id] || 1}, guid)
    else
      {:error, reason} ->
        Logger.warning("[Cast] Failed to parse ClientCastDefaultAttack: #{inspect(reason)}")

      _ ->
        :ok
    end

    {:ok, state}
  end

  @doc "Parse ClientCastDefaultAttack."
  @spec read(binary()) :: {:ok, map()} | {:error, term()}
  def read(payload) do
    with {:ok, repeat, _reader} <- PacketReader.read_bit(PacketReader.new(payload)),
         do: {:ok, %{repeat: repeat == 1}}
  end
end
