defmodule BezgelorPortalWeb.Admin.SocialLiveTest do
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data

  alias BezgelorDb.{Authorization, Characters, ChatChannels, Friendships, Realms}
  alias BezgelorWorld.Social.{Moderation, Presence}

  defp character(prefix) do
    n = System.unique_integer([:positive])
    {:ok, account} = BezgelorDb.Accounts.create_account("social#{n}@test.com", "password123")

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Test", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    suffix = n |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()

    {:ok, c} =
      Characters.create_character(account.id, %{
        name: prefix <> suffix,
        sex: 0,
        race: 1,
        class: 1,
        level: 7,
        realm_id: realm.id,
        faction_id: 166,
        world_id: 1,
        world_zone_id: 100
      })

    c
  end

  defp online(c, presence \\ 0) do
    Presence.online(%{
      character_id: c.id,
      account_id: c.account_id,
      name: c.name,
      faction: c.faction_id,
      race: c.race,
      class: c.class,
      sex: c.sex,
      path: 0,
      level: c.level,
      world_id: 1,
      instance_id: 1,
      world_zone_id: 647,
      guid: 1,
      connection: self()
    })

    # Through the service, which stores it for the account (a login resets it from there).
    Presence.sync()
    BezgelorWorld.Social.Friends.sync()
    BezgelorWorld.Social.Friends.set_presence(c.id, presence)
    BezgelorWorld.Social.Friends.sync()
    Presence.sync()
  end

  defp offline(c) do
    Presence.offline(c.id)
    Presence.sync()
    BezgelorWorld.Social.Friends.sync()
    BezgelorWorld.Social.Chat.sync()
  end

  @tag permissions: ["characters.view"]
  test "the online list shows who is on, with presence, and filters", %{conn: conn} do
    a = character("Visible")
    b = character("Busybody")
    online(a)
    online(b, 2)

    {:ok, view, html} = live(conn, ~p"/admin/social")
    assert html =~ a.name
    assert html =~ b.name
    assert html =~ "busy"

    html = view |> form("#online-filter", %{"filter" => "busyb"}) |> render_change()
    assert html =~ b.name
    refute html =~ a.name
    offline(a)
    offline(b)
  end

  @tag permissions: ["characters.view", "chat.mute", "chat.whisper"]
  test "a character's graph: list, who lists it, invites, channels, mutes; viewing is audited",
       %{conn: conn, admin: admin} do
    subject = character("Subject")
    friend = character("Friendly")
    foe = character("Ignored")
    fan = character("Fan")
    online(subject)

    {:ok, _} = Friendships.put(subject.id, friend.id, 0, "old pal")
    {:ok, _} = Friendships.put(subject.id, foe.id, 1)
    {:ok, _} = Friendships.put(fan.id, subject.id, 3)
    {:ok, _} = Friendships.create_invite(fan.id, subject.id, "hello", 60)
    {:ok, channel} = ChatChannels.create(%{type: 18, name: "Hangout"})
    {:ok, _} = ChatChannels.add_member(channel.id, subject.id, 2, 1)
    {:ok, _} = Moderation.mute(%{character_id: subject.id, minutes: 5, reason: "testing"})

    {:ok, view, _html} = live(conn, ~p"/admin/social")
    view |> element("button", "Character graph") |> render_click()
    html = view |> form("#character-lookup", %{"name" => subject.name}) |> render_submit()

    assert html =~ "online"
    assert html =~ friend.name and html =~ "old pal" and html =~ "friend"
    assert html =~ foe.name and html =~ "ignore"
    assert html =~ fan.name and html =~ "rival"
    assert html =~ "Hangout"
    assert html =~ "testing"
    assert html =~ "Mute" and html =~ "GM whisper"

    assert [%{action: "social.view_graph", target_id: id}] = Authorization.list_audit_log(admin_id: admin.id)
    assert id == subject.id
    offline(subject)
  end

  @tag permissions: ["characters.view"]
  test "linking in with ?character= shows the graph at once", %{conn: conn} do
    subject = character("Linked")
    {:ok, _view, html} = live(conn, ~p"/admin/social?character=#{subject.id}")
    assert html =~ subject.name
    assert html =~ "Their list is empty."
  end

  @tag permissions: ["characters.view"]
  test "an unknown character", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/admin/social")
    view |> element("button", "Character graph") |> render_click()
    html = view |> form("#character-lookup", %{"name" => "Nobodyatallxyz"}) |> render_submit()
    assert html =~ "No such character"
  end

  @tag permissions: ["characters.view"]
  test "the character page links to the social view", %{conn: conn, admin: _admin} do
    subject = character("Detail")
    {:ok, _view, html} = live(conn, ~p"/admin/characters/#{subject.id}")
    assert html =~ "/admin/social?character=#{subject.id}"
  end
end
