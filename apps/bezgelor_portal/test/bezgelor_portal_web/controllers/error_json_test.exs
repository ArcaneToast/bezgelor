defmodule BezgelorPortalWeb.ErrorJSONTest do
  use BezgelorPortalWeb.ConnCase, async: true
  @moduletag :no_client_data

  test "renders 404" do
    assert BezgelorPortalWeb.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert BezgelorPortalWeb.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
