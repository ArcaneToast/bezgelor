defmodule BezgelorProtocol.Packets.World.ServerCombatReward do
  @moduledoc """
  ServerCombatReward (0x0919): NexusForever `CurrencyManager` sends it with a
  currency's new total whenever it changes (also used in combat for momentum).

  NexusForever layout (field names kept): `Stat 5 bits (CurrencyType id - 1
  for currencies), NewValue u64, CombatRewardId u32, TargetUnitId u32`.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct stat: 0, new_value: 0, combat_reward_id: 0, target_unit_id: 0

  @impl true
  def opcode, do: :server_combat_reward

  @doc "The packet for a currency (CurrencyType id) now at `amount`."
  def currency(currency_type_id, amount),
    do: %__MODULE__{stat: currency_type_id - 1, new_value: amount}

  @impl true
  def write(%__MODULE__{} = p, writer) do
    writer =
      writer
      |> PacketWriter.write_bits(p.stat, 5)
      |> PacketWriter.write_uint64(p.new_value)
      |> PacketWriter.write_uint32(p.combat_reward_id)
      |> PacketWriter.write_uint32(p.target_unit_id)

    {:ok, writer}
  end
end
