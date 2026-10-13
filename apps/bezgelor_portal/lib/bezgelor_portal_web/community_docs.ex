defmodule BezgelorPortalWeb.CommunityDocs do
  @moduledoc """
  The public community documents: an allowlist of `docs/community` pages and
  the Markdown reports in `docs/community/test-reports/`, rendered to HTML at
  compile time (Earmark). The site needs no access to the repository at
  runtime; every file is an `@external_resource`, and adding or removing a
  report triggers a recompile (`__mix_recompile__?/0`).

  Only these files are ever read: the pages in `@pages` and the `*.md` files
  directly inside `test-reports/` (not `README.md`, which is the index text).
  Links between them are rewritten to the site's routes; every other relative
  link points at the file in the GitHub repository.
  """

  alias BezgelorPortalWeb.CommunityDocs.Markdown

  @root Path.expand("../../../../docs/community", __DIR__)

  # slug, file below docs/community, summary for the index card
  @pages [
    {"fidelity-map", "fidelity-map.md",
     "Every game system and zone rated on one scale (playable, faithful, checked against retail), with the evidence and what it takes to go further."},
    {"instance-testing", "instance-testing.md",
     "How instances and bosses are built, tested headless, tuned and compared with retail, and the results for every boss."},
    {"wildstar-delta", "wildstar-delta.md",
     "Where Bezgelor differs from retail WildStar, and how sure we are of each piece of data."},
    {"on-fidelity", "on-fidelity.md",
     "Our view of a community essay on AI and MMO emulation, where it applies to us, and what we are doing about fidelity."},
    {"ground-truth", "ground-truth.md",
     "What still exists of how retail WildStar behaved, what each source can settle, and how to help with footage, memory or a citation."},
    {"semantic-registry", "semantic-registry.md",
     "What each quest objective type and prerequisite field means, how sure we are, and how much of the real data our code handles without special cases."},
    {"ground-truth-reconciliation", "ground-truth-reconciliation.md",
     "Our creature, vendor, drop and quest data compared with the facts harvested from archived retail sources: confirmed, contradicted, filled."}
  ]

  @report_files @root
                |> Path.join("test-reports/*.md")
                |> Path.wildcard()
                |> Enum.reject(&(Path.basename(&1) == "README.md"))
                |> Enum.sort()
  @index_file Path.join(@root, "test-reports/README.md")
  @report_slugs Enum.map(@report_files, &Path.basename(&1, ".md"))

  for f <-
        [@index_file | @report_files] ++ Enum.map(@pages, fn {_, f, _} -> Path.join(@root, f) end) do
    @external_resource f
  end

  @hash :erlang.md5(:erlang.term_to_binary(@report_slugs))

  @doc false
  def __mix_recompile__? do
    now =
      @root
      |> Path.join("test-reports/*.md")
      |> Path.wildcard()
      |> Enum.reject(&(Path.basename(&1) == "README.md"))
      |> Enum.sort()
      |> Enum.map(&Path.basename(&1, ".md"))

    :erlang.md5(:erlang.term_to_binary(now)) != @hash
  end

  @pages_data (for {slug, file, summary} <- @pages do
                 path = Path.join(@root, file)

                 %{
                   slug: slug,
                   title: Markdown.title(path),
                   summary: summary,
                   html: Markdown.render(path, "", @report_slugs)
                 }
               end)

  @reports_data (for f <- @report_files do
                   slug = Path.basename(f, ".md")

                   %{
                     slug: slug,
                     title: Markdown.title(f),
                     group: Markdown.group(slug),
                     html: Markdown.render(f, "test-reports", @report_slugs)
                   }
                 end)

  @index_html Markdown.render(@index_file, "test-reports", @report_slugs)

  @doc "The allowlisted pages: slug, title, summary and HTML."
  def pages, do: @pages_data

  @doc "A page by slug, or nil."
  def page(slug), do: Enum.find(@pages_data, &(&1.slug == slug))

  @doc "The test reports (without HTML)."
  def reports, do: Enum.map(@reports_data, &Map.delete(&1, :html))

  @doc "A test report by slug, or nil."
  def report(slug), do: Enum.find(@reports_data, &(&1.slug == slug))

  @developer_marker ~s(<h2 id="for-developers">)

  @doc "The public introduction of test-reports/README.md (everything before \"For developers\")."
  def reports_intro, do: @index_html |> String.split(@developer_marker, parts: 2) |> hd()

  @doc "The developer part of test-reports/README.md (formats and commands), or an empty string."
  def reports_developer_notes do
    case String.split(@index_html, @developer_marker, parts: 2) do
      [_, rest] -> @developer_marker <> rest
      _ -> ""
    end
  end
end
