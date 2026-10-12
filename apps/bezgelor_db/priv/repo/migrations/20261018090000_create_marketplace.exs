defmodule BezgelorDb.Repo.Migrations.CreateMarketplace do
  use Ecto.Migration

  # The commodity exchange (CX) order book, its trade history, and the auction
  # house (AH). Everything a listing holds is in these rows, never in a process:
  # a sell order's items are its `remaining` count, a buy order's credits are
  # `remaining * unit_price`, an auction's item is the snapshot on its row and the
  # leading bid is `current_bid`. See docs/research/2026-10-12-marketplace.md.
  def change do
    create table(:market_orders) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :item_id, :integer, null: false
      # "buy" | "sell"
      add :side, :string, null: false
      # copper per unit
      add :unit_price, :bigint, null: false
      add :quantity, :integer, null: false
      add :remaining, :integer, null: false
      # the buy tax paid when the order was posted (not refunded)
      add :tax_paid, :bigint, null: false, default: 0
      # "open" | "filled" | "cancelled" | "expired"
      add :status, :string, null: false, default: "open"
      add :listed_at, :utc_datetime_usec, null: false
      add :expires_at, :utc_datetime_usec, null: false
      add :closed_at, :utc_datetime_usec

      timestamps(type: :utc_datetime_usec)
    end

    create constraint(:market_orders, :market_orders_price_positive, check: "unit_price > 0")
    create constraint(:market_orders, :market_orders_quantity_positive, check: "quantity > 0")
    create constraint(:market_orders, :market_orders_remaining_range, check: "remaining >= 0 AND remaining <= quantity")

    # The book of one commodity, best price first (the matching query).
    create index(:market_orders, [:item_id, :side, :unit_price, :id], where: "status = 'open'", name: :market_orders_book)
    create index(:market_orders, [:character_id], where: "status = 'open'", name: :market_orders_owner_open)
    create index(:market_orders, [:expires_at], where: "status = 'open'", name: :market_orders_expiry_open)

    create table(:market_trades) do
      add :item_id, :integer, null: false
      add :unit_price, :bigint, null: false
      add :quantity, :integer, null: false
      add :total, :bigint, null: false
      # the seller's cut of the total
      add :fee, :bigint, null: false
      add :buy_order_id, :bigint
      add :sell_order_id, :bigint
      # character ids (no foreign key: the history outlives a character)
      add :buyer_id, :bigint, null: false
      add :seller_id, :bigint, null: false
      add :at, :utc_datetime_usec, null: false
    end

    create index(:market_trades, [:item_id, :at])
    create index(:market_trades, [:at])

    create table(:market_auctions) do
      add :seller_id, references(:characters, on_delete: :delete_all), null: false

      # the item snapshot (what an inventory row or a mail attachment holds)
      add :item_id, :integer, null: false
      add :quantity, :integer, null: false, default: 1
      add :max_stack, :integer, null: false, default: 1
      add :durability, :integer, null: false, default: 100
      add :max_durability, :integer, null: false, default: 100
      add :bound, :boolean, null: false, default: false
      add :charges, :integer
      add :random_seed, :integer
      add :enchant_id, :integer
      add :gem_ids, {:array, :integer}, null: false, default: []

      # denormalised from the item for the search
      add :item_family, :integer, null: false, default: 0
      add :item_category, :integer, null: false, default: 0
      add :item_type, :integer, null: false, default: 0
      add :item_quality, :integer, null: false, default: 0
      add :item_level, :integer, null: false, default: 0

      add :min_bid, :bigint, null: false
      # 0: no buyout
      add :buyout, :bigint, null: false, default: 0
      # 0: no bid yet. The leading bid's credits are held here.
      add :current_bid, :bigint, null: false, default: 0
      add :top_bidder_id, :bigint
      add :bid_count, :integer, null: false, default: 0
      # the listing fee paid when it was posted (not refunded)
      add :fee_paid, :bigint, null: false, default: 0

      # "open" | "sold" | "expired" | "cancelled"
      add :status, :string, null: false, default: "open"
      add :listed_at, :utc_datetime_usec, null: false
      add :expires_at, :utc_datetime_usec, null: false
      add :closed_at, :utc_datetime_usec

      timestamps(type: :utc_datetime_usec)
    end

    create constraint(:market_auctions, :market_auctions_min_bid_positive, check: "min_bid > 0")
    create constraint(:market_auctions, :market_auctions_quantity_positive, check: "quantity > 0")

    create index(:market_auctions, [:seller_id], where: "status = 'open'", name: :market_auctions_seller_open)
    create index(:market_auctions, [:top_bidder_id], where: "status = 'open'", name: :market_auctions_bidder_open)
    create index(:market_auctions, [:expires_at], where: "status = 'open'", name: :market_auctions_expiry_open)
    create index(:market_auctions, [:item_id], where: "status = 'open'", name: :market_auctions_item_open)
    create index(:market_auctions, [:item_family, :item_category, :item_type], where: "status = 'open'", name: :market_auctions_class_open)
  end
end
