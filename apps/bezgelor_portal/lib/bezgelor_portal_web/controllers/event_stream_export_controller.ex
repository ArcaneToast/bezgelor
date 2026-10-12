defmodule BezgelorPortalWeb.EventStreamExportController do
  @moduledoc """
  Downloads from the event stream (F12):

  - `GET /admin/event-stream/export`: the explorer's filter as CSV, streamed
    (at most 100 000 rows). Needs an admin with TOTP and `stream.export`;
    each export is audited (`stream.export`, with the filter). IP hashes are
    included, raw IPs never.
  - `GET /activity/export.csv` and `/activity/export.json`: a logged-in
    player's own data (`Bezgelor.Events.PlayerView`): everything about their
    account's characters and nothing else.
  """
  use BezgelorPortalWeb, :controller

  alias BezgelorDb.Authorization
  alias Bezgelor.Events.{PlayerView, Query}
  alias BezgelorPortal.TOTP
  alias BezgelorPortalWeb.Admin.EventStreamLive

  def admin(conn, params) do
    account = conn.assigns[:current_account]

    cond do
      is_nil(account) ->
        conn |> put_flash(:error, "You must be logged in.") |> redirect(to: "/login")

      not (Authorization.has_permission?(account, "stream.export") and TOTP.enabled?(account)) ->
        conn |> put_status(403) |> text("You don't have the stream.export permission.")

      true ->
        case EventStreamLive.filters(params) do
          {:ok, filters} ->
            Authorization.log_action(account, "stream.export", nil, nil, Map.take(params, ~w(type category character account ip_hash from to)))
            send_csv(conn, filters)

          {:error, message} ->
            conn |> put_status(400) |> text(message)
        end
    end
  end

  defp send_csv(conn, filters) do
    name = "events-#{DateTime.utc_now() |> DateTime.to_unix()}.csv"

    conn =
      conn
      |> put_resp_content_type("text/csv")
      |> put_resp_header("content-disposition", ~s(attachment; filename="#{name}"))
      |> send_chunked(200)

    {:ok, conn} = chunk(conn, Query.csv_header())

    {:ok, conn} =
      Query.stream_rows(filters, fn stream ->
        stream
        |> Stream.chunk_every(500)
        |> Enum.reduce(conn, fn rows, conn ->
          {:ok, conn} = chunk(conn, Enum.map(rows, &Query.csv_row/1))
          conn
        end)
      end)

    conn
  end

  def player(conn, %{"format" => format}) when format in ["csv", "json"] do
    case conn.assigns[:current_account] do
      nil ->
        conn |> put_flash(:error, "You must be logged in.") |> redirect(to: "/login")

      account ->
        name = "bezgelor-activity-#{Date.utc_today()}.#{format}"

        conn =
          put_resp_header(conn, "content-disposition", ~s(attachment; filename="#{name}"))

        case format do
          "csv" ->
            conn |> put_resp_content_type("text/csv") |> send_resp(200, PlayerView.export_csv(account.id))

          "json" ->
            conn |> put_resp_content_type("application/json") |> send_resp(200, Jason.encode!(PlayerView.export(account.id)))
        end
    end
  end

  def player(conn, _params), do: conn |> put_status(404) |> text("Unknown format")
end
