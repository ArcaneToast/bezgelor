defmodule BezgelorPortalWeb.PageController do
  use BezgelorPortalWeb, :controller

  alias BezgelorPortalWeb.{News, ServerStatus}

  @doc """
  Renders the gaming homepage, with the live server status and the newest
  three news posts (the same list as `/news`).
  """
  def home(conn, _params) do
    conn
    |> assign(:page_title, "A community server for WildStar")
    |> assign(
      :meta_description,
      "Bezgelor is a community server growing out of WildStar's surviving data: as close as the evidence allows, labelled where it differs, and built to be played together."
    )
    |> render(
      :home,
      current_account: conn.assigns[:current_account],
      server_status: ServerStatus.fetch(),
      news: News.latest(3)
    )
  end
end
