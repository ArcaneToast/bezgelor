defmodule BezgelorPortalWeb.HelpControllerTest do
  use BezgelorPortalWeb.ConnCase, async: true
  @moduletag :no_client_data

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

  test "the index explains the chat-command style", %{conn: conn} do
    html = conn |> get("/help") |> html_response(200)
    assert html =~ "carry the chat icon"
    assert html =~ ~s(class="game-command")
  end

  test "a chat command in a guide carries the chat-command style", %{conn: conn} do
    html = conn |> get("/help/reporting-bugs") |> html_response(200)
    assert html =~ ~r{<code[^>]*game-command[^>]*>/c bug</code>}
  end

  test "the bug reporting guide renders with its title, anchors and code", %{conn: conn} do
    html = conn |> get("/help/reporting-bugs") |> html_response(200)
    assert title(html) == "Reporting a bug · Help · Bezgelor"
    assert html =~ "doc-prose"
    # the title is in the page header now, with the id the Markdown heading had
    assert html =~ ~s(<h1 id="reporting-a-bug")
    refute html =~ "All help pages"
    assert html =~ ~s(<h2 id="what-happens-next">)
    assert html =~ "<table"
    assert html =~ "/c bug status"
  end

  test "the commands guide says how to type /c and that ! still works", %{conn: conn} do
    html = conn |> get("/help/typing-commands") |> html_response(200)
    assert title(html) == "Typing commands · Help · Bezgelor"
    assert html =~ "/c stuck"
    assert html =~ "Unknown command"
    assert html =~ "Shift+1"
    assert html =~ ~s(href="/help/reporting-bugs")
  end

  test "the travelling guide renders with its title", %{conn: conn} do
    html = conn |> get("/help/getting-around") |> html_response(200)
    assert title(html) == "Getting around · Help · Bezgelor"
    assert html =~ "Transmat Terminal"
    assert html =~ "Dash not ready"
  end

  test "the guides for the commands everyone can use are listed, and link to each other", %{conn: conn} do
    html = conn |> get("/help") |> html_response(200)

    for slug <- ~w(typing-commands getting-unstuck getting-around asking-why how-complete-is-it remembering-the-original) do
      assert html =~ ~s(href="/help/#{slug}")
    end

    assert conn |> get("/help/getting-unstuck") |> html_response(200) =~ "/c stuck cancel"
    assert conn |> get("/help/getting-unstuck") |> html_response(200) =~ ~s(href="/help/getting-around")
    assert conn |> get("/help/asking-why") |> html_response(200) =~ "fully understand yet"
    assert conn |> get("/help/how-complete-is-it") |> html_response(200) =~ ~s(href="/help/remembering-the-original")
    assert conn |> get("/help/remembering-the-original") |> html_response(200) =~ "not a fact"
    # the bug guide points at them
    assert conn |> get("/help/reporting-bugs") |> html_response(200) =~ ~s(href="/help/getting-unstuck")
  end

  test "every guide renders", %{conn: conn} do
    for page <- PlayerDocs.pages() do
      assert conn |> get("/help/#{page.slug}") |> html_response(200) =~ page.title
    end
  end

  test "the release notes page renders its releases", %{conn: conn} do
    html = conn |> get("/help/release-notes") |> html_response(200)
    assert title(html) == "Release notes · Help · Bezgelor"
    assert html =~ "doc-prose"
    refute html =~ "Generated from apps/"
    assert html =~ "<h3"
    assert html =~ "Field Kit "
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
