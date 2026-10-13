defmodule BezgelorPortalWeb.PlayerDocs do
  @moduledoc """
  The public Help pages (`/help`): the player guides in `docs/players`,
  rendered to HTML at compile time like the Workshop's community documents
  (`BezgelorPortalWeb.CommunityDocs`), with the same sanitising Markdown
  renderer and heading anchors.

  Only the files listed in `@pages` are read. Add a guide by writing
  `docs/players/<slug>.md` and listing it here with a one-line summary for its
  card; every file is an `@external_resource`, so an edit recompiles this module.
  """

  alias BezgelorPortalWeb.CommunityDocs.Markdown

  @root Path.expand("../../../../docs/players", __DIR__)

  # slug, file below docs/players, summary for the index card
  @pages [
    {"reporting-bugs", "reporting-bugs.md",
     "How to report a bug from inside the game with !bug or the Report a Bug window, what happens to your report and what it includes."}
  ]

  for {_, file, _} <- @pages do
    @external_resource Path.join(@root, file)
  end

  @pages_data (for {slug, file, summary} <- @pages do
                 path = Path.join(@root, file)

                 %{
                   slug: slug,
                   title: Markdown.title(path),
                   summary: summary,
                   html: Markdown.render(path, "../players", [])
                 }
               end)

  @doc "The guides: slug, title, summary and HTML."
  def pages, do: @pages_data

  @doc "A guide by slug, or nil."
  def page(slug), do: Enum.find(@pages_data, &(&1.slug == slug))
end
