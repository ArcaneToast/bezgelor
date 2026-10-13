defmodule BezgelorPortalWeb.PageController do
  use BezgelorPortalWeb, :controller

  alias BezgelorPortalWeb.{News, ServerStatus}

  @doc """
  Renders the gaming homepage, with the live server status and the newest
  three news posts (the same list as `/news`).
  """
  def home(conn, _params) do
    render(conn,
      :home,
      current_account: conn.assigns[:current_account],
      server_status: ServerStatus.fetch(),
      news: News.latest(3)
    )
  end
end
