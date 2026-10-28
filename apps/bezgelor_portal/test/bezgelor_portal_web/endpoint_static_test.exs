defmodule BezgelorPortalWeb.EndpointStaticTest do
  use BezgelorPortalWeb.ConnCase, async: false

  # `mix phx.digest` renames favicon.ico to favicon-<hash>.ico and the layout links the digested name in a
  # release. Plug.Static's `only` matches whole first path segments, so the digested names were a 404 on the
  # live site (the browser tab showed no icon).

  @static Application.app_dir(:bezgelor_portal, "priv/static")

  test "a digested favicon name is served", %{conn: conn} do
    file = Path.join(@static, "favicon-0123456789abcdef0123456789abcdef.ico")
    File.cp!(Path.join(@static, "favicon.ico"), file)
    on_exit(fn -> File.rm(file) end)

    conn = get(conn, "/favicon-0123456789abcdef0123456789abcdef.ico")
    assert response(conn, 200) |> byte_size() > 0
  end

  test "a path that only starts like a static name is not served", %{conn: conn} do
    conn = get(conn, "/favicon-not-there.ico")
    assert conn.status in [404]
  end
end
