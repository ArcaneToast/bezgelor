defmodule BezgelorPortalWeb.ErrorHTMLTest do
  use BezgelorPortalWeb.ConnCase, async: true
  @moduletag :no_client_data

  import Phoenix.Template, only: [render_to_string: 4]

  defp page(template) do
    render_to_string(BezgelorPortalWeb.ErrorHTML, template, "html", [])
  end

  test "renders 404.html as a full page in the site's style" do
    html = page("404")
    assert html =~ "<!DOCTYPE html>"
    assert html =~ "<title"
    assert html =~ "Page not found"
    assert html =~ "navbar-gaming"
    assert html =~ ~s(href="/")
    assert html =~ ~s(href="/community/docs")
    assert html =~ "/assets/css/app.css"
  end

  test "renders 500.html as a full page in the site's style" do
    html = page("500")
    assert html =~ "<!DOCTYPE html>"
    assert html =~ "Something went wrong"
    assert html =~ "navbar-gaming"
    refute html =~ "stack"
  end

  test "other statuses keep their plain message" do
    assert page("418") =~ "teapot"
  end

  test "an unknown route answers 404 with the styled page", %{conn: conn} do
    body = conn |> get("/no/such/page") |> html_response(404)
    assert body =~ "Page not found"
    assert body =~ "navbar-gaming"
  end

  test "an unknown Workshop page answers 404 with the styled page", %{conn: conn} do
    conn = get(conn, "/community/docs/nope")
    assert html_response(conn, 404) =~ "Page not found"
    assert html_response(conn, 404) =~ "navbar-gaming"
  end
end
