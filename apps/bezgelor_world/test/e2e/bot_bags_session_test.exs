defmodule BezgelorWorld.E2E.BotBagsSessionTest do
  @moduledoc """
  The day-one bot looks after its bags (bez-f9c): a turn-in whose rewards the full bags can't hold
  is refused by the server (ServerGenericError ItemInventoryFull), so the bot makes room first, in
  the order a careful player would, through the client's own messages (ClientItemDelete, or
  ClientSellItemToVendor at a vendor close by), and never gives up a quest item. Then it equips
  the bag the quest gives (ClientItemMove into EquippedItem Bag0).

  A fresh character is created through the real listener by the bot (`BezgelorWorld.DayOne.Bot`),
  its bags are filled and the quest set Achieved in the database before it enters the world, and the
  bot turns the quest in by communicator. Exile quest 6304 rewards a stack (81917) and a four-slot
  bag (29615) and is received by communicator (Quest2 flag 0x08).
  """
  use ExUnit.Case, async: false
  import BezgelorDb.DataCase, only: [ensure_realm: 0]

  alias BezgelorDb.{Accounts, Inventory, Quests, Repo}
  alias BezgelorProtocol.TcpListener
  alias BezgelorWorld.DayOne.{Bags, Bot}
  alias BezgelorWorld.Quest.DbStore

  @moduletag :database
  @moduletag timeout: 300_000

  @quest 6304
  @reward_bag 29_615
  # Quality 1 (junk), stacks of one each.
  @junk 7080
  # Item2Family 24: quest items.
  @quest_items [287, 288, 289, 290]
  # Exile Human Warrior, veteran start.
  @class 1
  @faction 167
  @race 1
  @alizar 51

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_bot_bags_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_bot_bags_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_bot_bags_listener)}
  end

  setup do
    owner = Ecto.Adapters.SQL.Sandbox.start_owner!(Repo, shared: true)
    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(owner) end)

    saved =
      for key <- [:quest_store, :gm_commands_for_all],
          do: {key, Application.fetch_env(:bezgelor_world, key)}

    Application.put_env(:bezgelor_world, :quest_store, DbStore)
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)

    realm = ensure_realm()
    saved_realm = Application.fetch_env(:bezgelor_realm, :realm_id)
    Application.put_env(:bezgelor_realm, :realm_id, realm.id)

    on_exit(fn ->
      case saved_realm do
        {:ok, v} -> Application.put_env(:bezgelor_realm, :realm_id, v)
        :error -> Application.delete_env(:bezgelor_realm, :realm_id)
      end

      for {key, value} <- saved do
        case value do
          {:ok, v} -> Application.put_env(:bezgelor_world, key, v)
          :error -> Application.delete_env(:bezgelor_world, key)
        end
      end
    end)

    :ok
  end

  # A bot whose character exists (created through the listener) but has not entered the world.
  defp new_bot(port) do
    email = "bags#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(key))

    config = %{
      port: port,
      account: account,
      email: email,
      session_key: key,
      creation_id: creation_id(),
      class: @class,
      class_name: "warrior",
      race: @race,
      race_name: "human",
      faction: @faction,
      faction_name: "Exile",
      start: 3,
      path: 0,
      mode: :strict,
      target_level: 15,
      time_budget_s: 600,
      worlds: [],
      oracle: false,
      name: "Bg" <> Integer.to_string(rem(System.unique_integer([:positive]), 10_000_000_000))
    }

    Bot.sweep_new(config) |> Bot.sweep_connect()
  end

  defp creation_id do
    BezgelorData.Store.list(:character_creations)
    |> Enum.find_value(fn r ->
      g = &(Map.get(r, &1) || Map.get(r, String.to_atom(to_string(&1))))

      if g.(:classId) == @class and g.(:factionId) == @faction and g.(:raceId) == @race and
           g.(:characterCreationStartEnum) == 3 and g.(:sex) == 0 and g.(:enabled) != false,
         do: Map.get(r, :id) || Map.get(r, :ID)
    end)
  end

  defp achieve(character_id),
    do:
      DbStore.save_quest(character_id, %{
        id: @quest,
        state: 2,
        flags: 2,
        objectives: [1],
        reset: nil
      })

  # Empty the bags (the starting items), then fill every slot: `junk` junk items, the rest quest
  # items (one per slot).
  defp fill_bags(character_id, junk) do
    for i <- Inventory.get_items(character_id, :bag),
        do: {:ok, _} = Inventory.remove_item_at(character_id, :bag, i.bag_index, i.slot)

    free =
      Inventory.capacity(character_id, :bag) - length(Inventory.get_items(character_id, :bag))

    assert free > junk

    for _ <- 1..junk//1,
        do: {:ok, _} = Inventory.add_item(character_id, @junk, 1, %{max_stack: 1})

    for n <- 1..(free - junk)//1 do
      {:ok, _} =
        Inventory.add_item(character_id, Enum.at(@quest_items, rem(n, 4)), 1, %{max_stack: 1})
    end

    assert Inventory.capacity(character_id, :bag) ==
             length(Inventory.get_items(character_id, :bag))
  end

  defp count(character_id, ids),
    do: Enum.count(Inventory.get_items(character_id), &(&1.item_id in ids))

  test "full bags: the bot makes room, the turn-in succeeds and the reward bag is equipped",
       ctx do
    s = new_bot(ctx.port)
    achieve(s.character_id)
    fill_bags(s.character_id, 4)
    quest_items = count(s.character_id, @quest_items)

    # Two reward stacks (81917 and the bag) plus one: three slots to free.
    assert Bags.reward_slots(BezgelorWorld.DayOne.Knowledge.info(@quest), 0) == 2

    s = Bot.sweep_enter(s)
    s = Bot.sweep_turn_in(s, @quest)
    Bot.sweep_close(s)

    assert Quests.has_completed?(s.character_id, @quest)
    refute Enum.any?(s.report.blockers, &(&1.kind == :turn_in_refused))
    counters = s.report.counters
    assert counters[:turn_in_room_made] == 1
    assert Map.get(counters, :items_discarded, 0) + Map.get(counters, :items_sold, 0) >= 3

    # Every quest item kept; junk went first.
    assert count(s.character_id, @quest_items) == quest_items
    assert count(s.character_id, [@junk]) <= 1

    # The reward bag went into a bag slot (EquippedItem Bag0-3): sixteen slots plus its four.
    assert counters[:bags_equipped] == 1

    assert Enum.any?(
             Inventory.get_items(s.character_id, :equipped),
             &(&1.item_id == @reward_bag and &1.slot in 17..20)
           )

    assert Inventory.capacity(s.character_id, :bag) == 16 + Bags.bag_size(%{item_id: @reward_bag})
  end

  test "beside a vendor the junk is sold, not deleted, and the quest items stay", ctx do
    s = new_bot(ctx.port)
    fill_bags(s.character_id, 4)
    quest_items = count(s.character_id, @quest_items)
    s = Bot.sweep_enter(s)

    # A merchant of Alizar (world 51, where Exile characters level next), found by name in the
    # spawn list as the bot finds one (every creature opens a shop on this server, an empty one
    # unless NexusForever has its stock). The start world has none.
    {_cid, {x, y, z}} =
      for {cid, list} <- BezgelorWorld.DayOne.Knowledge.spawns(@alizar),
          to_string(BezgelorWorld.DayOne.Knowledge.creature_name(cid)) =~ ~r/merchant|vendor/i,
          sp <- list,
          sp.live do
        {cid, sp.position}
      end
      |> Enum.min()

    s = Bot.sweep_teleport(s, @alizar, {x + 20.0, y, z}) |> Bot.sweep_settle()
    money = Inventory.money(s.character_id)
    s = Bot.sweep_manage_bags(s)
    Bot.sweep_close(s)

    assert s.report.counters[:items_sold] == 4
    assert Map.get(s.report.counters, :items_discarded, 0) == 0
    assert count(s.character_id, [@junk]) == 0
    assert count(s.character_id, @quest_items) == quest_items
    assert Inventory.money(s.character_id) != money
  end

  test "quest items are never discarded: with nothing else to give up the turn-in is refused",
       ctx do
    s = new_bot(ctx.port)
    achieve(s.character_id)
    fill_bags(s.character_id, 0)

    before =
      Inventory.get_items(s.character_id, :bag) |> Enum.map(&{&1.id, &1.item_id}) |> Enum.sort()

    s = Bot.sweep_enter(s)
    s = Bot.sweep_turn_in(s, @quest)
    s = Bot.sweep_manage_bags(s)
    Bot.sweep_close(s)

    refute Quests.has_completed?(s.character_id, @quest)
    assert [blocker] = Enum.filter(s.report.blockers, &(&1.kind == :turn_in_refused))
    assert blocker.detail =~ "ItemInventoryFull"
    assert Map.get(s.report.counters, :items_discarded, 0) == 0
    assert Map.get(s.report.counters, :items_sold, 0) == 0

    after_ =
      Inventory.get_items(s.character_id, :bag) |> Enum.map(&{&1.id, &1.item_id}) |> Enum.sort()

    assert after_ == before
  end
end
