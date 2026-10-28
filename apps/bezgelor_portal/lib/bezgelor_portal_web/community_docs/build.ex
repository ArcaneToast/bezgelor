defmodule BezgelorPortalWeb.CommunityDocs.Build do
  @moduledoc false
  # Renders docs/community into `priv/community_docs/` (run by the `community_docs` Mix compiler,
  # `Mix.Tasks.Compile.CommunityDocs`, after the Elixir compiler). One file at a time, so the peak
  # memory is that of the largest page, and only the files that changed (or all of them, when the
  # renderer, the allowlist, the set of reports or a diagram changed) are rendered again.
  #
  # Output (read at runtime by BezgelorPortalWeb.CommunityDocs):
  #
  #   pages/<slug>.html      a page of the allowlist (Pages)
  #   reports/<slug>.html    a test report (test-reports/*.md except README.md)
  #   reports-index.html     test-reports/README.md
  #   roadmap-state.json     docs/community/roadmap-state.json, as it is
  #   index.etf              %{titles: %{slug => title}, reports: [%{slug, title, group}]}
  #   stamps.etf             %{output path => stamp} of what each file was rendered from

  alias BezgelorPortalWeb.CommunityDocs.Markdown
  alias BezgelorPortalWeb.CommunityDocs.Pages

  # Where the build tree and this checkout are, at the time of the build (not at runtime).
  @root Path.expand("../../../../../docs/community", __DIR__)
  @out Path.expand("../../../priv/community_docs", __DIR__)

  @doc "The source root (docs/community of the checkout) and the output directory (the app's priv)."
  def default_root, do: @root
  def default_out, do: @out

  @doc """
  Brings `out` up to date with `root`. Returns `%{rendered: n, kept: n, removed: n}`.
  """
  def build(root \\ @root, out \\ @out) do
    File.mkdir_p!(Path.join(out, "pages"))
    File.mkdir_p!(Path.join(out, "reports"))

    report_files = report_files(root)
    slugs = Enum.map(report_files, &Path.basename(&1, ".md"))
    index_file = Path.join(root, "test-reports/README.md")
    env = env_stamp(root, slugs)
    old = read_stamps(out)

    jobs =
      for page <- Pages.all() do
        base = page.file |> Path.dirname() |> String.replace_prefix(".", "")
        {"pages/#{page.slug}.html", Path.join(root, page.file), base}
      end ++
        for(f <- report_files, do: {"reports/#{Path.basename(f, ".md")}.html", f, "test-reports"}) ++
        [{"reports-index.html", index_file, "test-reports"}]

    {stamps, rendered} =
      Enum.reduce(jobs, {%{}, 0}, fn {rel, src, base}, {stamps, n} ->
        stamp = {env, file_digest(src)}
        stamps = Map.put(stamps, rel, stamp)

        if old[rel] == stamp and File.regular?(Path.join(out, rel)) do
          {stamps, n}
        else
          write_if_changed(Path.join(out, rel), Markdown.render(src, base, slugs))
          {stamps, n + 1}
        end
      end)

    write_if_changed(
      Path.join(out, "roadmap-state.json"),
      File.read!(Path.join(root, "roadmap-state.json"))
    )

    index = %{
      titles: Map.new(Pages.all(), &{&1.slug, Markdown.title(Path.join(root, &1.file))}),
      reports:
        for f <- report_files do
          slug = Path.basename(f, ".md")
          %{slug: slug, title: Markdown.title(f), group: Markdown.group(slug)}
        end
    }

    write_if_changed(Path.join(out, "index.etf"), :erlang.term_to_binary(index))

    removed = remove_stale(out, Map.keys(stamps))
    write_if_changed(Path.join(out, "stamps.etf"), :erlang.term_to_binary(stamps))

    %{rendered: rendered, kept: length(jobs) - rendered, removed: removed}
  end

  @doc "The test reports of a source root: `*.md` directly in test-reports/, not README.md, sorted."
  def report_files(root) do
    root
    |> Path.join("test-reports/*.md")
    |> Path.wildcard()
    |> Enum.reject(&(Path.basename(&1) == "README.md"))
    |> Enum.sort()
  end

  # Everything that makes every file render differently: the renderer, the allowlist, the report
  # slugs (link rewriting) and the diagrams (inlined into the pages that show them).
  defp env_stamp(root, slugs) do
    diagrams =
      root
      |> Path.join("**/diagrams/*.svg")
      |> Path.wildcard()
      |> Enum.sort()
      |> Enum.map(&{&1, file_digest(&1)})

    :erlang.md5(
      :erlang.term_to_binary({
        Markdown.module_info(:md5),
        Pages.module_info(:md5),
        slugs,
        diagrams
      })
    )
  end

  defp file_digest(path), do: path |> File.read!() |> :erlang.md5()

  defp read_stamps(out) do
    with {:ok, bin} <- File.read(Path.join(out, "stamps.etf")),
         %{} = stamps <- :erlang.binary_to_term(bin) do
      stamps
    else
      _ -> %{}
    end
  end

  # An unchanged file keeps its mtime: the site's cache is keyed on it.
  defp write_if_changed(path, content) do
    if File.read(path) != {:ok, content}, do: File.write!(path, content)
  end

  defp remove_stale(out, keep) do
    keep = MapSet.new(keep)

    for dir <- ["pages", "reports"],
        f <- File.ls!(Path.join(out, dir)),
        not MapSet.member?(keep, dir <> "/" <> f),
        reduce: 0 do
      n ->
        File.rm!(Path.join([out, dir, f]))
        n + 1
    end
  end
end
