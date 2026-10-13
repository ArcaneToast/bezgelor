defmodule BezgelorPortalWeb.HelpControllerTest do
  use BezgelorPortalWeb.ConnCase, async: true

  alias BezgelorPortalWeb.PlayerDocs

  defp title(html) do
    [_, t] = Regex.run(~r/<title[^>]*>([^<]*)<\/title>/, html)
    t |> String.trim() |> Phoenix.HTML.html_escape() |> Phoenix.HTML.safe_to_string()
  end

  test "the index lists the guides and returns 200 without login", %{conn: conn} do
    html = conn |> get("/help") |> html_response(200)
    assert title(html) == "Help · Bezgelor"
    assert html =~ "Help for"

    for page <- PlayerDocs.pages() do
      assert html =~ ~s(href="/help/#{page.slug}")
      assert html =~ page.title
    end
  end

  test "the bug reporting guide renders with its title, anchors and code", %{conn: conn} do
    html = conn |> get("/help/reporting-bugs") |> html_response(200)
    assert title(html) == "Reporting a bug · Help · Bezgelor"
    assert html =~ "doc-prose"
    assert html =~ "<h1 id=\"reporting-a-bug\">"
    assert html =~ ~s(<h2 id="what-happens-next">)
    assert html =~ "<table"
    assert html =~ "!bug status"
  end

  test "every guide renders", %{conn: conn} do
    for page <- PlayerDocs.pages() do
      assert conn |> get("/help/#{page.slug}") |> html_response(200) =~ page.title
    end
  end

  test "an unknown guide is a styled 404", %{conn: conn} do
    html = conn |> get("/help/nope") |> html_response(404)
    assert html =~ "Page not found"
    assert conn |> get("/help/..%2Fcommunity%2Ffidelity-map") |> response(404)
  end

  test "the footer, the download FAQ and the community page link to it", %{conn: conn} do
    for path <- ["/", "/download", "/community", "/about", "/news"] do
      assert conn |> get(path) |> html_response(200) =~ ~s(href="/help"), path
    end

    assert conn |> get("/download") |> html_response(200) =~ "/help/reporting-bugs"
    assert conn |> get("/community") |> html_response(200) =~ ~s(href="/help")
    assert conn |> get("/news") |> html_response(200) =~ "/help/reporting-bugs"
  end
end
