defmodule BezgelorPortalWeb.PasswordLengthTest do
  @moduledoc """
  The game client's login box takes a limited password (6, 12 and 16 characters signed in with the
  real client, 24 did not), while the website used to take any length. A password the client cannot
  type made an account that could never log in, so the signup form refuses it with a message.
  """

  use BezgelorPortalWeb.ConnCase, async: false

  import Phoenix.LiveViewTest

  alias BezgelorDb.Accounts

  setup do
    owner = Ecto.Adapters.SQL.Sandbox.start_owner!(BezgelorDb.Repo, shared: true)
    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(owner) end)
    :ok
  end

  defp submit(password) do
    {:ok, view, _html} = live(build_conn(), ~p"/register")

    params = %{
      "registration" => %{
        "email" => "len-#{System.unique_integer([:positive])}@example.invalid",
        "password" => password,
        "password_confirmation" => password,
        "terms_accepted" => "true"
      }
    }

    {view, render_submit(view, "register", params)}
  end

  test "the longest password the website accepts is the one the client was proven to take" do
    assert Accounts.max_password_length() == 16
  end

  test "a password over the client's limit is refused with a message" do
    {_view, html} = submit(String.duplicate("a", 17) <> "1")
    assert html =~ "must be at most 16 characters"
  end

  test "a password of exactly the limit creates the account" do
    {view, _html} = submit("A1" <> String.duplicate("b", 14))
    assert_redirect(view, "/login")
  end
end
