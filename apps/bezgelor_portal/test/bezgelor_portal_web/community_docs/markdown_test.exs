defmodule BezgelorPortalWeb.CommunityDocs.MarkdownTest do
  use ExUnit.Case, async: true

  alias BezgelorPortalWeb.CommunityDocs.Markdown

  defp render(md) do
    path = Path.join(System.tmp_dir!(), "md_#{System.unique_integer([:positive])}.md")
    File.write!(path, md)
    on_exit(fn -> File.rm(path) end)
    Markdown.render(path, "", [])
  end

  test "attribute values cannot break out (EEF-CVE-2026-48591)" do
    html = render(~s|[a](http://x" onmouseover="alert(1))\n\n![i](x" onerror="alert(2))|)
    refute html =~ ~r/"\s*onmouseover=/
    refute html =~ ~r/"\s*onerror=/
  end

  test "raw HTML is stripped to text, scripts dropped" do
    html = render(~s|<div onclick="evil()">hi</div>\n\n<script>alert(3)</script>|)
    refute html =~ "onclick"
    refute html =~ "<script"
    refute html =~ "<div"
    assert html =~ "hi"
  end

  test "unsafe URL schemes become inert" do
    refute render("[j](javascript:alert(4))") =~ "javascript"
    refute render("[j](JaVaScRiPt:alert(4))") =~ ~r/javascript/i
  end

  test "ordinary Markdown still renders, query strings intact" do
    html =
      render(
        "# T\n\n[x](https://e.com/?a=1&b=2)\n\n```elixir\nx\n```\n\n| a |\n|:-:|\n| b |\n\n3. one\n"
      )

    assert html =~ ~s(<h1 id="t">)
    assert html =~ ~s|href="https://e.com/?a=1&amp;b=2"|
    refute html =~ "&amp;amp;"
    assert html =~ ~s|class="elixir"|
    assert html =~ "text-align: center"
    assert html =~ ~s|start="3"|
  end

  describe "heading anchors" do
    test "h1 to h4 get GitHub-style ids" do
      html =
        render("""
        # Title
        ## 1. Zone tests with the client's own parser
        ### The `Foo` thing (v2): what & why?
        #### Über-Größe_x
        ##### Not an anchor
        """)

      assert html =~ ~s(<h1 id="title">)
      assert html =~ ~s(<h2 id="1-zone-tests-with-the-clients-own-parser">)
      assert html =~ ~s(<h3 id="the-foo-thing-v2-what--why">)
      assert html =~ ~s(<h4 id="über-größe_x">)
      refute html =~ ~r/<h5 id=/
    end

    test "repeated headings get -1, -2 like GitHub" do
      html = render("## Results\n\ntext\n\n## Results\n\n## Results\n")
      assert html =~ ~s(<h2 id="results">)
      assert html =~ ~s(<h2 id="results-1">)
      assert html =~ ~s(<h2 id="results-2">)
    end

    test "heading_slug matches the GitHub examples" do
      assert Markdown.heading_slug("Creature default properties (max health)") ==
               "creature-default-properties-max-health"

      assert Markdown.heading_slug("Quest objective types") == "quest-objective-types"
      assert Markdown.heading_slug("Path missions") == "path-missions"
    end

    test "a heading id cannot carry markup" do
      html = render(~s|## <script>alert(1)</script> "quoted" & more|)
      refute html =~ "<script"
      assert html =~ ~r/<h2 id="[a-z0-9\-_]*">/
    end
  end

  describe "square brackets" do
    test "an escaped client string like [M][TELEGRAPH](at) stays text, not a link" do
      html = render(~S|Spell4 66259 "\[M\]\[TELEGRAPH\](at) Humanoid 2H Hammer"|)
      assert html =~ "[M][TELEGRAPH](at)"
      refute html =~ "<a "
    end

    test "inside a code span a bracket is shown as it is" do
      html = render("`[TELEGRAPH]`")
      assert html =~ "<code"
      assert html =~ "[TELEGRAPH]"
    end
  end
end
