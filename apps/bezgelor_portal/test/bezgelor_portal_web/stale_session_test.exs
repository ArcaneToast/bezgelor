defmodule BezgelorPortalWeb.StaleSessionTest do
  @moduledoc """
  A browser can hold a session for an account that was deleted. The sign-in and sign-up pages used to
  send it to the dashboard, which sent it back to sign in: a redirect loop on the site's Play Now and
  Log in buttons. They now show the page when the account no longer exists.
  """

  use BezgelorPortalWeb.ConnCase, async: false

  import Phoenix.LiveViewTest

  setup do
    owner = Ecto.Adapters.SQL.Sandbox.start_owner!(BezgelorDb.Repo, shared: true)
    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(owner) end)
    :ok
  end

  defp with_session(account_id) do
    Plug.Test.init_test_session(build_conn(), %{"current_account_id" => account_id})
  end

  test "the sign-in page opens for a session whose account was deleted" do
    {:ok, _view, html} = live(with_session(2_000_000_000), ~p"/login")
    assert html =~ "Sign In"
  end

  test "the sign-up page opens for a session whose account was deleted" do
    {:ok, _view, html} = live(with_session(2_000_000_000), ~p"/register")
    assert html =~ "Create Account"
  end

  test "a session whose account exists still goes to the dashboard" do
    {:ok, account} = BezgelorDb.Accounts.register_account("stale-#{System.unique_integer([:positive])}@example.invalid", "A1bbbbbbbbbbbb")
    assert {:error, {:live_redirect, %{to: "/dashboard"}}} = live(with_session(account.id), ~p"/login")
  end
end
