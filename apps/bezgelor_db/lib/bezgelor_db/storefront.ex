defmodule BezgelorDb.Storefront do
  @moduledoc """
  The storefront's tables: the offers staff changed (`store_offer_settings`) and
  the purchases (`store_purchases`).

  `purchase/2` is the one atomic step: in a single Postgres transaction it takes
  the price from the account's currency (the balance row is locked, so two
  purchases never spend the same coins and a spend can't go below zero), adds the
  bought account items to the buyer's account inventory (or the recipient's
  pending list for a gift), adds the Cosmic Reward points and writes the purchase
  row. Any failure rolls all of it back.
  """

  import Ecto.Query

  alias BezgelorDb.{AccountCurrencies, AccountItems, Repo}
  alias BezgelorDb.Schema.{StoreOfferSetting, StorePurchase}

  # AccountCurrencyType.Loyalty: the Cosmic Reward Points
  @loyalty_currency 8

  # -- offer settings ------------------------------------------------------------------

  @doc "Every offer setting, `%{offer_id => %StoreOfferSetting{}}`."
  @spec settings() :: %{integer() => StoreOfferSetting.t()}
  def settings, do: StoreOfferSetting |> Repo.all() |> Map.new(&{&1.offer_id, &1})

  @doc "One offer's setting, or nil."
  @spec setting(integer()) :: StoreOfferSetting.t() | nil
  def setting(offer_id), do: Repo.get(StoreOfferSetting, offer_id)

  @doc "Change an offer's setting (`attrs`: active, premium_price, alternative_price, display_flags, note)."
  @spec put_setting(integer(), map(), String.t() | nil) :: {:ok, StoreOfferSetting.t()} | {:error, Ecto.Changeset.t()}
  def put_setting(offer_id, attrs, actor \\ nil) do
    row = Repo.get(StoreOfferSetting, offer_id) || %StoreOfferSetting{offer_id: offer_id}

    row
    |> StoreOfferSetting.changeset(Map.merge(attrs, %{offer_id: offer_id, updated_by: actor}))
    |> Repo.insert_or_update()
  end

  @doc "Forget an offer's setting (it goes back to the catalog's defaults)."
  @spec reset_setting(integer()) :: :ok
  def reset_setting(offer_id) do
    Repo.delete_all(from s in StoreOfferSetting, where: s.offer_id == ^offer_id)
    :ok
  end

  # -- purchases -----------------------------------------------------------------------

  @doc """
  Buy an offer, atomically.

  `p` carries: `:offer_id`, `:offer_name`, `:category_id`, `:quantity`,
  `:currency_id`, `:price` (what is charged: 0 in free mode), `:list_price`, `:mode`,
  `:account_item_ids` (the account items one unit grants, repeated `quantity` times),
  `:character_id`, `:bound_character_id`, `:gift_to_account_id` / `:gift_to_character`
  (a gift goes to that account's pending items), `:loyalty_points`, `:actor`.

  Returns `{:ok, %{purchase, balance, items, pending, loyalty_balance}}`, where
  `balance` is the buyer's balance of the currency after the purchase, or
  `{:error, :insufficient_funds | :invalid_amount | term}`.
  """
  @spec purchase(integer(), map()) :: {:ok, map()} | {:error, term()}
  def purchase(account_id, p) do
    Repo.transaction(fn ->
      balance = charge(account_id, p)

      {items, pending} = deliver(account_id, p)
      loyalty_balance = loyalty(account_id, p)

      purchase =
        Repo.insert!(%StorePurchase{
          account_id: account_id,
          character_id: p[:character_id],
          offer_id: p.offer_id,
          offer_name: p.offer_name,
          category_id: p[:category_id],
          quantity: p.quantity,
          currency_id: p.currency_id,
          price: p.price,
          list_price: p.list_price,
          mode: to_string(p.mode),
          account_item_ids: Enum.map(items ++ pending, & &1.account_item_id),
          gift_to_account_id: p[:gift_to_account_id],
          gift_to_character: p[:gift_to_character],
          bound_character_id: p[:bound_character_id],
          loyalty_points: p[:loyalty_points] || 0
        })

      %{purchase: purchase, balance: balance, items: items, pending: pending, loyalty_balance: loyalty_balance}
    end)
  end

  defp charge(account_id, %{price: 0, currency_id: currency}), do: AccountCurrencies.balance(account_id, currency)

  defp charge(account_id, p) do
    case AccountCurrencies.subtract(account_id, p.currency_id, p.price, "store_purchase",
           actor: p[:actor],
           details: %{offer_id: p.offer_id, quantity: p.quantity}
         ) do
      {:ok, balance} -> balance
      {:error, reason} -> Repo.rollback(reason)
    end
  end

  # {inventory rows for the buyer, pending rows for a gift recipient}
  defp deliver(account_id, p) do
    ids = for _ <- 1..p.quantity//1, id <- p.account_item_ids, do: id

    case p[:gift_to_account_id] do
      nil ->
        rows =
          for id <- ids do
            case AccountItems.add(account_id, id, character_id: p[:bound_character_id]) do
              {:ok, row} -> row
              {:error, changeset} -> Repo.rollback({:account_item, changeset})
            end
          end

        {rows, []}

      recipient ->
        group = rem(System.unique_integer([:positive, :monotonic]), 2_000_000_000)

        rows =
          for id <- ids do
            case AccountItems.add_pending(recipient, id, group_id: group, giftable: false) do
              {:ok, row} -> row
              {:error, changeset} -> Repo.rollback({:pending_item, changeset})
            end
          end

        {[], rows}
    end
  end

  defp loyalty(_account_id, %{loyalty_points: n}) when n in [nil, 0], do: nil
  defp loyalty(_account_id, p) when not is_map_key(p, :loyalty_points), do: nil

  defp loyalty(account_id, p) do
    case AccountCurrencies.add(account_id, @loyalty_currency, p.loyalty_points, "store_purchase",
           actor: p[:actor],
           details: %{offer_id: p.offer_id}
         ) do
      {:ok, balance} -> balance
      {:error, reason} -> Repo.rollback(reason)
    end
  end

  @doc "An account's purchases, newest first."
  @spec purchases(integer(), keyword()) :: [StorePurchase.t()]
  def purchases(account_id, opts \\ []) do
    StorePurchase
    |> where([p], p.account_id == ^account_id)
    |> order_by([p], desc: p.id)
    |> limit(^Keyword.get(opts, :limit, 100))
    |> Repo.all()
  end

  @doc """
  The purchase log for the admin page, newest first. Options: `:limit`, `:offset`,
  `:account_id`, `:offer_id`, `:mode`.
  """
  @spec list_purchases(keyword()) :: [StorePurchase.t()]
  def list_purchases(opts \\ []) do
    StorePurchase
    |> maybe(:account_id, opts)
    |> maybe(:offer_id, opts)
    |> maybe(:mode, opts)
    |> order_by([p], desc: p.id)
    |> limit(^Keyword.get(opts, :limit, 50))
    |> offset(^Keyword.get(opts, :offset, 0))
    |> preload(:account)
    |> Repo.all()
  end

  defp maybe(query, :mode, opts) do
    case Keyword.get(opts, :mode) do
      nil -> query
      mode -> where(query, [p], p.mode == ^to_string(mode))
    end
  end

  defp maybe(query, key, opts) do
    case Keyword.get(opts, key) do
      nil -> query
      value -> where(query, [p], field(p, ^key) == ^value)
    end
  end

  @doc "Totals for the economy view: `[%{currency_id, mode, purchases, spent}]`."
  @spec totals() :: [map()]
  def totals do
    StorePurchase
    |> group_by([p], [p.currency_id, p.mode])
    |> select([p], %{currency_id: p.currency_id, mode: p.mode, purchases: count(p.id), spent: sum(p.price)})
    |> Repo.all()
  end

  @doc "How many of an offer were sold."
  @spec sold(integer()) :: non_neg_integer()
  def sold(offer_id) do
    Repo.one(from p in StorePurchase, where: p.offer_id == ^offer_id, select: coalesce(sum(p.quantity), 0)) || 0
  end
end
