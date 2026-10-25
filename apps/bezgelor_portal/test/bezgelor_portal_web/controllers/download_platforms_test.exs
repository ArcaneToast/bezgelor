defmodule BezgelorPortalWeb.DownloadPlatformsTest do
  use BezgelorPortalWeb.ConnCase, async: true

  import Phoenix.LiveViewTest, only: [render_component: 2]

  alias BezgelorPortalWeb.SiteComponents

  # The download page's "Choose your platform" section: every system has a card and a guide, each
  # carries an honest badge, and the guides are all in the HTML so the page works without JavaScript.

  @platforms ~w(windows linux steam-deck mac)

  test "the page lists all four systems, each with a card and its own guide", %{conn: conn} do
    html = conn |> get("/download") |> html_response(200)

    assert html =~ "Choose your platform"

    for platform <- @platforms do
      assert html =~ ~s(data-platform="#{platform}"), "no card for #{platform}"
      assert html =~ ~s(href="#platform-#{platform}"), "no link to the #{platform} guide"
      assert html =~ ~s(id="platform-#{platform}"), "no #{platform} guide"

      assert html =~ ~s(data-platform-guide="#{platform}"),
             "the #{platform} guide is not picker-aware"
    end

    for name <- ["Windows", "Linux", "Steam Deck", "Mac"] do
      assert html =~ ~r/<span class="text-lg font-bold text-white">#{name}<\/span>/, name
    end
  end

  test "every system carries an honest badge: Windows and Linux work, Steam Deck and Mac are drafts",
       %{conn: conn} do
    html = conn |> get("/download") |> html_response(200)

    # two badges per system (its card and its guide heading)
    assert length(Regex.scan(~r/data-status="works"/, html)) == 4
    assert length(Regex.scan(~r/data-status="draft"/, html)) == 4
    refute html =~ ~s(data-status="community")

    assert html =~ "Draft, untested"
    assert html =~ "Works, community-tested"
    assert html =~ "Works</span>: we have run it ourselves."

    for platform <- ~w(steam-deck mac) do
      guide = guide_html(html, platform)
      assert guide =~ ~s(data-status="draft"), platform
      refute guide =~ ~s(data-status="works"), platform
    end

    for platform <- ~w(windows linux) do
      guide = guide_html(html, platform)
      assert guide =~ ~s(data-status="works"), platform
      refute guide =~ ~s(data-status="draft"), platform
    end
  end

  test "without JavaScript every guide is shown: none is rendered hidden", %{conn: conn} do
    html = conn |> get("/download") |> html_response(200)

    refute html =~ ~r/data-platform-guide="[a-z-]+"[^>]*\shidden/
    assert html =~ ~s(data-platform-picker)
  end

  test "the Linux card and guide link to the Linux client guide, which renders", %{conn: conn} do
    html = conn |> get("/download") |> html_response(200)
    assert guide_html(html, "linux") =~ ~s(href="/community/docs/linux-client")

    linux = conn |> get("/community/docs/linux-client") |> html_response(200)
    assert linux =~ "Running the WildStar client on Linux"
    assert linux =~ "doc-prose"

    index = conn |> get("/community/docs") |> html_response(200)
    assert index =~ ~s(href="/community/docs/linux-client")
  end

  test "the Linux steps name the launch script, the 32-bit libraries and the client folder", %{
    conn: conn
  } do
    html = conn |> get("/download") |> html_response(200)
    linux = guide_html(html, "linux")

    assert linux =~ "tools/linux"
    assert linux =~ "wildstar-proton.sh"
    assert linux =~ "32-bit"
    assert linux =~ "Client64"
  end

  test "the Windows steps keep the launcher, the client folder and the Field Kit", %{conn: conn} do
    html = conn |> get("/download") |> html_response(200)
    windows = guide_html(html, "windows")

    assert windows =~ "C:\\Program Files (x86)\\NCSOFT\\WildStar\\Client64"
    assert windows =~ "Download Launcher"
    assert windows =~ "Wildstar%20-%20Bezgelor.bat"
    assert windows =~ ~s(href="/downloads/field-kit.zip")
  end

  test "the Steam Deck and Mac guides say they are untested and link to their draft pages", %{
    conn: conn
  } do
    html = conn |> get("/download") |> html_response(200)

    for {platform, slug, title} <- [
          {"steam-deck", "steam-deck", "Running the WildStar client on a Steam Deck"},
          {"mac", "macos", "Running the WildStar client on a Mac"}
        ] do
      assert guide_html(html, platform) =~ "Nobody has run"
      assert guide_html(html, platform) =~ ~s(href="/community/docs/#{slug}")

      page = conn |> get("/community/docs/#{slug}") |> html_response(200)
      assert page =~ title
      assert page =~ "UNTESTED"
    end
  end

  test "the field kit install steps say they are for Windows", %{conn: conn} do
    html = conn |> get("/download") |> html_response(200)
    assert html =~ "The steps below are for Windows."
  end

  test "a tell-us line points at the in-game bug report and the issue channel", %{conn: conn} do
    html = conn |> get("/download") |> html_response(200)

    tell =
      html
      |> String.split(~s(id="tell-us"), parts: 2)
      |> Enum.at(1, "")
      |> String.split("</div>")
      |> hd()

    assert tell =~ "Tell us how it went"
    assert tell =~ "/c bug"
    assert tell =~ "Report a problem"
    assert tell =~ "GitHub issue"
  end

  test "the home page names the systems and says which are tested", %{conn: conn} do
    html = conn |> get("/") |> html_response(200)
    assert html =~ "Windows, Linux, Steam Deck or Mac"
    assert html =~ "says which ones are tested"
  end

  test "the platform badge renders its label and status" do
    works = render_component(&SiteComponents.platform_badge/1, status: :works)
    assert works =~ "Works"
    assert works =~ ~s(data-status="works")

    draft = render_component(&SiteComponents.platform_badge/1, status: :draft)
    assert draft =~ "Draft, untested"
    assert draft =~ ~s(data-status="draft")

    community = render_component(&SiteComponents.platform_badge/1, status: :community)
    assert community =~ "Works, community-tested"
    assert SiteComponents.platform_badge_label(:community) == "Works, community-tested"
  end

  # The HTML of one guide: from its opening tag to the next guide (or the Tell-us line).
  defp guide_html(html, platform) do
    [_, rest] = String.split(html, ~s(id="platform-#{platform}"), parts: 2)

    rest
    |> String.split(~r/id="(platform-|tell-us)/, parts: 2)
    |> hd()
  end
end
