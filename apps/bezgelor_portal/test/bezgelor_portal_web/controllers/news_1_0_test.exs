defmodule BezgelorPortalWeb.News10Test do
  @moduledoc "The Bezgelor 1.0 news post says what the maintainers asked it to say, and links where it should."
  # Changes application config (the Discord invite), so it must not run alongside the other page tests.
  use BezgelorPortalWeb.ConnCase, async: false
  @moduletag :no_client_data

  setup do
    previous = Application.get_env(:bezgelor_portal, :discord_invite_url)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_portal, :discord_invite_url, previous),
        else: Application.delete_env(:bezgelor_portal, :discord_invite_url)
    end)
  end

  # The post's own section of the news page.
  defp post(conn) do
    html = conn |> get("/news") |> html_response(200)
    [_, rest] = String.split(html, "Bezgelor 1.0 is out", parts: 2)
    hd(String.split(rest, "A smoother first hour", parts: 2))
  end

  test "it describes a playable game, names the Field Kit addon and the Fidelity Map without limiting text", %{conn: conn} do
    Application.put_env(:bezgelor_portal, :discord_invite_url, "https://discord.gg/abc123")
    html = post(conn)

    assert html =~ "Bezgelor 1.0 is a playable game"
    assert html =~ "every level and instance open to you"
    assert html =~ "The levels we have tested end to end are 1 to 15"
    assert html =~ "add the Field Kit addon to report bugs"
    assert html =~ "are written down in the "
    assert html =~ ~s(href="/community/docs/fidelity-map")
    assert html =~ ">Fidelity Map</a>."
    refute html =~ "what is there is there"
    refute html =~ "Version 1.0 is levels 1 to 15"
    refute html =~ "Fidelity map says"
  end

  test "punctuation after a link or code span follows it directly, with no space", %{conn: conn} do
    Application.put_env(:bezgelor_portal, :discord_invite_url, "https://discord.gg/abc123")
    html = post(conn)

    assert html =~ ">Fidelity Map</a>."
    assert html =~ ">Discord server</a>."
    assert html =~ ">Jeff Kurtenacker</a>&#39;s music"

    # The older posts had the same gap: "bezgelor-launcher ;".
    all = conn |> get("/news") |> html_response(200)
    assert all =~ "<code>bezgelor-launcher</code>; running the installer again"
  end

  test "it links the account, the download, the community pages, the roadmap, the music and the Discord invite", %{conn: conn} do
    Application.put_env(:bezgelor_portal, :discord_invite_url, "https://discord.gg/abc123")
    html = post(conn)

    assert html =~ ~s(href="/register")
    assert html =~ ~s(href="/download")
    assert html =~ ~s(href="/community")
    assert html =~ ~s(href="/community/docs")
    assert html =~ ~s(href="/community/docs/roadmap")
    assert html =~ ~s(href="https://www.jeffkurtenacker.com/")
    assert html =~ ">Jeff Kurtenacker</a>"
    assert html =~ ~s(href="https://discord.gg/abc123")
    assert html =~ "<code>/c bug</code>"
  end

  test "it celebrates the community resources with real highlights and ends on the sign-off", %{conn: conn} do
    html = post(conn)

    assert html =~ "We are also proud of the community resources"
    assert html =~ "all 1,132 messages"
    assert html =~ "Lua UI API"
    assert html =~ "client oracle"
    assert html =~ "We are excited to level and run dungeons with everyone"
    assert html =~ "no obstacles to creating an awesome MMORPG"
    assert html =~ "up-to-date status on what is available and what is tested"
    assert html =~ "We hope to see you on Nexus!"
  end

  test "without a Discord invite the post names the Discord server without a link", %{conn: conn} do
    Application.delete_env(:bezgelor_portal, :discord_invite_url)
    html = post(conn)

    assert html =~ "Discord server"
    refute html =~ "discord.gg"
    refute html =~ ~s(>Discord server</a>)
  end

  test "the Features page does not say only the Exile starts were played through", %{conn: conn} do
    html = conn |> get("/features") |> html_response(200)

    refute html =~ "Only Exile starts"
    assert html =~ "played through both the Exile and the Dominion starts"
  end
end
