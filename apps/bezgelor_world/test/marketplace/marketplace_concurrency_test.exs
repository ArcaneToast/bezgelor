defmodule BezgelorWorld.MarketplaceConcurrencyTest do
  @moduledoc """
  Real concurrency: several processes, each on its own database connection (the
  sandbox is in auto mode for this module, and the rows are committed, then
  deleted), race for the same listing or the same book. The database must let
  exactly one buyer have a listing, never fill an order twice, and keep the
  books balanced whichever way the race goes.
  """
  use ExUnit.Case, async: false
  @moduletag no_client_data: :database

  import Ecto.Query, only: [from: 2]

  alias BezgelorDb.{Marketplace, Repo}
  alias BezgelorDb.Marketplace.Settings
  alias BezgelorDb.Schema.{Account, Character, CharacterCurrency, Mail, MailAttachment, MarketAuction, MarketOrder, MarketTrade}
  alias BezgelorDb.MarketLedger

  @moduletag :database
  @moduletag timeout: 300_000

  @gold 1_000_000

  setup do
    Ecto.Adapters.SQL.Sandbox.mode(Repo, :auto)
    item = 900_000 + :rand.uniform(90_000)
    items = Enum.to_list(item..(item + 30))
    {:ok, created} = Agent.start(fn -> [] end)
    realms_before = Repo.all(from(r in BezgelorDb.Schema.Realm, select: r.id))

    on_exit(fn ->
      Ecto.Adapters.SQL.Sandbox.mode(Repo, :auto)
      made = Agent.get(created, & &1)
      ids = for {:character, id} <- made, do: id
      accounts = for {:account, id} <- made, do: id
      # the mail log and the system senders have no foreign keys: they would outlive the test
      Repo.delete_all(from(l in BezgelorDb.Schema.MailLog, where: l.recipient_id in ^ids))
      Repo.delete_all(from(s in BezgelorDb.Schema.MailSender, where: s.name in ["Commodities Exchange", "Auction House"]))
      Repo.delete_all(from(c in Character, where: c.id in ^ids))
      Repo.delete_all(from(a in Account, where: a.id in ^accounts))
      # the test database starts with no realm: take away the one the players needed
      Repo.delete_all(from(r in BezgelorDb.Schema.Realm, where: r.id not in ^realms_before))
      Repo.delete_all(from(t in MarketTrade, where: t.item_id in ^items))
      Agent.stop(created)
      Ecto.Adapters.SQL.Sandbox.mode(Repo, :manual)
    end)

    {:ok, items: items, created: created}
  end

  defp player(created, gold \\ @gold) do
    p = MarketLedger.player(gold)
    Agent.update(created, &[{:character, p.id}, {:account, p.account_id} | &1])
    p
  end

  defp settings, do: %Settings{max_stack: fn _ -> 100 end, item_name: fn _ -> "Thing" end}
  defp opts(extra \\ []), do: Keyword.merge([settings: settings()], extra)

  # Credits held by these players and the rows they own, and the units of `item`.
  defp credits(ids) do
    purses = Repo.one(from(c in CharacterCurrency, where: c.character_id in ^ids, select: coalesce(sum(c.gold), 0))) |> int()

    mail =
      Repo.one(from(m in Mail, where: m.recipient_id in ^ids and not m.has_paid_or_collected_currency, select: coalesce(sum(m.currency_amount), 0))) |> int()

    escrow = Repo.one(from(o in MarketOrder, where: o.character_id in ^ids and o.status == :open and o.side == :buy, select: coalesce(sum(o.remaining * o.unit_price), 0))) |> int()
    bids = Repo.one(from(a in MarketAuction, where: a.seller_id in ^ids and a.status == :open, select: coalesce(sum(a.current_bid), 0))) |> int()
    purses + mail + escrow + bids
  end

  defp destroyed(ids, items) do
    cuts = Repo.one(from(t in MarketTrade, where: t.item_id in ^items, select: coalesce(sum(t.fee), 0))) |> int()
    taxes = Repo.one(from(o in MarketOrder, where: o.character_id in ^ids, select: coalesce(sum(o.tax_paid), 0))) |> int()
    fees = Repo.one(from(a in MarketAuction, where: a.seller_id in ^ids, select: coalesce(sum(a.fee_paid), 0))) |> int()

    cuts_ah =
      Repo.all(from(a in MarketAuction, where: a.seller_id in ^ids and a.status == :sold, select: a.current_bid))
      |> Enum.map(&div(&1 * 12, 100))
      |> Enum.sum()

    cuts + taxes + fees + cuts_ah
  end

  defp units(ids, item) do
    mailed = Repo.one(from(a in MailAttachment, join: m in Mail, on: m.id == a.mail_id, where: m.recipient_id in ^ids and a.item_id == ^item, select: coalesce(sum(a.quantity), 0))) |> int()
    resting = Repo.one(from(o in MarketOrder, where: o.character_id in ^ids and o.status == :open and o.side == :sell and o.item_id == ^item, select: coalesce(sum(o.remaining), 0))) |> int()
    listed = Repo.one(from(a in MarketAuction, where: a.seller_id in ^ids and a.status == :open and a.item_id == ^item, select: coalesce(sum(a.quantity), 0))) |> int()
    mailed + resting + listed
  end

  defp int(nil), do: 0
  defp int(%Decimal{} = d), do: Decimal.to_integer(d)
  defp int(n), do: n

  defp race(count, fun) do
    1..count
    |> Enum.map(fn i -> Task.async(fn -> fun.(i) end) end)
    |> Task.await_many(60_000)
  end

  test "two buyers of one listing: exactly one gets it, many times over", %{items: [item | _], created: created} do
    seller = player(created, 10_000)
    buyers = [player(created), player(created)]
    ids = [seller.id | Enum.map(buyers, & &1.id)]
    total = credits(ids)

    for round <- 1..15 do
      {:ok, %{auction: a}} =
        Marketplace.post_auction(
          %{seller_id: seller.id, item: %{item_id: item, quantity: 1, max_stack: 1}, min_bid: 100, buyout: 10_000, fee: 10},
          opts(escrow: fn -> :ok end)
        )

      results = race(2, fn i -> Marketplace.bid(a.id, Enum.at(buyers, i - 1).id, 10_000, opts()) end)
      assert [:ok] == results |> Enum.filter(&match?({:ok, _}, &1)) |> Enum.map(fn _ -> :ok end), "round #{round}: #{inspect(Enum.map(results, &elem(&1, 0)))}"
      assert Enum.count(results, &(&1 == {:error, :not_found})) == 1

      assert Marketplace.get_auction(a.id).status == :sold
    end

    # 15 listings, one item each, in the winners' mail; 15 x 10 000 paid; 12% cut and the fees gone
    assert units(ids, item) == 15
    assert credits(ids) + destroyed(ids, [item]) == total
    spent = for b <- buyers, do: @gold - MarketLedger.gold(b.id)
    assert Enum.sum(spent) == 15 * 10_000
  end

  test "eight bidders at once: the top bid is held, every other is refunded", %{items: [item | _], created: created} do
    seller = player(created, 1_000)
    bidders = for _ <- 1..8, do: player(created, 100_000)
    ids = [seller.id | Enum.map(bidders, & &1.id)]
    total = credits(ids)

    {:ok, %{auction: a}} =
      Marketplace.post_auction(%{seller_id: seller.id, item: %{item_id: item, quantity: 1, max_stack: 1}, min_bid: 100, buyout: 0, fee: 0}, opts(escrow: fn -> :ok end))

    results = race(8, fn i -> {i, Marketplace.bid(a.id, Enum.at(bidders, i - 1).id, 1_000 + i * 100, opts())} end)

    accepted = for {i, {:ok, _}} <- results, do: 1_000 + i * 100
    auction = Marketplace.get_auction(a.id)
    assert auction.current_bid == Enum.max(accepted)
    assert auction.bid_count == length(accepted)

    # the leader holds the bid; everyone else holds their money again, in purses or in mail
    assert credits(ids) + destroyed(ids, [item]) == total

    Marketplace.expire_auctions(opts(now: DateTime.add(DateTime.utc_now(), 8 * 86_400, :second)))
    assert Marketplace.get_auction(a.id).status == :sold
    assert credits(ids) + destroyed(ids, [item]) == total
    assert units(ids, item) == 1
  end

  test "buyers racing for the same book never fill an order twice", %{items: [first | _], created: created} do
    item = first + 1
    sellers = for _ <- 1..3, do: player(created, 1_000)
    buyers = for _ <- 1..8, do: player(created, 500_000)
    ids = Enum.map(sellers ++ buyers, & &1.id)
    total = credits(ids)

    for {seller, price} <- Enum.zip(sellers, [10, 11, 12]) do
      {:ok, _} = Marketplace.place_order(%{character_id: seller.id, item_id: item, side: :sell, quantity: 20, unit_price: price}, opts(escrow: fn -> :ok end))
    end

    # 60 units on sale; eight buyers want 10 each, at any price up to 12
    results = race(8, fn i -> Marketplace.place_order(%{character_id: Enum.at(buyers, i - 1).id, item_id: item, side: :buy, quantity: 10, unit_price: 12}, opts()) end)
    filled = for {:ok, r} <- results, do: r.filled

    assert length(filled) == 8
    # 80 wanted, 60 on sale: exactly 60 change hands, no more
    assert Enum.sum(filled) == 60
    assert Repo.one(from(t in MarketTrade, where: t.item_id == ^item, select: coalesce(sum(t.quantity), 0))) |> int() == 60

    # nothing negative, no order over-filled
    assert Repo.aggregate(from(o in MarketOrder, where: o.item_id == ^item and (o.remaining < 0 or o.remaining > o.quantity)), :count) == 0
    # the buyers' leftover wants rest as buy orders: 20 units
    assert Repo.one(from(o in MarketOrder, where: o.item_id == ^item and o.side == :buy and o.status == :open, select: coalesce(sum(o.remaining), 0))) |> int() == 20

    assert credits(ids) + destroyed(ids, [item]) == total
    assert units(ids, item) == 60
  end

  test "a cancel racing a fill: the order ends once, whichever wins", %{items: [item | _], created: created} do
    for round <- 1..10 do
      item = item + 10 + round
      seller = player(created, 1_000)
      buyer = player(created)
      ids = [seller.id, buyer.id]
      total = credits(ids)

      {:ok, %{order: order}} = Marketplace.place_order(%{character_id: seller.id, item_id: item, side: :sell, quantity: 10, unit_price: 50}, opts(escrow: fn -> :ok end))

      [cancel, buy] =
        race(2, fn
          1 -> Marketplace.cancel_order(order.id, seller.id, opts())
          2 -> Marketplace.place_order(%{character_id: buyer.id, item_id: item, side: :buy, quantity: 10, unit_price: 50}, opts())
        end)

      closed = Marketplace.get_order(order.id)

      case {cancel, buy} do
        {{:ok, _}, {:ok, r}} ->
          # cancelled first: the buy found nothing and rests
          assert closed.status == :cancelled
          assert r.filled == 0

        {{:error, :not_found}, {:ok, r}} ->
          assert closed.status == :filled
          assert r.filled == 10
      end

      assert credits(ids) + destroyed(ids, [item]) == total
      assert units(ids, item) == 10
    end
  end
end
