defmodule BezgelorPortalWeb.WindowsLauncherTest do
  use BezgelorPortalWeb.ConnCase, async: true

  alias BezgelorPortal.WindowsLauncher

  # The Windows launcher is downloaded from the site, not from GitHub: the bytes served are the file
  # `tools/Wildstar - Bezgelor.bat` as it is in the repository.

  @repo_file Path.expand("../../../../../tools/Wildstar - Bezgelor.bat", __DIR__)

  test "the launcher is available from the repository source" do
    assert WindowsLauncher.available?()
    assert {:ok, bat} = WindowsLauncher.bytes()
    assert bat =~ "WildStar64.exe"
    assert bat =~ "bezgelor.com"
  end

  test "the download is exactly the file in the repository", %{conn: conn} do
    conn = get(conn, "/downloads/bezgelor-launcher.bat")
    body = response(conn, 200)

    assert body == File.read!(@repo_file)
    assert [disposition] = get_resp_header(conn, "content-disposition")
    assert disposition =~ "attachment"
    # the name is percent-encoded in the header; a browser saves it as the decoded name
    assert URI.decode(disposition) =~ "Wildstar - Bezgelor.bat"
    assert [sha] = get_resp_header(conn, "x-checksum-sha256")
    assert sha == :crypto.hash(:sha256, body) |> Base.encode16(case: :lower)
  end

  test "the download page links the launcher on the site and not on GitHub", %{conn: conn} do
    html = conn |> get("/download") |> html_response(200)

    assert html =~ ~s(href="/downloads/bezgelor-launcher.bat")
    refute html =~ "raw/main/tools/Wildstar"
  end
end
