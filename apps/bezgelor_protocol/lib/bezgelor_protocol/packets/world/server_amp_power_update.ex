defmodule BezgelorProtocol.Packets.World.ServerAmpPowerUpdate do
  @moduledoc """
  ServerAmpPowerUpdate (0x01A1): AMP power beyond the level's.

  ```
  bonus_power : 16 bits (signed)
  ```

  The client keeps this as `BonusPower` and recomputes its total AMP power
  (`BezgelorData.Abilities.amp_power/2`: 7 + the levels above 10 + the bonus,
  from level 10), then fires `CharacterEldanAugmentationsUpdated` (handler at
  0x1403f0f5a). NexusForever never sends it.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct bonus_power: 0

  @impl true
  def opcode, do: :server_amp_power_update

  @impl true
  def write(%__MODULE__{bonus_power: power}, writer),
    do: {:ok, PacketWriter.write_bits(writer, Bitwise.band(power, 0xFFFF), 16)}
end
