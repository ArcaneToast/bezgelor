defmodule BezgelorPortalWeb.Admin.NoticesLiveTest do
  @moduledoc "Staff page for login notices (`events.broadcast_message`, audited), with the player preview."
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data

  alias BezgelorDb.{Authorization, Notices, Repo}
  alias BezgelorDb.Schema.Notice

  @moduletag permissions: ["events.broadcast_message"]

  setup do
    Repo.delete_all(Notice)
    :ok
  end

  defp notice(attrs) do
    {:ok, n} = Notices.create(Map.merge(%{title: "Hello", status: "published"}, attrs))
    n
  end

  defp actions(admin), do: admin_id_actions(Authorization.list_audit_log(admin_id: admin.id))
  defp admin_id_actions(entries), do: entries |> Enum.map(& &1.action) |> Enum.sort()

  test "needs events.broadcast_message", %{conn: conn} do
    conn = Phoenix.ConnTest.init_test_session(conn, %{current_account_id: admin_account(["server.view_logs"]).id})
    assert {:error, {:redirect, %{to: "/admin"}}} = live(conn, ~p"/admin/notices")
  end

  test "lists notices with their state and previews what a player sees", %{conn: conn} do
    live_one = notice(%{title: "Found a bug? Type !bug in chat", body: "We write back.", position: 1})
    window = notice(%{title: "Release 0.2", body: "Adventures.", delivery: "window", position: 0})
    draft = notice(%{title: "Draft notes", status: "draft"})
    hidden = notice(%{title: "Only in game", show_at_character_select: false, position: 5})

    {:ok, view, _html} = live(conn, ~p"/admin/notices")

    assert has_element?(view, "#notice-#{live_one.id}", "live now")
    assert has_element?(view, "#notice-#{draft.id}", "draft")
    refute has_element?(view, "#notice-#{draft.id}", "live now")
    assert has_element?(view, "#notice-#{window.id}", "window once, then chat")

    assert has_element?(view, "#preview-character-select", "Release 0.2")
    assert has_element?(view, "#preview-character-select", "Found a bug? Type !bug in chat")
    refute has_element?(view, "#preview-character-select", "Only in game")
    refute has_element?(view, "#preview-character-select", "Draft notes")

    assert has_element?(view, "#preview-in-world", "Release 0.2: Adventures.")
    assert has_element?(view, "#preview-in-world", "Only in game")
    refute has_element?(view, "#preview-in-world", "Draft notes")
    assert hidden.show_at_character_select == false
  end

  test "creates a notice, shows validation errors, and audits", %{conn: conn, admin: admin} do
    {:ok, view, _html} = live(conn, ~p"/admin/notices")
    view |> element("#new-notice") |> render_click()

    html =
      view
      |> form("#notice-form", %{"title" => "Fish & chips", "body" => "", "status" => "published"})
      |> render_submit()

    assert html =~ "cannot contain"
    assert Notices.list() == []

    view
    |> form("#notice-form", %{
      "title" => "Be excellent to each other",
      "body" => "Be kind.",
      "kind" => "community",
      "status" => "published",
      "delivery" => "chat",
      "position" => "20",
      "starts_at" => "2026-01-01T00:00",
      "ends_at" => ""
    })
    |> render_submit()

    assert [%Notice{title: "Be excellent to each other", kind: "community", position: 20, starts_at: starts} = n] = Notices.list()
    assert starts == ~U[2026-01-01 00:00:00.000000Z]
    assert n.updated_by_account_id == admin.id
    assert has_element?(view, "#notice-#{n.id}", "live now")
    assert actions(admin) == ["notices.create"]
  end

  test "edits (bumping the version), unpublishes and deletes, each audited", %{conn: conn, admin: admin} do
    n = notice(%{title: "Release 0.2", delivery: "window"})
    {:ok, view, _html} = live(conn, ~p"/admin/notices")

    view |> element("#notice-#{n.id} button", "Edit") |> render_click()
    view |> form("#notice-form", %{"title" => "Release 0.2.1", "body" => "Fixes."}) |> render_submit()
    assert %Notice{title: "Release 0.2.1", version: 2, delivery: "window"} = Notices.get(n.id)

    view |> element("#notice-#{n.id} button", "Unpublish") |> render_click()
    assert %Notice{status: "draft"} = Notices.get(n.id)
    refute has_element?(view, "#preview-in-world", "Release 0.2.1")

    view |> element("#notice-#{n.id} button", "Delete") |> render_click()
    assert Notices.get(n.id) == nil
    refute has_element?(view, "#notice-#{n.id}")

    assert actions(admin) == ["notices.delete", "notices.unpublish", "notices.update"]
  end
end
