defmodule BezgelorWorld.BugReport.StatusAndBeadTest do
  @moduledoc "The pure parts of the sync: bead to report status, and the report as a bead (no names in it)."
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorDb.Schema.BugReport
  alias BezgelorWorld.BugReport.{Bead, Replies, Status}

  describe "Status.from_bead/1" do
    test "open beads are filed, unless confirmed or in progress" do
      assert Status.from_bead(%{"status" => "open", "labels" => ["player-report"]}) == "filed"
      assert Status.from_bead(%{"status" => "open", "labels" => ["player-report", "confirmed"]}) == "confirmed"
      assert Status.from_bead(%{"status" => "in_progress", "labels" => []}) == "confirmed"
      assert Status.from_bead(%{"status" => "deferred", "labels" => []}) == "filed"
    end

    test "closed beads: duplicate, won't fix, fixed, or just closed" do
      closed = fn labels, reason -> %{"status" => "closed", "labels" => labels, "close_reason" => reason} end
      assert Status.from_bead(closed.(["duplicate"], nil)) == "duplicate"
      assert Status.from_bead(closed.([], "Duplicate of bz-abc")) == "duplicate"
      assert Status.from_bead(closed.(["wontfix"], "")) == "wont_fix"
      assert Status.from_bead(closed.([], "Won't fix: as designed")) == "wont_fix"
      assert Status.from_bead(closed.([], "Wontfix")) == "wont_fix"
      assert Status.from_bead(closed.(["fixed"], "")) == "fixed"
      assert Status.from_bead(closed.([], "Fixed: objective 5 counted twice")) == "fixed"
      assert Status.from_bead(closed.([], "Completed: tested in game")) == "fixed"
      assert Status.from_bead(closed.([], "Could not reproduce")) == "closed"
      assert Status.from_bead(closed.([], nil)) == "closed"
    end

    test "the reply note is the last 'Reply to player:' comment" do
      bead = %{
        "comments" => [
          %{"text" => "Reply to player: first version"},
          %{"text" => "internal: reproduced on dev"},
          %{"text" => "Reply to player:  It works now, thank you!\nSee you in game."}
        ]
      }

      assert Status.reply_note(bead) == "It works now, thank you!\nSee you in game."
      assert Status.reply_note(%{"comments" => [%{"text" => "nothing"}]}) == nil
      assert Status.reply_note(%{}) == nil
    end
  end

  describe "Bead" do
    defp report(overrides \\ %{}) do
      struct(
        BugReport,
        Map.merge(
          %{
            id: 12,
            account_id: 1,
            character_id: 9,
            character_name: "Gwynneth",
            source: "chat",
            area: "quest",
            issue: "didnt_count",
            quest_id: 3480,
            description: "Gwynneth killed five Nex and it says 0 of 10",
            inserted_at: ~U[2026-10-12 21:30:00.000000Z],
            context: %{
              "character" => %{"name" => "Gwynneth", "class_name" => "Warrior", "level" => 3},
              "world" => %{"world_id" => 426, "world_name" => "Northern Wilds", "zone_id" => 647, "instance_id" => 1},
              "position" => [1.0, 2.0, 3.0],
              "server" => %{"client_build" => 16_042, "version" => "0.1.0", "commit" => "abc123"},
              "quest" => %{
                "id" => 3480,
                "title" => "Hunting Nex",
                "state" => "accepted",
                "objectives" => [%{"id" => 767, "type" => 2, "text" => "Kill Nex", "progress" => 0, "max" => 10, "done" => false}]
              },
              "target" => %{"name" => "Nex Scout", "creature_id" => 55, "level" => 3, "health" => 100, "max_health" => 100},
              "recent_casts" => [%{"ability" => "Rapid Strike", "ago_s" => 3}],
              "events" => [%{"type" => "combat.kill"}],
              "log" => [
                %{"level" => "warning", "text" => "[Quest] Gwynneth objective 767 not advanced"},
                %{"level" => "info", "text" => "[Cast] fine"}
              ]
            }
          },
          overrides
        )
      )
    end

    test "labels, external reference and title" do
      bead = Bead.build(report())
      assert bead.labels == ["player-report", "area-quest", "source-chat", "quest-3480"]
      assert bead.external_ref == "bugreport:12"
      assert bead.title == "[report 12] Quest Hunting Nex: an objective did not count"
      assert Bead.report_id("bugreport:12") == 12
      assert Bead.report_id("gh-12") == nil
      assert Bead.report_id(nil) == nil
    end

    test "the client window report is labelled by its source" do
      assert "source-client-window" in Bead.labels(report(%{source: "client_window", quest_id: nil}))
    end

    test "the description carries the context but never the character's name, account or addresses" do
      text = Bead.description(report())
      assert text =~ "Hunting Nex"
      assert text =~ "objective 767"
      assert text =~ "0/10"
      assert text =~ "Warrior level 3"
      assert text =~ "Northern Wilds"
      assert text =~ "Rapid Strike"
      assert text =~ "client build 16042" or text =~ "Client build 16042"
      assert text =~ "<player> killed five Nex"
      assert text =~ "[warning] [Quest] <player> objective 767 not advanced"
      assert text =~ "/admin/bug-reports/12"
      refute text =~ "Gwynneth"
    end
  end

  describe "Replies" do
    test "every decision has a short, plain text; staff's note is appended" do
      r = report()

      for status <- ~w(confirmed fixed wont_fix duplicate closed) do
        {subject, body} = Replies.text(r, status)
        assert subject != ""
        assert body =~ "Hunting Nex"
        assert body =~ "of 12 October"
        assert body =~ "You wrote: \"Gwynneth killed five Nex and it says 0 of 10\""
        assert String.length(body) < 600
      end

      {_, body} = Replies.text(r, "fixed", "It is live on the next restart.")
      assert String.ends_with?(body, "\n\nIt is live on the next restart.")
    end

    test "a report with no quest names its area" do
      {_, body} = Replies.text(report(%{context: %{}, area: "housing"}), "fixed")
      assert body =~ "housing"
    end

    test "a long report is quoted shortened at a word, an empty one not at all" do
      long = String.duplicate("the turret keeps shooting me ", 20)
      {_, body} = Replies.text(report(%{description: long}), "duplicate")
      [_, quote] = Regex.run(~r/You wrote: "([^"]*)"/, body)
      head = String.trim_trailing(quote, "…")
      assert quote != head
      assert String.starts_with?(long, head <> " ")
      assert String.length(quote) <= 161

      {_, body} = Replies.text(report(%{description: ""}), "duplicate")
      refute body =~ "You wrote"
      assert body =~ "October. Another player"
    end
  end
end
