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
               expires_at u64 (a FILETIME), tier u8,
               currency_count u32, OfferCurrencyData * n,
               item_count u32, OfferItem * n
  OfferCurrencyData: currency_id u5, price f32, discount_type u2,
               discount_value f32, starts_at u64, ends_at u64   (FILETIMEs)
  OfferItem:   type u32, then by type: 0 account_item_id u15,
               1 two u32, 2 one u32 (the client's union is 64 bits for type 1),
               then amount u32
  ```

  NexusForever writes the amount inside the type 0 case; the client reads it
  after the union for every type, which is the same bits for type 0.

  ## The timestamps (the client deletes an offer whose time has passed)

  NexusForever calls the offer's u64 `Unknown6` and the currency entry's two u64s
  `DiscountTimeRemaining` and `TimeSinceExpiry`. They are Windows FILETIMEs (100 ns ticks since
  1601), compared with the client's clock. Right after the finalise the client arms a timer
  (`0x14044da90`) whose callback, `0x14044e0d0`, sweeps the catalog and **erases every offer unless
  `expires_at` is in the future and at least one of its currency entries has `ends_at` in the
  future** (a group left without offers goes from the store and from every category). Zeros, which
  is what this writer used to send, empty the whole store one frame after it is filled: every
  category shows and none lists an offer. `tools/community/oracle/store_sweep_probe.py` runs that
  sweep on the client's own code.

    * `expires_at` (offer map; default: now plus `default_lifetime_days/0`)
    * `ends_at` (currency map; `time_since_expiry` is the old name); same default
    * `starts_at` (currency map; `discount_time_remaining` is the old name); default 0. A discount
      (`discount_type` other than 0) is on while `starts_at <= now <= ends_at` (`0x14044fa30`).

  The timer's delay is `(earliest expires_at - now) / 10,000` ms cut to 32 bits: a lifetime over
  24.8 days wraps to a negative number and the sweep then runs on every tick, so keep it under that
  (the default is 14 days, which leaves room for a client clock that is some days off). When the
  timer fires after the lifetime the offers are gone until the next catalog request.
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct offer_groups: []

  @type currency_data :: %{
          required(:currency_id) => non_neg_integer(),
          required(:price) => number(),
          optional(:discount_type) => non_neg_integer(),
          optional(:discount_value) => number(),
          optional(:starts_at) => non_neg_integer(),
          optional(:ends_at) => non_neg_integer(),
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
          optional(:expires_at) => non_neg_integer(),
          optional(:tier) => non_neg_integer(),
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

  # The client drops a message whose size is over its per-message limit. The limit comes from a
  # table in the client (`0x140335ec0`, table at `0x140c1f210`); a message without an entry gets
  # 0x1FFFE bytes, and ServerStoreOffers and ServerRealmEncrypted (the envelope every world
  # message travels in) have none. The receive path (`0x140331990`) logs the message and skips it,
  # so a catalog in one packet (560 KB) never reaches the store. Live sends 20 groups per packet
  # (NexusForever's `GlobalStorefrontManager.SendStoreOffers` says so); the client appends the
  # groups of every ServerStoreOffers it gets between the categories and the finalise.
  @max_groups_per_packet 20
  # About a third of the client's limit, which keeps the decoded data (about 1.7 times the wire
  # size) far under the 2 x limit the client allows for it.
  @max_packet_bytes 48_000

  # 100 ns ticks between 1601-01-01 (FILETIME) and 1970-01-01 (Unix)
  @filetime_unix_epoch 116_444_736_000_000_000
  @ticks_per_second 10_000_000
  @default_lifetime_days 14

  @doc "Days an offer lives on the client when the packet doesn't say (see the moduledoc)."
  @spec default_lifetime_days() :: pos_integer()
  def default_lifetime_days, do: @default_lifetime_days

  @doc """
  A FILETIME `days` days from now (`days` may be fractional). The client compares it with its own
  clock to decide whether an offer is still on sale.
  """
  @spec filetime_in_days(number(), DateTime.t()) :: non_neg_integer()
  def filetime_in_days(days, now \\ DateTime.utc_now()) do
    @filetime_unix_epoch + (DateTime.to_unix(now) + round(days * 86_400)) * @ticks_per_second
  end

  @doc "Groups per packet (Live's number) and bytes per packet that `split/1` stays within."
  @spec limits() :: %{groups: pos_integer(), bytes: pos_integer()}
  def limits, do: %{groups: @max_groups_per_packet, bytes: @max_packet_bytes}

  @doc """
  Split offer groups into packets the client accepts: at most 20 groups and `limits().bytes`
  bytes each (a group over the byte limit by itself gets a packet of its own). An empty list
  gives one empty packet. Send the packets in order, between the categories and the finalise.
  """
  @spec split([group()]) :: [t()]
  def split([]), do: [%__MODULE__{offer_groups: []}]

  def split(groups) do
    groups
    |> Enum.chunk_while(
      {[], 0},
      fn group, {acc, bytes} ->
        size = group_size(group)

        cond do
          acc == [] ->
            {:cont, {[group], size}}

          length(acc) >= @max_groups_per_packet or bytes + size > @max_packet_bytes ->
            {:cont, Enum.reverse(acc), {[group], size}}

          true ->
            {:cont, {[group | acc], bytes + size}}
        end
      end,
      fn
        {[], _} -> {:cont, []}
        {acc, _} -> {:cont, Enum.reverse(acc), []}
      end
    )
    |> Enum.map(&%__MODULE__{offer_groups: &1})
  end

  # Encoded size of one group in bytes (the format is bit-packed, so a packet is the 32-bit
  # count plus its groups' bits; rounding each group up makes this a slight overestimate).
  defp group_size(group) do
    group |> write_group(PacketWriter.new()) |> PacketWriter.to_binary() |> byte_size()
  end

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
    |> PacketWriter.write_bits(Map.get_lazy(offer, :expires_at, &default_expiry/0), 64)
    |> PacketWriter.write_bits(Map.get(offer, :tier, 0), 8)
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
    |> PacketWriter.write_bits(starts_at(c), 64)
    |> PacketWriter.write_bits(ends_at(c), 64)
  end

  defp starts_at(c), do: max(c[:starts_at] || Map.get(c, :discount_time_remaining, 0), 0)

  defp ends_at(c),
    do: max(c[:ends_at] || Map.get_lazy(c, :time_since_expiry, &default_expiry/0), 0)

  defp default_expiry, do: filetime_in_days(@default_lifetime_days)

  # Type 0: an AccountItem row (15 bits) and how many.
  defp write_item(item, writer) do
    writer
    |> PacketWriter.write_uint32(0)
    |> PacketWriter.write_bits(item.account_item_id, 15)
    |> PacketWriter.write_uint32(Map.get(item, :amount, 1))
  end
end
