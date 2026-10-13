defmodule BezgelorPortalWeb.DocsController do
  @moduledoc """
  Public, read-only community documents (`/community/docs`): pages rendered
  at compile time from an allowlist of files in `docs/community`
  (`BezgelorPortalWeb.CommunityDocs`).
  """
  use BezgelorPortalWeb, :controller

  alias BezgelorPortalWeb.CommunityDocs

  def index(conn, _params) do
    render(conn, :index,
      current_account: conn.assigns[:current_account],
      pages: CommunityDocs.pages()
    )
  end

  def show(conn, %{"slug" => "test-reports"}) do
    groups =
      CommunityDocs.reports()
      |> Enum.group_by(& &1.group)
      |> Enum.sort_by(fn {g, _} -> g end)
      |> Enum.map(fn {g, rs} -> {g, Enum.sort_by(rs, & &1.slug, :desc)} end)

    render(conn, :reports,
      current_account: conn.assigns[:current_account],
      intro: CommunityDocs.reports_intro(),
      developer_notes: CommunityDocs.reports_developer_notes(),
      groups: groups
    )
  end

  def show(conn, %{"slug" => slug}) do
    case CommunityDocs.page(slug) do
      nil -> not_found(conn)
      page -> render(conn, :show, current_account: conn.assigns[:current_account], page: page)
    end
  end

  def report(conn, %{"name" => name}) do
    case CommunityDocs.report(name) do
      nil -> not_found(conn)
      page -> render(conn, :show, current_account: conn.assigns[:current_account], page: page)
    end
  end

  defp not_found(conn) do
    conn
    |> put_status(:not_found)
    |> put_view(html: BezgelorPortalWeb.ErrorHTML)
    |> render("404.html")
  end
end
