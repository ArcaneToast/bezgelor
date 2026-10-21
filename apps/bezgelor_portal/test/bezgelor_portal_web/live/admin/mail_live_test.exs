defmodule BezgelorPortalWeb.Admin.MailLiveTest do
  @moduledoc """
  The admin mail page: compose system mail (to a name, a list, everyone online,
  everyone), permissions for credits, items and broadcasts, templates, the
  mail log with restore, and the audit log entry every action writes.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorDb.{Authorization, Characters, Realms}
  alias BezgelorDb.Mail, as: Db
  alias BezgelorWorld.WorldManager

  @all_mail [
    "mail.send_system",
    "mail.send_broadcast",
    "mail.manage_templates",
    "mail.view_log",
    "mail.delete",
    "economy.grant_currency",
    "economy.grant_items",
    "characters.view_mail"
  ]

  @single 1
  @stackable 12_886

  defp character(prefix) do
    {:ok, account} =
      BezgelorDb.Accounts.create_account(
        "char#{System.unique_integer([:positive])}@test.local",
        "password"
      )

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "P", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    suffix =
      System.unique_integer([:positive])
      |> Integer.to_string()
      |> String.to_charlist()
      |> Enum.map(&(&1 + 49))
      |> to_string()

    {:ok, c} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: prefix <> suffix,
        sex: 0,
        race: 1,
        class: 1,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 1
      })

    c
  end

  defp form(view), do: view |> element("#compose-form")

  defp compose(view, overrides) do
    fields =
      Map.merge(
        %{
          "mode" => "names",
          "recipients" => "",
          "sender_name" => "Quartermaster",
          "subject" => "A reward",
          "message" => "For you",
          "credits" => "0",
          "items" => "",
          "expiry" => "default",
          "expiry_days" => "30",
          "template_name" => ""
        },
        overrides
      )

    form(view) |> render_submit(fields)
  end

  describe "composing" do
    @tag permissions: @all_mail
    test "mail to a character by name arrives and is audited", %{conn: conn, admin: admin} do
      target = character("Target")
      {:ok, view, html} = live(conn, ~p"/admin/mail")
      assert html =~ "Send system mail"

      html =
        compose(view, %{
          "recipients" => target.name,
          "credits" => "2500",
          "items" => "#{@stackable} 4\n#{@single}"
        })

      assert html =~ "Mail sent to 1 character(s)"

      assert [mail] = Db.list_inbox(target.id)

      assert %{
               subject: "A reward",
               message: "For you",
               currency_amount: 2500,
               sender_name: "Quartermaster",
               sender_type: 2
             } = mail

      assert Enum.map(mail.attachments, &{&1.item_id, &1.quantity}) == [
               {@stackable, 4},
               {@single, 1}
             ]

      assert DateTime.diff(mail.expires_at, mail.create_time) == 30 * 86_400

      assert [entry] =
               Authorization.list_audit_log(admin_id: admin.id, action: "mail.send_system")

      assert entry.target_type == "character" and entry.target_id == target.id
      assert entry.details["credits"] == 2500
      assert entry.details["items"] == [[@stackable, 4], [@single, 1]]
      assert entry.details["subject"] == "A reward"
      assert [%{event: "admin_sent", admin_account_id: id}] = Db.search_log(event: "admin_sent")
      assert id == admin.id
    end

    @tag permissions: @all_mail
    test "to several names, reporting the ones that don't exist", %{conn: conn} do
      a = character("Alpha")
      b = character("Bravo")
      {:ok, view, _} = live(conn, ~p"/admin/mail")

      html = compose(view, %{"recipients" => "#{a.name}, #{b.name}\nNobodyHere"})
      assert html =~ "Mail sent to 2 character(s)"
      assert html =~ "not found: NobodyHere"
      assert Db.count(a.id) == 1 and Db.count(b.id) == 1
    end

    @tag permissions: @all_mail
    test "never-expiring and N-day mail", %{conn: conn} do
      t = character("Timed")
      {:ok, view, _} = live(conn, ~p"/admin/mail")

      compose(view, %{"recipients" => t.name, "expiry" => "never", "subject" => "Forever"})

      compose(view, %{
        "recipients" => t.name,
        "expiry" => "days",
        "expiry_days" => "3",
        "subject" => "Short"
      })

      by = Map.new(Db.list_inbox(t.id), &{&1.subject, &1})
      assert by["Forever"].expires_at == nil
      assert DateTime.diff(by["Short"].expires_at, by["Short"].create_time) == 3 * 86_400
    end

    @tag permissions: @all_mail
    test "everyone online only", %{conn: conn} do
      online = character("Online")
      offline = character("Offline")
      account_id = System.unique_integer([:positive])
      :ok = WorldManager.register_session(account_id, online.id, online.name, self())
      on_exit(fn -> WorldManager.unregister_session(account_id) end)

      {:ok, view, _} = live(conn, ~p"/admin/mail")
      html = compose(view, %{"mode" => "online"})

      assert html =~ "Mail sent to"
      assert Db.count(online.id) == 1
      assert Db.count(offline.id) == 0
      # and the online player is told at once
      BezgelorWorld.Mail.Service.sync()
      assert_receive {:"$gen_cast", {:send_packet, :server_mail_available, _}}
    end

    @tag permissions: @all_mail
    test "every character needs the confirmation box", %{conn: conn} do
      a = character("Everyone")
      {:ok, view, _} = live(conn, ~p"/admin/mail")

      html = compose(view, %{"mode" => "all"})
      assert html =~ "Tick the box"
      assert Db.count(a.id) == 0

      html = compose(view, %{"mode" => "all", "confirm" => "true"})
      assert html =~ "Mail sent to"
      assert Db.count(a.id) == 1
    end

    @tag permissions: ["mail.send_system"]
    test "without the economy permissions credits and items are refused", %{conn: conn} do
      t = character("Plain")
      {:ok, view, html} = live(conn, ~p"/admin/mail")
      refute html =~ "Every character"

      assert compose(view, %{"recipients" => t.name, "credits" => "100"}) =~
               "do not have permission"

      assert compose(view, %{"recipients" => t.name, "items" => "#{@single} 1"}) =~
               "do not have permission"

      assert compose(view, %{"mode" => "all", "confirm" => "true"}) =~ "do not have permission"
      assert Db.count(t.id) == 0

      # text-only mail is fine
      assert compose(view, %{"recipients" => t.name}) =~ "Mail sent to 1"
    end

    @tag permissions: ["mail.view_log"]
    test "without mail.send_system nothing is sent", %{conn: conn} do
      t = character("Nope")
      {:ok, view, _} = live(conn, ~p"/admin/mail")
      assert compose(view, %{"recipients" => t.name}) =~ "do not have permission"
      assert Db.count(t.id) == 0
    end

    @tag permissions: @all_mail
    test "bad input is explained, not sent", %{conn: conn} do
      t = character("Bad")
      {:ok, view, _} = live(conn, ~p"/admin/mail")

      assert compose(view, %{"recipients" => t.name, "items" => "999999999 1"}) =~
               "is not in the game data"

      assert compose(view, %{"recipients" => t.name, "items" => "not an item"}) =~
               "Cannot read the attachment line"

      assert compose(view, %{"recipients" => t.name, "subject" => ""}) =~ "needs a subject"
      assert compose(view, %{"recipients" => "Nobody"}) =~ "No recipients"
      assert compose(view, %{"recipients" => ""}) =~ "No recipients"

      assert compose(view, %{
               "recipients" => t.name,
               "items" => "#{@single} 1\n" <> String.duplicate("#{@single} 1\n", 10)
             }) =~ "At most 10"

      assert Db.count(t.id) == 0
    end

    @tag permissions: @all_mail
    test "the preview counts recipients as you type", %{conn: conn} do
      t = character("Preview")
      {:ok, view, _} = live(conn, ~p"/admin/mail")

      html = form(view) |> render_change(%{"recipients" => "#{t.name}, Ghost"})
      assert html =~ "1 character(s) found"
      assert html =~ "not found: Ghost"
    end
  end

  describe "templates" do
    @tag permissions: @all_mail
    test "built-in templates fill the form", %{conn: conn} do
      {:ok, view, _} = live(conn, ~p"/admin/mail?tab=templates")
      html = render(view)
      assert html =~ "Welcome gift" and html =~ "Apology for downtime" and html =~ "built-in"

      view |> element("button[phx-value-id='builtin:apology']", "Use") |> render_click()
      html = render(view)
      assert html =~ "Sorry for the interruption"
      assert html =~ ~s(value="250000")
    end

    @tag permissions: @all_mail
    test "save the form as a template, use it, delete it", %{conn: conn, admin: admin} do
      {:ok, view, _} = live(conn, ~p"/admin/mail")

      form(view)
      |> render_change(%{
        "subject" => "Compensation",
        "message" => "Sorry",
        "credits" => "777",
        "items" => "#{@single} 2",
        "template_name" => "My compensation"
      })

      view |> element("#save-template") |> render_click()
      assert [saved] = Db.list_templates()

      assert %{
               name: "My compensation",
               credits: 777,
               attachments: [%{"item_id" => @single, "quantity" => 2}]
             } = saved

      assert [_] =
               Authorization.list_audit_log(admin_id: admin.id, action: "mail.template_create")

      {:ok, view, _} = live(conn, ~p"/admin/mail?tab=templates")
      assert render(view) =~ "My compensation"

      view |> element("button[phx-value-id='custom:#{saved.id}']", "Delete") |> render_click()
      assert Db.list_templates() == []

      assert [_] =
               Authorization.list_audit_log(admin_id: admin.id, action: "mail.template_delete")
    end

    @tag permissions: ["mail.send_system"]
    test "without mail.manage_templates a template can't be saved", %{conn: conn} do
      {:ok, view, html} = live(conn, ~p"/admin/mail")
      refute html =~ "Save as template"
      render_hook(view, "save_template", %{})
      assert Db.list_templates() == []
    end
  end

  describe "the mail log" do
    @tag permissions: @all_mail
    test "shows who sent what to whom with attachments and filters", %{conn: conn} do
      a = character("Logged")
      b = character("Other")

      {:ok, _} =
        BezgelorWorld.Mail.send_system(a.id,
          subject: "Sword reward",
          items: [{@single, 1}],
          credits: 90
        )

      {:ok, _} = BezgelorWorld.Mail.send_system(b.id, subject: "Plain note")

      {:ok, view, html} = live(conn, ~p"/admin/mail?tab=log")
      assert html =~ "Sword reward" and html =~ "Plain note"
      assert html =~ a.name

      # (the form keeps earlier values, so each search gives every field)
      search = fn fields ->
        blank = %{
          "event" => "",
          "character" => "",
          "text" => "",
          "item_id" => "",
          "from" => "",
          "to" => ""
        }

        view |> element("#log-filter-form") |> render_submit(Map.merge(blank, fields))
      end

      html = search.(%{"character" => a.name})
      assert html =~ "Sword reward"
      refute html =~ "Plain note"

      html = search.(%{"item_id" => "#{@single}"})
      assert html =~ "Sword reward"
      refute html =~ "Plain note"

      html = search.(%{"text" => "plain"})
      assert html =~ "Plain note"
      refute html =~ "Sword reward"

      html = search.(%{"event" => "returned"})
      refute html =~ "Plain note"

      html = search.(%{"character" => "NoSuchPerson"})
      assert html =~ "No character called"
    end

    @tag permissions: @all_mail
    test "deleted mail with contents can be restored, and that is audited", %{
      conn: conn,
      admin: admin
    } do
      t = character("Restored")

      {:ok, mail} =
        BezgelorWorld.Mail.send_system(t.id,
          subject: "Lost loot",
          items: [{@single, 1}],
          credits: 40
        )

      {:ok, _} = BezgelorWorld.Mail.Admin.delete_mail(mail.id, admin.id, "test")
      [row] = Db.search_log(event: "admin_deleted")

      {:ok, view, html} = live(conn, ~p"/admin/mail?tab=log")
      assert html =~ "Restore"

      view |> element("button[phx-value-id='#{row.id}']", "Restore") |> render_click()
      assert [restored] = Db.list_inbox(t.id)
      assert restored.subject == "Restored: Lost loot"
      assert [_] = Authorization.list_audit_log(admin_id: admin.id, action: "mail.restore")
    end

    @tag permissions: ["mail.send_system"]
    test "needs mail.view_log", %{conn: conn} do
      {:ok, _view, html} = live(conn, ~p"/admin/mail?tab=log")
      assert html =~ "You need the mail.view_log permission"
    end
  end

  describe "a character's mailbox" do
    @tag permissions: @all_mail
    test "lists everything including pending and expired mail", %{conn: conn} do
      t = character("Boxed")

      {:ok, _} =
        BezgelorWorld.Mail.send_system(t.id,
          subject: "Delivered one",
          items: [{@single, 1}],
          credits: 10,
          message: "Body <b>text</b>"
        )

      {:ok, _} = BezgelorWorld.Mail.send_system(t.id, subject: "Pending one", speed: :day)

      {:ok, _} =
        BezgelorWorld.Mail.send_system(t.id, subject: "Expired one", expires: {:days, -1})

      {:ok, _view, html} = live(conn, ~p"/admin/characters/#{t.id}/mail")
      assert html =~ "Delivered one" and html =~ "Pending one" and html =~ "Expired one"
      assert html =~ "delivered" and html =~ "pending" and html =~ "expired"
      assert html =~ "Credits:"
      # mail text is escaped
      assert html =~ "Body &lt;b&gt;text&lt;/b&gt;"
    end

    @tag permissions: @all_mail
    test "deleting a mail with attachments is logged twice over", %{conn: conn, admin: admin} do
      t = character("Deleted")

      {:ok, mail} =
        BezgelorWorld.Mail.send_system(t.id,
          subject: "Dupe item",
          items: [{@single, 1}],
          credits: 5
        )

      {:ok, view, _} = live(conn, ~p"/admin/characters/#{t.id}/mail")
      html = view |> element("button[phx-value-id='#{mail.id}']", "Delete") |> render_click()

      assert html =~ "Mail deleted"
      assert Db.get_mail(mail.id) == nil

      assert [%{details: details}] =
               Authorization.list_audit_log(admin_id: admin.id, action: "mail.delete")

      assert details["mail_id"] == mail.id and details["credits"] == 5

      assert [%{event: "admin_deleted", admin_account_id: id, attachments: [_]}] =
               Db.search_log(event: "admin_deleted")

      assert id == admin.id
    end

    @tag permissions: ["characters.view_mail"]
    test "view-only admins see no delete button", %{conn: conn} do
      t = character("ViewOnly")
      {:ok, _} = BezgelorWorld.Mail.send_system(t.id, subject: "Mine")
      {:ok, _view, html} = live(conn, ~p"/admin/characters/#{t.id}/mail")
      assert html =~ "Mine"
      refute html =~ "phx-click=\"delete\""
    end

    @tag permissions: ["server.view_logs"]
    test "needs characters.view_mail", %{conn: conn} do
      t = character("Private")

      assert {:error, {:redirect, %{to: "/admin", flash: %{"error" => message}}}} =
               live(conn, ~p"/admin/characters/#{t.id}/mail")

      assert message =~ "characters.view_mail"
    end

    @tag permissions: @all_mail
    test "an unknown character goes back to the list", %{conn: conn} do
      assert {:error, {:live_redirect, %{to: "/admin/characters"}}} =
               live(conn, ~p"/admin/characters/999999999/mail")
    end
  end

  describe "a player's own view" do
    test "the Mail tab shows the delivered inbox read-only", %{conn: conn, admin: admin} do
      realm =
        List.first(Realms.list_realms()) ||
          elem(
            Realms.create_realm(%{name: "P", address: "127.0.0.1", port: 24000, type: :pve}),
            1
          )

      {:ok, mine} =
        Characters.create_character(admin.id, %{
          realm_id: realm.id,
          name: "Playerview",
          sex: 0,
          race: 1,
          class: 1,
          faction_id: 167,
          world_id: 426,
          world_zone_id: 1
        })

      {:ok, _} =
        BezgelorWorld.Mail.send_system(mine.id,
          subject: "Welcome back",
          message: "Secret <i>body</i>",
          credits: 100
        )

      {:ok, _} = BezgelorWorld.Mail.send_system(mine.id, subject: "Not yet", speed: :day)

      {:ok, view, _} = live(conn, ~p"/characters/#{mine.id}")
      html = view |> element("button[phx-value-tab='mail']") |> render_click()

      assert html =~ "Welcome back"
      assert html =~ "Secret &lt;i&gt;body&lt;/i&gt;"
      assert html =~ "1s"
      refute html =~ "Not yet"
      refute html =~ "phx-click=\"delete\""
    end
  end

  test "the sidebar links to the mail pages for admins with the permissions", %{conn: conn} do
    # AdminLiveCase's default permission is only server.view_logs: no mail links, no mail page
    {:ok, _view, html} = live(conn, ~p"/admin")
    refute html =~ "Send System Mail"
    assert {:error, {:redirect, %{to: "/admin"}}} = live(conn, ~p"/admin/mail")
  end
end
