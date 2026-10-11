defmodule BezgelorProtocol.Packets.World.ServerRealmBroadcast do
  @moduledoc """
  ServerRealmBroadcast (0x03E1), NexusForever layout: a realm-wide announcement
  (NexusForever's `!broadcast message` command sends it to every session).

    * `tier` 2 bits (BroadcastTier): 0 High (notification window and chat
      line), 1 Medium (centre-screen notice and chat line), 2 Low (chat line)
    * `message` wide string

  NexusForever notes the client accepts it in game, at character select and
  at realm select.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @tiers %{high: 0, medium: 1, low: 2}

  defstruct tier: 1, message: ""

  @type tier :: :high | :medium | :low

  @impl true
  def opcode, do: :server_realm_broadcast

  @doc "A broadcast at `tier` (`:high`, `:medium` or `:low`)."
  @spec new(tier(), String.t()) :: %__MODULE__{}
  def new(tier, message) when is_map_key(@tiers, tier) and is_binary(message),
    do: %__MODULE__{tier: Map.fetch!(@tiers, tier), message: message}

  @doc "The BroadcastTier names."
  @spec tiers() :: [tier()]
  def tiers, do: Map.keys(@tiers)

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.tier, 2)
     |> PacketWriter.write_wide_string(p.message)}
  end
end
