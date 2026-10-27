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

  alias BezgelorPortalWeb.CommunityDocs.Pages

  @root Path.expand("../../../../docs/community", __DIR__)

  # The allowlist (slug, file, group, summary, menu label): CommunityDocs.Pages.
  @pages Pages.all()

  @report_files @root
                |> Path.join("test-reports/*.md")
                |> Path.wildcard()
                |> Enum.reject(&(Path.basename(&1) == "README.md"))
                |> Enum.sort()
  @index_file Path.join(@root, "test-reports/README.md")
  @report_slugs Enum.map(@report_files, &Path.basename(&1, ".md"))

  @diagram_files @root |> Path.join("**/diagrams/*.svg") |> Path.wildcard() |> Enum.sort()

  for f <-
        [@index_file | @report_files] ++
          Enum.map(@pages, &Path.join(@root, &1.file)) ++ @diagram_files do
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

  @pages_data (for page <- @pages do
                 path = Path.join(@root, page.file)
                 base = page.file |> Path.dirname() |> String.replace_prefix(".", "")

                 page
                 |> Map.put_new(:series, nil)
                 |> Map.put_new(:nav, nil)
                 |> Map.merge(%{
                   title: Markdown.title(path),
                   html: Markdown.render(path, base, @report_slugs)
                 })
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

  @doc "The allowlisted pages: slug, title, summary, group, series, menu label and HTML."
  def pages, do: @pages_data

  @doc "A page by slug, or nil."
  def page(slug), do: Enum.find(@pages_data, &(&1.slug == slug))

  @group_titles Map.new(Pages.groups())

  @doc "The pages by group, in display order: `[{title, pages}]` (pages without HTML)."
  def groups do
    for {key, title} <- Pages.groups() do
      {title, for(p <- @pages_data, p.group == key, do: Map.delete(p, :html))}
    end
  end

  @doc "The title of a page's group (\"How Bezgelor works\", ...)."
  def group_title(%{group: group}), do: Map.fetch!(@group_titles, group)

  @doc "The anchor of a group's section on the Workshop index."
  def group_anchor(title), do: Markdown.heading_slug(title)

  @doc "The path of a page's group on the Workshop index (`/community/docs#how-bezgelor-works`)."
  def group_path(page), do: "/community/docs#" <> group_anchor(group_title(page))

  @doc """
  The pages of the series a page belongs to, in order, with the page's place
  and its neighbours: `%{pages: [...], index: i, prev: page | nil, next: page | nil}`
  (pages without HTML), or `nil` for a page outside a series.
  """
  def series(%{series: nil}), do: nil

  def series(%{series: series, slug: slug}) do
    pages = for p <- @pages_data, p.series == series, do: Map.delete(p, :html)
    i = Enum.find_index(pages, &(&1.slug == slug))

    %{
      pages: pages,
      index: i,
      prev: if(i > 0, do: Enum.at(pages, i - 1)),
      next: Enum.at(pages, i + 1)
    }
  end

  @doc """
  The Community menu of the top navigation: `[{group title, [{label, path}]}]`.
  The pages with a menu label, by group, then the test reports; the first group
  is the community home and the player help. The Workshop index itself is not
  in the menu: the groups link every page, and the index stays reachable from
  the Community home, the page breadcrumbs and its URL.
  """
  def nav do
    pages =
      for {key, title} <- Pages.groups(), key != :community do
        links =
          for p <- @pages_data, p.group == key, p.nav, do: {p.nav, "/community/docs/" <> p.slug}

        links =
          if key == :testing,
            do: links ++ [{"Test reports", "/community/docs/test-reports"}],
            else: links

        {title, links}
      end

    community_links =
      for p <- @pages_data,
          p.group == :community,
          p.nav,
          do: {p.nav, "/community/docs/" <> p.slug}

    [
      {"Community",
       [{"Community home", "/community"}, {"Help for players", "/help"}] ++ community_links}
    ] ++
      pages
  end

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

  # The Roadmap page: its data is generated from docs/community/roadmap.json and the test evidence by
  # tools/community/roadmap.py (checked by the docs controller test); the prose is roadmap.md.
  @roadmap_file Path.join(@root, "roadmap-state.json")
  @external_resource @roadmap_file
  @roadmap_state @roadmap_file |> File.read!() |> Jason.decode!(keys: :atoms)

  @doc "The Roadmap page's generated state (docs/community/roadmap-state.json)."
  def roadmap, do: @roadmap_state

  @roadmap_split ~s(<h2 id="how-we-test">)

  @doc """
  The Roadmap page's prose, split around the interactive timeline: `{intro, rest}`. The timeline sits
  before the "How we test" heading, so the intro is everything above it.
  """
  def roadmap_parts do
    case String.split(page("roadmap").html, @roadmap_split, parts: 2) do
      [intro, rest] -> {intro, @roadmap_split <> rest}
      [intro] -> {intro, ""}
    end
  end
end
