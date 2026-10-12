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
        rel == "wildstar-delta.md" ->
          "/community/docs/wildstar-delta" <> frag

        rel == "instance-testing.md" ->
          "/community/docs/instance-testing" <> frag

        rel == "on-fidelity.md" ->
          "/community/docs/on-fidelity" <> frag

        rel == "ground-truth.md" ->
          "/community/docs/ground-truth" <> frag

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

  @doc false
  def render(file, base, slugs) do
    {_status, ast, _messages} = file |> File.read!() |> Earmark.Parser.as_ast(gfm: true)
    ast |> walk(base, slugs) |> Earmark.Transform.transform()
  end

  defp walk(nodes, base, slugs) when is_list(nodes), do: Enum.map(nodes, &walk(&1, base, slugs))

  defp walk({"a", attrs, children, meta}, base, slugs) do
    attrs =
      Enum.map(attrs, fn
        {"href", h} -> {"href", rewrite_href(h, base, slugs)}
        other -> other
      end)

    {"a", attrs, walk(children, base, slugs), meta}
  end

  defp walk({tag, attrs, children, meta}, base, slugs),
    do: {tag, attrs, walk(children, base, slugs), meta}

  defp walk(text, _base, _slugs) when is_binary(text), do: text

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
