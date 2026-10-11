defmodule BezgelorProtocol.Packets.World.ClientDuel do
  @moduledoc """
  The duel family's client messages (layouts from the client's pack
  functions):

  | Message | Sent by | Payload |
  |---|---|---|
  | ClientDuelInitate 0x00EC | `GameLib.InitiateDuel` (player context menu "Duel") | none: the server uses the player's current target |
  | ClientDuelAccept 0x00E8 | `GameLib.AcceptDuel` (the prompt's Accept) | none |
  | ClientDuelDecline 0x00E9 | `GameLib.DeclineDuel` | none |
  | ClientDuelForfeit 0x00EA | `GameLib.ForfeitDuel` (context menu "Forfeit Duel") | none |
  | ClientSetIgnoreDuelRequests 0x0170 | `GameLib.SetIgnoreDuelRequests` (Options) | Ignore: 1 bit |

  (`ClientDuelInitate` is the client's spelling.)
  """

  alias BezgelorProtocol.PacketReader

  @empty [:client_duel_initate, :client_duel_accept, :client_duel_decline, :client_duel_forfeit]

  @doc "Read a duel message: `{:ok, map}` or `{:error, reason}`."
  @spec read(atom(), binary()) :: {:ok, map()} | {:error, term()}
  def read(opcode, _payload) when opcode in @empty, do: {:ok, %{}}

  def read(:client_set_ignore_duel_requests, payload) do
    case PacketReader.read_bits(PacketReader.new(payload), 1) do
      {:ok, ignore, _reader} -> {:ok, %{ignore: ignore == 1}}
      {:error, reason} -> {:error, reason}
    end
  end

  def read(opcode, _payload), do: {:error, {:not_a_duel_message, opcode}}
end
