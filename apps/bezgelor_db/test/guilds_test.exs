defmodule BezgelorDb.GuildsTest do
  @moduledoc "Guild persistence: creation, changes in one transaction, logs, the bank and soft deletion."
  use ExUnit.Case

  alias BezgelorDb.{Accounts, Characters, Guilds, Repo}
  alias BezgelorDb.Schema.{Character, GuildBankItem}

  @moduletag :database

  setup do
    case Repo.start_link([]) do
      {:ok, _pid} -> :ok
      {:error, {:already_started, _pid}} -> :ok
    end

    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})
    {:ok, a: character("Alpha"), b: character("Beta")}
  end

  defp character(prefix) do
    n = System.unique_integer([:positive])
    {:ok, account} = Accounts.create_account("guild#{n}@test.com", "password123")

    realm =
      List.first(BezgelorDb.Realms.list_realms()) ||
        elem(
          BezgelorDb.Realms.create_realm(%{name: "Test", address: "127.0.0.1", port: 24000, type: :pve}),
          1
        )

    suffix = n |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()

    {:ok, character} =
      Characters.create_character(account.id, %{
        name: prefix <> suffix,
        sex: 0,
        race: 1,
        class: 1,
        level: 20,
        realm_id: realm.id,
        faction_id: 166,
        world_id: 1,
        world_zone_id: 100
      })

    character
  end

  defp ranks do
    [
      %{index: 0, name: "Leader", permissions: 0xFFFFFFFE, bank_permissions: 0xFFF, money_withdrawal_limit: -1, repair_limit: -1},
      %{index: 1, name: "Council", permissions: 0x1980, bank_permissions: 0, money_withdrawal_limit: 0, repair_limit: 0},
      %{index: 9, name: "Member", permissions: 0x800, bank_permissions: 0, money_withdrawal_limit: 0, repair_limit: 0}
    ]
  end

  defp create(leader, name \\ "Tank Commanders", attrs \\ %{}) do
    Guilds.create(
      Map.merge(
        %{type: 1, name: name, leader_id: leader.id, ranks: ranks(), data: %{motd: "hello", background_part_id: 4}},
        attrs
      )
    )
  end

  test "create makes the guild, its data, ranks and the leader as rank 0", %{a: a} do
    assert {:ok, guild} = create(a)
    assert guild.name == "Tank Commanders"
    assert guild.type == 1
    assert guild.leader_id == a.id
    assert guild.data.motd == "hello"
    assert guild.data.background_part_id == 4
    assert Enum.map(guild.ranks, & &1.index) |> Enum.sort() == [0, 1, 9]
    assert [%{character_id: id, rank: 0}] = guild.members
    assert id == a.id
  end

  test "the fee is taken from the founder in the same transaction", %{a: a} do
    BezgelorDb.Inventory.get_or_create_currency(a.id)
    {:ok, _} = BezgelorDb.Mail.adjust_credits(a.id, 150_000)

    assert {:ok, _guild} = create(a, "Paid Guild", %{fee: 100_000})
    assert BezgelorDb.Inventory.money(a.id)[1] == 50_000
  end

  test "a founder without the fee creates nothing", %{a: a} do
    assert {:error, :insufficient_funds} = create(a, "Broke Guild", %{fee: 100_000})
    assert Guilds.get_by_name(1, "Broke Guild") == nil
  end

  test "names are unique per type, case-insensitively, among living guilds", %{a: a, b: b} do
    assert {:ok, _} = create(a, "Dupes")
    assert {:error, :name_taken} = create(b, "dupes")
    # a circle may have the same name
    assert {:ok, _} = create(b, "dupes", %{type: 2})
  end

  test "apply_ops changes several rows in one transaction", %{a: a, b: b} do
    {:ok, guild} = create(a)
    now = DateTime.utc_now()

    assert {:ok, results} =
             Guilds.apply_ops([
               {:member, guild.id, b.id, %{rank: 9, note: "new", joined_at: now}},
               {:rank, guild.id, 3, %{name: "Scouts", permissions: 0x800}},
               {:data, guild.id, %{motd: "changed"}},
               {:event, guild.id, %{type: 3, character_id: b.id, at: now}}
             ])

    assert [_, _, _, %{type: 3}] = results
    reloaded = Guilds.get(guild.id)
    assert length(reloaded.members) == 2
    assert Enum.any?(reloaded.ranks, &(&1.index == 3 and &1.name == "Scouts"))
    assert reloaded.data.motd == "changed"
  end

  test "a failing operation rolls everything back", %{a: a, b: b} do
    {:ok, guild} = create(a)

    assert {:error, :insufficient_influence} =
             Guilds.apply_ops([
               {:data, guild.id, %{motd: "should not stay"}},
               {:member, guild.id, b.id, %{rank: 9}},
               {:spend_influence, guild.id, 500}
             ])

    reloaded = Guilds.get(guild.id)
    assert reloaded.data.motd == "hello"
    assert length(reloaded.members) == 1
  end

  test "influence is capped when added and refused when spent beyond", %{a: a} do
    {:ok, guild} = create(a)
    assert {:ok, 1000} = Guilds.add_influence(guild.id, 1000, 2_500_000)
    assert {:ok, 2_500_000} = Guilds.add_influence(guild.id, 5_000_000, 2_500_000)
    assert {:error, :insufficient} = Guilds.spend_influence(guild.id, 3_000_000)
    assert {:ok, 1_500_000} = Guilds.spend_influence(guild.id, 1_000_000)
  end

  test "disband soft-deletes: the name is freed, the members go, the record stays", %{a: a, b: b} do
    {:ok, guild} = create(a, "Gone Soon")
    {:ok, _} = Guilds.apply_ops([{:member, guild.id, b.id, %{rank: 9}}, {:affiliation, b.id, guild.id}])

    assert {:ok, _} = Guilds.apply_ops([{:disband, guild.id}])

    row = Guilds.get(guild.id)
    assert row.deleted_at
    assert row.name == nil
    assert row.original_name == "Gone Soon"
    assert row.original_leader_id == a.id
    assert row.members == []
    assert Guilds.load_all() |> Enum.all?(&(&1.id != guild.id))
    assert Repo.get(Character, b.id).guild_affiliation == nil
    # the name can be used again
    assert {:ok, _} = create(b, "Gone Soon")
  end

  test "memberships lists living guilds only", %{a: a} do
    {:ok, g1} = create(a, "One")
    {:ok, g2} = create(a, "Circle One", %{type: 2})
    {:ok, _} = Guilds.apply_ops([{:disband, g2.id}])

    assert [%{guild_id: id, type: 1, name: "One", rank: 0, leader: true}] = Guilds.memberships(a.id)
    assert id == g1.id
    assert Guilds.led_count(a.id) == 1
  end

  describe "logs" do
    test "events come newest first and each log keeps its newest 200", %{a: a} do
      {:ok, guild} = create(a)
      now = DateTime.utc_now()

      for n <- 1..205, do: Guilds.add_event(guild.id, %{type: 1000, character_id: a.id, amount: n, at: now})
      Guilds.add_event(guild.id, %{type: 3, character_id: a.id, at: now})

      money = Guilds.events(guild.id, :money)
      assert length(money) == 200
      assert hd(money).amount == 205
      assert List.last(money).amount == 6
      assert [%{type: 3}] = Guilds.events(guild.id, :news)
    end

    test "a bank tab's deposits and withdrawals are one log", %{a: a} do
      {:ok, guild} = create(a)
      now = DateTime.utc_now()
      Guilds.add_event(guild.id, %{type: 100_000, character_id: a.id, item_id: 5, amount: 2, at: now})
      Guilds.add_event(guild.id, %{type: 100_001, character_id: a.id, item_id: 5, amount: 1, at: now})
      Guilds.add_event(guild.id, %{type: 101_000, character_id: a.id, item_id: 6, amount: 1, at: now})

      assert [%{type: 100_001}, %{type: 100_000}] = Guilds.events(guild.id, {:tab, 0})
      assert [%{type: 101_000}] = Guilds.events(guild.id, {:tab, 1})
    end

    test "log ranges" do
      assert Guilds.log_range(100_000) == {100_000, 100_001}
      assert Guilds.log_range(103_001) == {103_000, 103_001}
      assert Guilds.log_range(1001) == {1000, 1001}
      assert Guilds.log_range(5) == {0, 6}
    end
  end

  describe "bank" do
    test "items sit in unique slots and bank guids stay clear of inventory guids", %{a: a} do
      {:ok, guild} = create(a)
      attrs = %{guild_id: guild.id, tab: 0, slot: 0, item_id: 123, quantity: 5, max_stack: 20}

      assert {:ok, item} = Guilds.insert_bank_item(attrs)
      assert {:error, changeset} = Guilds.insert_bank_item(attrs)
      assert changeset.errors != []

      assert GuildBankItem.guid(item) > 1_000_000_000
      assert GuildBankItem.id_of(GuildBankItem.guid(item)) == item.id
      assert GuildBankItem.id_of(42) == nil

      assert Guilds.first_free_slot(guild.id, 0, 128) == 1
      assert Guilds.first_free_slot(guild.id, 1, 128) == 0
      refute Guilds.bank_empty?(guild.id)
    end

    test "money cannot go below zero", %{a: a} do
      {:ok, guild} = create(a)
      assert {:ok, 500} = Guilds.adjust_money(guild.id, 500)
      assert {:error, :insufficient} = Guilds.adjust_money(guild.id, -501)
      assert {:ok, 0} = Guilds.adjust_money(guild.id, -500)
      assert Guilds.bank_empty?(guild.id)
    end

    test "locking returns the rows inside a transaction", %{a: a} do
      {:ok, guild} = create(a)

      assert {:ok, {data, member}} =
               Guilds.transaction(fn ->
                 {Guilds.lock_data(guild.id), Guilds.lock_member(guild.id, a.id)}
               end)

      assert data.guild_id == guild.id
      assert member.rank == 0
    end
  end

  test "a guild leader's character is not deleted until the guild is led by someone else", %{a: a} do
    {:ok, guild} = create(a)

    assert {:error, {:guild_leader, 1}} = Characters.delete_character(a.account_id, a.id)
    assert {:error, {:guild_leader, 1}} = Characters.admin_delete_character(a)
    assert Characters.get_character(a.account_id, a.id)

    {:ok, _} = Guilds.apply_ops([{:disband, guild.id}])
    assert {:ok, _} = Characters.delete_character(a.account_id, a.id)
  end

  test "list filters by name and type and counts members", %{a: a, b: b} do
    {:ok, _} = create(a, "Alpha Guild")
    {:ok, _} = create(b, "Beta Circle", %{type: 2})

    assert [%{name: "Alpha Guild", member_count: 1}] = Guilds.list(search: "alpha")
    assert [%{name: "Beta Circle"}] = Guilds.list(type: 2)
    assert Guilds.list(search: "nothing here") == []
  end
end
