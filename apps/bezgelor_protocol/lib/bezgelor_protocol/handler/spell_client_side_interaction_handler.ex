defmodule BezgelorProtocol.Handler.SpellClientSideInteractionHandler do
  @moduledoc """
  Handles ClientSpellClientSideInteraction (0x0805): the player answered the
  client-side interaction (yes/no, keypad, minigame) that a ServerSpellStart
  of a castMethod 5 spell opened (`BezgelorWorld.Zone.ClientSideInteractions`).

  Layout (client pack 0x1400943d0, sent only by the CSI completion callback
  0x1405465a0; NexusForever `ClientSpellClientSideInteraction`, no handler
  there): ServerUniqueId u32 (the server's cast id), CSIResponse 3 bits, u32
  (the spell's base spell id + 1, unused). The response is the code the
  client's interaction ends with: 3 started (sent once, before the result),
  1 success, 0 failure, 2 cancelled before it started
  (`BezgelorWorld.Zone.ClientSideInteractions.answer/1`).
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, %{server_unique_id: cast_id, response: response}} <- read(payload),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      Logger.info("[CSI] Character #{session[:character_id]}: cast #{cast_id} answered #{response}")
      ZoneInstance.client_side_interaction({world_id, session[:instance_id] || 1}, guid, cast_id, response)
    else
      {:error, reason} -> Logger.warning("[CSI] Failed to parse ClientSpellClientSideInteraction: #{inspect(reason)}")
      _ -> :ok
    end

    {:ok, state}
  end

  @doc "Parse ClientSpellClientSideInteraction."
  @spec read(binary()) :: {:ok, map()} | {:error, term()}
  def read(payload) do
    reader = PacketReader.new(payload)

    with {:ok, cast_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, response, reader} <- PacketReader.read_bits(reader, 3),
         {:ok, base, _reader} <- PacketReader.read_bits(reader, 32) do
      {:ok, %{server_unique_id: cast_id, response: response, spell4_base_plus_one: base}}
    end
  end
end
