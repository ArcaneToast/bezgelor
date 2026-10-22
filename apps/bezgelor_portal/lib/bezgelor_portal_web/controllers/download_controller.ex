defmodule BezgelorPortalWeb.DownloadController do
  @moduledoc """
  Files players download from the portal. `/downloads/field-kit.zip`: the Bezgelor Field Kit addon
  (`BezgelorPortal.FieldKit`), zipped from the source the portal was built with. The install steps
  are on `/download` and in the Help guide `/help/field-kit`.
  """
  use BezgelorPortalWeb, :controller

  alias BezgelorPortal.FieldKit

  def field_kit(conn, _params) do
    case FieldKit.zip() do
      {:ok, zip} ->
        send_download(conn, {:binary, zip},
          filename: FieldKit.file_name(),
          content_type: "application/zip"
        )

      {:error, _reason} ->
        conn
        |> put_status(:not_found)
        |> put_view(html: BezgelorPortalWeb.ErrorHTML)
        |> render("404.html")
    end
  end
end
