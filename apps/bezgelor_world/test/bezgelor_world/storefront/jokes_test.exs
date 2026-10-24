defmodule BezgelorWorld.Storefront.JokesTest do
  @moduledoc """
  The testing server's joke "Play to Win" store section (`Storefront.Jokes`): absent by default
  and on production, present with the switch; its offers buy and grant the real account item
  their text names, at their ludicrous price, through the normal purchase and price check; and
  the tester command `/c store coins` that pays for them (own account, capped, testers only, never
  on production).
  """
  use BezgelorDb.DataCase, async: false

  alias BezgelorData.Store
  alias BezgelorDb.{AccountItems, Accounts, Authorization, Storefront}
  alias BezgelorDb.Authorization.Sync
  alias BezgelorProtocol.Packets.World
  alias BezgelorWorld.Account.Currencies
  alias BezgelorWorld.Handler.ClientChatHandler
  alias BezgelorWorld.Storefront, as: Shop
  alias BezgelorWorld.Storefront.{Catalog, Commands, Jokes, Mode, Pricing}

  @protobucks 11
  @omnibits 6
  @loyalty 8

  setup do
    saved =
      for key <- [:storefront_jokes, :instance, :gm_commands_for_all],
          do: {key, Application.fetch_env(:bezgelor_world, key)}

    on_exit(fn ->
      for {key, value} <- saved do
        case value do
          {:ok, v} -> Application.put_env(:bezgelor_world, key, v)
          :error -> Application.delete_env(:bezgelor_world, key)
        end
      end

      Mode.put(:paid)
    end)

    Application.put_env(:bezgelor_world, :gm_commands_for_all, false)
    Application.delete_env(:bezgelor_world, :instance)
    Mode.put(:paid)

    {account, character} = account_with_character()
    ctx = %{account_id: account.id, character_id: character.id, character: character}
    {:ok, account: account, character: character, ctx: ctx}
  end

  defp jokes_on, do: Application.put_env(:bezgelor_world, :storefront_jokes, true)
  defp jokes, do: Enum.filter(Catalog.offers(), &(&1.kind == :joke))

  defp production,
    do: Application.put_env(:bezgelor_world, :instance, name: "production", default_roles: "")

  defp request(offer, overrides \\ %{}) do
    Map.merge(
      %{
        offer_id: offer.id,
        currency_id: @protobucks,
        price: offer.premium_price / 1,
        category_id: offer.category_id,
        quantity: 1,
        character_id: 0,
        friend_id: 0,
        gift_name: ""
      },
      overrides
    )
  end

  defp result(packets),
    do: Enum.find(packets, &match?(%World.ServerStorePurchaseOfferResult{}, &1))

  defp catalog_groups do
    for %World.ServerStoreOffers{offer_groups: groups} <- Shop.catalog_packets(), group <- groups, do: group
  end

  defp packet_group_ids do
    MapSet.new(catalog_groups(), & &1.id)
  end

  # The joke offers on the Featured Items page (category 76), in packet order.
  defp featured_jokes do
    featured = BezgelorWorld.Storefront.Catalog.featured_category_id()

    for %BezgelorProtocol.Packets.World.ServerStoreOffers{offer_groups: groups} <- Shop.catalog_packets(),
        group <- groups,
        {^featured, _} <- group.categories,
        group.id in Jokes.ids(),
        do: group.id
  end

  describe "the Featured Items page" do
    test "the two lowest-id jokes are on the page only while the switch is on" do
      Application.delete_env(:bezgelor_world, :storefront_jokes)
      assert featured_jokes() == []

      jokes_on()
      assert featured_jokes() == [900_001, 900_002]
    end
  end

  describe "the switch" do
    test "is off by default: no joke category, no joke offer, a joke id is unknown" do
      Application.delete_env(:bezgelor_world, :storefront_jokes)
      refute Jokes.enabled?()
      refute Enum.any?(Catalog.categories(), &(&1.id == Jokes.category_id()))
      assert jokes() == []
      assert Shop.offer(900_001) == nil
      refute Enum.any?(packet_group_ids(), &(&1 in Jokes.ids()))

      # the shipped configuration says off too
      Application.put_env(:bezgelor_world, :storefront_jokes, false)
      refute Jokes.enabled?()
    end

    test "on: a top-level Play to Win category of joke offers with reserved ids, sent to the client" do
      jokes_on()
      assert Jokes.enabled?()

      assert %{name: "Play to Win", parent_id: 0} =
               Enum.find(Catalog.categories(), &(&1.id == Jokes.category_id()))

      # a purchase sends its category in 14 bits
      assert Jokes.category_id() < 16_384

      offers = jokes()
      assert length(offers) in 8..12

      for o <- offers do
        assert o.id in Jokes.ids()
        # no AccountItem has a joke's id (the real offers carry theirs, 15 bits at most)
        assert Store.get_account_item(o.id) == :error
        assert o.category_id == Jokes.category_id()
        # ludicrous, but at most five digits, so the store's text area fits them; the Omnibit price
        # (10 times the premium, not 100) at most six digits; both exact in the wire's float32
        assert o.premium_price >= 4_000 and o.premium_price <= 99_999
        assert o.alternative_price == Pricing.joke_alternative(o.premium_price)
        assert o.alternative_price <= 999_999
        # the text names the real thing it grants
        assert [%{account_item_id: grant, amount: 1}] = o.items
        {:ok, entry} = Store.get_account_item(grant)
        assert String.ends_with?(o.description, "Includes: #{Catalog.grant_name(entry)}.")
      end

      assert offers |> Enum.map(& &1.name) |> Enum.uniq() |> length() == length(offers)
      assert Enum.all?(offers, &(&1.id in packet_group_ids()))

      [%World.ServerStoreCategories{categories: cats} | _] = Shop.catalog_packets()
      groups = catalog_groups()

      assert %{visible: true, parent_category_id: root} =
               Enum.find(cats, &(&1.category_id == Jokes.category_id()))

      assert root == Catalog.root_category_id()

      whale = Enum.find(groups, &(&1.name == "Whale Pass"))
      assert [%{name: "Whale Pass", description: text, price_premium: 99_999.0, price_alternative: 999_990.0}] =
               whale.offers
      assert text =~ "Includes:"
    end

    test "is refused on production, and allowed on a testing or development node" do
      jokes_on()
      production()
      refute Jokes.enabled?()
      assert jokes() == []
      assert Shop.offer(900_001) == nil

      refute Jokes.allowed_instance?(:prod, "production")
      refute Jokes.allowed_instance?(:dev, "production")
      refute Jokes.allowed_instance?(:prod, nil)
      assert Jokes.allowed_instance?(:prod, "testing")
      assert Jokes.allowed_instance?(:dev, nil)
    end
  end

  describe "buying a joke" do
    setup do
      jokes_on()
      :ok
    end

    test "each grants the account item it names, for its price, and earns no Cosmic Reward Points",
         %{ctx: ctx} do
      offers = jokes()
      total = offers |> Enum.map(& &1.premium_price) |> Enum.sum()
      {:ok, ^total, _} = Currencies.grant(ctx.account_id, @protobucks, total, "gm")

      for o <- offers do
        {packets, []} = Shop.purchase(ctx, request(o))
        assert %{success: true} = result(packets), o.name
        [%{account_item_id: grant}] = o.items

        assert Enum.any?(
                 packets,
                 &match?(%World.ServerAccountItemAdd{item: %{account_item_id: ^grant}}, &1)
               )

        assert Enum.any?(
                 packets,
                 &match?(%World.ServerAccountCurrencyGrant{type: @protobucks}, &1)
               )

        refute Enum.any?(packets, &match?(%World.ServerAccountCurrencyGrant{type: @loyalty}, &1))
      end

      granted =
        ctx.account_id |> AccountItems.list() |> Enum.map(& &1.account_item_id) |> Enum.sort()

      assert granted ==
               offers
               |> Enum.flat_map(& &1.items)
               |> Enum.map(& &1.account_item_id)
               |> Enum.sort()

      balances = Currencies.balances(ctx.account_id)
      assert balances[@protobucks] == 0
      assert Map.get(balances, @loyalty, 0) == 0

      assert length(Storefront.purchases(ctx.account_id)) == length(offers)
      assert Enum.all?(Storefront.purchases(ctx.account_id), &(&1.loyalty_points == 0))
    end

    test "the price the client sends must be the current one; a staff price applies", %{ctx: ctx} do
      offer = Enum.find(jokes(), &(&1.name == "Whale Pass"))
      {:ok, _, _} = Currencies.grant(ctx.account_id, @protobucks, 10_000_000, "gm")

      {packets, _} = Shop.purchase(ctx, request(offer, %{price: 18.0}))
      assert %{success: false, reason: 3} = result(packets)

      {:ok, _} =
        Storefront.put_setting(offer.id, %{premium_price: 42, alternative_price: 4_200}, "test")

      assert Shop.offer(offer.id).premium_price == 42

      # the old price is stale now
      {packets, _} = Shop.purchase(ctx, request(offer))
      assert %{success: false, reason: 3} = result(packets)

      {packets, _} = Shop.purchase(ctx, request(offer, %{price: 42.0}))
      assert %{success: true} = result(packets)
      assert Currencies.balances(ctx.account_id)[@protobucks] == 10_000_000 - 42
    end

    test "an Omnibit price above 2^24 passes as the float32 the client saw", %{ctx: ctx} do
      # Joke Omnibit prices are 10 times the premium price (at most 999,990), under 2^24, so a
      # staff price sets one above it.
      offer = Enum.find(jokes(), &(&1.name == "Whale Pass"))

      {:ok, _} =
        Storefront.put_setting(
          offer.id,
          %{premium_price: offer.premium_price, alternative_price: 33_554_433},
          "test"
        )

      offer = Shop.offer(offer.id)
      assert offer.alternative_price > 16_777_216
      {:ok, _, _} = Currencies.grant(ctx.account_id, @omnibits, offer.alternative_price, "gm")

      <<seen::float-32>> = <<offer.alternative_price / 1::float-32>>
      assert seen != offer.alternative_price / 1

      {packets, _} = Shop.purchase(ctx, request(offer, %{currency_id: @omnibits, price: seen}))
      assert %{success: true} = result(packets)
      assert Currencies.balances(ctx.account_id)[@omnibits] == 0
    end

    test "free mode shows 0 and grants it", %{ctx: ctx} do
      Mode.put(:free)
      offer = hd(jokes())
      assert Shop.price(offer, @protobucks) == {:ok, 0}

      {packets, _} = Shop.purchase(ctx, request(offer, %{price: 0.0}))
      assert %{success: true} = result(packets)
      assert [%{account_item_id: id}] = AccountItems.list(ctx.account_id)
      assert [%{account_item_id: ^id}] = offer.items
      assert [%{price: 0, mode: "free", loyalty_points: 0}] = Storefront.purchases(ctx.account_id)
    end

    test "a joke is not giftable", %{ctx: ctx} do
      other = create_account("jokegift")
      friend = create_character!(other.id, %{name: "Joke#{System.unique_integer([:positive])}"})
      offer = hd(jokes())
      {:ok, _, _} = Currencies.grant(ctx.account_id, @protobucks, offer.premium_price, "gm")

      {packets, _} = Shop.purchase(ctx, request(offer, %{gift_name: friend.name}))
      assert %{success: false} = result(packets)
      assert AccountItems.pending(other.id) == []
    end

    test "switched off again, a joke id is InvalidOffer", %{ctx: ctx} do
      offer = hd(jokes())
      Application.put_env(:bezgelor_world, :storefront_jokes, false)
      {packets, _} = Shop.purchase(ctx, request(offer, %{price: 0.0}))
      assert %{success: false, reason: 2} = result(packets)
    end
  end

  describe "/c store coins" do
    test "adds Protobucks to the caller's own account, capped per call", %{ctx: ctx} do
      assert {text, [%World.ServerAccountCurrencyGrant{type: @protobucks, new_amount: 500}], []} =
               Commands.run("store", ["coins", "500"], ctx)

      assert text =~ "500"

      assert {capped, [%World.ServerAccountCurrencyGrant{new_amount: 10_000_500}], []} =
               Commands.run("store", ["coins", "50000000"], ctx)

      assert capped =~ "at most 10000000"

      # left out: the cap
      assert {_, [%World.ServerAccountCurrencyGrant{new_amount: 20_000_500}], []} =
               Commands.run("store", ["coins"], ctx)

      assert {"Usage:" <> _, [], []} = Commands.run("store", ["coins", "0"], ctx)
      assert {"Usage:" <> _, [], []} = Commands.run("store", ["coins", "lots"], ctx)
      assert {"Usage:" <> _, [], []} = Commands.run("store", ["coins", "-5"], ctx)
      assert Currencies.balances(ctx.account_id)[@protobucks] == 20_000_500
    end

    test "is refused on a production label", %{ctx: ctx} do
      production()

      assert {"/c store coins is only for the testing server.", [], []} =
               Commands.run("store", ["coins", "500"], ctx)

      assert Currencies.balances(ctx.account_id) == %{}
    end

    test "needs tester.tools: refused for a player, run for a tester, both audited" do
      ExUnit.CaptureIO.capture_io(fn -> Sync.run() end)

      [player, tester] =
        for role <- ["Player", "Tester"] do
          {:ok, account} =
            Accounts.create_account(
              "coins#{System.unique_integer([:positive])}@test.local",
              "password"
            )

          if role == "Tester",
            do:
              {:ok, _} =
                Authorization.assign_role(account, Authorization.get_role_by_name("Tester"))

          character = create_character!(account.id)

          %{
            account: account,
            state: %{
              session_data: %{
                account_id: account.id,
                character_id: character.id,
                character_name: character.name
              }
            }
          }
        end

      assert {:denied, "economy.grant_currency"} =
               ClientChatHandler.access(~w(store coins 100), player.state)

      ClientChatHandler.command("store coins 100", player.state)
      assert Currencies.balances(player.account.id) == %{}

      assert [%{details: %{"outcome" => "denied"}}] =
               Authorization.list_audit_log(admin_id: player.account.id)

      assert {:granted, "tester.tools"} =
               ClientChatHandler.access(~w(store coins 100), tester.state)

      ClientChatHandler.command("store coins 100", tester.state)
      assert Currencies.balances(tester.account.id)[@protobucks] == 100

      assert [
               %{
                 details: %{
                   "outcome" => "ran",
                   "permission" => "tester.tools",
                   "command" => "store coins 100"
                 }
               }
             ] =
               Authorization.list_audit_log(admin_id: tester.account.id)

      # the coins never go to another account: there is no target argument
      assert {"Usage:" <> _, [], []} =
               Commands.run("store", ["coins", "100", "Someone"], %{
                 account_id: tester.account.id,
                 character_id: nil
               })
    end
  end
end
