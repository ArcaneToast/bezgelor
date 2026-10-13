defmodule BezgelorProtocol.Packets.World.ClientIncidentReport do
  @moduledoc """
  ClientIncidentReport (0x06C5): the client's "Report Player" window (addon `ReportPlayer`,
  slash command /report, and the Report buttons on chat lines, mail, invites, trades and
  PvP matches). It is not the bug window (that is `ClientReportBug`). The window's Yes button is
  an ActionConfirmButton of type ReportPlayer carrying an `IncidentReport` object, which the
  client packs with `Msg_06c5_ClientIncidentReport_pack` (0x14009fd30, struct size 48).

  ## Layout (bit-packed, from the decompiled pack function)

  ```
  realm_id         : 14 bits   Identity of the reported character (Msg_01b6): realm
  character_id     : 64 bits                                         and character id
  reason           : 3 bits    IncidentReportLib.CodeEnumReportPlayerReason: Spam, Bot, Cheat, AFK
  source           : 4 bits    CodeEnumReportPlayerSource: Default, Mail, FriendRequest,
                               PartyRequest, InWorld, Chat, GuildRequest, PvpMatch, TradeRequest,
                               AccountFriendRequest, NeighborRequest, Overturn
  name             : wide string   the name typed into the window (GetName; Default source)
  context_id       : 64 bits   the object the report is about (a chat line's report id, an
                               invite or mail id); the Lua side calls it nReportId / nInviteId
  extra_id         : 32 bits   a second id of the same object (not named in the Lua)
  permanent_ignore : 1 bit     the "ignore this player" check box (SetPermanentIgnore); the client
                               leaves adding the ignore to the server (ReportPlayer.lua)
  ```

  The player-visible confirmation ("Your report has been received") is the client's own
  `GenericEvent_SystemChannelMessage`; no server message answers this one.

  Reason and source values are the order of the Lua enum names; the numbers are the
  enum order of `LuaDocData/data.xml` and have not been seen on the wire.
  """

  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  @reasons %{0 => :spam, 1 => :bot, 2 => :cheat, 3 => :afk}
  @sources %{
    0 => :default,
    1 => :mail,
    2 => :friend_request,
    3 => :party_request,
    4 => :in_world,
    5 => :chat,
    6 => :guild_request,
    7 => :pvp_match,
    8 => :trade_request,
    9 => :account_friend_request,
    10 => :neighbor_request,
    11 => :overturn
  }

  defstruct realm_id: 0,
            character_id: 0,
            reason: 0,
            source: 0,
            name: "",
            context_id: 0,
            extra_id: 0,
            permanent_ignore: false

  @type t :: %__MODULE__{}

  @impl true
  def opcode, do: :client_incident_report

  @doc "The reason as an atom (`:unknown` for a value outside the Lua enum)."
  @spec reason(t()) :: atom()
  def reason(%__MODULE__{reason: r}), do: Map.get(@reasons, r, :unknown)

  @doc "The source as an atom (`:unknown` for a value outside the Lua enum)."
  @spec source(t()) :: atom()
  def source(%__MODULE__{source: s}), do: Map.get(@sources, s, :unknown)

  @impl true
  @spec read(PacketReader.t()) :: {:ok, t(), PacketReader.t()} | {:error, term()}
  def read(reader) do
    with {:ok, realm_id, reader} <- PacketReader.read_bits(reader, 14),
         {:ok, character_id, reader} <- PacketReader.read_bits(reader, 64),
         {:ok, reason, reader} <- PacketReader.read_bits(reader, 3),
         {:ok, source, reader} <- PacketReader.read_bits(reader, 4),
         {:ok, name, reader} <- PacketReader.read_wide_string(reader),
         {:ok, context_id, reader} <- PacketReader.read_bits(reader, 64),
         {:ok, extra_id, reader} <- PacketReader.read_bits(reader, 32),
         {:ok, ignore, reader} <- PacketReader.read_bit(reader) do
      {:ok,
       %__MODULE__{
         realm_id: realm_id,
         character_id: character_id,
         reason: reason,
         source: source,
         name: name,
         context_id: context_id,
         extra_id: extra_id,
         permanent_ignore: ignore == 1
       }, reader}
    end
  end
end
