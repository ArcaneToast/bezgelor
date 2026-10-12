defmodule BezgelorProtocol.Packets.World.ServerStoreOffers do
  @moduledoc """
  ServerStoreOffers (0x098B): the storefront's offer groups.

  The layout is the client's own (decompiled `0x1400a1400`, nested
  `0x1400a0fa0`, `0x1400a0dc0`, `0x1400a0c90`) and agrees with NexusForever's
  `ServerStoreOffers`, bit-packed with no alignment:

  ```
  group_count : uint32
  OfferGroup:  id u32, display_flags u32, name wstring, description wstring,
               display_info_override u14, offer_count u32, Offer * n,
               category_count u32, category_ids u32 * n, category_indexes u32 * n
  Offer:       id u32, name wstring, description wstring,
               price_premium f32, price_alternative f32, display_flags u32,
               unknown u64, unknown u8,
               currency_count u32, OfferCurrencyData * n,
               item_count u32, OfferItem * n
  OfferCurrencyData: currency_id u5, price f32, discount_type u2,
               discount_value f32, discount_time_remaining u64, time_since_expiry u64
  OfferItem:   type u32, then by type: 0 account_item_id u15,
               1 two u32, 2 one u32 (the client's union is 64 bits for type 1),
               then amount u32
  ```

  NexusForever writes the amount inside the type 0 case; the client reads it
  after the union for every type, which is the same bits for type 0.
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct offer_groups: []

  @type currency_data :: %{
          required(:currency_id) => non_neg_integer(),
          required(:price) => number(),
          optional(:discount_type) => non_neg_integer(),
          optional(:discount_value) => number(),
          optional(:discount_time_remaining) => non_neg_integer(),
          optional(:time_since_expiry) => non_neg_integer()
        }

  @type offer :: %{
          required(:id) => non_neg_integer(),
          required(:name) => String.t(),
          optional(:description) => String.t(),
          optional(:price_premium) => number(),
          optional(:price_alternative) => number(),
          optional(:display_flags) => non_neg_integer(),
          optional(:currency_data) => [currency_data()],
          optional(:items) => [%{account_item_id: non_neg_integer(), amount: non_neg_integer()}]
        }

  @type group :: %{
          required(:id) => non_neg_integer(),
          required(:name) => String.t(),
          optional(:description) => String.t(),
          optional(:display_flags) => non_neg_integer(),
          optional(:display_info_override) => non_neg_integer(),
          optional(:offers) => [offer()],
          optional(:categories) => [{non_neg_integer(), non_neg_integer()}]
        }

  @type t :: %__MODULE__{offer_groups: [group()]}

  @impl true
  def opcode, do: :server_store_offers

  @impl true
  @spec write(t(), PacketWriter.t()) :: {:ok, PacketWriter.t()}
  def write(%__MODULE__{} = packet, writer) do
    groups = packet.offer_groups || []

    writer =
      writer
      |> PacketWriter.write_uint32(length(groups))
      |> then(fn w -> Enum.reduce(groups, w, &write_group/2) end)

    {:ok, writer}
  end

  defp write_group(group, writer) do
    offers = Map.get(group, :offers, [])
    categories = Map.get(group, :categories, [])

    writer =
      writer
      |> PacketWriter.write_uint32(group.id)
      |> PacketWriter.write_uint32(Map.get(group, :display_flags, 0))
      |> PacketWriter.write_wide_string(group.name)
      |> PacketWriter.write_wide_string(Map.get(group, :description, ""))
      |> PacketWriter.write_bits(Map.get(group, :display_info_override, 0), 14)
      |> PacketWriter.write_uint32(length(offers))
      |> then(fn w -> Enum.reduce(offers, w, &write_offer/2) end)
      |> PacketWriter.write_uint32(length(categories))

    writer = Enum.reduce(categories, writer, fn {id, _index}, w -> PacketWriter.write_uint32(w, id) end)
    Enum.reduce(categories, writer, fn {_id, index}, w -> PacketWriter.write_uint32(w, index) end)
  end

  defp write_offer(offer, writer) do
    currency = Map.get(offer, :currency_data, [])
    items = Map.get(offer, :items, [])

    writer
    |> PacketWriter.write_uint32(offer.id)
    |> PacketWriter.write_wide_string(offer.name)
    |> PacketWriter.write_wide_string(Map.get(offer, :description, ""))
    |> PacketWriter.write_float32(Map.get(offer, :price_premium, 0) / 1)
    |> PacketWriter.write_float32(Map.get(offer, :price_alternative, 0) / 1)
    |> PacketWriter.write_uint32(Map.get(offer, :display_flags, 0))
    |> PacketWriter.write_bits(0, 64)
    |> PacketWriter.write_bits(0, 8)
    |> PacketWriter.write_uint32(length(currency))
    |> then(fn w -> Enum.reduce(currency, w, &write_currency/2) end)
    |> PacketWriter.write_uint32(length(items))
    |> then(fn w -> Enum.reduce(items, w, &write_item/2) end)
  end

  defp write_currency(c, writer) do
    writer
    |> PacketWriter.write_bits(c.currency_id, 5)
    |> PacketWriter.write_float32(c.price / 1)
    |> PacketWriter.write_bits(Map.get(c, :discount_type, 0), 2)
    |> PacketWriter.write_float32(Map.get(c, :discount_value, 0) / 1)
    |> PacketWriter.write_bits(max(Map.get(c, :discount_time_remaining, 0), 0), 64)
    |> PacketWriter.write_bits(max(Map.get(c, :time_since_expiry, 0), 0), 64)
  end

  # Type 0: an AccountItem row (15 bits) and how many.
  defp write_item(item, writer) do
    writer
    |> PacketWriter.write_uint32(0)
    |> PacketWriter.write_bits(item.account_item_id, 15)
    |> PacketWriter.write_uint32(Map.get(item, :amount, 1))
  end
end
