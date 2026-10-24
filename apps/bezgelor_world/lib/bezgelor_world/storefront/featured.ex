defmodule BezgelorWorld.Storefront.Featured do
  @moduledoc """
  The offers of the store's **Featured Items** page: the category the client's home page lists
  (`Catalog.featured_category_id/0`, 76; 77 on a PTR client).

  The client's `Storefront:SetupFeatured` asks `StorefrontLib.GetOfferGroupsForCategory(76, {}, 0)`
  and shows the groups it returns, in that order. The client attaches a group to a category only
  when the category is in the categories message (`0x14044b750`, binary search by id), so the
  featured category is sent with the catalog and the groups named for it carry it in their
  `categories` list, next to their own category.

  ## Selection (designed)

    * one offer per kind in `@kinds`: the **cheapest active** offer of that kind (the lowest
      premium price, then the lowest id). That is affordable by construction, deterministic for
      the same catalog and prices, and spans the kinds a player buys first (a mount, a pet, a dye
      bag, a costume kit, a toy, a title, ...);
    * on the testing server, when the joke section is on, the two joke offers with the lowest ids
      (`Storefront.Jokes`). Jokes exist only while that switch is on, so nothing else is needed.

  At most `@kinds` plus two offers (twelve); the page order is the selection order (the client may
  re-sort it by the player's own filter).
  """

  @kinds [
    :mount,
    :pet,
    :dye_bag,
    :costume_kit,
    :toy,
    :title,
    :mount_flair,
    :boost,
    :costume_piece,
    :dye
  ]
  @joke_count 2

  @doc "The kinds the page takes one offer of, in page order."
  @spec kinds() :: [atom()]
  def kinds, do: @kinds

  @doc """
  The featured offers, in page order, from the active offers (`Storefront.catalog/0` shape, with
  `:kind`, `:premium_price` and `:id`).
  """
  @spec select([map()]) :: [map()]
  def select(active_offers) do
    {jokes, real} = Enum.split_with(active_offers, &(&1.kind == :joke))

    by_kind = Enum.group_by(real, & &1.kind)

    picks =
      Enum.flat_map(@kinds, fn kind ->
        case Map.get(by_kind, kind, []) do
          [] -> []
          list -> [Enum.min_by(list, &{&1.premium_price, &1.id})]
        end
      end)

    picks ++ (jokes |> Enum.sort_by(& &1.id) |> Enum.take(@joke_count))
  end
end
