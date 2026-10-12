defmodule BezgelorWorld.Storefront.Admin do
  @moduledoc """
  What the admin portal's store page does (`BezgelorWorld.Portal` delegates here):

    * the catalog: browse and search the designed offers, switch one off, change its
      prices and display flags (`store_offer_settings`), put it back to the defaults;
    * the purchase log: every purchase with the buyer, price and mode;
    * the economy totals: what was spent, in which currency and mode;
    * an account's reward state: daily login counters, Cosmic Reward Points and the
      track tiers.

  The LiveView writes the audit log (`store.offer_*`); a change here shows to a client at its
  next catalog request (the character list or opening the store).
  """

  alias BezgelorDb.{AccountCurrencies, DailyLogins, RewardTracks, Storefront}
  alias BezgelorWorld.Rewards.{DailyLogin, TrackRules, Tracks}
  alias BezgelorWorld.Storefront, as: Shop
  alias BezgelorWorld.Storefront.{Catalog, Mode}

  @doc "The storefront mode, `:paid | :free`."
  def mode, do: Mode.current()

  @doc "The category tree."
  @spec categories() :: [map()]
  def categories, do: Catalog.categories()

  @doc """
  Offers with their sale state. Options: `:query` (name or id), `:category_id` (a category
  and its children), `:kind`, `:state` (`:all | :on | :off`), `:limit` (50), `:offset`.
  Returns `%{rows: [offer + :sold + :changed?], total: n}`.
  """
  @spec offers(keyword()) :: %{rows: [map()], total: non_neg_integer()}
  def offers(opts \\ []) do
    settings = Storefront.settings()
    query = opts |> Keyword.get(:query, "") |> to_string() |> String.trim() |> String.downcase()
    categories = case Keyword.get(opts, :category_id) do
      nil -> nil
      id -> Catalog.descendants(id)
    end

    matches =
      Shop.catalog(settings).offers
      |> Enum.filter(fn o ->
        (query == "" or String.contains?(String.downcase(o.name), query) or Integer.to_string(o.id) == query) and
          (categories == nil or o.category_id in categories) and
          (Keyword.get(opts, :kind) in [nil, o.kind]) and
          state_matches?(Keyword.get(opts, :state, :all), o.active)
      end)

    rows =
      matches
      |> Enum.drop(Keyword.get(opts, :offset, 0))
      |> Enum.take(Keyword.get(opts, :limit, 50))
      |> Enum.map(&Map.merge(&1, %{sold: Storefront.sold(&1.id), changed?: Map.has_key?(settings, &1.id)}))

    %{rows: rows, total: length(matches)}
  end

  defp state_matches?(:all, _), do: true
  defp state_matches?(:on, active), do: active
  defp state_matches?(:off, active), do: not active

  @doc "The kinds of offer, for the filter."
  def kinds, do: Catalog.offers() |> Enum.map(& &1.kind) |> Enum.uniq() |> Enum.sort()

  @doc """
  Change an offer: `attrs` may hold `"active"`, `"premium_price"`, `"alternative_price"`,
  `"display_flags"` (strings from a form or numbers). Returns `{:ok, setting}` or
  `{:error, message}`.
  """
  @spec update_offer(integer(), map(), String.t()) :: {:ok, struct()} | {:error, String.t()}
  def update_offer(offer_id, attrs, actor) do
    with %{} <- Catalog.offer(offer_id) || {:error, "No such offer."},
         {:ok, clean} <- clean(attrs) do
      case Storefront.put_setting(offer_id, clean, actor) do
        {:ok, setting} -> {:ok, setting}
        {:error, _changeset} -> {:error, "The prices must be whole numbers of 0 or more, the flags 0 to 15."}
      end
    end
  end

  defp clean(attrs) do
    Enum.reduce_while(attrs, {:ok, %{}}, fn {key, value}, {:ok, acc} ->
      case field(to_string(key), value) do
        {:ok, nil} -> {:cont, {:ok, acc}}
        {:ok, {k, v}} -> {:cont, {:ok, Map.put(acc, k, v)}}
        :error -> {:halt, {:error, "Not a valid #{key}: #{inspect(value)}."}}
      end
    end)
  end

  defp field("active", v) when v in [true, "true", "on"], do: {:ok, {:active, true}}
  defp field("active", v) when v in [false, "false", "off"], do: {:ok, {:active, false}}
  defp field("active", v) when v in [nil, ""], do: {:ok, nil}

  defp field(name, v) when name in ["premium_price", "alternative_price", "display_flags"] do
    case v do
      v when v in [nil, ""] -> {:ok, nil}
      v when is_integer(v) -> {:ok, {String.to_atom(name), v}}
      v when is_binary(v) -> with {n, ""} <- Integer.parse(v), do: {:ok, {String.to_atom(name), n}}, else: (_ -> :error)
      _ -> :error
    end
  end

  defp field(_, _), do: :error

  @doc "Put an offer back to the catalog defaults."
  @spec reset_offer(integer()) :: :ok
  def reset_offer(offer_id), do: Storefront.reset_setting(offer_id)

  @doc "The purchase log (see `BezgelorDb.Storefront.list_purchases/1`), with names resolved."
  @spec purchases(keyword()) :: [map()]
  def purchases(opts \\ []) do
    for p <- Storefront.list_purchases(opts) do
      %{
        id: p.id,
        at: p.inserted_at,
        account_id: p.account_id,
        email: p.account && p.account.email,
        character_id: p.character_id,
        offer_id: p.offer_id,
        offer_name: p.offer_name,
        quantity: p.quantity,
        currency: currency_name(p.currency_id),
        price: p.price,
        list_price: p.list_price,
        mode: p.mode,
        gift_to: p.gift_to_character,
        loyalty_points: p.loyalty_points
      }
    end
  end

  @doc "What was spent: `[%{currency, mode, purchases, spent}]`."
  @spec totals() :: [map()]
  def totals do
    for t <- Storefront.totals() do
      %{currency: currency_name(t.currency_id), mode: t.mode, purchases: t.purchases, spent: t.spent || 0}
    end
  end

  @doc "An account's reward state for the admin: daily login, Cosmic Reward Points and tiers."
  @spec account_rewards(integer()) :: map()
  def account_rewards(account_id) do
    crp = AccountCurrencies.balance(account_id, Tracks.loyalty_currency())
    progress = TrackRules.loyalty_progress(crp)
    claimed = Map.new(RewardTracks.list(account_id, -1), &{&1.track_id, &1.claimed})
    daily = DailyLogins.get(account_id)

    %{
      cosmic_points: crp,
      active_tier: TrackRules.loyalty_active(crp),
      tiers:
        for t <- TrackRules.loyalty_tiers() do
          %{track_id: t.track_id, points: Map.get(progress, t.track_id, 0), max: t.max, claimed: Map.get(claimed, t.track_id, 0)}
        end,
      daily:
        daily &&
          %{
            total_days: daily.total_days,
            streak_days: daily.streak_days,
            claimed_through: daily.claimed_through,
            waiting: DailyLogin.available(daily),
            last_login_on: daily.last_login_on
          }
    }
  end

  defp currency_name(id) do
    with {:ok, type} <- BezgelorData.Store.get_account_currency_type(id),
         {:ok, name} <- BezgelorData.get_text(Map.get(type, :localizedTextId, 0)) do
      name
    else
      _ -> "Currency #{id}"
    end
  end
end
