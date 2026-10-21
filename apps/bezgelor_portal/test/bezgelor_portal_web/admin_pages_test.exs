defmodule BezgelorPortalWeb.AdminPagesTest do
  @moduledoc """
  The portal's permission checks use the one registry (docs/design/roles-and-permissions.md): every
  route under `/admin` declares the permission it needs, the sidebar names the same keys, and every
  key the portal's code checks is declared in `BezgelorDb.Authorization.Registry`.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorDb.Authorization.Registry
  alias BezgelorPortalWeb.AdminPages

  @lib Path.expand("../../lib", __DIR__)

  defp admin_routes do
    for route <- BezgelorPortalWeb.Router.__routes__(),
        route.path == "/admin" or String.starts_with?(route.path, "/admin/"),
        do: route
  end

  defp requirement(%{path: path} = route) do
    case route.metadata do
      %{phoenix_live_view: {Phoenix.LiveDashboard.PageLive, _, _, _}} ->
        AdminPages.path_requirement("/admin/dashboard")

      %{phoenix_live_view: {view, _, _, _}} ->
        AdminPages.requirement(view)

      _ ->
        if String.starts_with?(path, "/admin/dashboard"),
          do: AdminPages.path_requirement("/admin/dashboard"),
          else: AdminPages.path_requirement(path)
    end
  end

  test "every admin route declares the permission it needs" do
    routes = admin_routes()
    assert length(routes) > 40

    for route <- routes do
      assert requirement(route) != nil,
             "#{route.path} (#{inspect(route.plug)}) has no entry in BezgelorPortalWeb.AdminPages"
    end
  end

  test "every declared page is routed" do
    routed =
      for %{metadata: %{phoenix_live_view: {view, _, _, _}}} <- admin_routes(),
          into: MapSet.new(),
          do: view

    for {page, _} <- AdminPages.all(), is_atom(page) do
      assert MapSet.member?(routed, page),
             "#{inspect(page)} is declared but not routed under /admin"
    end
  end

  test "a page opens for its key and not without it" do
    assert AdminPages.allowed?(BezgelorPortalWeb.Admin.UsersLive, ["users.view"])
    refute AdminPages.allowed?(BezgelorPortalWeb.Admin.UsersLive, ["chat.mute"])
    assert AdminPages.allowed?(BezgelorPortalWeb.Admin.MailLive, ["mail.view_log"])
    assert AdminPages.allowed?(BezgelorPortalWeb.Admin.AdminDashboardLive, ["chat.mute"])
    refute AdminPages.allowed?(BezgelorPortalWeb.Admin.AdminDashboardLive, ["account.signature"])
    refute AdminPages.allowed?(NoSuchPage, Registry.keys())
  end

  test "the sidebar's links name a key that opens their page" do
    source = File.read!(Path.join(@lib, "bezgelor_portal_web/components/layouts.ex"))

    links =
      Regex.scan(~r/%\{href: "([^"?]+)[^"]*", label: "[^"]+", permission: "([^"]+)"\}/, source,
        capture: :all_but_first
      )

    assert length(links) > 30

    by_path = Map.new(admin_routes(), &{&1.path, &1})

    for [href, key] <- links do
      route = Map.fetch!(by_path, href)

      assert key in List.wrap(requirement(route)),
             "the sidebar's #{href} names #{key}, the page needs #{inspect(requirement(route))}"
    end
  end

  # The forms the portal's code checks a key in.
  @checks [
    ~r/"([a-z_]+\.[a-z_0-9]+)"\s+(?:not\s+)?in\s+(?:@|socket\.assigns\.|assigns\.)?(?:permissions|permission_keys)\b/,
    ~r/"([a-z_]+\.[a-z_0-9]+)"\s+in\s+get_permission_keys\(/,
    ~r/@\w*permission\s+"([a-z_]+\.[a-z_0-9]+)"/,
    ~r/allowed\(\w+, "([a-z_]+\.[a-z_0-9]+)"\)/,
    ~r/has_(?:any_)?permission\?\([^,]+,\s*"([a-z_]+\.[a-z_0-9]+)"/,
    ~r/permission: "([a-z_]+\.[a-z_0-9]+)"/,
    ~r/require_permission, "([a-z_]+\.[a-z_0-9]+)"/
  ]

  test "every key the portal checks is declared in the registry" do
    files = Path.wildcard(Path.join(@lib, "**/*.{ex,heex}"))

    found =
      for file <- files,
          source = File.read!(file),
          regex <- @checks,
          [key] <- Regex.scan(regex, source, capture: :all_but_first),
          do: {Path.relative_to(file, @lib), key}

    assert length(found) > 60

    for {file, key} <- found do
      assert Registry.declared?(key),
             "#{file} checks #{key}, which BezgelorDb.Authorization.Registry does not declare"
    end
  end
end
