defmodule BezgelorWorld.FieldKit.ReleaseNotesTest do
  @moduledoc """
  The shipped release notes (apps/bezgelor_world/priv/release_notes.json): the real file is checked
  for the rules the players read it under, a malformed file is rejected, a file entry with one part
  only composes its body, and the entries merge with the notices newest first, at most eight.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorWorld.BugReport.ReleaseNotes.Parser
  alias BezgelorWorld.BugReport.{News, ReleaseNotes}

  @repo_root Path.expand("../../../../", __DIR__)

  defp entry(attrs) do
    Map.merge(
      %{
        "date" => "2026-10-23",
        "title" => "A release",
        "server" => ["A server change."]
      },
      attrs
    )
  end

  defp file(entries), do: Jason.encode!(entries)

  describe "the shipped file" do
    test "parses to its entries, newest first, one per date" do
      entries = ReleaseNotes.entries()
      assert [_ | _] = entries
      dates = Enum.map(entries, & &1.date)
      assert dates == Enum.sort(dates, :desc)
      assert dates == Enum.uniq(dates)
    end

    test "every date is ISO 8601 and every entry has items" do
      for e <- ReleaseNotes.entries() do
        assert {:ok, _} = Date.from_iso8601(e.date)
        assert e.title != ""
        assert e.server != [] or e.field_kit != []
        for item <- e.server ++ e.field_kit, do: assert(item != "")
      end
    end

    test "no entry carries markup, an issue id, a commit hash or a name we do not publish" do
      raw = File.read!(Path.join(@repo_root, "apps/bezgelor_world/priv/release_notes.json"))
      refute raw =~ ~r/[<>&]/
      refute raw =~ ~r/\b(bez|bz)-[0-9a-z]+\b/i
      refute raw =~ ~r/\b([c]laude|[a]nthropic|ai|llm|llms)\b/i

      for e <- ReleaseNotes.entries(), text <- [e.title | e.server ++ e.field_kit] do
        assert {:ok, ^text} = Parser.check_text(text, "test")
      end
    end

    test "the newest Field Kit version is the add-on's own version" do
      toc = File.read!(Path.join(@repo_root, "addons/BezgelorFieldKit/toc.xml"))
      [_, toc_version] = Regex.run(~r/Version="([\d.]+)"/, toc)

      newest =
        ReleaseNotes.entries()
        |> Enum.find(& &1.field_kit_version)

      assert newest.field_kit_version == toc_version,
             "release_notes.json has Field Kit #{newest.field_kit_version} but the add-on is " <>
               "#{toc_version}: add the release's entry (AGENTS.md, Release notes)"
    end
  end

  describe "the player page" do
    # docs/players/release-notes.md is written by tools/release_notes.py (python3 -I ... --check is the
    # byte-for-byte check); here its releases and items must be the file's, in the file's order.
    test "lists the file's releases and items in order (the page is stale otherwise)" do
      page = File.read!(Path.join(@repo_root, "docs/players/release-notes.md"))
      entries = ReleaseNotes.entries()

      headings = Regex.scan(~r/^## (.+)$/m, page, capture: :all_but_first) |> List.flatten()
      assert headings == Enum.map(entries, &"#{&1.date}: #{&1.title}")

      bullets = Regex.scan(~r/^- (.+)$/m, page, capture: :all_but_first) |> List.flatten()

      assert bullets == Enum.flat_map(entries, &(&1.server ++ &1.field_kit)),
             "docs/players/release-notes.md is stale: run python3 -I tools/release_notes.py"
    end
  end

  describe "malformed files are rejected" do
    test "not JSON, and not an array" do
      assert {:error, "not JSON" <> _} = ReleaseNotes.parse("[")
      assert {:error, "the file must hold a JSON array" <> _} = ReleaseNotes.parse("{}")
    end

    test "a missing or bad date" do
      assert {:error, reason} = ReleaseNotes.parse(file([entry(%{"date" => "23 Oct"})]))
      assert reason =~ "entry 1: date"
      assert {:error, _} = ReleaseNotes.parse(file([entry(%{"date" => "2026-02-30"})]))
      assert {:error, _} = ReleaseNotes.parse(file([Map.delete(entry(%{}), "date")]))
    end

    test "an entry with neither part, or an empty part" do
      assert {:error, reason} = ReleaseNotes.parse(file([entry(%{"server" => []})]))
      assert reason =~ "needs a server or a field_kit item"

      assert {:error, _} =
               ReleaseNotes.parse(
                 file([
                   entry(%{"server" => [], "field_kit" => %{"version" => "1.1.9", "items" => []}})
                 ])
               )
    end

    test "an unknown key, which is most likely a typo" do
      assert {:error, reason} = ReleaseNotes.parse(file([entry(%{"sever" => ["x"]})]))
      assert reason =~ "unknown keys sever"
    end

    test "markup in any text" do
      for text <- ["Fixed <b>this</b>.", "Mining & crafting.", "A > B."] do
        assert {:error, reason} = ReleaseNotes.parse(file([entry(%{"server" => [text]})]))
        assert reason =~ "markup"
      end
    end

    test "an issue id, a commit hash, and the AI names" do
      assert {:error, r1} =
               ReleaseNotes.parse(file([entry(%{"server" => ["Fixed in bez-9l2w."]})]))

      assert r1 =~ "issue id"

      assert {:error, r2} =
               ReleaseNotes.parse(file([entry(%{"server" => ["Fixed in 7c415826."]})]))

      assert r2 =~ "commit hash"

      for word <- ["Cl" <> "aude", "Anthr" <> "opic", "an AI", "an LLM"] do
        assert {:error, r} =
                 ReleaseNotes.parse(file([entry(%{"server" => ["Written by #{word}."]})]))

        assert r =~ "a name we do not publish"
      end
    end

    test "a line break, surrounding spaces, an empty string" do
      assert {:error, _} = ReleaseNotes.parse(file([entry(%{"server" => ["one\ntwo"]})]))
      assert {:error, _} = ReleaseNotes.parse(file([entry(%{"server" => [" padded"]})]))
      assert {:error, _} = ReleaseNotes.parse(file([entry(%{"server" => [""]})]))
    end

    test "a Field Kit version that is not x.y.z" do
      bad = entry(%{"server" => [], "field_kit" => %{"version" => "1.1", "items" => ["x"]}})
      assert {:error, reason} = ReleaseNotes.parse(file([bad]))
      assert reason =~ "is not x.y.z"
    end

    test "entries out of order, or a repeated date" do
      newer = entry(%{"date" => "2026-10-23"})
      older = entry(%{"date" => "2026-10-22"})
      assert {:error, reason} = ReleaseNotes.parse(file([older, newer]))
      assert reason =~ "newest first"
      assert {:error, _} = ReleaseNotes.parse(file([newer, newer]))
      assert {:ok, [_, _]} = ReleaseNotes.parse(file([newer, older]))
    end
  end

  describe "file entries with one part or both" do
    test "a server-only entry has no Field Kit part and a server body" do
      assert {:ok, [e]} = ReleaseNotes.parse(file([entry(%{})]))
      assert e.server == ["A server change."]
      assert e.field_kit == []
      assert e.field_kit_version == nil
      assert ReleaseNotes.body(e) == "Server:\n- A server change."
    end

    test "a Field Kit-only entry has its heading with the version" do
      fk = %{"version" => "1.1.9", "items" => ["One.", "Two."]}

      assert {:ok, [e]} =
               ReleaseNotes.parse(file([Map.delete(entry(%{"field_kit" => fk}), "server")]))

      assert e.server == []
      assert ReleaseNotes.body(e) == "Field Kit 1.1.9:\n- One.\n- Two."
    end

    test "both parts: the server section first, then the Field Kit section" do
      fk = %{"version" => "1.0.1", "items" => ["Connects."]}
      assert {:ok, [e]} = ReleaseNotes.parse(file([entry(%{"field_kit" => fk})]))
      assert ReleaseNotes.body(e) == "Server:\n- A server change.\nField Kit 1.0.1:\n- Connects."
    end
  end

  describe "merge/3" do
    defp notice(id, date, title \\ nil) do
      %{id: id, title: title || "Notice #{id}", body: "Text #{id}.", date: date}
    end

    defp shipped(date, title \\ nil) do
      {:ok, [e]} =
        ReleaseNotes.parse(
          file([entry(%{"date" => date, "title" => title || "Shipped #{date}"})])
        )

      e
    end

    test "newest first across notices and shipped entries" do
      merged =
        News.merge(
          [notice(1, "2026-10-20"), notice(2, "2026-10-22")],
          [shipped("2026-10-23"), shipped("2026-10-21")],
          8
        )

      assert Enum.map(merged, & &1.date) == ~w(2026-10-23 2026-10-22 2026-10-21 2026-10-20)
    end

    test "on the same date a shipped entry comes before a notice" do
      [first, second] = News.merge([notice(5, "2026-10-23")], [shipped("2026-10-23")], 8)
      assert first.id == "release-2026-10-23"
      assert second.id == 5
    end

    test "at most max in all" do
      notices = for n <- 1..6, do: notice(n, "2026-10-#{String.pad_leading("#{n}", 2, "0")}")
      shipped = [shipped("2026-10-23"), shipped("2026-10-22"), shipped("2026-10-21")]
      merged = News.merge(notices, shipped, 8)
      assert length(merged) == 8
      assert hd(merged).date == "2026-10-23"
    end

    test "a shipped entry has its parts and the body; a notice has empty parts" do
      [s, n] = News.merge([notice(3, "2026-10-20")], [shipped("2026-10-21")], 8)

      assert %{server: ["A server change."], field_kit: [], field_kit_version: nil} = s
      assert s.body == "Server:\n- A server change."
      assert %{server: [], field_kit: [], field_kit_version: nil, body: "Text 3."} = n
      assert %{id: 3, title: "Notice 3", date: "2026-10-20"} = n
    end
  end
end
