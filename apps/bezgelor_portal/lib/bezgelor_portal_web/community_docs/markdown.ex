defmodule BezgelorPortalWeb.CommunityDocs.Markdown do
  @moduledoc false
  # Compile-time helpers of BezgelorPortalWeb.CommunityDocs (Markdown to HTML,
  # link rewriting, titles). A separate module so that it is compiled before
  # CommunityDocs uses it in module attributes.

  @github "https://github.com/jrimmer/bezgelor/blob/main"

  @doc false
  def rewrite_href(href, base, slugs) do
    uri = URI.parse(href)

    if uri.scheme != nil or uri.host != nil or String.starts_with?(href, "#") do
      href
    else
      abs = Path.expand(uri.path || "", Path.join("/docs/community", base))
      rel = String.replace_prefix(abs, "/docs/community/", "") |> String.trim_trailing("/")
      frag = if uri.fragment, do: "#" <> uri.fragment, else: ""

      cond do
        String.starts_with?(abs, "/docs/players/") and String.ends_with?(abs, ".md") ->
          "/help/" <> Path.basename(abs, ".md") <> frag

        rel == "wildstar-delta.md" ->
          "/community/docs/wildstar-delta" <> frag

        rel == "instance-testing.md" ->
          "/community/docs/instance-testing" <> frag

        rel == "on-fidelity.md" ->
          "/community/docs/on-fidelity" <> frag

        rel == "ground-truth.md" ->
          "/community/docs/ground-truth" <> frag

        rel == "semantic-registry.md" ->
          "/community/docs/semantic-registry" <> frag

        rel == "fidelity-map.md" ->
          "/community/docs/fidelity-map" <> frag

        rel == "ground-truth-reconciliation.md" ->
          "/community/docs/ground-truth-reconciliation" <> frag

        rel in ["test-reports", "test-reports/README.md"] ->
          "/community/docs/test-reports" <> frag

        String.starts_with?(rel, "test-reports/") and String.ends_with?(rel, ".md") and
            Path.basename(rel, ".md") in slugs ->
          "/community/docs/reports/" <> Path.basename(rel, ".md") <> frag

        true ->
          @github <> abs <> frag
      end
    end
  end

  # Earmark 1.4.49 has an unfixed advisory (EEF-CVE-2026-48591: attribute values
  # are written without escaping) and passes raw HTML through. The input is
  # trusted (allowlisted files of this repository), but the output is sanitised
  # anyway: tags and attributes are allowlisted, URLs are restricted to safe
  # schemes and every attribute value is escaped here, before Earmark writes it.
  # See docs/security/dependency-advisories.md.
  @allowed_tags ~w(p br hr h1 h2 h3 h4 h5 h6 ul ol li blockquote pre code em strong del
                   a img table thead tbody tfoot tr th td)
  @drop_with_children ~w(script style iframe object embed form input textarea button)
  @safe_schemes ["http", "https", "mailto"]

  @doc false
  def render(file, base, slugs) do
    {_status, ast, _messages} = file |> File.read!() |> Earmark.Parser.as_ast(gfm: true)

    ast
    |> walk(base, slugs)
    |> List.flatten()
    |> add_heading_ids()
    |> Earmark.Transform.transform()
  end

  # Headings h1 to h4 get an id, made the way GitHub makes it, so that the
  # `#anchor` links written for the GitHub view of these files work here too.
  # A repeated heading gets `-1`, `-2`, ... as on GitHub.
  defp add_heading_ids(nodes) do
    {nodes, _seen} =
      Enum.map_reduce(nodes, %{}, fn
        {tag, attrs, children, meta}, seen when tag in ~w(h1 h2 h3 h4) ->
          base = children |> node_text() |> heading_slug()
          n = Map.get(seen, base, 0)
          id = if n == 0, do: base, else: "#{base}-#{n}"
          {{tag, [{"id", id} | attrs], children, meta}, Map.put(seen, base, n + 1)}

        node, seen ->
          {node, seen}
      end)

    nodes
  end

  defp node_text(nodes) when is_list(nodes), do: nodes |> Enum.map(&node_text/1) |> Enum.join()
  defp node_text({_tag, _attrs, children, _meta}), do: node_text(children)
  defp node_text(text) when is_binary(text), do: text
  defp node_text(_), do: ""

  @doc """
  GitHub's heading anchor: lower case, everything but letters, digits, spaces,
  hyphens and underscores removed, spaces turned into hyphens.
  """
  @spec heading_slug(String.t()) :: String.t()
  def heading_slug(text) do
    text
    |> String.downcase()
    |> String.replace(~r/[^\p{L}\p{N}\p{M}_\- ]/u, "")
    |> String.replace(" ", "-")
  end

  defp walk(nodes, base, slugs) when is_list(nodes), do: Enum.map(nodes, &walk(&1, base, slugs))

  defp walk({tag, _attrs, _children, _meta}, _base, _slugs) when tag in @drop_with_children,
    do: []

  # HTML comments (the generators' "do not edit" notes and begin/end markers) are for
  # the files' editors, not readers.
  defp walk({:comment, _attrs, _children, _meta}, _base, _slugs), do: []

  defp walk({tag, attrs, children, meta}, base, slugs) do
    children = walk(children, base, slugs)

    if tag in @allowed_tags do
      attrs =
        attrs
        |> Enum.map(fn {k, v} -> clean_attr(tag, k, to_string(v), base, slugs) end)
        |> Enum.reject(&is_nil/1)

      {tag, attrs, children, meta}
    else
      # Unknown (raw HTML) element: keep its text, drop the element and attributes.
      children
    end
  end

  defp walk(text, _base, _slugs) when is_binary(text), do: text
  defp walk(_other, _base, _slugs), do: []

  defp clean_attr("a", "href", v, base, slugs), do: url_attr("href", rewrite_href(v, base, slugs))
  defp clean_attr("a", "title", v, _, _), do: {"title", escape(v)}
  defp clean_attr("img", "src", v, _, _), do: url_attr("src", v)
  defp clean_attr("img", "alt", v, _, _), do: {"alt", escape(v)}
  defp clean_attr("img", "title", v, _, _), do: {"title", escape(v)}
  defp clean_attr("ol", "start", v, _, _), do: if(v =~ ~r/\A\d{1,6}\z/, do: {"start", v})
  defp clean_attr("code", "class", v, _, _), do: if(v =~ ~r/\A[\w\- ]{1,64}\z/, do: {"class", v})

  defp clean_attr(t, "style", v, _, _) when t in ["th", "td"],
    do: if(v =~ ~r/\Atext-align: (left|right|center);?\z/, do: {"style", v})

  defp clean_attr(_tag, _name, _value, _base, _slugs), do: nil

  # Relative URLs and http(s)/mailto only; anything else (javascript:, data:, ...)
  # becomes an inert fragment.
  defp url_attr(name, url) do
    scheme = URI.parse(url).scheme

    if scheme == nil or String.downcase(scheme) in @safe_schemes,
      do: {name, escape(url)},
      else: {name, "#"}
  end

  defp escape(v) do
    v
    |> String.replace("&", "&amp;")
    |> String.replace("\"", "&quot;")
    |> String.replace("'", "&#39;")
    |> String.replace("<", "&lt;")
    |> String.replace(">", "&gt;")
  end

  @doc false
  def title(file) do
    file
    |> File.stream!()
    |> Enum.find_value(fn
      "# " <> t -> String.trim(t)
      _ -> nil
    end) || Path.basename(file, ".md")
  end

  @doc false
  def group(slug) do
    cond do
      String.contains?(slug, "-sim-") -> "Encounter simulator"
      String.starts_with?(slug, "day-one") -> "Day one (levelling)"
      String.starts_with?(slug, "combat-audit") -> "Combat audit"
      String.starts_with?(slug, "quest-audit") -> "Quest audit"
      String.starts_with?(slug, "soak") -> "Soak and load"
      String.starts_with?(slug, "zone-tick") -> "Zone tick"
      true -> "Other"
    end
  end
end
