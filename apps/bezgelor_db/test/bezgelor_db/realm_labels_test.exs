defmodule BezgelorDb.RealmLabelsTest do
  @moduledoc """
  Records say which server instance (realm) they belong to (docs/design/instances.md): a bug report
  and an audit entry are stamped with this node's realm; a notice and a role assignment can be
  limited to one realm, and nil means every realm.
  """
  # Changes the realm id in application env: not async.
  use BezgelorDb.DataCase, async: false
  @moduletag no_client_data: :database

  alias BezgelorDb.{Accounts, Authorization, BugReports, Notices}
  alias BezgelorDb.Authorization.Sync
  alias BezgelorDb.Schema.BugReport

  setup do
    previous = Application.get_env(:bezgelor_realm, :realm_id)
    Application.put_env(:bezgelor_realm, :realm_id, 2)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_realm, :realm_id, previous),
        else: Application.delete_env(:bezgelor_realm, :realm_id)
    end)

    {:ok, account} =
      Accounts.create_account("realm#{System.unique_integer([:positive])}@test.local", "password")

    {:ok, account: account}
  end

  test "a bug report is stamped with this realm unless it names one", %{account: account} do
    {:ok, report} = BugReports.create(%{account_id: account.id, source: "chat", area: "quest"})
    assert report.realm_id == 2

    {:ok, other} =
      BugReports.create(%{account_id: account.id, source: "chat", area: "quest", realm_id: 1})

    assert other.realm_id == 1
    assert BugReport.realm_id(%BugReport{realm_id: nil}) == 2
  end

  test "the retest queue holds this realm's fixed reports and the ones from before realms", %{
    account: account
  } do
    for realm_id <- [2, 1] do
      {:ok, r} =
        BugReports.create(%{
          account_id: account.id,
          source: "chat",
          area: "quest",
          realm_id: realm_id
        })

      {:ok, _} = BugReports.update(r, %{status: "fixed"})
    end

    assert [%{realm_id: 2}] = BugReports.fixed_for_account(account.id)
  end

  test "an audit entry is stamped with this realm", %{account: account} do
    {:ok, entry} = Authorization.log_action(account, "test.action", "account", account.id)
    assert entry.realm_id == 2
  end

  test "a notice for another realm is not shown here; nil is every realm" do
    attrs = %{kind: "other", status: "published", delivery: "chat"}
    {:ok, everywhere} = Notices.create(Map.put(attrs, :title, "Everyone"))
    {:ok, here} = Notices.create(Map.merge(attrs, %{title: "Testing only", realm_id: 2}))
    {:ok, elsewhere} = Notices.create(Map.merge(attrs, %{title: "Production only", realm_id: 1}))

    ids = Enum.map(Notices.active(), & &1.id)
    assert everywhere.id in ids
    assert here.id in ids
    refute elsewhere.id in ids
  end

  test "a role assigned for another realm does not hold here", %{account: account} do
    ExUnit.CaptureIO.capture_io(fn -> Sync.run() end)
    gm = Authorization.get_role_by_name("Game Master")

    {:ok, assignment} = Authorization.assign_role(account, gm, nil, realm_id: 1)
    assert assignment.realm_id == 1
    refute Authorization.has_permission?(account, "characters.teleport")
    refute "Game Master" in Enum.map(Authorization.get_account_roles(account), & &1.name)

    {:ok, 1} = Authorization.remove_role(account, gm)
    {:ok, _} = Authorization.assign_role(account, gm, nil, realm_id: 2)
    assert Authorization.has_permission?(account, "characters.teleport")
    assert "Game Master" in Enum.map(Authorization.get_account_roles(account), & &1.name)
  end
end
