defmodule BezgelorPortalWeb.Admin.UserVerifyEmailTest do
  @moduledoc """
  The support path for a player whose verification email does not arrive: signing in needs a
  verified email, so an administrator with `users.reset_password` can mark the address verified
  on the account's admin page. The action is audited as `user.verify_email`.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data
  @moduletag permissions: ["users.view", "users.reset_password"]

  import Ecto.Query

  alias BezgelorDb.{Accounts, Repo}
  alias BezgelorDb.Schema.{Account, AdminAuditLog}

  defp unverified_player do
    {:ok, account} =
      Accounts.register_account(
        "unverified#{System.unique_integer([:positive])}@test.local",
        "password123"
      )

    refute Accounts.email_verified?(account)
    account
  end

  test "marks the email verified, writes an audit entry, and the player can then sign in", %{
    conn: conn,
    admin: admin
  } do
    user = unverified_player()

    assert {:error, :email_not_verified} =
             BezgelorPortal.Auth.authenticate(user.email, "password123")

    {:ok, view, html} = live(conn, ~p"/admin/users/#{user.id}")
    assert html =~ "Not verified"
    assert has_element?(view, "#mark-email-verified")

    html = render_click(view, "mark_email_verified", %{})
    assert html =~ "marked verified"
    refute has_element?(view, "#mark-email-verified")
    assert Accounts.email_verified?(Repo.get!(Account, user.id))

    assert [log] =
             Repo.all(
               from(l in AdminAuditLog,
                 where:
                   l.action == "user.verify_email" and l.target_id == ^user.id and
                     l.admin_account_id == ^admin.id
               )
             )

    assert log.target_type == "account"
    assert log.details["email"] == user.email

    assert {:ok, _} = BezgelorPortal.Auth.authenticate(user.email, "password123")
  end

  test "no button for an account that is already verified", %{conn: conn} do
    {:ok, user} =
      Accounts.create_account(
        "verified#{System.unique_integer([:positive])}@test.local",
        "password123"
      )

    {:ok, view, _html} = live(conn, ~p"/admin/users/#{user.id}")
    refute has_element?(view, "#mark-email-verified")
  end

  @tag permissions: ["users.view"]
  test "no action without users.reset_password", %{conn: conn} do
    user = unverified_player()
    {:ok, view, _html} = live(conn, ~p"/admin/users/#{user.id}")
    refute has_element?(view, "#mark-email-verified")
    assert render_click(view, "mark_email_verified", %{}) =~ "permission"
    refute Accounts.email_verified?(Repo.get!(Account, user.id))

    assert Repo.all(
             from(l in AdminAuditLog,
               where: l.action == "user.verify_email" and l.target_id == ^user.id
             )
           ) == []
  end
end
