defmodule BezgelorWorld.Handler.MarketplaceHandler do
  @moduledoc """
  The commodity exchange and auction house messages the client sends
  (NexusForever has the models and no handlers): parsed with
  `BezgelorProtocol.Packets.World.ClientMarketplace` and run by
  `BezgelorWorld.Marketplace` on the connection, which returns the packets to
  reply with. Handlers aren't told their opcode, so each message has its own
  module, registered in `BezgelorWorld.HandlerRegistration`.

  The windows are opened by the client itself on interaction with a broker or
  auctioneer; `BezgelorWorld.Handler.NpcHandler` records the unit
  (`BezgelorWorld.Marketplace.Access`) and the requests that list, buy or sell
  check it again.
  """

  alias BezgelorProtocol.Packets.World.ClientMarketplace
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Marketplace.Access

  require Logger

  @doc false
  # Parse `payload` as `opcode`; run `fun.(ctx, message)` for a player in the world and
  # reply with the packets it returns.
  def dispatch(opcode, payload, state, fun) do
    session = state.session_data

    with {:ok, message} <- ClientMarketplace.read(opcode, payload),
         %{id: cid, name: name} <- session[:character],
         true <- Map.get(session, :in_world, false) do
      Logger.metadata(character_id: cid, marketplace: opcode)
      Logger.debug("[Marketplace] #{opcode} from #{name}: #{inspect(message, limit: 20)}")
      packets = fun.(context(state, cid, name), message)
      after_op(opcode, session)
      InventoryHandler.reply(packets, state)
    else
      {:error, reason} ->
        Logger.warning("[Marketplace] Could not parse #{opcode}: #{inspect(reason)}")
        {:ok, state}

      _ ->
        Logger.debug("[Marketplace] #{opcode} while not in the world")
        {:ok, state}
    end
  end

  @doc "The `BezgelorWorld.Marketplace` context of a connection."
  def context(state, character_id, name) do
    session = state.session_data

    %{
      character_id: character_id,
      character_name: name,
      account_id: session[:account_id],
      access?: &Access.open?(session, &1)
    }
  end

  # Listing or selling takes items out of the bags: CollectItem quest objectives count them.
  defp after_op(opcode, session) when opcode in [:client_commodity_sell_order_submit, :client_auction_sell_order_submit] do
    with world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      BezgelorWorld.Zone.Instance.items_changed({world_id, session[:instance_id] || 1}, guid, :all)
    end
  end

  defp after_op(_opcode, _session), do: :ok

  # {module name, opcode, BezgelorWorld.Marketplace function}
  @handlers [
    {CommodityInfo, :client_request_commodity_info, :commodity_info},
    {OwnedCommodityOrders, :client_request_owned_commodity_orders, :owned_orders},
    {OwnedItemAuctions, :client_request_owned_item_auctions, :owned_auctions},
    {CommodityOrderSubmit, :client_commodity_sell_order_submit, :place_order},
    {CommodityOrderCancel, :client_commodity_order_cancel, :cancel_order},
    {AuctionSearch, :client_auctions_by_filter_request, :search},
    {AuctionSellSubmit, :client_auction_sell_order_submit, :post_auction},
    {AuctionBuySubmit, :client_auction_buy_order_submit, :bid},
    {AuctionCancel, :client_auction_cancel, :cancel_auction}
  ]

  for {name, opcode, fun} <- @handlers do
    defmodule Module.concat(__MODULE__, name) do
      @moduledoc false
      @behaviour BezgelorProtocol.Handler
      alias BezgelorWorld.Handler.MarketplaceHandler
      alias BezgelorWorld.Marketplace

      @opcode opcode
      @fun fun

      @impl true
      def handle(payload, state) do
        MarketplaceHandler.dispatch(@opcode, payload, state, fn ctx, message ->
          case @fun do
            fun when fun in [:owned_orders, :owned_auctions] -> apply(Marketplace, fun, [ctx])
            fun -> apply(Marketplace, fun, [ctx, message])
          end
        end)
      end
    end
  end

  @doc "The handlers to register: `[{opcode, module}]`."
  def registrations, do: for({name, opcode, _fun} <- @handlers, do: {opcode, Module.concat(__MODULE__, name)})
end
