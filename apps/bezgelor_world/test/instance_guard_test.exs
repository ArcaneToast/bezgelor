defmodule BezgelorWorld.InstanceGuardTest do
  @moduledoc """
  Production refuses default roles that make every account a tester or staff
  (docs/design/instances.md); a node named testing gives everyone Tester by itself.
  """
  # Changes application and OS environment: not async.
  use ExUnit.Case, async: false
  @moduletag :no_client_data

  alias BezgelorWorld.InstanceGuard

  @runtime Path.expand("../../../config/runtime.exs", __DIR__)

  # Role keys as the built-in roles have them; anything else is unknown.
  defp keys(name) do
    case InstanceGuard.role_keys(name) do
      [] -> :unknown
      keys -> keys
    end
  end

  test "production, no name, or any label not on the allow-list refuses Tester and staff roles" do
    for label <- ["production", nil, "prod", "live", "tesitng", "Testing!"],
        role <- ["Tester", "tester", "Game Master", "Moderator"] do
      assert {:error, msg} = InstanceGuard.check(:prod, label, [role], &keys/1),
             "#{label} #{role}"

      assert msg =~ "refusing to start"
      assert msg =~ "INSTANCE_NAME=testing"
    end
  end

  test "a role that cannot be read counts as privileged" do
    assert {:error, _} =
             InstanceGuard.check(:prod, "production", ["Helpers"], fn _ -> :unknown end)
  end

  test "production may give the account features; testing may give Tester" do
    assert :ok = InstanceGuard.check(:prod, "production", [], &keys/1)
    assert :ok = InstanceGuard.check(:prod, nil, ["Player"], &keys/1)
    assert :ok = InstanceGuard.check(:prod, "testing", ["Tester"], &keys/1)
    assert :ok = InstanceGuard.check(:prod, "staging", ["Tester"], &keys/1)
    assert :ok = InstanceGuard.check(:prod, "prod", ["Player"], &keys/1)
  end

  test "dev only logs; test does nothing" do
    assert {:info, _} = InstanceGuard.check(:dev, nil, ["Tester"], &keys/1)
    assert :ok = InstanceGuard.check(:dev, nil, [], &keys/1)
    assert :ok = InstanceGuard.check(:test, "production", ["Super Admin"], &keys/1)
  end

  describe "enforce!/0" do
    setup do
      saved =
        for k <- [:config_env, :instance, :gm_commands_for_all],
            do: {k, Application.get_env(:bezgelor_world, k)}

      on_exit(fn ->
        for {k, v} <- saved do
          if v == nil,
            do: Application.delete_env(:bezgelor_world, k),
            else: Application.put_env(:bezgelor_world, k, v)
        end
      end)
    end

    test "a production release with Tester as a default role does not start" do
      Application.put_env(:bezgelor_world, :config_env, :prod)
      Application.put_env(:bezgelor_world, :instance, name: "production", default_roles: "Tester")
      assert_raise RuntimeError, ~r/refusing to start/, fn -> InstanceGuard.enforce!() end

      # Nor one whose name is not on the allow-list.
      Application.put_env(:bezgelor_world, :instance, name: "live", default_roles: "Tester")
      assert_raise RuntimeError, ~r/refusing to start.*"live"/, fn -> InstanceGuard.enforce!() end

      Application.put_env(:bezgelor_world, :instance, name: "testing", default_roles: "Tester")
      assert :ok = InstanceGuard.enforce!()
    end

    test "dev with gm_commands_for_all and no instance starts as before" do
      Application.put_env(:bezgelor_world, :config_env, :dev)
      Application.put_env(:bezgelor_world, :gm_commands_for_all, true)
      Application.delete_env(:bezgelor_world, :instance)
      assert :ok = InstanceGuard.enforce!()
      assert {:warn, _} = BezgelorWorld.GmGuard.check(:dev, true, false)
    end
  end

  describe "config/runtime.exs" do
    setup do
      saved = for k <- ~w(INSTANCE_NAME INSTANCE_DEFAULT_ROLES), do: {k, System.get_env(k)}

      on_exit(fn ->
        for {k, v} <- saved, do: if(v, do: System.put_env(k, v), else: System.delete_env(k))
      end)
    end

    defp instance_config do
      @runtime
      |> Config.Reader.read!(env: :dev, target: :host)
      |> get_in([:bezgelor_world, :instance])
    end

    test "INSTANCE_NAME=testing without INSTANCE_DEFAULT_ROLES gives everyone Tester" do
      System.put_env("INSTANCE_NAME", "testing")
      System.delete_env("INSTANCE_DEFAULT_ROLES")
      config = instance_config()
      assert config[:name] == "testing"
      assert BezgelorCore.Realm.parse_roles(config[:default_roles]) == ["Tester"]

      System.put_env("INSTANCE_DEFAULT_ROLES", "")
      assert BezgelorCore.Realm.parse_roles(instance_config()[:default_roles]) == []
    end

    test "a development node without INSTANCE_NAME has no instance settings" do
      System.delete_env("INSTANCE_NAME")
      System.delete_env("INSTANCE_DEFAULT_ROLES")
      assert instance_config() == nil
    end
  end
end
