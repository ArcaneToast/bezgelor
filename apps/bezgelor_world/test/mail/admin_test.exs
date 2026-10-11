defmodule BezgelorWorld.Mail.AdminTest do
  @moduledoc "System mail from the portal: recipients, attachments, logging, deleting and restoring."
  use ExUnit.Case, async: false

  import Ecto.Query, only: [from: 2]
  import BezgelorWorld.MailFixtures

  alias BezgelorDb.Mail, as: Db
  alias BezgelorDb.Repo
  alias BezgelorWorld.Mail
  alias BezgelorWorld.Mail.{Admin, Service, Templates}

  @moduletag :database
  @single 1
  @stackable 12_886

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})
    {:ok, a: player("Alpha"), b: player("Bravo"), c: player("Charlie")}
  end

  defp admin_account(%{a: a}), do: a.account.id

  describe "recipients" do
    test "by name, ignoring case and reporting unknown names", %{a: a, b: b} do
      assert {:ok, found, ["Nobody"]} =
               Admin.resolve(
                 {:names,
                  [
                    String.upcase(a.character.name),
                    " " <> b.character.name,
                    "Nobody",
                    a.character.name
                  ]}
               )

      assert Enum.map(found, & &1.id) == [a.character.id, b.character.id]
    end

    test "by id skips characters that don't exist", %{a: a} do
      assert {:ok, [%{id: id, name: name}], []} =
               Admin.resolve({:characters, [a.character.id, -5]})

      assert {id, name} == {a.character.id, a.character.name}
    end

    test "everyone, without the deleted", %{a: a, b: b, c: c} do
      Repo.update_all(from(ch in BezgelorDb.Schema.Character, where: ch.id == ^c.character.id),
        set: [deleted_at: DateTime.utc_now()]
      )

      assert {:ok, all, []} = Admin.resolve(:all)
      ids = Enum.map(all, & &1.id)
      assert a.character.id in ids and b.character.id in ids
      refute c.character.id in ids
    end

    test "only those online", %{a: a, b: b} do
      online(a)
      assert {:ok, online, []} = Admin.resolve(:online)
      assert a.character.id in Enum.map(online, & &1.id)
      refute b.character.id in Enum.map(online, & &1.id)
    end
  end

  describe "send_system/3" do
    test "to one character with credits and attachments, logged as admin_sent",
         %{a: a, b: b} = ctx do
      admin = admin_account(ctx)

      assert {:ok, %{sent: 1, failed: [], unknown: []}} =
               Admin.send_system(
                 {:names, [b.character.name]},
                 [
                   sender: {:name, "Game Master"},
                   subject: "Compensation",
                   message: "Sorry!",
                   credits: 5_000,
                   items: [{@single, 1}, {@stackable, 3}]
                 ],
                 admin
               )

      [mail] = Db.list_inbox(b.character.id)
      assert %{sender_type: 2, sender_name: "Game Master", currency_amount: 5_000} = mail

      assert Enum.map(mail.attachments, &{&1.item_id, &1.quantity}) == [
               {@single, 1},
               {@stackable, 3}
             ]

      assert [
               %{
                 event: "admin_sent",
                 admin_account_id: ^admin,
                 credits: 5_000,
                 recipient_name: name
               }
             ] =
               Db.search_log(event: "admin_sent")

      assert name == b.character.name
      _ = a
    end

    test "to a list", %{a: a, b: b, c: c} = ctx do
      assert {:ok, %{sent: 3, recipients: recipients}} =
               Admin.send_system(
                 {:characters, [a.character.id, b.character.id, c.character.id]},
                 [subject: "Event", message: "Prize", credits: 100],
                 admin_account(ctx)
               )

      assert length(recipients) == 3
      for p <- [a, b, c], do: assert(Db.count(p.character.id) == 1)
    end

    test "to everyone online only", %{a: a, b: b} = ctx do
      online(a)

      assert {:ok, %{sent: n}} =
               Admin.send_system(
                 :online,
                 [subject: "Maintenance soon", message: "m"],
                 admin_account(ctx)
               )

      assert n >= 1
      assert Db.count(a.character.id) == 1
      assert Db.count(b.character.id) == 0
      # and the online one is told at once
      Service.sync()
      assert_receive {:"$gen_cast", {:send_packet, :server_mail_available, _}}
    end

    test "to all characters", %{a: a, b: b, c: c} = ctx do
      assert {:ok, %{sent: n}} =
               Admin.send_system(:all, [subject: "Hello all", message: "m"], admin_account(ctx))

      assert n >= 3
      for p <- [a, b, c], do: assert(Db.count(p.character.id) == 1)
    end

    test "a bad item fails the request before anything is sent", %{b: b} = ctx do
      assert {:error, {:unknown_item, 999_999_999}} =
               Admin.send_system(
                 {:characters, [b.character.id]},
                 [subject: "x", items: [{999_999_999, 1}]],
                 admin_account(ctx)
               )

      assert {:error, :no_subject} =
               Admin.send_system(
                 {:characters, [b.character.id]},
                 [message: "x"],
                 admin_account(ctx)
               )

      assert {:error, :invalid_credits} =
               Admin.send_system(
                 {:characters, [b.character.id]},
                 [subject: "x", credits: -1],
                 admin_account(ctx)
               )

      assert {:error, :no_recipients} =
               Admin.send_system({:names, ["Nobody"]}, [subject: "x"], admin_account(ctx))

      assert Db.count(b.character.id) == 0
    end
  end

  describe "deleting and restoring" do
    test "an admin can delete mail with contents; the log keeps them, the client is told",
         %{a: a, b: b} = ctx do
      online(b)

      {:ok, mail} =
        Mail.send_system(b.character.id, subject: "Loot", credits: 900, items: [{@single, 1}])

      Service.sync()
      _ = a

      assert {:ok, %{id: id}} = Admin.delete_mail(mail.id, admin_account(ctx), "duped item")
      assert id == mail.id
      assert Db.get_mail(mail.id) == nil
      Service.sync()
      assert_receive {:"$gen_cast", {:send_packet, :server_mail_unavailable, <<^id::little-64>>}}

      assert [
               %{
                 event: "admin_deleted",
                 credits: 900,
                 attachments: [%{"item_id" => @single}],
                 details: %{"reason" => "duped item"}
               }
             ] = Db.search_log(event: "admin_deleted")

      assert {:error, :not_found} = Admin.delete_mail(mail.id, admin_account(ctx))
    end

    test "restore sends the contents of a deleted mail again", %{b: b} = ctx do
      {:ok, mail} =
        Mail.send_system(b.character.id,
          subject: "Loot",
          message: "yours",
          credits: 900,
          items: [{@single, 1}]
        )

      {:ok, _} = Admin.delete_mail(mail.id, admin_account(ctx), "oops")
      [row] = Db.search_log(event: "admin_deleted")

      assert {:ok, restored} = Admin.restore(row.id, admin_account(ctx))
      assert restored.recipient_id == b.character.id
      assert restored.subject == "Restored: Loot"
      assert restored.currency_amount == 900
      assert [%{item_id: @single}] = restored.attachments
    end

    test "only expired or deleted mail with contents can be restored", %{b: b} = ctx do
      {:ok, plain} = Mail.send_system(b.character.id, subject: "Plain")
      {:ok, _} = Admin.delete_mail(plain.id, admin_account(ctx))
      [deleted] = Db.search_log(event: "admin_deleted")
      assert {:error, :nothing_to_restore} = Admin.restore(deleted.id, admin_account(ctx))

      {:ok, sent} = Db.log(%{event: "sent", subject: "x"})
      assert {:error, :not_restorable} = Admin.restore(sent.id, admin_account(ctx))
      assert {:error, :not_found} = Admin.restore(-1, admin_account(ctx))
    end
  end

  describe "mailbox/1" do
    test "shows everything, pending and expired too", %{b: b} do
      {:ok, _} = Mail.send_system(b.character.id, subject: "Now")
      {:ok, _} = Mail.send_system(b.character.id, subject: "Later", speed: :day)
      {:ok, _} = Mail.send_system(b.character.id, subject: "Old", expires: {:days, -1})

      assert Enum.sort(Enum.map(Admin.mailbox(b.character.id), & &1.subject)) == [
               "Later",
               "Now",
               "Old"
             ]

      assert length(Db.list_inbox(b.character.id)) == 1
    end
  end

  describe "templates" do
    test "built-in ones carry a sender, text and credits and are all valid mail" do
      assert length(Templates.builtin()) >= 5

      for t <- Templates.builtin() do
        assert t.subject != "" and t.message != "" and t.sender_name != ""

        assert :ok =
                 Mail.validate_system(
                   sender: {:name, t.sender_name},
                   subject: t.subject,
                   message: t.message,
                   credits: t.credits,
                   items: Enum.map(t.attachments, &{&1["item_id"], &1["quantity"]})
                 )
      end
    end

    test "saved ones come after the built-in ones and can be fetched by id" do
      {:ok, saved} =
        Db.create_template(%{
          name: "Mine",
          subject: "S",
          message: "M",
          credits: 5,
          sender_name: "Me"
        })

      assert List.last(Templates.all()).id == "custom:#{saved.id}"
      assert %{name: "Mine", credits: 5, sender_name: "Me"} = Templates.get("custom:#{saved.id}")
      assert %{name: "Welcome gift"} = Templates.get("builtin:welcome")
      assert Templates.get("custom:0") == nil
      assert Templates.get("nonsense") == nil
    end
  end
end
