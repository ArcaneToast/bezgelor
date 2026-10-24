defmodule BezgelorDb.Authorization.DefaultRolesTest do
  @moduledoc """
  The instance's default roles (docs/design/instances.md): on the testing realm every account holds
  the Tester role without an assignment; on production nobody does unless the role is assigned.
  The tester tools never make an account staff.
  """
  # Changes the instance configuration in application env: not async.
  use BezgelorDb.DataCase, async: false
  @moduletag no_client_data: :database

  alias BezgelorDb.{Accounts, Authorization}
  alias BezgelorDb.Authorization.{Registry, Sync}

  setup do
    ExUnit.CaptureIO.capture_io(fn -> Sync.run() end)
    previous = Application.get_env(:bezgelor_world, :instance)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_world, :instance, previous),
        else: Application.delete_env(:bezgelor_world, :instance)
    end)

    {:ok, account} =
      Accounts.create_account(
        "tester#{System.unique_integer([:positive])}@test.local",
        "password"
      )

    {:ok, account: account}
  end

  defp instance(opts), do: Application.put_env(:bezgelor_world, :instance, opts)

  test "on production an account is no tester", %{account: account} do
    instance(name: "production", default_roles: "")
    refute Authorization.has_permission?(account, "tester.tools")
    assert Authorization.instance_default_roles() == []
  end

  test "on the testing realm every account holds the tester tools, and is not staff", %{
    account: account
  } do
    instance(name: "testing", default_roles: [:tester])

    assert Authorization.has_permission?(account, "tester.tools")
    assert Authorization.has_permission?(account.id, "account.signature")
    assert "tester.tools" in Enum.map(Authorization.get_account_permissions(account), & &1.key)
    assert [%{name: "Tester"}] = Authorization.instance_default_roles()

    refute Authorization.has_any_permission?(account, Registry.staff_keys())
    refute Authorization.has_permission?(account, "quests.modify")
    refute Authorization.has_permission?(account, "characters.teleport")
    refute Authorization.has_permission?(account, "users.view")

    # The stored assignments are unchanged: the default role is not written to the account.
    refute "Tester" in Enum.map(Authorization.get_account_roles(account), & &1.name)
  end

  test "on production the Tester role works when it is assigned", %{account: account} do
    instance(name: "production", default_roles: "")
    {:ok, _} = Authorization.assign_role(account, Authorization.get_role_by_name("Tester"))

    assert Authorization.has_permission?(account, "tester.tools")
    refute Authorization.has_any_permission?(account, Registry.staff_keys())
  end

  test "a default role that does not exist grants nothing", %{account: account} do
    instance(name: "testing", default_roles: "Nobody")
    refute Authorization.has_permission?(account, "tester.tools")
    assert Authorization.has_permission?(account, "account.signature")
  end

  describe "a change to a default role after boot" do
    @describetag :capture_log

    setup do
      previous = Application.get_env(:bezgelor_world, :config_env)
      # As a release: the check is off in tests.
      Application.put_env(:bezgelor_world, :config_env, :prod)

      on_exit(fn ->
        if previous,
          do: Application.put_env(:bezgelor_world, :config_env, previous),
          else: Application.delete_env(:bezgelor_world, :config_env)
      end)

      :ok
    end

    defp key_id(key), do: Authorization.get_permission_by_key(key).id

    test "is refused where default roles may not grant tester or staff permissions" do
      instance(name: "production", default_roles: "Helpers")
      {:ok, helpers} = Authorization.create_role(%{name: "Helpers"})

      # Account features are fine; a staff key or the tester tools are not.
      assert {:ok, _} = Authorization.set_role_permissions(helpers, [key_id("account.signature")])

      for key <- ["users.view", "tester.tools"] do
        assert {:error, msg} = Authorization.set_role_permissions(helpers, [key_id(key)])
        assert msg =~ "Default roles may grant them only on an instance named testing or staging"
      end

      assert Enum.map(Authorization.get_role_permissions(helpers), & &1.key) == [
               "account.signature"
             ]

      # A rule that would grant them, a privileged role renamed into the default role, or one
      # created under its name.
      assert {:error, %Ecto.Changeset{errors: [name: _]}} =
               Authorization.update_role(helpers, %{rule: %{"include" => ["users.view"]}})

      {:ok, readers} =
        Authorization.create_role(%{name: "Readers", rule: %{"include" => ["users.view"]}})

      assert {:error, _} = Authorization.update_role(readers, %{name: "helpers"})
      assert {:ok, _} = Authorization.update_role(readers, %{description: "still not a default"})

      Authorization.delete_role(helpers)

      assert {:error, _} =
               Authorization.create_role(%{name: "Helpers", rule: %{"include" => ["users.view"]}})
    end

    test "any label not on the allow-list counts as production; testing and staging allow it" do
      {:ok, helpers} = Authorization.create_role(%{name: "Helpers"})

      for label <- [nil, "production", "prod", "live", "tesitng"] do
        instance(name: label, default_roles: "Helpers")

        assert {:error, _} = Authorization.set_role_permissions(helpers, [key_id("tester.tools")]),
               inspect(label)
      end

      for label <- ["testing", "staging"] do
        instance(name: label, default_roles: "Helpers")
        assert {:ok, _} = Authorization.set_role_permissions(helpers, [key_id("tester.tools")])
      end

      # A role that is not a default role here is not this check's business.
      instance(name: "production", default_roles: "")
      assert {:ok, _} = Authorization.set_role_permissions(helpers, [key_id("users.view")])
    end
  end
end
