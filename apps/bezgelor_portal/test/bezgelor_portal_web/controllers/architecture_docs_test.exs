defmodule BezgelorPortalWeb.ArchitectureDocsTest do
  use BezgelorPortalWeb.ConnCase, async: true
  @moduletag :no_client_data

  alias BezgelorPortalWeb.CommunityDocs
  alias BezgelorPortalWeb.CommunityDocs.Markdown

  # The architecture walkthrough, Why Elixir & OTP and the glossary (docs/community),
  # their inline diagrams, the Workshop page header and the Community menu.

  @series ~w(architecture architecture-logging-in architecture-the-wire architecture-into-the-world
             architecture-fighting architecture-behind-the-scenes)
  @diagram_root Path.expand("../../../../../docs/community", __DIR__)

  describe "the walkthrough" do
    test "every part renders in order, with its place in the series", %{conn: conn} do
      for {slug, i} <- Enum.with_index(@series) do
        html = conn |> get("/community/docs/#{slug}") |> html_response(200)
        assert html =~ "doc-prose", slug
        assert html =~ ~s(<nav aria-label="Breadcrumb" class="doc-breadcrumb">), slug
        assert html =~ ~s(href="/community/docs#how-bezgelor-works"), slug

        next = Enum.at(@series, i + 1)
        prev = if i > 0, do: Enum.at(@series, i - 1)
        pager = html |> String.split(~s(class="doc-pager")) |> Enum.at(1, "")
        if next, do: assert(pager =~ ~s(href="/community/docs/#{next}"), slug)
        if prev, do: assert(pager =~ ~s(href="/community/docs/#{prev}"), slug)

        if i > 0 do
          assert html =~ "Architecture walkthrough, part #{i} of 5", slug
          assert html =~ ~r/<details class="doc-series">/, slug
          assert html =~ ~r/href="\/community\/docs\/#{slug}" aria-current="page"/, slug
        end
      end
    end

    test "the series is the CommunityDocs series, overview first", %{conn: _conn} do
      %{pages: pages} = CommunityDocs.series(CommunityDocs.page("architecture"))
      assert Enum.map(pages, & &1.slug) == @series
    end

    test "the overview names every app under apps/", %{conn: conn} do
      html = conn |> get("/community/docs/architecture") |> html_response(200)

      for app <- File.ls!(Path.expand("../../../..", __DIR__)), String.starts_with?(app, "bezgelor_") do
        assert html =~ ~s(<code class="inline">#{app}</code>), "the overview does not mention #{app}"
      end
    end

    test "module files named on the pages exist", %{conn: _conn} do
      repo = Path.expand("../../../../..", __DIR__)

      for slug <- @series ++ ["why-elixir", "glossary"],
          [path] <- Regex.scan(~r/<code>((?:apps|tools|scripts|config|docs)\/[^<\s]+?)<\/code>/,
                               CommunityDocs.page(slug).html, capture: :all_but_first) do
        assert File.exists?(Path.join(repo, path)), "#{slug} names #{path}, which does not exist"
      end
    end

    test "the Community home and the Workshop index link to it", %{conn: conn} do
      home = conn |> get("/community") |> html_response(200)
      assert home =~ ~s(href="/community/docs/architecture")
      assert home =~ ~s(href="/community/docs/why-elixir")
      assert home =~ ~s(href="/community/docs/glossary")

      index = conn |> get("/community/docs") |> html_response(200)
      assert index =~ ~s(id="how-bezgelor-works")
      assert index =~ ~s(id="how-close-to-wildstar")
      assert index =~ ~s(id="how-we-test")
      # the series is one card listing its parts
      assert index =~ ~s(class="workshop-series")
      for slug <- @series, do: assert(index =~ ~s(href="/community/docs/#{slug}"))
    end

    test "on the Community home, GitHub comes after the help and Workshop sections", %{conn: conn} do
      home = conn |> get("/community") |> html_response(200)
      {help, _} = :binary.match(home, ~s(href="/help" class="card-gaming))
      {docs, _} = :binary.match(home, ~s(href="/community/docs" class="card-gaming))
      {github, _} = :binary.match(home, ~s(<h2 class="text-2xl font-bold text-white mb-2">GitHub</h2>))
      assert help < github
      assert docs < github
    end
  end

  describe "diagrams" do
    test "every diagram passes the SVG check and is shown on a page", %{conn: _conn} do
      files = Path.wildcard(Path.join(@diagram_root, "**/diagrams/*.svg"))
      assert length(files) >= 10

      html = Enum.map_join(CommunityDocs.pages(), & &1.html)

      for f <- files do
        svg = Markdown.check_svg!(File.read!(f), f)
        [_, id] = Regex.run(~r/<title id="([^"]+)"/, svg)
        assert html =~ ~s(<title id="#{id}">), "#{Path.basename(f)} is not used on any page"
      end
    end

    test "are inlined as accessible SVG, inside a scroll box, not as images", %{conn: conn} do
      html = conn |> get("/community/docs/architecture") |> html_response(200)
      assert html =~ ~s(<figure class="doc-diagram"><div class="doc-diagram-scroll" tabindex="0" role="region")
      assert html =~ ~r/<svg [^>]*role="img" aria-labelledby="ov-title ov-desc"/
      assert html =~ ~s(<title id="ov-title">Bezgelor at a glance</title>)
      assert html =~ ~s(<desc id="ov-desc">)
      # text is text: the labels are in the page, not baked into a picture
      assert html =~ ">bezgelor_world · port 24000</text>"
      refute html =~ ~r/<img[^>]+\.svg/
      refute html =~ "doc-diagram-slot"
    end

    test "ids are unique on every page", %{conn: conn} do
      for slug <- @series ++ ["why-elixir", "glossary"] do
        html = conn |> get("/community/docs/#{slug}") |> html_response(200)
        ids = for [_, id] <- Regex.scan(~r/\bid="([^"]+)"/, html), do: id
        assert ids -- Enum.uniq(ids) == [], "#{slug} repeats ids: #{inspect(Enum.uniq(ids -- Enum.uniq(ids)))}"
      end
    end
  end

  describe "the SVG check" do
    @ok ~s(<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 10 10" role="img" aria-labelledby="t d"><title id="t">T</title><desc id="d">D</desc><rect x="0" y="0" width="10" height="10" fill="#000"/></svg>)

    test "accepts a plain diagram and drops its XML declaration and comments" do
      out = Markdown.check_svg!(~s(<?xml version="1.0"?>\n<!-- made by hand -->\n) <> @ok, "x.svg")
      assert String.starts_with?(out, "<svg")
      refute out =~ "made by hand"
    end

    test "refuses scripts, styles, event handlers, links, foreign content and entities" do
      bad = [
        String.replace(@ok, "</svg>", "<script>alert(1)</script></svg>"),
        String.replace(@ok, "</svg>", "<style>*{}</style></svg>"),
        String.replace(@ok, ~s|<rect |, ~s|<rect onclick="x()" |),
        String.replace(@ok, ~s|<rect |, ~s|<rect href="https://e.com" |),
        String.replace(@ok, ~s|<rect |, ~s|<rect style="fill:red" |),
        String.replace(@ok, ~s|fill="#000"|, ~s|fill="url(https://e.com/x)"|),
        String.replace(@ok, "</svg>", "<foreignObject/></svg>"),
        String.replace(@ok, "</svg>", "<image/></svg>"),
        ~s|<!DOCTYPE svg [<!ENTITY x "y">]>| <> @ok,
        String.replace(@ok, ">T<", ">&x;<"),
        String.replace(@ok, ~s|<rect |, ~s|<rect onload='x()' |)
      ]

      for svg <- bad do
        assert_raise ArgumentError, fn -> Markdown.check_svg!(svg, "bad.svg") end
      end
    end

    test "refuses a diagram without role, title or description" do
      assert_raise ArgumentError, fn -> Markdown.check_svg!(String.replace(@ok, ~s( role="img"), ""), "x.svg") end
      assert_raise ArgumentError, fn -> Markdown.check_svg!(String.replace(@ok, ~s(<desc id="d">D</desc>), ""), "x.svg") end
    end

    test "an SVG outside a diagrams folder stays an ordinary, sanitised image" do
      path = Path.join(System.tmp_dir!(), "md_#{System.unique_integer([:positive])}.md")
      File.write!(path, "![a picture](picture.svg)\n")
      on_exit(fn -> File.rm(path) end)
      html = Markdown.render(path, "", [])
      assert html =~ ~s(<img src="picture.svg" alt="a picture")
      refute html =~ "doc-diagram"
    end
  end

  describe "page header" do
    test "document pages have a breadcrumb instead of the old back link", %{conn: conn} do
      for path <- ["/community/docs/fidelity-map", "/community/docs/test-reports",
                   "/community/docs/reports/" <> hd(CommunityDocs.reports()).slug, "/help/dying"] do
        html = conn |> get(path) |> html_response(200)
        refute html =~ "All community documents", path
        refute html =~ "All help pages", path
        assert html =~ ~s(<nav aria-label="Breadcrumb" class="doc-breadcrumb">), path
        assert html =~ ~s(class="hero-gaming hero-sub gaming-bg-hero doc-hero"), path
        # one h1: the page header's
        assert length(Regex.scan(~r/<h1\b/, html)) == 1, path
      end
    end
  end

  describe "the Community menu" do
    test "is a disclosure in the desktop and mobile navigation, on every public page", %{conn: conn} do
      for path <- ~w(/ /features /community /community/docs /community/docs/glossary /help /download) do
        html = conn |> get(path) |> html_response(200)
        assert html =~ ~s(<details class="nav-dropdown" data-nav-dropdown>), path
        assert html =~ ~s(<summary class="navbar-gaming-link nav-dropdown-toggle">), path
        assert html =~ ~s(<details class="mobile-nav-group" data-nav-dropdown>), path
      end
    end

    test "lists the community home, the help and the Workshop pages by group, and every link works", %{conn: conn} do
      html = conn |> get("/") |> html_response(200)
      [_, panel] = Regex.run(~r/<div class="nav-dropdown-panel">(.*?)<\/details>/s, html)

      for {title, links} <- CommunityDocs.nav() do
        assert panel =~ ~s(<p class="nav-dropdown-heading">#{Phoenix.HTML.html_escape(title) |> Phoenix.HTML.safe_to_string()}</p>)

        for {label, href} <- links do
          assert panel =~ ~s(href="#{href}"), label
          assert conn |> get(href) |> response(200), href
        end
      end

      hrefs = for {_, links} <- CommunityDocs.nav(), {_, href} <- links, do: href
      assert "/community" in hrefs
      assert "/help" in hrefs
      assert "/community/docs/architecture" in hrefs
      assert "/community/docs/test-reports" in hrefs

      # every Workshop page with a menu label is in it
      for page <- CommunityDocs.pages(), page.nav, do: assert("/community/docs/#{page.slug}" in hrefs)
    end
  end
end
