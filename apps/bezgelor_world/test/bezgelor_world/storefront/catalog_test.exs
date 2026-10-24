defmodule BezgelorWorld.Storefront.CatalogTest do
  @moduledoc """
  The designed catalog (built from AccountItem, Item2, StoreDisplayInfo and the reward tables)
  and its pricing: shape and invariants, not exact counts.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Storefront.{Catalog, Pricing}

  test "the catalog is built from the client tables" do
    offers = Catalog.offers()
    assert length(offers) > 1_500
    assert Enum.all?(offers, &(&1.premium_price >= 1 and &1.alternative_price == &1.premium_price * Pricing.omnibits_per_premium()))
    assert offers |> Enum.map(& &1.id) |> Enum.uniq() |> length() == length(offers)
    assert Enum.all?(offers, &(&1.name != ""))
  end

  test "every offer is in a category of the tree, and the client's own ids are kept" do
    ids = Catalog.categories() |> Enum.map(& &1.id)
    assert Enum.all?(Catalog.offers(), &(&1.category_id in ids))
    # StoreLink.tbl: Pets 78, Mounts 31, Dyes 39
    assert 78 in ids and 31 in ids and 39 in ids
    roots = Enum.filter(Catalog.categories(), &(&1.parent_id == 0))
    assert Enum.all?(Catalog.categories(), &(&1.parent_id == 0 or &1.parent_id in ids))
    assert length(roots) >= 5
  end

  test "items that only a reward track or the daily login hands out are not for sale" do
    reward_only = Catalog.reward_only()
    assert MapSet.size(reward_only) > 50
    refute Enum.any?(Catalog.offers(), &MapSet.member?(reward_only, &1.id))
    # The Cosmic Rewards mount (a tier 1 reward, AccountItem 104) and the first daily reward.
    assert Catalog.offer(104) == nil
    assert Catalog.offer(180) == nil
  end

  test "mounts, pets, dyes and decor are sold, with the client's names" do
    kinds = Catalog.offers() |> Enum.map(& &1.kind) |> MapSet.new()
    for kind <- [:mount, :pet, :dye, :decor, :costume_piece, :costume_kit, :title, :entitlement], do: assert(kind in kinds)

    # 85 is one Omnibit's account item: the premium currencies themselves are not sold.
    assert Catalog.offer(85) == nil
  end

  test "premium currencies, test entitlements and instant events are not sold" do
    kinds = Catalog.offers() |> Enum.filter(&(&1.kind in [:entitlement, :currency]))
    assert Enum.all?(kinds, &(&1.kind == :entitlement or &1.category_id == 62))
    # Entitlement 9 (2-Step Verification) is granted from the account's 2FA state, not sold.
    refute Enum.any?(Catalog.offers(), &(&1.account_item_id == 25))
  end

  test "pricing grows with quality for the kinds that scale, and not for the others" do
    assert Pricing.item(:mount, 3) < Pricing.item(:mount, 5)
    assert Pricing.item(:mount, 5) < Pricing.item(:mount, 7)
    assert Pricing.item(:toy, 2) == Pricing.item(:toy, 6)
    assert Pricing.entitlement(27, 3) == 9
    assert Pricing.entitlement(1, 1) == nil
    assert Pricing.currency_bundle(9, 140) == 14
  end

  test "joke prices (testing only) are ludicrous, at most five digits, and exact in the wire's float32" do
    prices = Enum.map(Pricing.jokes(), &Pricing.joke/1)
    assert length(prices) in 8..12
    assert Enum.all?(prices, &(&1 >= 4_000 and &1 <= 99_999))
    assert Pricing.joke(:whale_pass) == Enum.max(prices)
    assert Enum.all?(Pricing.jokes(), &(Pricing.joke_alternative(Pricing.joke(&1)) <= 999_999))
  end

  test "text markup of the client is removed from names" do
    assert Catalog.text(0) == ""
    names = Catalog.offers() |> Enum.map(& &1.name)
    refute Enum.any?(names, &String.contains?(&1, "{p:"))
  end

  test "some offers have a preview model (StoreDisplayInfo)" do
    assert Enum.count(Catalog.offers(), &(&1.display_info_id > 0)) > 300
  end
end
