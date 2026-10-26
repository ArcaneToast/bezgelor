defmodule BezgelorPortalWeb.QaController do
  @moduledoc """
  The test cases page (`/qa`, `/qa/:id`) of the testing server. It exists only on the testing
  instance and only when `priv/qa/cases.json` is present (`BezgelorPortalWeb.QaCases.enabled?/0`);
  every other server answers 404.
  """
  use BezgelorPortalWeb, :controller

  alias BezgelorPortalWeb.QaCases

  plug :require_enabled

  def index(conn, _params) do
    conn
    |> assign(:page_title, "Test cases")
    |> render(:index, current_account: conn.assigns[:current_account])
  end

  def show(conn, %{"id" => id}) do
    case QaCases.get(id) do
      nil ->
        not_found(conn)

      qa_case ->
        conn
        |> assign(:page_title, "Test case #{id}")
        |> render(:show, current_account: conn.assigns[:current_account], qa_case: qa_case)
    end
  end

  defp require_enabled(conn, _opts) do
    if QaCases.enabled?(), do: conn, else: conn |> not_found() |> halt()
  end

  defp not_found(conn) do
    conn
    |> put_status(:not_found)
    |> put_view(html: BezgelorPortalWeb.ErrorHTML)
    |> render("404.html")
  end
end
