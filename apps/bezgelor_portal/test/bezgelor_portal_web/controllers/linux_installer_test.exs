defmodule BezgelorPortalWeb.LinuxInstallerTest do
  use BezgelorPortalWeb.ConnCase, async: true

  alias BezgelorPortal.LinuxInstaller

  # The Linux installer download (tools/linux/bezgelor-linux.sh served with the portal's host as its
  # default server) and the Linux card on the download page that links it.

  @intro "Linux runs the Windows version of the client via Proton, a compatibility layer, and a launch script " <>
           "starts it and connects it to Bezgelor. This has been tested on Arch Linux with Intel graphics cards. " <>
           "Linux is a varied platform and while we would like to support everyone we would love your help testing it."

  test "the script is available from the repository source" do
    assert LinuxInstaller.available?()
    assert LinuxInstaller.source() =~ "#!/usr/bin/env bash"
    assert LinuxInstaller.source() =~ ~s(BAKED_SERVER="")
    assert LinuxInstaller.source() =~ ~s(BEZGELOR_INSTALLER_URL="")
  end

  test "the download carries the portal's own host as the default server", %{conn: conn} do
    conn = get(conn, "/downloads/bezgelor-linux.sh")
    body = response(conn, 200)

    url = LinuxInstaller.installer_url(conn)
    assert body =~ ~s(BAKED_SERVER="#{conn.host}")
    assert body =~ ~s(BEZGELOR_INSTALLER_URL="#{url}")
    refute body =~ ~s(BAKED_SERVER="")
    refute body =~ ~s(BEZGELOR_INSTALLER_URL="")
    assert [type] = get_resp_header(conn, "content-type")
    assert type =~ "text/x-shellscript"
    assert [disposition] = get_resp_header(conn, "content-disposition")
    assert disposition =~ "bezgelor-linux.sh"

    # everything except the one filled-in line is the file in the repository
    restored =
      body
      |> String.replace(~s(BAKED_SERVER="#{conn.host}"), ~s(BAKED_SERVER=""), global: false)
      |> String.replace(~s(BEZGELOR_INSTALLER_URL="#{url}"), ~s(BEZGELOR_INSTALLER_URL=""),
        global: false
      )

    assert restored == LinuxInstaller.source()
  end

  test "the checksum header is the SHA-256 of the bytes sent", %{conn: conn} do
    conn = get(conn, "/downloads/bezgelor-linux.sh")
    sha = :crypto.hash(:sha256, response(conn, 200)) |> Base.encode16(case: :lower)
    assert get_resp_header(conn, "x-checksum-sha256") == [sha]
  end

  test "a host that could break out of the quotes is refused" do
    url = "https://play.example.com/downloads/bezgelor-linux.sh"
    assert {:error, :bad_host} = LinuxInstaller.script(~s(x";rm -rf ~;"), url)
    assert {:error, :bad_host} = LinuxInstaller.script("a b", url)
    assert {:error, :bad_host} = LinuxInstaller.script("", url)
    assert {:error, :bad_host} = LinuxInstaller.script("play.example.com", ~s(http://x/"; id; "))
    assert {:error, :bad_host} = LinuxInstaller.script("play.example.com", "ftp://x/y.sh")
    assert {:ok, _} = LinuxInstaller.script("play.example.com", url)
    assert {:ok, _} = LinuxInstaller.script("192.0.2.10", "http://192.0.2.10:4000/downloads/bezgelor-linux.sh")
  end

  test "the installer address comes from the request, without a default port" do
    base = Plug.Test.conn(:get, "/download")

    assert LinuxInstaller.installer_url(%{base | scheme: :https, host: "bezgelor.com", port: 443}) ==
             "https://bezgelor.com/downloads/bezgelor-linux.sh"

    assert LinuxInstaller.installer_url(%{base | scheme: :http, host: "bezgelor.com", port: 80}) ==
             "http://bezgelor.com/downloads/bezgelor-linux.sh"

    assert LinuxInstaller.installer_url(%{base | scheme: :http, host: "192.0.2.10", port: 4000}) ==
             "http://192.0.2.10:4000/downloads/bezgelor-linux.sh"

    proxied =
      %{base | scheme: :https, host: "bezgelor.com", port: 4000}
      |> Plug.Conn.put_req_header("x-forwarded-port", "443")

    assert LinuxInstaller.installer_url(proxied) == "https://bezgelor.com/downloads/bezgelor-linux.sh"

    junk = Plug.Conn.put_req_header(%{base | scheme: :http, host: "h.example", port: 4000}, "x-forwarded-port", "x;y")
    assert LinuxInstaller.installer_url(junk) == "http://h.example:4000/downloads/bezgelor-linux.sh"
  end

  describe "the Linux card on /download" do
    setup %{conn: conn} do
      html = conn |> get("/download") |> html_response(200)
      linux = guide(html, "linux") |> String.replace(~r/\s+/, " ")
      {:ok, html: html, linux: linux, conn: conn}
    end

    test "opens with the intro paragraph and the guide link", %{linux: linux} do
      assert linux =~ @intro
      assert linux =~ "For other ways to install and to troubleshoot, see the"
      assert linux =~ ~s(href="/community/docs/linux-client")
      assert linux =~ "Linux client guide"
    end

    test "has the six steps in order", %{linux: linux} do
      steps = [
        "1. Have your WildStar client files",
        "2. Open a terminal",
        "3. Download and run the installer",
        "4. Start the game",
        "5. Log in",
        "6. If anything goes wrong"
      ]

      positions = for step <- steps, do: index_of(linux, step)
      assert Enum.all?(positions, & &1), "a step is missing: #{inspect(Enum.zip(steps, positions))}"
      assert positions == Enum.sort(positions)
    end

    test "step 3 shows the one-line command with the request's address and a copy button", %{
      conn: conn,
      linux: linux
    } do
      url = LinuxInstaller.installer_url(conn)
      {:ok, sha} = LinuxInstaller.sha256(conn.host, url)

      command = "curl -fsSL #{url} | bash -s -- install"
      assert linux =~ ~s(<code id="linux-install-command">#{command}</code>)
      assert url =~ "://#{conn.host}"
      refute linux =~ "cd ~/Downloads"
      refute linux =~ "Download the Linux installer"

      # the copy button is rendered hidden (JavaScript shows it) and labelled
      assert linux =~ ~s(data-copy-target="#linux-install-command")
      assert linux =~ ~s(aria-label="Copy command")
      assert linux =~ "<svg"
      assert Regex.match?(~r/<button[^>]*\shidden[^>]*data-copy-target="#linux-install-command"/s, linux)

      # the script can be read first, with its checksum
      assert linux =~ "Read the script first"
      assert linux =~ ~s(href="/downloads/bezgelor-linux.sh")
      assert linux =~ sha

      assert linux =~ "once, for the administrator password"
      assert linux =~ "You can read the script before you run it."
      assert linux =~ "Client64"
      assert linux =~ "Bezgelor WildStar"
      assert linux =~ "bezgelor-wildstar play"
      assert linux =~ "bezgelor-wildstar doctor"
      assert linux =~ ~s(data-copy-target="#linux-play-command")
      assert linux =~ ~s(data-copy-target="#linux-doctor-command")
    end

    test "uses no draft or anecdote wording", %{linux: linux} do
      refute linux =~ "We ran"
      refute linux =~ ~r/draft/i
      refute linux =~ ~r/community-tested/i
    end
  end

  # The HTML of one guide: from its opening tag to the next guide (or the Tell-us line).
  defp guide(html, platform) do
    [_, rest] = String.split(html, ~s(id="platform-#{platform}"), parts: 2)
    rest |> String.split(~r/id="(platform-|tell-us)/, parts: 2) |> hd()
  end

  defp index_of(text, needle) do
    case :binary.match(text, needle) do
      {pos, _} -> pos
      :nomatch -> nil
    end
  end
end
