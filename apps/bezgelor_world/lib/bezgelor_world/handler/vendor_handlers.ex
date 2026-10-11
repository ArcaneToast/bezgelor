defmodule BezgelorWorld.Handler.VendorPurchaseHandler do
  @moduledoc "ClientVendorPurchase (0x00BE), NexusForever `ClientVendorPurchaseHandler` (see `BezgelorWorld.Vendor.purchase/4`)."
  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientVendorPurchase
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Vendor

  @impl true
  def handle(payload, state) do
    case ClientVendorPurchase.read(PacketReader.new(payload)) do
      {:ok, p, _} ->
        InventoryHandler.run(
          state,
          "ClientVendorPurchase",
          fn model, money -> Vendor.purchase(model, money, p.vendor_index, p.vendor_item_qty) end,
          Vendor.expire_buyback()
        )

      {:error, reason} ->
        {:error, reason}
    end
  end
end

defmodule BezgelorWorld.Handler.VendorSellHandler do
  @moduledoc "ClientSellItemToVendor (0x0166), NexusForever `ClientVendorSellHandler` (see `BezgelorWorld.Vendor.sell/3`)."
  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientVendorSell
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Vendor

  @impl true
  def handle(payload, state) do
    case ClientVendorSell.read(PacketReader.new(payload)) do
      {:ok, p, _} ->
        InventoryHandler.run(
          state,
          "ClientSellItemToVendor",
          fn model -> Vendor.sell(model, p.item_location, p.quantity) end,
          Vendor.expire_buyback()
        )

      {:error, reason} ->
        {:error, reason}
    end
  end
end

defmodule BezgelorWorld.Handler.VendorBuybackHandler do
  @moduledoc "ClientBuybackItemFromVendor (0x00BB), NexusForever `ClientBuybackItemFromVendorHandler` (see `BezgelorWorld.Vendor.buyback/3`)."
  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientBuybackItemFromVendor
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Vendor

  @impl true
  def handle(payload, state) do
    case ClientBuybackItemFromVendor.read(PacketReader.new(payload)) do
      {:ok, p, _} ->
        InventoryHandler.run(
          state,
          "ClientBuybackItemFromVendor",
          fn model, money -> Vendor.buyback(model, money, p.unique_id) end,
          Vendor.expire_buyback()
        )

      {:error, reason} ->
        {:error, reason}
    end
  end
end
