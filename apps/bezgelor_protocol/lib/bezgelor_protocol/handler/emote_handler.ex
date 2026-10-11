defmodule BezgelorProtocol.Handler.EmoteHandler do
  @moduledoc """
  Handles ClientEmote (0x037E): the player played an emote; everyone else in
  the zone sees it (NexusForever `ClientEmoteHandler` -> ServerEmote to the
  visible players). Layout: EmoteId 14 bits, Seed uint32, TargetUnitId uint32,
  Targeted 1 bit, Silent 1 bit.
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ServerEmote
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, emote} <- read(payload),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.broadcast_packet(
        {world_id, session[:instance_id] || 1},
        %ServerEmote{
          emotes_id: emote.emote_id,
          seed: emote.seed,
          source_unit_id: guid,
          target_unit_id: emote.target_unit_id,
          targeted: emote.targeted,
          silent: emote.silent
        },
        guid
      )
    else
      {:error, reason} -> Logger.warning("Failed to parse ClientEmote: #{inspect(reason)}")
      _ -> :ok
    end

    {:ok, state}
  end

  @doc "Parse ClientEmote."
  @spec read(binary()) :: {:ok, map()} | {:error, term()}
  def read(payload) do
    r = PacketReader.new(payload)

    with {:ok, emote_id, r} <- PacketReader.read_bits(r, 14),
         {:ok, seed, r} <- PacketReader.read_uint32(r),
         {:ok, target, r} <- PacketReader.read_uint32(r),
         {:ok, targeted, r} <- PacketReader.read_bit(r),
         {:ok, silent, _r} <- PacketReader.read_bit(r) do
      {:ok, %{emote_id: emote_id, seed: seed, target_unit_id: target, targeted: targeted == 1, silent: silent == 1}}
    end
  end
end
