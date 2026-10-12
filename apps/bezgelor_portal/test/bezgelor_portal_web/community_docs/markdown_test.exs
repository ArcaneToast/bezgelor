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

    assert html =~ "<h1>"
    assert html =~ ~s|href="https://e.com/?a=1&amp;b=2"|
    refute html =~ "&amp;amp;"
    assert html =~ ~s|class="elixir"|
    assert html =~ "text-align: center"
    assert html =~ ~s|start="3"|
  end
end
