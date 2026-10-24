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
end
