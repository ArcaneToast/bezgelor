defmodule BezgelorPortalWeb.SelfHostingDocsTest do
  use BezgelorPortalWeb.ConnCase, async: true
  @moduletag :no_client_data

  alias BezgelorPortalWeb.CommunityDocs

  # The "Run your own" pages (docs/community/self-hosting): running a server, and the admin
  # command reference, which must keep up with the chat handler's commands.

  @repo Path.expand("../../../../..", __DIR__)
  @chat_handler Path.join(
                  @repo,
                  "apps/bezgelor_world/lib/bezgelor_world/handler/client_chat_handler.ex"
                )
  @series ~w(self-hosting self-hosting-admin-commands)

  test "both pages render as a series in their own group, with menu entries", %{conn: conn} do
    for {slug, i} <- Enum.with_index(@series) do
      html = conn |> get("/community/docs/#{slug}") |> html_response(200)
      assert html =~ "doc-prose"
      assert html =~ ~s(href="/community/docs#run-your-own")

      pager = html |> String.split(~s(class="doc-pager")) |> Enum.at(1, "")
      other = Enum.at(@series, 1 - i)
      assert pager =~ ~s(href="/community/docs/#{other}")
      # two pages: no numbered parts, no contents box
      refute html =~ "Architecture walkthrough, part"
      refute html =~ ~s(<details class="doc-series">)
    end

    index = conn |> get("/community/docs") |> html_response(200)
    assert index =~ ~s(id="run-your-own")
    for slug <- @series, do: assert(index =~ ~s(href="/community/docs/#{slug}"))

    {"Run your own", links} = List.keyfind(CommunityDocs.nav(), "Run your own", 0)

    assert links == [
             {"Running a server", "/community/docs/self-hosting"},
             {"Admin commands", "/community/docs/self-hosting-admin-commands"}
           ]
  end

  test "the other series keep their subtitles right", %{conn: conn} do
    assert conn |> get("/community/docs/architecture-the-wire") |> html_response(200) =~
             "Architecture walkthrough, part 2 of 5"

    refute conn |> get("/community/docs/levelling-medic") |> html_response(200) =~
             "Architecture walkthrough, part"
  end

  test "the reference covers every command the chat handler dispatches", %{conn: _conn} do
    html = CommunityDocs.page("self-hosting-admin-commands").html
    source = File.read!(@chat_handler)

    [_, body] = String.split(source, "def command(line, state) do", parts: 2)
    [dispatch | _] = String.split(body, ~s(["help" | _]), parts: 2)

    single =
      for [verb] <- Regex.scan(~r/^\s+\["(\w+)"/m, dispatch, capture: :all_but_first), do: verb

    grouped =
      for [list] <- Regex.scan(~r/category in \[([^\]]+)\]/, dispatch, capture: :all_but_first),
          [verb] <- Regex.scan(~r/"(\w+)"/, list, capture: :all_but_first),
          do: verb

    player = ~w(bug remember stuck why progress guess wip)
    verbs = Enum.uniq(single ++ grouped) -- player
    assert length(verbs) > 30

    for verb <- verbs do
      assert html =~ "<code class=\"inline\">/c #{verb}" or html =~ "/c #{verb} ",
             "the admin command reference does not mention /c #{verb}"
    end
  end

  test "it lists exactly the forms anyone may use", %{conn: _conn} do
    html = CommunityDocs.page("self-hosting-admin-commands").html

    for {category, args} <- [
          {"bank", []},
          {"bank", ["buyslot"]},
          {"durability", []},
          {"bindpoint", []}
        ] do
      assert BezgelorWorld.Services.Commands.public?(category, args)
      assert html =~ ~s(<code class="inline">#{Enum.join(["/c", category | args], " ")}</code>)
    end

    refute BezgelorWorld.Services.Commands.public?("recall", ["reset"])
    assert html =~ "characters.teleport"
    assert html =~ "gm_commands_for_all"
  end

  test "links go to the player guide and the repository; named files exist", %{conn: _conn} do
    running = CommunityDocs.page("self-hosting").html
    commands = CommunityDocs.page("self-hosting-admin-commands").html

    assert commands =~ ~s(href="/help/typing-commands")
    assert commands =~ ~s(href="/community/docs/self-hosting#development-or-a-release")

    assert running =~
             ~s(href="/community/docs/self-hosting-admin-commands#who-can-use-admin-commands")

    assert running =~ "https://github.com/jrimmer/bezgelor/blob/main/tools/extract/README.md"
    assert running =~ "https://github.com/jrimmer/bezgelor/blob/main/docs/deploy/README.md"

    for html <- [running, commands],
        [path] <-
          Regex.scan(
            ~r/<code class="inline">((?:\.\/)?(?:apps|tools|scripts|config|deploy|docs)\/[^<\s]+?)<\/code>/,
            html,
            capture: :all_but_first
          ),
        path = String.trim_leading(path, "./") do
      assert File.exists?(Path.join(@repo, path)),
             "a self-hosting page names #{path}, which does not exist"
    end

    assert running =~ "BezgelorDb.Release.grant_role"

    assert Code.ensure_loaded?(BezgelorDb.Release) and
             function_exported?(BezgelorDb.Release, :grant_role, 2)
  end
end
