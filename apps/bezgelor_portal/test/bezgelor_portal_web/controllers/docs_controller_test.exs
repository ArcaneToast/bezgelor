defmodule BezgelorPortalWeb.DocsControllerTest do
  use BezgelorPortalWeb.ConnCase

  alias BezgelorPortalWeb.CommunityDocs

  # The public community documents: rendered at compile time from docs/community.

  test "the index lists the pages and the test reports without login", %{conn: conn} do
    html = conn |> get("/community/docs") |> html_response(200)
    assert html =~ "How Bezgelor is"
    assert html =~ "/community/docs/instance-testing"
    assert html =~ "/community/docs/wildstar-delta"
    assert html =~ "/community/docs/test-reports"
  end

  test "each allowlisted page renders", %{conn: conn} do
    for page <- CommunityDocs.pages() do
      html = conn |> get("/community/docs/#{page.slug}") |> html_response(200)
      assert html =~ "doc-prose"
      assert html =~ page.title |> Phoenix.HTML.html_escape() |> Phoenix.HTML.safe_to_string()
    end
  end

  test "the instance testing page has its results tables and the honest retail wording", %{
    conn: conn
  } do
    html = conn |> get("/community/docs/instance-testing") |> html_response(200)
    assert html =~ "<table"
    assert html =~ "Nobody on the project has timed footage"
    assert html =~ "Blade-Wind the Invoker"
  end

  test "the fidelity map has its system and zone tables, and links stay on the site", %{conn: conn} do
    html = conn |> get("/community/docs/fidelity-map") |> html_response(200)
    assert html =~ "<table"
    assert html =~ "Zone measurements"
    assert html =~ "Northern Wilds"
    assert html =~ "Creature health and level"
    assert html =~ ~s(href="/community/docs/instance-testing")
    assert html =~ "https://github.com/jrimmer/bezgelor/issues/"

    assert conn |> get("/community/docs") |> html_response(200) =~ "/community/docs/fidelity-map"

    assert conn |> get("/community/docs/on-fidelity") |> html_response(200) =~
             ~s(href="/community/docs/fidelity-map")
  end

  test "the semantic registry page has its tables, and on-fidelity links to it", %{conn: conn} do
    html = conn |> get("/community/docs/semantic-registry") |> html_response(200)
    assert html =~ "<table"
    assert html =~ "Quest objective types"
    assert html =~ "QuestState"

    assert conn |> get("/community/docs/on-fidelity") |> html_response(200) =~
             ~s(href="/community/docs/semantic-registry")
  end

  test "the report index and every report render", %{conn: conn} do
    html = conn |> get("/community/docs/test-reports") |> html_response(200)
    assert html =~ "Encounter simulator"

    reports = CommunityDocs.reports()
    assert length(reports) > 5

    for r <- reports do
      assert conn |> get("/community/docs/reports/#{r.slug}") |> html_response(200) =~ "doc-prose"
    end
  end

  test "links between the pages resolve; others point at the repository", %{conn: conn} do
    for page <-
          CommunityDocs.pages() ++
            Enum.map(CommunityDocs.reports(), &CommunityDocs.report(&1.slug)) do
      hrefs =
        ~r/href="(\/community\/docs[^"#]*)/
        |> Regex.scan(page.html, capture: :all_but_first)
        |> List.flatten()
        |> Enum.uniq()

      for href <- hrefs do
        assert conn |> get(href) |> response(200), "#{page.slug} links to #{href}"
      end

      refute page.html =~ ~r/href="(?!https?:|\/|#)/, "#{page.slug} has a relative link left"
    end

    assert BezgelorPortalWeb.CommunityDocs.Markdown.rewrite_href(
             "../design/provenance.md",
             "",
             []
           ) ==
             "https://github.com/jrimmer/bezgelor/blob/main/docs/design/provenance.md"

    assert BezgelorPortalWeb.CommunityDocs.Markdown.rewrite_href("test-reports/", "", []) ==
             "/community/docs/test-reports"

    assert BezgelorPortalWeb.CommunityDocs.Markdown.rewrite_href(
             "ground-truth-reconciliation.md#coverage",
             "",
             []
           ) == "/community/docs/ground-truth-reconciliation#coverage"
  end

  test "an unknown slug or report gives 404", %{conn: conn} do
    assert conn |> get("/community/docs/nope") |> response(404)
    assert conn |> get("/community/docs/reports/nope") |> response(404)
    assert conn |> get("/community/docs/..%2Fdesign%2Fprovenance") |> response(404)
  end

  test "the community and dungeons pages link to the documents", %{conn: conn} do
    assert conn |> get("/community") |> html_response(200) =~ "How Bezgelor is built and tested"

    assert conn |> get("/features/dungeons") |> html_response(200) =~
             "/community/docs/instance-testing"
  end
end
