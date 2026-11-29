defmodule BezgelorPortalWeb.DownloadController do
  @moduledoc """
  Files players download from the portal. `/downloads/field-kit.zip`: the Bezgelor Field Kit addon
  (`BezgelorPortal.FieldKit`), zipped from the source the portal was built with. The install steps
  are on `/download` and in the Help guide `/help/field-kit`. The zip is built once and kept
  (`BezgelorPortal.FieldKit.zip/0`); its SHA-256 goes with it as `Repr-Digest` (RFC 9530) and, in
  hex as on the download page, `X-Checksum-Sha256`.
  """
  use BezgelorPortalWeb, :controller

  alias BezgelorPortal.FieldKit
  alias BezgelorPortal.LinuxInstaller
  alias BezgelorPortal.WindowsLauncher

  def field_kit(conn, _params) do
    with {:ok, zip} <- FieldKit.zip(), {:ok, sha256} <- FieldKit.sha256() do
      conn
      |> put_resp_header(
        "repr-digest",
        "sha-256=:#{sha256 |> Base.decode16!(case: :lower) |> Base.encode64()}:"
      )
      |> put_resp_header("x-checksum-sha256", sha256)
      |> send_download({:binary, zip},
        filename: FieldKit.file_name(),
        content_type: "application/zip"
      )
    else
      {:error, _reason} ->
        conn
        |> put_status(:not_found)
        |> put_view(html: BezgelorPortalWeb.ErrorHTML)
        |> render("404.html")
    end
  end

  @doc """
  `/downloads/bezgelor-linux.sh`: the Linux installer with the host it was requested from as its
  default server. The SHA-256 of the bytes sent is in `X-Checksum-Sha256` and shown on `/download`.
  """
  def linux_installer(conn, _params) do
    url = LinuxInstaller.installer_url(conn)

    with {:ok, script} <- LinuxInstaller.script(conn.host, url),
         {:ok, sha256} <- LinuxInstaller.sha256(conn.host, url) do
      conn
      |> put_resp_header("x-checksum-sha256", sha256)
      |> send_download({:binary, script},
        filename: LinuxInstaller.file_name(),
        content_type: "text/x-shellscript"
      )
    else
      {:error, _reason} ->
        conn
        |> put_status(:not_found)
        |> put_view(html: BezgelorPortalWeb.ErrorHTML)
        |> render("404.html")
    end
  end

  @doc """
  `/downloads/bezgelor-launcher.bat`: the Windows launcher, exactly as `tools/Wildstar - Bezgelor.bat`
  is in the repository. The SHA-256 of the bytes sent is in `X-Checksum-Sha256`.
  """
  def windows_launcher(conn, _params) do
    with {:ok, bat} <- WindowsLauncher.bytes(), {:ok, sha256} <- WindowsLauncher.sha256() do
      conn
      |> put_resp_header("x-checksum-sha256", sha256)
      |> send_download({:binary, bat},
        filename: WindowsLauncher.file_name(),
        content_type: "application/x-msdos-program"
      )
    else
      {:error, _reason} ->
        conn
        |> put_status(:not_found)
        |> put_view(html: BezgelorPortalWeb.ErrorHTML)
        |> render("404.html")
    end
  end
end
