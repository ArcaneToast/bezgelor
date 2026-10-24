defmodule BezgelorWorld.Handler.StorefrontHandler do
  @moduledoc """
  The storefront messages (`BezgelorWorld.Storefront`). Handlers aren't told their
  opcode, so each message has its own module, registered in `BezgelorWorld.HandlerRegistration`:

    * `RequestCatalog` - ClientStorefrontRequestCatalog (0x082D): categories, offers and
      finalise. Sent at the character list too (the client waits for the finalise before it
      shows the list), so it works outside the world;
    * `PurchaseAccount` - ClientStorefrontPurchaseAccount (0x0828): an item for the account,
      or a gift to the character named in the message;
    * `PurchaseCharacter` - ClientStorefrontPurchaseCharacter (0x082A): bound to a character;
    * `RequestHistory` - ClientStorefrontRequestHistory (0x082E): the purchase history window.

  A purchase works in the world and, for the character-list store, outside it (then it has
  no character).
  """

  alias BezgelorProtocol.Packets.World.ClientStorefront
  alias BezgelorWorld.Appearance.Session

  require Logger

  @doc false
  def run(opcode, payload, state, fun) do
    session = state.session_data

    with {:ok, request} <- ClientStorefront.read(opcode, payload),
         account_id when is_integer(account_id) <- session[:account_id] do
      ctx =
        if Map.get(session, :in_world, false) and is_integer(session[:character_id]),
          do: Session.ctx(state),
          else: %{account_id: account_id, character_id: nil, character: nil, session: session}

      Logger.metadata(account_id: account_id, character_id: ctx.character_id)
      {packets, effects} = fun.(ctx, request)
      Session.finish(state, packets, effects)
    else
      {:error, reason} ->
        Logger.warning("[Store] could not read #{opcode}: #{inspect(reason)}")
        {:ok, state}

      _ ->
        Logger.debug("[Store] #{opcode} without an account")
        {:ok, state}
    end
  end

  defmodule RequestCatalog do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler

    alias BezgelorWorld.Handler.StorefrontHandler
    alias BezgelorWorld.Storefront
    alias BezgelorWorld.Storefront.Mode

    require Logger

    @impl true
    def handle(payload, state) do
      StorefrontHandler.run(:client_storefront_request_catalog, payload, state, fn ctx, _request ->
        packets = Storefront.catalog_packets()
        stats = Storefront.catalog_stats(packets)

        Logger.info(
          "[Store] catalog sent: #{stats.groups} offers in #{stats.offer_packets} offer packets " <>
            "(#{stats.packets} packets, #{stats.bytes} bytes, largest #{stats.largest}), " <>
            "mode #{Mode.current()}, offers end #{Storefront.offer_expiry_label()}"
        )

        :telemetry.execute([:bezgelor, :store, :catalog_requested], %{count: 1}, %{mode: Mode.current()})

        Bezgelor.Events.emit(:store_catalog_opened, %{
          account_id: ctx.account_id,
          character_id: ctx.character_id,
          mode: Mode.current()
        })

        {packets, []}
      end)
    end
  end

  defmodule PurchaseAccount do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler

    alias BezgelorWorld.Handler.StorefrontHandler
    alias BezgelorWorld.Storefront

    @impl true
    def handle(payload, state),
      do: StorefrontHandler.run(:client_storefront_purchase_account, payload, state, &Storefront.purchase/2)
  end

  defmodule PurchaseCharacter do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler

    alias BezgelorWorld.Handler.StorefrontHandler
    alias BezgelorWorld.Storefront

    @impl true
    def handle(payload, state),
      do: StorefrontHandler.run(:client_storefront_purchase_character, payload, state, &Storefront.purchase/2)
  end

  defmodule RequestHistory do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler

    alias BezgelorWorld.Handler.StorefrontHandler
    alias BezgelorWorld.Storefront

    @impl true
    def handle(payload, state) do
      StorefrontHandler.run(:client_storefront_request_history, payload, state, fn ctx, _request ->
        {[Storefront.history_packet(ctx.account_id)], []}
      end)
    end
  end
end
