defmodule BezgelorPortalWeb.ClientIpTest do
  @moduledoc """
  Sign-up is limited per client address. Behind Caddy every visitor's socket peer is loopback, so
  the address has to come from X-Forwarded-For, and only from there: before this, all visitors
  shared one bucket (5 sign-ups per hour for the whole site).
  """
  use BezgelorPortalWeb.ConnCase, async: false
  @moduletag :no_client_data

  import Phoenix.LiveViewTest

  alias BezgelorPortalWeb.ClientIp

  @loopback %{address: {127, 0, 0, 1}, port: 4000, ssl_cert: nil}

  describe "from_connect_info/2" do
    test "behind the local proxy the client is the first address of X-Forwarded-For" do
      assert ClientIp.from_connect_info(@loopback, [{"x-forwarded-for", "203.0.113.7"}]) == "203.0.113.7"

      assert ClientIp.from_connect_info(@loopback, [{"X-Forwarded-For", "203.0.113.7, 10.0.0.2"}]) ==
               "203.0.113.7"

      assert ClientIp.from_connect_info(%{address: {0, 0, 0, 0, 0, 0, 0, 1}}, [{"x-forwarded-for", "2001:db8::1"}]) ==
               "2001:db8::1"
    end

    test "a peer that is not the local proxy cannot choose its own address" do
      peer = %{address: {198, 51, 100, 9}, port: 5000, ssl_cert: nil}
      assert ClientIp.from_connect_info(peer, [{"x-forwarded-for", "203.0.113.7"}]) == "198.51.100.9"
    end

    test "a missing or malformed header falls back to the peer, and no peer is unknown" do
      assert ClientIp.from_connect_info(@loopback, []) == "127.0.0.1"
      assert ClientIp.from_connect_info(@loopback, nil) == "127.0.0.1"
      assert ClientIp.from_connect_info(@loopback, [{"x-forwarded-for", "not an address"}]) == "127.0.0.1"
      assert ClientIp.from_connect_info(nil, [{"x-forwarded-for", "203.0.113.7"}]) == "unknown"
      assert ClientIp.from_connect_info(%{}, nil) == "unknown"
    end
  end

  describe "the LiveView socket" do
    test "hands the peer and the proxy's headers to the LiveView, or the address is always unknown" do
      {_path, _handler, opts} =
        Enum.find(BezgelorPortalWeb.Endpoint.__sockets__(), fn {path, _, _} -> path == "/live" end)

      for transport <- [:websocket, :longpoll] do
        connect_info = opts |> Keyword.fetch!(transport) |> Keyword.fetch!(:connect_info)
        assert :peer_data in connect_info, "#{transport} lacks :peer_data"
        assert :x_headers in connect_info, "#{transport} lacks :x_headers"
      end
    end
  end

  describe "the sign-up limit" do
    defp register_from(ip) do
      # LiveViewTest builds the socket's connect info (peer_data from the conn's remote_ip,
      # x_headers from the "x-" request headers) from the request.
      conn =
        Phoenix.ConnTest.build_conn()
        |> Map.put(:remote_ip, {127, 0, 0, 1})
        |> Plug.Conn.put_req_header("x-forwarded-for", ip)

      {:ok, view, _html} = live(conn, "/register")
      # An empty form: it counts as an attempt but creates no account.
      render_submit(view, "register", %{
        "registration" => %{"email" => "", "password" => "", "password_confirmation" => "", "terms_accepted" => "false"}
      })
    end

    test "one visitor is limited and a different visitor is not" do
      a = "203.0.113.#{:rand.uniform(200)}"
      b = "198.51.100.#{:rand.uniform(200)}"

      for _ <- 1..5, do: refute(register_from(a) =~ "Too many registration attempts")
      assert register_from(a) =~ "Too many registration attempts"

      # Another visitor through the same proxy is not counted against the first.
      refute register_from(b) =~ "Too many registration attempts"
    end
  end
end
