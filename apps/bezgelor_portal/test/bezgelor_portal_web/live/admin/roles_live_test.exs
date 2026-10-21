defmodule BezgelorPortalWeb.Admin.RolesLiveTest do
  @moduledoc """
  The Role Management page checks `roles.create`, `roles.edit` and `roles.delete`; the seeds must
  define them and give them to Super Admin, or nobody can create, edit or delete a role.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data

  import ExUnit.CaptureIO

  alias BezgelorDb.Authorization

  @keys ["roles.create", "roles.edit", "roles.delete"]

  defp seed do
    dir = Application.app_dir(:bezgelor_db, "priv/repo/seeds")

    capture_io(fn ->
      for file <- ["permissions.exs", "roles.exs"], do: Code.eval_file(Path.join(dir, file))
    end)
  end

  test "the seeds define the role permissions and give them to Super Admin only" do
    seed()

    roles = Map.new(Authorization.list_roles(), &{&1.name, Authorization.get_role_permissions(&1)})

    for key <- @keys do
      assert key in Enum.map(roles["Super Admin"], & &1.key)
      refute key in Enum.map(roles["Admin"], & &1.key)
    end
  end

  test "an admin with the role permissions sees the create button and the roles" do
    seed()
    account = admin_account(@keys ++ ["admin.manage_roles"])
    {:ok, role} = Authorization.create_role(%{name: "Custom #{System.unique_integer([:positive])}"})

    conn =
      Phoenix.ConnTest.build_conn()
      |> Phoenix.ConnTest.init_test_session(%{current_account_id: account.id})

    {:ok, view, _html} = live(conn, ~p"/admin/roles")
    assert render(view) =~ "Create Role"
    assert render(view) =~ role.name
  end
end
