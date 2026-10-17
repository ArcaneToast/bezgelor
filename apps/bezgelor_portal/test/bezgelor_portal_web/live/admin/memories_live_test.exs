defmodule BezgelorPortalWeb.Admin.MemoriesLiveTest do
  @moduledoc """
  Staff page for what players remember of the original game (`memories.view`, audited; reviewing
  needs `memories.review`), docs/design/player-commands.md.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data

  import Ecto.Query

  alias BezgelorDb.{PlayerMemories, Repo}
  alias BezgelorDb.Schema.AdminAuditLog

  @moduletag permissions: ["memories.view"]

  defp memory(account_id, overrides \\ %{}) do
    {:ok, m} =
      PlayerMemories.create(
        Map.merge(
          %{
            account_id: account_id,
            character_id: nil,
            character_name: "Veteran",
            text: "the lightning came about every 30 seconds",
            world_id: 382,
            zone_id: 271,
            instance_id: 1,
            position_x: 1.0,
            position_y: 2.0,
            position_z: 3.0,
            target_creature_id: 17_160,
            target_name: "Blade-Wind the Invoker",
            encounter_id: "blade_wind",
            encounter_name: "Blade-Wind the Invoker",
            encounter_creature_id: 17_160,
            quest_id: 3480,
            server_version: "0.1.0",
            context: %{"world" => %{"zone_name" => "Stormtalon's Lair"}, "quest" => %{"title" => "Reporting for Duty", "state" => "accepted"}}
          },
          overrides
        )
      )

    m
  end

  test "needs memories.view", %{conn: conn} do
    conn = Phoenix.ConnTest.init_test_session(conn, %{current_account_id: admin_account(["server.view_logs"]).id})
    assert {:error, {:redirect, %{to: "/admin"}}} = live(conn, ~p"/admin/memories")
  end

  test "lists memories with status, what they are about and the text; filters by status", %{conn: conn, admin: admin} do
    m1 = memory(admin.id)
    {:ok, m2} = PlayerMemories.review(memory(admin.id, %{text: "second", target_name: nil, encounter_name: nil}), %{status: "used", reviewed_by: admin.id})

    # a second unreviewed memory about the same creature makes a group
    memory(admin.id, %{text: "third"})

    {:ok, view, html} = live(conn, ~p"/admin/memories")
    assert html =~ "Blade-Wind the Invoker"
    assert has_element?(view, "#memory-#{m1.id}", "new")
    assert has_element?(view, "#memory-#{m2.id}", "used")
    assert has_element?(view, "#status-counts", "used: 1")
    assert has_element?(view, "#memory-groups", "Blade-Wind the Invoker")

    view |> form("form[phx-change=filter]", %{"status" => "used"}) |> render_change()
    assert_patch(view, ~p"/admin/memories?#{%{status: "used"}}")
    refute has_element?(view, "#memory-#{m1.id}")
    assert has_element?(view, "#memory-#{m2.id}")
  end

  test "opening a memory shows the text and where the player stood, and writes an audit entry", %{conn: conn, admin: admin} do
    m = memory(admin.id)
    {:ok, view, _} = live(conn, ~p"/admin/memories")
    view |> element("a", "#{m.id}") |> render_click()
    assert_patch(view, ~p"/admin/memories/#{m.id}")

    assert has_element?(view, "#memory-text", "lightning came about every 30 seconds")
    assert has_element?(view, "#memory-where", "Stormtalon's Lair")
    assert has_element?(view, "#memory-where", "Nearest boss: Blade-Wind the Invoker")
    assert has_element?(view, "#memory-where", "Reporting for Duty")
    assert has_element?(view, "#memory-guesses")
    refute has_element?(view, "#review-form")

    audit = Repo.one(from a in AdminAuditLog, where: a.action == "memories.view_memory" and a.target_id == ^m.id)
    assert audit.admin_account_id == admin.id
    assert audit.target_type == "player_memory"
  end

  test "the list is not audited; a missing memory goes back to the list", %{conn: conn, admin: admin} do
    memory(admin.id)
    {:ok, _view, _} = live(conn, ~p"/admin/memories")
    assert Repo.aggregate(from(a in AdminAuditLog, where: a.action == "memories.view_memory"), :count) == 0
    assert {:error, {:live_redirect, %{to: "/admin/memories"}}} = live(conn, ~p"/admin/memories/999999")
  end

  test "without memories.review there is no review form and the event is refused", %{conn: conn, admin: admin} do
    m = memory(admin.id)
    {:ok, view, _} = live(conn, ~p"/admin/memories/#{m.id}")
    refute has_element?(view, "#review-form")
    html = render_hook(view, "review", %{"status" => "used", "note" => "x"})
    assert html =~ "memories.review"
    assert PlayerMemories.get(m.id).status == "new"
  end

  describe "with memories.review" do
    @describetag permissions: ["memories.view", "memories.review"]

    test "a review is saved with the note and the reviewer, and audited", %{conn: conn, admin: admin} do
      m = memory(admin.id)
      {:ok, view, _} = live(conn, ~p"/admin/memories/#{m.id}")

      view |> form("#review-form", %{"status" => "used", "note" => "Dulfy's guide agrees"}) |> render_submit()
      assert has_element?(view, "#memory-status", "used")

      saved = PlayerMemories.get(m.id)
      assert saved.status == "used"
      assert saved.review_note == "Dulfy's guide agrees"
      assert saved.reviewed_by == admin.id

      assert Repo.aggregate(from(a in AdminAuditLog, where: a.action == "memories.review" and a.target_id == ^m.id), :count) == 1
    end

    test "an unknown status is ignored", %{conn: conn, admin: admin} do
      m = memory(admin.id)
      {:ok, view, _} = live(conn, ~p"/admin/memories/#{m.id}")
      render_hook(view, "review", %{"status" => "bogus", "note" => ""})
      assert PlayerMemories.get(m.id).status == "new"
    end
  end
end
