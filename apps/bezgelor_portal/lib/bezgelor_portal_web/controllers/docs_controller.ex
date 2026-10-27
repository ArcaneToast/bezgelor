defmodule BezgelorPortalWeb.DocsController do
  @moduledoc """
  Public, read-only community documents (`/community/docs`): pages rendered
  at compile time from an allowlist of files in `docs/community`
  (`BezgelorPortalWeb.CommunityDocs`).
  """
  use BezgelorPortalWeb, :controller

  alias BezgelorPortalWeb.CommunityDocs

  def index(conn, _params) do
    conn
    |> assign(:page_title, "Workshop")
    |> assign(
      :meta_description,
      "How Bezgelor is built and tested: the fidelity map, instance results, where we differ from WildStar and every published test report."
    )
    |> render(:index,
      current_account: conn.assigns[:current_account],
      groups: CommunityDocs.groups()
    )
  end

  def show(conn, %{"slug" => "test-reports"}) do
    groups =
      CommunityDocs.reports()
      |> Enum.group_by(& &1.group)
      |> Enum.sort_by(fn {g, _} -> g end)
      |> Enum.map(fn {g, rs} -> {g, Enum.sort_by(rs, & &1.slug, :desc)} end)

    conn
    |> assign(:page_title, "Test reports · Workshop")
    |> assign(
      :meta_description,
      "Published, reproducible test runs of Bezgelor: levelling, combat and quest audits, soak tests and the encounter simulator."
    )
    |> render(:reports,
      current_account: conn.assigns[:current_account],
      intro: CommunityDocs.reports_intro(),
      developer_notes: CommunityDocs.reports_developer_notes(),
      groups: groups
    )
  end

  def show(conn, %{"slug" => "roadmap"}) do
    page = CommunityDocs.page("roadmap")
    {intro, rest} = CommunityDocs.roadmap_parts()

    conn
    |> assign(:page_title, "Roadmap · Workshop")
    |> assign(:meta_description, page.summary)
    |> render(:roadmap,
      current_account: conn.assigns[:current_account],
      page: page,
      trail: [
        {"Workshop", ~p"/community/docs"},
        {CommunityDocs.group_title(page), CommunityDocs.group_path(page)}
      ],
      intro: intro,
      rest: rest,
      roadmap: CommunityDocs.roadmap(),
      poster_png: poster_png_url()
    )
  end

  def show(conn, %{"slug" => slug}) do
    case CommunityDocs.page(slug) do
      nil ->
        not_found(conn)

      page ->
        trail = [
          {"Workshop", ~p"/community/docs"},
          {CommunityDocs.group_title(page), CommunityDocs.group_path(page)}
        ]

        show_page(conn, page, "Workshop", trail, CommunityDocs.series(page))
    end
  end

  def report(conn, %{"name" => name}) do
    case CommunityDocs.report(name) do
      nil ->
        not_found(conn)

      page ->
        trail = [
          {"Workshop", ~p"/community/docs"},
          {"Test reports", ~p"/community/docs/test-reports"}
        ]

        show_page(conn, page, "Test reports · Workshop", trail, nil)
    end
  end

  defp show_page(conn, page, section, trail, series) do
    conn
    |> assign(:page_title, "#{page.title} · #{section}")
    |> assign(:meta_description, page[:summary] || "#{page.title}, from the Bezgelor Workshop.")
    |> render(:show,
      current_account: conn.assigns[:current_account],
      page: page,
      trail: trail,
      series: series
    )
  end

  # The poster image is a build artefact (tools/community/roadmap_poster.py writes it into priv/static): the
  # download link is offered only when the file is there.
  defp poster_png_url do
    if File.exists?(Application.app_dir(:bezgelor_portal, "priv/static/roadmap-poster.png")),
      do: "/roadmap-poster.png"
  end

  defp not_found(conn) do
    conn
    |> put_status(:not_found)
    |> put_view(html: BezgelorPortalWeb.ErrorHTML)
    |> render("404.html")
  end
end
