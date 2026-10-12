defmodule BezgelorWorld.TradeConservationTest do
  @moduledoc """
  Items and credits are never created or lost by a trade.

    * a property over random inventories and random offers (some of them
      impossible: items the offerer doesn't own, more credits than they have,
      a full bag): after `BezgelorDb.Trades.execute/3` the item rows and the
      sum of both balances are the same, a refusal changes nothing at all, and
      a success moved exactly what was offered;
    * the same under real concurrency: many transactions trading between three
      characters at once, on separate non-sandboxed connections;
    * a property over random sequences of client requests against a running
      trade, ending with one player disconnecting at a random moment: the
      trade either completed (every offered item swapped) or nothing moved.
  """
  use ExUnit.Case, async: false
  use ExUnitProperties

  import Ecto.Query

  alias BezgelorDb.{Accounts, Characters, Inventory, Realms, Repo, Trades}
  alias BezgelorDb.Schema.InventoryItem
  alias BezgelorWorld.Trade.Server
  alias Ecto.Adapters.SQL.Sandbox

  @moduletag :database

  # -- fixtures ----------------------------------------------------------------------

  defp realm do
    case Realms.list_realms() do
      [realm | _] ->
        realm

      [] ->
        {:ok, realm} = Realms.create_realm(%{name: "Test", address: "127.0.0.1", port: 24000, type: :pve})
        realm
    end
  end

  defp character do
    email = "trade#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm().id,
        name: "Trader#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        faction_id: 167,
        world_id: 1,
        world_zone_id: 1
      })

    {account, character}
  end

  # Real item ids the trade rules allow (not bound on pickup, not quest items).
  defp tradable_ids do
    :persistent_term.get({__MODULE__, :ids}, nil) ||
      (
        ids =
          BezgelorData.Store.list(:items)
          |> Enum.filter(fn i ->
            Bitwise.band(i.bind_flags, 0x08) == 0 and not BezgelorWorld.Trade.Rules.quest_item?(i.id) and
              i.id < 200_000
          end)
          |> Enum.map(& &1.id)
          |> Enum.take(80)

        :persistent_term.put({__MODULE__, :ids}, ids)
        ids
      )
  end

  # `base` is where in the list of tradable ids this character's items start.
  defp stock(character, slots, base) do
    for slot <- slots do
      {:ok, item} =
        %InventoryItem{}
        |> InventoryItem.changeset(%{
          character_id: character.id,
          item_id: Enum.at(tradable_ids(), base + slot),
          container_type: :bag,
          slot: slot,
          quantity: 1 + rem(slot, 3)
        })
        |> Repo.insert()

      item
    end
  end

  defp gold(character), do: Inventory.get_currency(character.id, :gold)

  defp set_gold(character, amount) do
    Inventory.get_or_create_currency(character.id)
    from(c in BezgelorDb.Schema.CharacterCurrency, where: c.character_id == ^character.id)
    |> Repo.update_all(set: [gold: amount])
  end

  # Every inventory row and balance of the characters, in a comparable form.
  defp snapshot(characters) do
    ids = Enum.map(characters, & &1.id)

    items =
      Repo.all(
        from i in InventoryItem,
          where: i.character_id in ^ids,
          order_by: i.id,
          select: {i.id, i.character_id, i.container_type, i.slot, i.item_id, i.quantity}
      )

    {items, Enum.map(characters, &gold/1)}
  end

  defp totals({items, golds}) do
    {items |> Enum.map(fn {id, _, _, _, item_id, quantity} -> {id, item_id, quantity} end) |> Enum.sort(),
     Enum.sum(golds)}
  end

  defp slots_unique?({items, _}) do
    keys = for {_, owner, container, slot, _, _} <- items, do: {owner, container, slot}
    length(keys) == length(Enum.uniq(keys))
  end

  # -- the property over single exchanges --------------------------------------------

  describe "BezgelorDb.Trades.execute/3" do
    setup do
      owner = Sandbox.start_owner!(Repo, shared: true)
      on_exit(fn -> Sandbox.stop_owner(owner) end)
      :ok
    end

    property "never creates or loses an item or a credit; a refusal changes nothing" do
      capacity = Inventory.capacity(0, :bag)
      outcomes = :counters.new(2, [])

      # Mostly sensible offers, with the occasional impossible one: a full bag, more credits
      # than the player has, an item that is not theirs.
      mostly = fn ok, bad -> frequency([{7, constant(ok)}, {1, constant(bad)}]) end

      check all(
              a_count <- integer(1..8),
              b_count <- integer(1..8),
              a_fill <- mostly.(0, capacity),
              b_fill <- mostly.(0, capacity),
              a_gold <- integer(0..500),
              b_gold <- integer(0..500),
              a_pick <- uniq_list_of(integer(0..8), max_length: 5),
              b_pick <- uniq_list_of(integer(0..8), max_length: 5),
              a_pct <- frequency([{7, integer(0..100)}, {1, integer(101..200)}]),
              b_pct <- frequency([{7, integer(0..100)}, {1, integer(101..200)}]),
              include_foreign? <- mostly.(false, true),
              max_runs: 60
            ) do
        {_, a} = character()
        {_, b} = character()
        a_items = stock(a, 0..(min(a_count + a_fill, capacity) - 1)//1, 0)
        b_items = stock(b, 0..(min(b_count + b_fill, capacity) - 1)//1, 20)
        set_gold(a, a_gold)
        set_gold(b, b_gold)
        a_credits = div(a_gold * a_pct, 100)
        b_credits = div(b_gold * b_pct, 100)

        offer = fn items, picks ->
          picks
          |> Enum.map(&Enum.at(items, &1))
          |> Enum.reject(&is_nil/1)
          |> Enum.map(& &1.id)
        end

        a_ids = offer.(a_items, a_pick)
        # sometimes offer something that is not the offerer's
        b_ids = offer.(b_items, b_pick) ++ if(include_foreign?, do: [hd(a_items).id], else: [])

        before = snapshot([a, b])

        result =
          Trades.execute(
            %{character_id: a.id, item_ids: a_ids, credits: a_credits},
            %{character_id: b.id, item_ids: b_ids, credits: b_credits}
          )

        after_ = snapshot([a, b])

        # conservation, whatever happened
        assert totals(after_) == totals(before)
        assert slots_unique?(after_)

        case result do
          {:error, _} ->
            :counters.add(outcomes, 2, 1)
            assert after_ == before

          {:ok, %{a: sa, b: sb}} ->
            :counters.add(outcomes, 1, 1)
            owners = Map.new(elem(after_, 0), fn {id, owner, _, _, _, _} -> {id, owner} end)
            assert Enum.all?(a_ids, &(owners[&1] == b.id))
            assert Enum.all?(b_ids, &(owners[&1] == a.id))
            assert gold(a) == a_gold - a_credits + b_credits
            assert gold(b) == b_gold - b_credits + a_credits
            assert sa.balance == gold(a) and sb.balance == gold(b)
            assert length(sa.received) == length(b_ids)
        end
      end

      # the generator reaches both outcomes
      assert :counters.get(outcomes, 1) > 5
      assert :counters.get(outcomes, 2) > 5
    end
  end

  # -- concurrency -------------------------------------------------------------------

  describe "concurrent trades" do
    setup do
      # Real connections that commit: the sandbox would put every task on one connection.
      :ok = Sandbox.checkout(Repo, sandbox: false)
      realms_before = Enum.map(Realms.list_realms(), & &1.id)
      accounts_and_characters = for _ <- 1..3, do: character()
      characters = Enum.map(accounts_and_characters, &elem(&1, 1))

      on_exit(fn ->
        :ok = Sandbox.checkout(Repo, sandbox: false)
        for {account, _} <- accounts_and_characters, do: Repo.delete(account)
        # A realm the fixture created outside the sandbox would outlive the
        # test and break suites that expect an empty realms table.
        for r <- Realms.list_realms(), r.id not in realms_before, do: Repo.delete(r)
      end)

      {:ok, characters: characters}
    end

    test "sixty simultaneous trades between three players conserve every item and credit", %{characters: characters} do
      [c1, c2, c3] = characters

      items = %{
        c1.id => stock(c1, 0..11, 0),
        c2.id => stock(c2, 0..11, 20),
        c3.id => stock(c3, 0..11, 40)
      }

      for c <- characters, do: set_gold(c, 1_000)
      before = snapshot(characters)

      all_ids = items |> Map.values() |> List.flatten() |> Enum.map(& &1.id)

      results =
        1..60
        |> Task.async_stream(
          fn n ->
            :ok = Sandbox.checkout(Repo, sandbox: false)
            :rand.seed(:exsss, {n, n * 7, n * 13})
            [a, b] = Enum.take_random(characters, 2)

            # offers drawn from everyone's items, so many are not the offerer's: they must fail
            pick = fn -> all_ids |> Enum.take_random(:rand.uniform(4)) end

            Trades.execute(
              %{character_id: a.id, item_ids: pick.(), credits: :rand.uniform(400)},
              %{character_id: b.id, item_ids: pick.(), credits: :rand.uniform(400)}
            )
          end,
          max_concurrency: 12,
          timeout: 30_000
        )
        |> Enum.map(fn {:ok, result} -> result end)

      after_ = snapshot(characters)

      assert totals(after_) == totals(before)
      assert slots_unique?(after_)
      assert Enum.sum(elem(after_, 1)) == 3_000
      # some trades went through, some were refused; none half-done
      assert Enum.any?(results, &match?({:ok, _}, &1))
      assert Enum.any?(results, &match?({:error, _}, &1))
      assert Enum.all?(elem(after_, 1), &(&1 >= 0))
    end
  end

  # -- random requests, then a disconnect --------------------------------------------

  describe "a running trade" do
    setup do
      owner = Sandbox.start_owner!(Repo, shared: true)
      on_exit(fn -> Sandbox.stop_owner(owner) end)
      :ok
    end

    defp action_gen do
      frequency([
        {10, tuple({constant(:add), member_of([:a, :b]), integer(0..5)})},
        {4, tuple({constant(:remove), member_of([:a, :b]), integer(0..5)})},
        {6, tuple({constant(:money), member_of([:a, :b]), integer(0..300)})},
        {2, tuple({constant(:commit), member_of([:a, :b])})},
        {1, tuple({constant(:cancel), member_of([:a, :b])})}
      ])
    end

    property "whatever the players do and wherever one disconnects, items and credits are conserved" do
      guid_a = 0x2000_00A1
      guid_b = 0x2000_00B2
      test = self()
      outcomes = :counters.new(2, [])
      Bezgelor.Events.TestHelpers.subscribe([:trade_completed])

      check all(
              actions <- list_of(action_gen(), max_length: 12),
              finish? <- frequency([{3, constant(true)}, {1, constant(false)}]),
              disconnect <- one_of([constant(:none), tuple({constant(:at), integer(0..14), member_of([:a, :b])})]),
              max_runs: 40
            ) do
        {_, a} = character()
        {_, b} = character()
        a_items = stock(a, 0..5, 0)
        b_items = stock(b, 0..5, 20)
        set_gold(a, 400)
        set_gold(b, 400)
        before = snapshot([a, b])

        {:ok, a_conn} = Agent.start(fn -> nil end)
        {:ok, b_conn} = Agent.start(fn -> nil end)
        conns = %{a: a_conn, b: b_conn}
        chars = %{a: a, b: b}
        stocks = %{a: a_items, b: b_items}

        probes = %{
          guid_a => %{character_id: a.id, name: a.name, faction: a.faction_id, level: 3, position: {0.0, 0.0, 0.0}, alive?: true, in_combat?: false, connection: a_conn},
          guid_b => %{character_id: b.id, name: b.name, faction: b.faction_id, level: 3, position: {2.0, 0.0, 0.0}, alive?: true, in_combat?: false, connection: b_conn}
        }

        tid = System.unique_integer([:positive])

        {:ok, pid} =
          Server.start_link(%{
            trade_id: tid,
            initiator: %{character_id: a.id, guid: guid_a, name: a.name, connection: a_conn},
            target_guid: guid_b,
            world: {1, 1},
            probe: fn guids -> Map.take(probes, guids) end,
            deliver: fn _conn, _packet -> send(test, {:packet, tid}) end
          })

        ref = Process.monitor(pid)
        # the invite has gone out: the target is registered
        assert_receive {:packet, ^tid}, 2_000
        Server.request(b.id, :accept_invite)

        # a script that ends with both players committing reaches the exchange
        script = actions ++ if(finish?, do: [{:commit, :a}, {:commit, :b}], else: [])

        script
        |> Enum.with_index()
        |> Enum.each(fn {action, index} ->
          case disconnect do
            {:at, ^index, who} -> Process.exit(conns[who], :kill)
            _ -> :ok
          end

          case action do
            {:add, who, n} ->
              item = Enum.at(stocks[who], n)
              Server.request(chars[who].id, {:add_item, item && item.id})

            {:remove, who, n} ->
              item = Enum.at(stocks[who], n)
              Server.request(chars[who].id, {:remove_item, item && item.id})

            {:money, who, amount} ->
              Server.request(chars[who].id, {:set_money, amount})

            {:commit, who} ->
              Server.request(chars[who].id, :commit)

            {:cancel, who} ->
              Server.request(chars[who].id, :cancel)
          end
        end)

        # a trade that is still open when the script ends is ended by a disconnect
        Process.exit(a_conn, :kill)
        assert_receive {:DOWN, ^ref, :process, ^pid, _}, 5_000

        after_ = snapshot([a, b])
        assert totals(after_) == totals(before)
        assert slots_unique?(after_)

        # nothing is ever with a third party and no balance is negative
        owners = elem(after_, 0) |> Enum.map(&elem(&1, 1)) |> Enum.uniq()
        assert Enum.all?(owners, &(&1 in [a.id, b.id]))
        assert Enum.all?(elem(after_, 1), &(&1 >= 0))

        # all or nothing: the trade moved something exactly when it reported completing,
        # and what moved is what the completed event says was offered
        completed =
          receive do
            {:event, :trade_completed, %{trade_id: ^tid} = attrs} -> attrs
          after
            0 -> nil
          end


        if completed do
          :counters.add(outcomes, 1, 1)
          moved = fn from, to ->
            before_items = elem(before, 0)
            after_items = Map.new(elem(after_, 0), fn {id, owner, _, _, _, _} -> {id, owner} end)

            for {id, owner, _, _, item_id, quantity} <- before_items, owner == from, after_items[id] == to do
              [item_id, quantity]
            end
            |> Enum.sort()
          end

          assert moved.(a.id, b.id) == Enum.sort(completed.items_out)
          assert moved.(b.id, a.id) == Enum.sort(completed.items_in)
          assert gold(a) == 400 - completed.credits_out + completed.credits_in
        else
          :counters.add(outcomes, 2, 1)
          assert after_ == before
        end

        Process.exit(b_conn, :kill)
      end

      assert :counters.get(outcomes, 1) > 0
      assert :counters.get(outcomes, 2) > 0
    end
  end
end
