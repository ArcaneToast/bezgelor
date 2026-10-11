defmodule BezgelorProtocol.Packets.World.ClientStuck do
  @moduledoc """
  ClientStuck (0x0831): sent by `GameLib.SupportStuck(eAction)` from the Stuck
  window (/stuck) and the Recall button. NexusForever defines the message and
  its `UnstickType` but has no handler.

  Layout from the client's pack function (WildStar64 0x14007c7c0): `action`
  3 bits, then a uint32 (`cast_id`).

  Actions (NexusForever `UnstickType`, confirmed by the client: the sender,
  `0x14053bcc0`, picks the spell from GameFormula 971 / 972 / 994):

    * 1 `RecallBind`: recall to the bind point, Spell4 49881
      ("Recall - Transmat [10s cast]");
    * 2 `RecallHouse`: recall to the residence, Spell4 49882;
    * 3 `RecallDeath`: the "free suicide" unstuck, Spell4 52577 (or 53455, which
      damages equipment, when it is on cooldown).

  The client has already checked it can cast that spell (`0x1403988d0`) and
  sends this message instead of ClientCastSpell; `cast_id` is the cast's unique
  id the client numbered (`ClientSpellCastUniqueId`, as in ClientCastSpell), the
  id the server's cast results echo.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct action: 0, cast_id: 0

  @recall_bind 1
  @recall_house 2
  @recall_death 3

  @impl true
  def opcode, do: :client_stuck

  @doc "UnstickType.RecallTransmat: recall to the bind point."
  def recall_bind, do: @recall_bind

  @doc "UnstickType.RecallHouse: recall to the residence."
  def recall_house, do: @recall_house

  @doc "UnstickType.FreeSuicide."
  def recall_death, do: @recall_death

  @impl true
  def read(reader) do
    with {:ok, action, reader} <- PacketReader.read_bits(reader, 3),
         {:ok, cast_id, reader} <- PacketReader.read_bits(reader, 32) do
      {:ok, %__MODULE__{action: action, cast_id: cast_id}, reader}
    end
  end
end
