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
  end

  test "the download carries the portal's own host as the default server", %{conn: conn} do
    conn = get(conn, "/downloads/bezgelor-linux.sh")
    body = response(conn, 200)

    assert body =~ ~s(BAKED_SERVER="#{conn.host}")
    refute body =~ ~s(BAKED_SERVER="")
    assert [type] = get_resp_header(conn, "content-type")
    assert type =~ "text/x-shellscript"
    assert [disposition] = get_resp_header(conn, "content-disposition")
    assert disposition =~ "bezgelor-linux.sh"

    # everything except the one filled-in line is the file in the repository
    assert String.replace(body, ~s(BAKED_SERVER="#{conn.host}"), ~s(BAKED_SERVER=""), global: false) ==
             LinuxInstaller.source()
  end

  test "the checksum header is the SHA-256 of the bytes sent", %{conn: conn} do
    conn = get(conn, "/downloads/bezgelor-linux.sh")
    sha = :crypto.hash(:sha256, response(conn, 200)) |> Base.encode16(case: :lower)
    assert get_resp_header(conn, "x-checksum-sha256") == [sha]
  end

  test "a host that could break out of the quotes is refused" do
    assert {:error, :bad_host} = LinuxInstaller.script(~s(x";rm -rf ~;"))
    assert {:error, :bad_host} = LinuxInstaller.script("a b")
    assert {:error, :bad_host} = LinuxInstaller.script("")
    assert {:ok, _} = LinuxInstaller.script("play.example.com")
    assert {:ok, _} = LinuxInstaller.script("192.0.2.10")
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

    test "step 3 links the installer with its checksum and shows the command", %{
      conn: conn,
      linux: linux
    } do
      {:ok, sha} = LinuxInstaller.sha256(conn.host)

      assert linux =~ ~s(href="/downloads/bezgelor-linux.sh")
      assert linux =~ sha
      assert linux =~ "bash bezgelor-linux.sh install"
      assert linux =~ "once, for the administrator password"
      assert linux =~ "Client64"
      assert linux =~ "Bezgelor WildStar"
      assert linux =~ "bezgelor-wildstar play"
      assert linux =~ "bezgelor-wildstar doctor"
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
