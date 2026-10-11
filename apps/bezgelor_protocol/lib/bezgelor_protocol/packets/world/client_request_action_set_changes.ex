defmodule BezgelorProtocol.Packets.World.ClientRequestActionSetChanges do
  @moduledoc """
  ClientRequestActionSetChanges (0x00B1): the player edited a Limited Action
  Set (NexusForever `ClientRequestActionSetChanges`).

  ```
  count            : 4 bits, then each action: Spell4Base id uint32 (0 = empty)
  action_set_index : 3 bits
  count            : 5 bits, then each ActionTier: Action 18 bits, Tier uint8
  count            : 7 bits, then each AMP id uint16
  ```
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct actions: [], action_set_index: 0, action_tiers: [], amps: []

  @impl true
  def opcode, do: :client_request_action_set_changes

  @impl true
  def read(reader) do
    with {:ok, count, reader} <- PacketReader.read_bits(reader, 4),
         {:ok, actions, reader} <- repeat(reader, count, &PacketReader.read_uint32/1),
         {:ok, index, reader} <- PacketReader.read_bits(reader, 3),
         {:ok, count, reader} <- PacketReader.read_bits(reader, 5),
         {:ok, tiers, reader} <- repeat(reader, count, &read_tier/1),
         {:ok, count, reader} <- PacketReader.read_bits(reader, 7),
         {:ok, amps, reader} <- repeat(reader, count, &PacketReader.read_uint16/1) do
      {:ok, %__MODULE__{actions: actions, action_set_index: index, action_tiers: tiers, amps: amps},
       reader}
    end
  end

  defp read_tier(reader) do
    with {:ok, action, reader} <- PacketReader.read_bits(reader, 18),
         {:ok, tier, reader} <- PacketReader.read_bits(reader, 8),
         do: {:ok, {action, tier}, reader}
  end

  defp repeat(reader, 0, _fun), do: {:ok, [], reader}

  defp repeat(reader, n, fun) do
    with {:ok, value, reader} <- fun.(reader),
         {:ok, rest, reader} <- repeat(reader, n - 1, fun),
         do: {:ok, [value | rest], reader}
  end
end
