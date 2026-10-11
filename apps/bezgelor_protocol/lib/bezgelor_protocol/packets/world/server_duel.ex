defmodule BezgelorProtocol.Packets.World.ServerDuel do
  @moduledoc """
  The duel family's server messages (layouts from the client's unpack
  functions; NexusForever has the same models but never sends them). What the
  client does with each one (decompiled handlers, see
  `docs/research/2026-10-11-duels.md`):

  | Message | Client handler |
  |---|---|
  | ServerDuelChallenge 0x0896 | challenger: state Pending, "You've challenged %s to a duel."; opponent: state WaitingToAccept (the accept prompt), "%s has challenged you to a duel."; anyone else: "%s has challenged %s to a duel." |
  | ServerDuelCountdown 0x0893 | opponent: state Pending; every receiver: DuelAccepted(GameFormula 896 / 1000 s) starts the chat countdown |
  | ServerDuelStart 0x0895 | either duelist: state Dueling; others ignore it |
  | ServerDuelResult 0x0894 | Reason 5: state None and "Duel canceled." for *any* receiver; otherwise the duelists' state goes to None and a line per reason (0 defeated, 4 declined, else forfeited) for winner, loser and onlookers (onlookers get nothing for 4) |
  | ServerDuelFailure 0x00EB | a refusal line (Reason 1-18) |
  | ServerDuelLeftArea 0x0114 | DuelLeftArea(GameFormula 953 / 1000 s): the "return or forfeit" countdown |
  | ServerDuelCancelWarning 0x00C1 | DuelCancelWarning: closes that warning |

  `BezgelorWorld.Zone.Duels` decides who gets which.
  """

  # Reasons of ServerDuelResult (NexusForever DuelFinishReason; the client
  # treats 1-3 alike).
  @doc false
  def reasons,
    do: %{defeated: 0, left_area: 1, forfeit: 2, forfeit_other: 3, declined: 4, cancelled: 5}
end

defmodule BezgelorProtocol.Packets.World.ServerDuelChallenge do
  @moduledoc "ServerDuelChallenge (0x0896): ChallengerUnitId u32, OpponentUnitId u32. See `ServerDuel`."
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter
  defstruct challenger_unit_id: 0, opponent_unit_id: 0

  @impl true
  def opcode, do: :server_duel_challenge

  @impl true
  def write(%__MODULE__{} = p, writer),
    do:
      {:ok,
       writer
       |> PacketWriter.write_uint32(p.challenger_unit_id)
       |> PacketWriter.write_uint32(p.opponent_unit_id)}
end

defmodule BezgelorProtocol.Packets.World.ServerDuelCountdown do
  @moduledoc "ServerDuelCountdown (0x0893): ChallengerUnitId u32, OpponentUnitId u32. See `ServerDuel`."
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter
  defstruct challenger_unit_id: 0, opponent_unit_id: 0

  @impl true
  def opcode, do: :server_duel_countdown

  @impl true
  def write(%__MODULE__{} = p, writer),
    do:
      {:ok,
       writer
       |> PacketWriter.write_uint32(p.challenger_unit_id)
       |> PacketWriter.write_uint32(p.opponent_unit_id)}
end

defmodule BezgelorProtocol.Packets.World.ServerDuelStart do
  @moduledoc "ServerDuelStart (0x0895): ChallengerUnitId u32, OpponentUnitId u32. See `ServerDuel`."
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter
  defstruct challenger_unit_id: 0, opponent_unit_id: 0

  @impl true
  def opcode, do: :server_duel_start

  @impl true
  def write(%__MODULE__{} = p, writer),
    do:
      {:ok,
       writer
       |> PacketWriter.write_uint32(p.challenger_unit_id)
       |> PacketWriter.write_uint32(p.opponent_unit_id)}
end

defmodule BezgelorProtocol.Packets.World.ServerDuelResult do
  @moduledoc """
  ServerDuelResult (0x0894): WinnerUnitId u32, LoserUnitId u32, Reason 3 bits
  (`ServerDuel.reasons/0`). See `ServerDuel`.
  """
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter
  defstruct winner_unit_id: 0, loser_unit_id: 0, reason: 0

  @impl true
  def opcode, do: :server_duel_result

  @impl true
  def write(%__MODULE__{} = p, writer),
    do:
      {:ok,
       writer
       |> PacketWriter.write_uint32(p.winner_unit_id)
       |> PacketWriter.write_uint32(p.loser_unit_id)
       |> PacketWriter.write_bits(p.reason, 3)}
end

defmodule BezgelorProtocol.Packets.World.ServerDuelFailure do
  @moduledoc """
  ServerDuelFailure (0x00EB): Reason 5 bits (NexusForever DuelFailureReason,
  1-18; the client prints the matching line, e.g. 15 "That player isn't
  interested in dueling at this time."). See `ServerDuel`.
  """
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter
  defstruct reason: 0

  @impl true
  def opcode, do: :server_duel_failure

  @impl true
  def write(%__MODULE__{} = p, writer), do: {:ok, PacketWriter.write_bits(writer, p.reason, 5)}
end

defmodule BezgelorProtocol.Packets.World.ServerDuelLeftArea do
  @moduledoc "ServerDuelLeftArea (0x0114): no payload. See `ServerDuel`."
  @behaviour BezgelorProtocol.Packet.Writable
  defstruct []

  @impl true
  def opcode, do: :server_duel_left_area

  @impl true
  def write(%__MODULE__{}, writer), do: {:ok, writer}
end

defmodule BezgelorProtocol.Packets.World.ServerDuelCancelWarning do
  @moduledoc "ServerDuelCancelWarning (0x00C1): no payload. See `ServerDuel`."
  @behaviour BezgelorProtocol.Packet.Writable
  defstruct []

  @impl true
  def opcode, do: :server_duel_cancel_warning

  @impl true
  def write(%__MODULE__{}, writer), do: {:ok, writer}
end
