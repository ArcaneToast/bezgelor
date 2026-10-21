defmodule BezgelorPortalWeb.Admin.GuildsLiveTest do
  @moduledoc """
  The guild list and detail pages, the GM actions with their permissions and
  audit entries, the admin character "Guilds" tab and the player's read-only
  "Guild" tab.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorDb.{Authorization, Characters, Guilds, Realms}
  alias BezgelorWorld.Guild.{Bank, Manager, Permissions}

  @all ["guilds.view", "guilds.manage", "guilds.manage_bank", "characters.view"]

  setup do
    Manager.reload()
    on_exit(fn -> Manager.reload() end)
    :ok
  end

  defp character(account_id, prefix) do
    n = System.unique_integer([:positive])

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Test", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    suffix = n |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()

    {:ok, c} =
      Characters.create_character(account_id, %{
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

    c
  end

  # A guild of two: the account's own character leads, another is a plain member.
  defp guild_of_two(admin, name \\ "Tank Commanders") do
    boss = character(admin.id, "Boss")
    {:ok, other} = BezgelorDb.Accounts.create_account("m#{System.unique_integer([:positive])}@test.com", "password123")
    grunt = character(other.id, "Grunt")

    {:ok, guild} =
      Guilds.create(%{
        type: 1,
        name: name,
        leader_id: boss.id,
        ranks: Permissions.default_ranks(1, "Boss", "Officer", "Recruit"),
        data: %{motd: "Raid at eight", background_part_id: 4, foreground_part_id: 5, scan_lines_part_id: 6}
      })

    {:ok, _} =
      Guilds.apply_ops([
        {:member, guild.id, grunt.id, %{rank: 9}},
        {:affiliation, boss.id, guild.id},
        {:affiliation, grunt.id, guild.id},
        {:perk, guild.id, 36, %{unlocked_at: DateTime.utc_now()}}
      ])

    Manager.reload()
    %{guild: guild, boss: boss, grunt: grunt}
  end

  describe "the list" do
    @tag permissions: @all
    test "lists guilds and filters by name and type", %{conn: conn, admin: admin} do
      %{guild: guild} = guild_of_two(admin)

      {:ok, view, html} = live(conn, ~p"/admin/guilds")
      assert html =~ "Tank Commanders"
      assert html =~ "Guild"

      html = view |> form("#guild-search", %{"q" => "nothing like it", "type" => "", "deleted" => "false"}) |> render_change()
      refute html =~ "Tank Commanders"

      html = view |> form("#guild-search", %{"q" => "tank", "type" => "1", "deleted" => "false"}) |> render_change()
      assert html =~ "Tank Commanders"
      assert has_element?(view, "#guild-#{guild.id}")

      html = view |> form("#guild-search", %{"q" => "tank", "type" => "2", "deleted" => "false"}) |> render_change()
      refute html =~ "Tank Commanders"
    end

    @tag permissions: ["characters.view"]
    test "needs guilds.view", %{conn: conn} do
      assert {:error, {:redirect, %{to: "/admin", flash: %{"error" => message}}}} =
               live(conn, ~p"/admin/guilds")

      assert message =~ "guilds.view"
    end
  end

  describe "the detail page" do
    @tag permissions: @all
    test "shows the roster, ranks, perks, bank and logs", %{conn: conn, admin: admin} do
      %{guild: guild, boss: boss, grunt: grunt} = guild_of_two(admin)
      :ok = Bank.admin(guild.id, {:money, 123_456}, "test")
      :ok = Bank.admin(guild.id, {:give, 0, 1107, 5}, "test")

      {:ok, view, _html} = live(conn, ~p"/admin/guilds/#{guild.id}")
      html = render(view)

      assert html =~ "Tank Commanders"
      assert html =~ "Raid at eight"
      assert has_element?(view, "#member-#{boss.id}", boss.name)
      assert has_element?(view, "#member-#{grunt.id}", grunt.name)
      assert has_element?(view, "#guild-ranks", "Officer")
      assert has_element?(view, "#guild-perks li")
      assert has_element?(view, "#bank-money", "12g 34s 56c")
      assert has_element?(view, "#bank-tab-0 td", "x5")

      html = view |> element("button[phx-value-kind=tab0]") |> render_click()
      assert html =~ "deposited 5 x"
    end

    @tag permissions: @all
    test "an unknown guild says so", %{conn: conn} do
      {:ok, view, _html} = live(conn, ~p"/admin/guilds/999999")
      assert render(view) =~ "There is no such guild"
    end
  end

  describe "GM actions" do
    @tag permissions: @all
    test "kick removes the member and is audited", %{conn: conn, admin: admin} do
      %{guild: guild, grunt: grunt} = guild_of_two(admin)
      {:ok, view, _html} = live(conn, ~p"/admin/guilds/#{guild.id}")

      view |> element("#member-#{grunt.id} button", "Kick") |> render_click()

      refute has_element?(view, "#member-#{grunt.id}")
      assert Manager.guild_ids(grunt.id) == []

      assert [%{action: "guild.kick", target_id: id, details: details}] =
               Authorization.list_audit_log(admin_id: admin.id, action: "guild.kick")

      assert id == guild.id
      assert details["character_id"] == grunt.id
    end

    @tag permissions: @all
    test "make leader transfers leadership", %{conn: conn, admin: admin} do
      %{guild: guild, boss: boss, grunt: grunt} = guild_of_two(admin)
      {:ok, view, _html} = live(conn, ~p"/admin/guilds/#{guild.id}")

      view |> element("#member-#{grunt.id} button", "Make leader") |> render_click()

      assert Manager.guild(guild.id).leader_id == grunt.id
      assert has_element?(view, "#member-#{boss.id} button", "Make leader")
      assert [%{action: "guild.leader"}] = Authorization.list_audit_log(admin_id: admin.id, action: "guild.leader")
    end

    @tag permissions: @all
    test "rename changes the name; a taken name is refused", %{conn: conn, admin: admin} do
      %{guild: guild} = guild_of_two(admin, "First Name")
      _ = guild_of_two(admin, "Taken Name")
      {:ok, view, _html} = live(conn, ~p"/admin/guilds/#{guild.id}")

      html = view |> form("#rename-form", %{"name" => "Taken Name"}) |> render_submit()
      assert html =~ "name taken"
      assert Manager.guild(guild.id).name == "First Name"

      view |> form("#rename-form", %{"name" => "Second Name"}) |> render_submit()
      assert Manager.guild(guild.id).name == "Second Name"
      assert has_element?(view, "#guild-name", "Second Name")
      assert [%{action: "guild.rename", details: %{"name" => "Second Name"}}] =
               Authorization.list_audit_log(admin_id: admin.id, action: "guild.rename")
    end

    @tag permissions: @all
    test "disband dissolves the guild once the bank is empty", %{conn: conn, admin: admin} do
      %{guild: guild, boss: boss} = guild_of_two(admin)
      {:ok, view, _html} = live(conn, ~p"/admin/guilds/#{guild.id}")

      view |> element("#disband") |> render_click()

      assert Manager.guild(guild.id) == nil
      assert Guilds.get(guild.id).deleted_at
      assert render(view) =~ "Disbanded"
      assert [] = Guilds.memberships(boss.id)
      assert [%{action: "guild.disband"}] = Authorization.list_audit_log(admin_id: admin.id, action: "guild.disband")
    end

    @tag permissions: @all
    test "the bank can be edited: credits, items in, items out, influence, perks", %{conn: conn, admin: admin} do
      %{guild: guild} = guild_of_two(admin)
      {:ok, view, _html} = live(conn, ~p"/admin/guilds/#{guild.id}")

      view |> form("#money-form", %{"amount" => "250000"}) |> render_submit()
      assert Guilds.get(guild.id).data.money == 250_000
      assert has_element?(view, "#bank-money", "25g")

      view |> form("#give-form", %{"tab" => "0", "item" => "1107", "count" => "3"}) |> render_submit()
      assert [%{item_id: 1107, quantity: 3}] = Guilds.bank_items(guild.id, 0)

      [row] = Guilds.bank_items(guild.id, 0)
      view |> element("#bank-item-#{row.id} button", "Remove") |> render_click()
      assert Guilds.bank_items(guild.id, 0) == []

      view |> form("#influence-form", %{"amount" => "5000"}) |> render_submit()
      assert Manager.admin_guild(guild.id).influence == 5000

      view |> form("#perk-form", %{"perk" => "10"}) |> render_submit()
      assert Map.has_key?(Manager.admin_guild(guild.id).perks, 10)

      actions = Authorization.list_audit_log(admin_id: admin.id) |> Enum.map(& &1.action) |> Enum.sort()
      assert actions == ~w(guild.give guild.influence guild.money guild.perk guild.take)
    end

    @tag permissions: ["guilds.view"]
    test "without guilds.manage forged events do nothing and the buttons are not drawn", %{conn: conn, admin: admin} do
      %{guild: guild, grunt: grunt} = guild_of_two(admin)
      {:ok, view, html} = live(conn, ~p"/admin/guilds/#{guild.id}")

      refute html =~ "Kick"
      refute html =~ "Disband"

      html = render_hook(view, "kick", %{"character" => to_string(grunt.id)})
      assert html =~ "You need the guilds.manage permission"
      assert Manager.guild_ids(grunt.id) == [guild.id]

      html = render_hook(view, "money", %{"amount" => "100"})
      assert html =~ "You need the guilds.manage_bank permission"
      assert Authorization.list_audit_log(admin_id: admin.id) == []
    end
  end

  describe "character pages" do
    @tag permissions: @all
    test "the admin character page lists the guilds the character is in", %{conn: conn, admin: admin} do
      %{guild: guild, grunt: grunt} = guild_of_two(admin)
      {:ok, view, _html} = live(conn, ~p"/admin/characters/#{grunt.id}")

      html = view |> element("button[phx-value-tab=guilds]") |> render_click()
      assert html =~ "Tank Commanders"
      assert has_element?(view, ~s|#guild-memberships a[href="/admin/guilds/#{guild.id}"]|)
    end

    @tag permissions: ["characters.view"]
    test "the player sees their own guild, read-only", %{conn: conn, admin: admin} do
      %{boss: boss, grunt: grunt} = guild_of_two(admin)
      {:ok, view, _html} = live(conn, ~p"/characters/#{boss.id}")

      html = view |> element("button", "Guild") |> render_click()
      assert html =~ "Tank Commanders"
      assert html =~ "Raid at eight"
      assert html =~ "Your rank: <strong>Boss</strong>"
      assert html =~ grunt.name
      refute html =~ "phx-click=\"kick"
    end
  end
end
