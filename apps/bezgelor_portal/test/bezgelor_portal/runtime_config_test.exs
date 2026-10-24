defmodule BezgelorPortal.RuntimeConfigTest do
  @moduledoc """
  config/runtime.exs as a production release reads it (deploy/env.example lists the variables):
  the game servers' addresses and ports, the Resend mailer, and the refusals that stop a
  misconfigured server from starting.
  """
  use ExUnit.Case, async: false

  @moduletag :no_client_data

  @runtime Path.expand("../../../../config/runtime.exs", __DIR__)

  @base %{
    "DATABASE_URL" => "ecto://u:p@127.0.0.1:5432/bezgelor",
    "SECRET_KEY_BASE" => String.duplicate("s", 64),
    "CLOAK_KEY" => Base.encode64(:binary.copy(<<1>>, 32)),
    "PHX_HOST" => "bezgelor.example",
    "WORLD_PUBLIC_ADDRESS" => "203.0.113.7",
    "RESEND_API_KEY" => "re_test"
  }

  @optional ~w(PHX_IP API_IP API_PORT AUTH_PORT REALM_PORT WORLD_PORT REALM_NAME REALM_ID
               START_AUTH START_REALM)

  setup do
    names = Map.keys(@base) ++ @optional
    saved = Map.new(names, &{&1, System.get_env(&1)})

    on_exit(fn ->
      Enum.each(saved, fn
        {name, nil} -> System.delete_env(name)
        {name, value} -> System.put_env(name, value)
      end)
    end)

    Enum.each(@optional, &System.delete_env/1)
    :ok
  end

  defp read(env) do
    Enum.each(env, fn
      {name, nil} -> System.delete_env(name)
      {name, value} -> System.put_env(name, value)
    end)

    Config.Reader.read!(@runtime, env: :prod)
  end

  test "production reads the game servers, health API and mailer from the environment" do
    config =
      read(
        Map.merge(@base, %{
          "PHX_IP" => "127.0.0.1",
          "API_IP" => "127.0.0.1",
          "WORLD_PORT" => "24001",
          "REALM_NAME" => "Test Realm"
        })
      )

    assert config[:bezgelor_world][:public_address] == "203.0.113.7"
    assert config[:bezgelor_world][:port] == 24001
    assert config[:bezgelor_auth][:port] == 6600
    assert config[:bezgelor_realm][:port] == 23115
    assert config[:bezgelor_realm][:realm_name] == "Test Realm"
    assert config[:bezgelor_api][:ip] == {127, 0, 0, 1}
    assert config[:bezgelor_api][:port] == 4002
    assert config[:bezgelor_portal][BezgelorPortalWeb.Endpoint][:http][:ip] == {127, 0, 0, 1}
    assert config[:bezgelor_portal][BezgelorPortal.Mailer][:api_key] == "re_test"
  end

  test "an instance can leave the login and realm servers to another one" do
    on = read(@base)
    assert on[:bezgelor_auth][:start_server] == true
    assert on[:bezgelor_realm][:start_server] == true

    off = read(Map.merge(@base, %{"START_AUTH" => "off", "START_REALM" => "false"}))
    assert off[:bezgelor_auth][:start_server] == false
    assert off[:bezgelor_realm][:start_server] == false
    # The world server is not switched by these.
    refute Keyword.has_key?(off[:bezgelor_world], :start_server)

    half = read(Map.merge(@base, %{"START_AUTH" => "on", "START_REALM" => "0"}))
    assert half[:bezgelor_auth][:start_server] == true
    assert half[:bezgelor_realm][:start_server] == false
  end

  test "production refuses to start without a usable world address or mail key" do
    assert_raise RuntimeError, ~r/WORLD_PUBLIC_ADDRESS is missing/, fn ->
      read(Map.put(@base, "WORLD_PUBLIC_ADDRESS", nil))
    end

    assert_raise RuntimeError, ~r/must be an IPv4 address/, fn ->
      read(Map.put(@base, "WORLD_PUBLIC_ADDRESS", "play.bezgelor.example"))
    end

    assert_raise RuntimeError, ~r/RESEND_API_KEY is missing/, fn ->
      read(Map.put(@base, "RESEND_API_KEY", nil))
    end

    assert_raise RuntimeError, ~r/WORLD_PORT is not a port number/, fn ->
      read(Map.put(@base, "WORLD_PORT", "70000"))
    end
  end
end
