defmodule BezgelorWorld.Marketplace.Notifier do
  @moduledoc """
  Tells online players what happened to their orders and auctions, and that
  they have new mail. The database layer returns `notices`
  (`{character_id, kind, payload}`) and `mails` from every operation; after
  the transaction commits the world layer hands them here. A player who is
  offline sees the result in their mailbox and `ClientRequestOwned...` lists at
  the next login, so nothing is queued.

  | Notice | Packet | Client event |
  |---|---|---|
  | `:order_partial` | ServerCommodityAuctionFilledPartial | CommodityAuctionFilledPartial |
  | `:order_removed` | ServerCommodityAuctionRemoved (Fill, Expire or Cancel) | CommodityAuctionRemoved |
  | `:auction_outbid` | ServerAuctionOutbid | ItemAuctionOutbid |
  | `:auction_bid_posted` | ServerAuctionBidPosted | ItemAuctionBidPosted |
  | `:auction_won` | ServerAuctionWon | ItemAuctionWon (sold for the seller, won for the buyer) |
  | `:auction_expired` | ServerAuctionExpired | ItemAuctionExpired |
  """

  alias BezgelorProtocol.{Connection, PacketWriter}

  alias BezgelorProtocol.Packets.World.{
    ServerAuctionBidPosted,
    ServerAuctionExpired,
    ServerAuctionOutbid,
    ServerAuctionWon,
    ServerCommodityAuctionFilledPartial,
    ServerCommodityAuctionRemoved
  }

  alias BezgelorWorld.Mail.Service
  alias BezgelorWorld.Marketplace.Wire
  alias BezgelorWorld.WorldManager

  require Logger

  @doc "Push the notices and the new mail of one operation."
  @spec push(%{optional(:notices) => list(), optional(:mails) => list()}) :: :ok
  def push(result) do
    now = DateTime.utc_now()
    Enum.each(Map.get(result, :notices, []), &notice(&1, now))

    result
    |> Map.get(:mails, [])
    |> Enum.group_by(& &1.recipient_id, & &1.id)
    |> Enum.each(fn {recipient, ids} -> Service.push(recipient, ids) end)

    :ok
  end

  @doc "The packet for a notice (pure)."
  @spec packet(atom(), map(), DateTime.t()) :: struct() | nil
  def packet(:order_partial, %{order: order}, _now),
    do: %ServerCommodityAuctionFilledPartial{order: Wire.order(order), type: :fill}

  def packet(:order_removed, %{order: order, type: type}, _now),
    do: %ServerCommodityAuctionRemoved{order: Wire.order(order, quantity: order.remaining), type: type}

  def packet(:auction_outbid, %{auction: a}, now), do: %ServerAuctionOutbid{auction: Wire.auction(a, now)}
  def packet(:auction_bid_posted, %{auction: a}, now), do: %ServerAuctionBidPosted{auction: Wire.auction(a, now)}
  def packet(:auction_won, %{auction: a}, now), do: %ServerAuctionWon{auction: Wire.auction(a, now)}
  def packet(:auction_expired, %{auction: a}, now), do: %ServerAuctionExpired{auction: Wire.auction(a, now)}
  def packet(_kind, _payload, _now), do: nil

  defp notice({character_id, kind, payload}, now) do
    with %_{} = packet <- packet(kind, payload, now),
         pid when is_pid(pid) <- online_pid(character_id) do
      transmit(pid, packet)
    else
      _ -> :ok
    end
  rescue
    error -> Logger.warning("[Marketplace] could not notify #{inspect(character_id)}: #{Exception.message(error)}")
  end

  defp online_pid(character_id) do
    case WorldManager.get_session_by_character(character_id) do
      %{connection_pid: pid} when is_pid(pid) -> pid
      _ -> nil
    end
  end

  @doc "Send a packet struct to a connection."
  def transmit(pid, %module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    Connection.send_packet(pid, module.opcode(), PacketWriter.to_binary(writer))
  end

  @doc "Send packets to a character if they are online."
  @spec send_to(integer(), [struct()]) :: :ok
  def send_to(character_id, packets) do
    case online_pid(character_id) do
      nil -> :ok
      pid -> Enum.each(packets, &transmit(pid, &1))
    end
  end
end
