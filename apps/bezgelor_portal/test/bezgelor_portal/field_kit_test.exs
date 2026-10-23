defmodule BezgelorPortal.FieldKitTest do
  @moduledoc """
  The Bezgelor Field Kit addon as shipped (addons/BezgelorFieldKit, docs/design/field-kit.md): the zip
  builds and holds exactly the addon's folder; the toc, the forms and the Lua agree with each other;
  nothing in it carries a Carbine notice; and, where `lua5.1` is installed, the addon's
  logic passes its headless tests (addons/test/field_kit_test.lua). The download route serves the zip.
  """
  use BezgelorPortalWeb.ConnCase, async: true
  @moduletag :no_client_data

  alias BezgelorPortal.FieldKit

  @repo Path.expand("../../../..", __DIR__)
  @addon Path.join(@repo, "addons/BezgelorFieldKit")

  defp file(name), do: File.read!(Path.join(@addon, name))

  test "the zip holds the addon's folder and nothing else" do
    assert FieldKit.available?()
    assert FieldKit.name() == "BezgelorFieldKit"
    assert FieldKit.version() =~ ~r/^\d+\.\d+\.\d+$/
    assert FieldKit.file_name() == "BezgelorFieldKit-#{FieldKit.version()}.zip"

    assert {:ok, zip} = FieldKit.zip()
    assert {:ok, entries} = :zip.unzip(zip, [:memory])
    names = entries |> Enum.map(fn {name, _} -> to_string(name) end) |> Enum.sort()

    on_disk =
      @addon
      |> Path.join("**")
      |> Path.wildcard()
      |> Enum.filter(&File.regular?/1)
      |> Enum.map(&("BezgelorFieldKit/" <> Path.relative_to(&1, @addon)))
      |> Enum.sort()

    assert names == on_disk
    assert "BezgelorFieldKit/toc.xml" in names
    assert Enum.all?(names, &String.starts_with?(&1, "BezgelorFieldKit/"))

    {_, toc} =
      Enum.find(entries, fn {name, _} -> to_string(name) == "BezgelorFieldKit/toc.xml" end)

    assert toc == file("toc.xml")
  end

  test "the toc names the addon as its folder, by Bezgelor, at the client's API version, and every file it lists exists" do
    toc = file("toc.xml")
    assert {:ok, _} = xml(toc)
    assert toc =~ ~s(Name="BezgelorFieldKit")
    assert toc =~ ~s(Author="Bezgelor")
    # Apollo.GetAPIVersion() in the client returns 16 (docs/research/2026-10-22-addon-channel.md).
    assert toc =~ ~s(APIVersion="16")

    # The client loads an addon it has no setting for unless its toc says NoDefaultLoad="1", and the
    # Addons page is only open in the world, so the install steps have nothing to tick
    # (docs/research/2026-10-22-addon-channel.md).
    refute toc =~ "NoDefaultLoad"

    listed =
      for [_, kind, name] <- Regex.scan(~r/<(Script|Form) Name="([^"]+)"/, toc), do: {kind, name}

    assert length(listed) >= 2

    for {_kind, name} <- listed,
        do: assert(File.exists?(Path.join(@addon, name)), "#{name} is listed but missing")

    # Besides the toc's scripts and forms: the sprite file the add-on loads itself
    # (Apollo.LoadSprites, as the shipped add-ons do) and the textures it names.
    sprites = sprite_files()
    shipped = @addon |> File.ls!() |> Enum.reject(&(&1 == "toc.xml")) |> Enum.sort()

    assert shipped == Enum.sort(Enum.map(listed, &elem(&1, 1)) ++ sprites),
           "a file in the folder is not in the toc or the sprite file"
  end

  # The sprite file Apollo.LoadSprites loads, and the textures its frames name.
  defp sprite_files do
    lua = file("FieldKit.lua")

    case Regex.run(~r/Apollo\.LoadSprites, "([^"]+)"/, lua) do
      [_, sheet] ->
        textures =
          for [_, t] <- Regex.scan(~r/Texture="([^"]+)"/, file(sheet)), uniq: true, do: t

        [sheet | textures]

      nil ->
        []
    end
  end

  test "the badge: its sprites are ours, defined, and their texture is a 32-bit TGA made by the tool" do
    sheet = file("FieldKitSprites.xml")
    assert {:ok, _} = xml(sheet)
    defined = MapSet.new(Regex.scan(~r/<Sprite Name="([^"]+)"/, sheet), fn [_, n] -> n end)

    used =
      Regex.scan(~r/"(BezgelorFieldKit_\w+)"/, file("FieldKit.xml") <> file("FieldKit.lua"))
      |> Enum.map(fn [_, n] -> n end)

    assert used != []

    for name <- used,
        do: assert(MapSet.member?(defined, name), "#{name} is not in FieldKitSprites.xml")

    <<0, 0, 2, _::binary-size(9), w::little-16, h::little-16, 32, 8, _::binary>> =
      File.read!(Path.join(@addon, "FieldKitLogo.tga"))

    assert {w, h} == {256, 256}
  end

  test "every tooltip shows at the cursor, not at the NavText anchor over the chat window" do
    # A window's tooltip type is NavText unless its form says otherwise, and the stock ToolTips
    # add-on puts the NavText anchor above the chat window (docs/design/field-kit.md, "Tooltips").
    forms = file("FieldKit.xml")

    for [tag] <- Regex.scan(~r/<(?:Control|Form) [^>]*\sTooltip="[^"]*"[^>]*>/, forms) do
      name = with [_, n] <- Regex.run(~r/\sName="([^"]+)"/, tag), do: n

      assert tag =~ ~s(TooltipType="OnCursor"),
             "#{inspect(name)} has a tooltip without TooltipType=\"OnCursor\""
    end

    lua =
      Enum.map_join(
        ~w(FieldKit.lua Tester.lua Wizard.lua Quests.lua Retest.lua Tracker.lua),
        "\n",
        &file/1
      )

    # Windows the Lua gives a tooltip: `local wndX = ...FindChild("Name")` then `wndX:SetTooltip`.
    from_lua =
      for [_, var, name] <- Regex.scan(~r/local (\w+) = [^\n]*FindChild\("(\w+)"\)\s*\n/, lua),
          lua =~ "#{var}:SetTooltip(",
          uniq: true,
          do: name

    assert "DetailText" in from_lua

    for name <- from_lua do
      assert [tag] = Regex.run(~r/<Control [^>]*Name="#{name}"[^>]*>/, forms)

      assert tag =~ ~s(TooltipType="OnCursor"),
             "#{name} gets a tooltip from the Lua but has no TooltipType"
    end
  end

  test "the forms are well-formed, and the Lua and the forms agree on names" do
    forms = file("FieldKit.xml")
    assert {:ok, _} = xml(forms)

    lua =
      Enum.map_join(
        ~w(Config.lua Json.lua Link.lua Tester.lua Wizard.lua Quests.lua Retest.lua Tracker.lua FieldKit.lua),
        "\n",
        &file/1
      )

    names = MapSet.new(Regex.scan(~r/\sName="([^"]+)"/, forms), fn [_, n] -> n end)

    for [_, name] <- Regex.scan(~r/FindChild\("([^"]+)"\)/, lua) do
      assert MapSet.member?(names, name),
             "FindChild(#{inspect(name)}) has no control of that name in FieldKit.xml"
    end

    for [_, name] <- Regex.scan(~r/LoadForm\(self\.xmlDoc, "([^"]+)"/, lua) do
      assert forms =~ ~s(<Form Class=) and forms =~ ~s(Name="#{name}"),
             "LoadForm(#{inspect(name)}) is not a form"
    end

    methods = MapSet.new(Regex.scan(~r/function FieldKit:(\w+)\(/, lua), fn [_, m] -> m end)

    for [_, function] <- Regex.scan(~r/<Event Name="\w+" Function="(\w+)"\/>/, forms) do
      assert MapSet.member?(methods, function),
             "the event handler #{function} is not a method of the addon"
    end

    for [_, handler] <-
          Regex.scan(~r/Register(?:EventHandler|SlashCommand)\("?[^"]*"?,\s*"(\w+)"/, lua) do
      assert MapSet.member?(methods, handler), "#{handler} is registered but not defined"
    end
  end

  test "the addon is ours: no Carbine notice, and its author is Bezgelor" do
    for {path, contents} <- FieldKit.files() do
      refute contents =~ ~r/Copyright.*Carbine|NCSOFT Corporation/i,
             "#{path} carries a Carbine notice"
    end
  end

  test "the channel name is the server's" do
    assert file("Config.lua") =~ ~s(ChannelName = "#{BezgelorWorld.FieldKit.channel_name()}")
  end

  @tag :lua
  test "each Lua file compiles, and the addon's headless tests pass (lua5.1)" do
    case {System.find_executable("luac5.1"), System.find_executable("lua5.1")} do
      {luac, lua} when is_binary(luac) and is_binary(lua) ->
        for name <-
              ~w(Config.lua Json.lua Link.lua Tester.lua Wizard.lua Quests.lua Retest.lua Tracker.lua FieldKit.lua) do
          assert {_, 0} =
                   System.cmd(luac, ["-p", Path.join(@addon, name)], stderr_to_stdout: true)
        end

        {out, status} =
          System.cmd(lua, [Path.join(@repo, "addons/test/field_kit_test.lua"), @addon],
            stderr_to_stdout: true,
            cd: @repo
          )

        assert status == 0, out
        assert out =~ ~r/\d+ checks passed, 0 failed/

      _ ->
        IO.puts("lua5.1 is not installed: the Field Kit's Lua was not compiled or run")
    end
  end

  test "/downloads/field-kit.zip serves the zip; /download and the guide link to it", %{
    conn: conn
  } do
    conn = get(conn, "/downloads/field-kit.zip")
    assert conn.status == 200
    assert get_resp_header(conn, "content-type") |> hd() =~ "application/zip"

    assert get_resp_header(conn, "content-disposition") |> hd() =~
             "BezgelorFieldKit-#{FieldKit.version()}.zip"

    assert {:ok, [_ | _]} = :zip.unzip(conn.resp_body, [:memory])

    download = build_conn() |> get("/download") |> html_response(200)
    assert download =~ ~s(href="/downloads/field-kit.zip")
    assert download =~ ~s(href="/help/field-kit")

    guide = build_conn() |> get("/help/field-kit") |> html_response(200)
    assert guide =~ "/downloads/field-kit.zip"
    assert guide =~ "/c quest setup"
    assert guide =~ "%APPDATA%"

    # The stock options screen enables Addons only in the world: neither page sends players to it
    # before login, and both say why it is greyed out there.
    for page <- [download, guide] do
      refute page =~ ~r/character select[^.]*Addons/i
      assert page =~ "greyed out"
    end
  end

  defp xml(text) do
    {doc, _} = text |> String.to_charlist() |> :xmerl_scan.string(quiet: true)
    {:ok, doc}
  catch
    :exit, reason -> {:error, reason}
  end
end
