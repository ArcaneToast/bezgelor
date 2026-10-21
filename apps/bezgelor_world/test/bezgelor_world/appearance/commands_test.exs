defmodule BezgelorWorld.Appearance.CommandsTest do
  @moduledoc "The GM chat commands for the account layer, costumes, dyes and pets."
  use BezgelorDb.DataCase

  alias BezgelorDb.{AccountCurrencies, AccountItems, Costumes, Entitlements, GenericUnlocks}
  alias BezgelorWorld.Appearance.Commands

  setup do
    {account, character} = account_with_character()
    ctx = %{account_id: account.id, character_id: character.id, character: character, session: %{}}
    {:ok, ctx: ctx, account: account, character: character}
  end

  describe "currency names" do
    test "ids and names, any case" do
      assert Commands.currency_id("9") == 9
      assert Commands.currency_id("ServiceToken") == 9
      assert Commands.currency_id("omnibits") == 6
      assert Commands.currency_id("NCoins") == 7
      assert Commands.currency_id("nonsense") == nil
    end
  end

  describe "!account" do
    test "currency add, remove and set", %{ctx: ctx, account: account} do
      assert {"servicetoken (9) is now 25.", [%{type: 9, new_amount: 25}], []} =
               Commands.run("account", ["currency", "add", "servicetoken", "25"], ctx)

      assert {"servicetoken (9) is now 20.", _, []} = Commands.run("account", ["currency", "remove", "9", "5"], ctx)
      assert {"Refused: insufficient_funds.", [], []} = Commands.run("account", ["currency", "remove", "9", "99"], ctx)
      assert {"servicetoken (9) is now 3.", _, []} = Commands.run("account", ["currency", "set", "9", "3"], ctx)
      assert AccountCurrencies.balance(account.id, 9) == 3

      assert [%{actor: "gm character" <> _, reason: "gm"} | _] = AccountCurrencies.transactions(account.id)
    end

    test "currency list shows every currency", %{ctx: ctx} do
      {text, [], []} = Commands.run("account", ["currency", "list"], ctx)
      assert text =~ "6 omnibits: 0"
      assert text =~ "9 servicetoken: 0"
    end

    test "bad input prints the usage", %{ctx: ctx} do
      assert {"Usage: /c account currency add|remove|set" <> _, [], []} = Commands.run("account", ["currency", "add", "x", "1"], ctx)
      assert {"Refused: unknown_currency.", [], []} = Commands.run("account", ["currency", "add", "99", "1"], ctx)
    end

    test "items", %{ctx: ctx, account: account} do
      assert {"Granted account item 85.", [%{item: %{account_item_id: 85}}], []} = Commands.run("account", ["item", "add", "85"], ctx)
      assert {_, [%{item: %{account_item_id: 27}}], []} = Commands.run("account", ["item", "add", "27", "pending"], ctx)
      assert length(AccountItems.list(account.id)) == 1
      assert length(AccountItems.pending(account.id)) == 1
      assert {"No account item 9999999 in AccountItem.tbl.", [], []} = Commands.run("account", ["item", "add", "9999999"], ctx)
      {text, [], []} = Commands.run("account", ["item", "list"], ctx)
      assert text =~ "item 85"

      [row | _] = AccountItems.list(account.id)
      row_id = row.id

      assert {"Removed account inventory row " <> _, [%{id: ^row_id}], []} =
               Commands.run("account", ["item", "remove", "#{row_id}"], ctx)

      assert {"No account inventory row " <> _, [], []} = Commands.run("account", ["item", "remove", "#{row_id}"], ctx)
      assert {"Usage: /c account item remove" <> _, [], []} = Commands.run("account", ["item", "remove", "x"], ctx)
    end

    test "entitlements", %{ctx: ctx, character: character} do
      assert {"Entitlement 3 is now 2.", [_, _], []} = Commands.run("account", ["entitlement", "add", "3", "2"], ctx)
      assert Entitlements.list_character(character.id) == %{3 => 2}
      assert {"Refused: over_max.", [], []} = Commands.run("account", ["entitlement", "add", "3", "99"], ctx)
    end
  end

  describe "!costume, !dye" do
    test "costume unlock is free and costume list shows the slots", %{ctx: ctx, account: account} do
      {_, [%{result: :unlock_success}], []} = Commands.run("costume", ["unlock", "1126"], ctx)
      assert Costumes.unlocked_items(account.id) == [1126]
      {text, [], []} = Commands.run("costume", ["list"], ctx)
      assert text =~ "slots 4"
      assert text =~ "Unlocked items: 1"
    end

    test "costume wear and clear", %{ctx: ctx, character: character} do
      assert {"Wearing costume 1." <> _, [], [:visuals_changed]} = Commands.run("costume", ["wear", "1"], ctx)
      assert Costumes.active_index(character.id) == 1
      assert {_, [], [:visuals_changed]} = Commands.run("costume", ["wear", "none"], ctx)
      assert Costumes.active_index(character.id) == -1
      {:ok, _} = Costumes.save(character.id, 0, 0xFFFFFFFF, %{})
      assert {"Deleted 1 costumes." <> _, [], [:visuals_changed]} = Commands.run("costume", ["clear"], ctx)
    end

    test "dyes", %{ctx: ctx, account: account} do
      {_, [%{entry_id: 1}, %{result: :granted}], []} = Commands.run("dye", ["unlock", "1"], ctx)
      assert GenericUnlocks.list(account.id) == [1]
      {text, packets, []} = Commands.run("dye", ["unlock", "all"], ctx)
      assert text == "Unlocked 250 dyes."
      assert length(packets) == 250
    end
  end

  describe "!pet" do
    test "without a zone the zone commands say so", %{ctx: ctx} do
      assert {"Usage: /c pet flair|vanity|summon <id> (and be in the world)", [], []} = Commands.run("pet", ["flair", "5"], ctx)
    end

    test "list", %{ctx: ctx} do
      {text, [], []} = Commands.run("pet", ["list"], ctx)
      assert text =~ "Vanity pet spells (0)"
    end

    test "unknown subcommands print the usage", %{ctx: ctx} do
      assert {"Usage: /c pet" <> _, [], []} = Commands.run("pet", ["nonsense"], ctx)
      assert {"Usage: /c costume" <> _, [], []} = Commands.run("costume", [], ctx)
      assert {"Usage: /c dye" <> _, [], []} = Commands.run("dye", [], ctx)
    end
  end
end
