defmodule BezgelorDb.AccountsTest do
  use BezgelorDb.DataCase
  alias BezgelorDb.{Accounts, Repo}
  alias BezgelorDb.Schema.Account

  describe "get_by_email/1" do
    test "returns nil when account does not exist" do
      assert Accounts.get_by_email("nonexistent@test.com") == nil
    end

    test "finds account by email (case insensitive)" do
      email = "test#{System.unique_integer([:positive])}@example.com"
      {:ok, account} = create_test_account(email)

      # Should find with exact case
      found = Accounts.get_by_email(email)
      assert found.id == account.id

      # Should find with uppercase
      found_upper = Accounts.get_by_email(String.upcase(email))
      assert found_upper.id == account.id
    end
  end

  describe "get_by_token/2" do
    test "returns nil when token doesn't match" do
      email = "token_test#{System.unique_integer([:positive])}@example.com"
      {:ok, _account} = create_test_account(email)

      assert Accounts.get_by_token(email, "wrong_token") == nil
    end

    test "finds account by email and token" do
      email = "token_test2#{System.unique_integer([:positive])}@example.com"
      token = "test_game_token_#{System.unique_integer()}"
      {:ok, account} = create_test_account(email)
      {:ok, account} = Accounts.update_game_token(account, token)

      found = Accounts.get_by_token(email, token)
      assert found.id == account.id
      assert found.game_token == token
    end
  end

  describe "update_game_token/2" do
    test "updates account game token" do
      email = "game_token_test#{System.unique_integer([:positive])}@example.com"
      {:ok, account} = create_test_account(email)

      token = "new_game_token_#{System.unique_integer()}"
      {:ok, updated} = Accounts.update_game_token(account, token)

      assert updated.game_token == token
    end
  end

  describe "consume_game_token/3 (issue #105)" do
    setup do
      email = "consume#{System.unique_integer([:positive])}@example.com"
      {:ok, account} = create_test_account(email)
      token = "TOKEN#{System.unique_integer([:positive])}"
      {:ok, account} = Accounts.update_game_token(account, token)
      %{email: email, token: token, account: account}
    end

    test "update_game_token stamps the issue time", %{account: account} do
      assert %DateTime{} = account.game_token_issued_at
      assert DateTime.diff(DateTime.utc_now(), account.game_token_issued_at) < 5
    end

    test "accepts a fresh token once and clears it", %{email: email, token: token, account: account} do
      assert {:ok, redeemed} = Accounts.consume_game_token(email, token)
      assert redeemed.id == account.id

      reloaded = Repo.get!(Account, account.id)
      assert reloaded.game_token == nil
      assert reloaded.game_token_issued_at == nil

      assert {:error, :invalid_token} = Accounts.consume_game_token(email, token)
    end

    test "the email is case-insensitive", %{email: email, token: token} do
      assert {:ok, _} = Accounts.consume_game_token(String.upcase(email), token)
    end

    test "a token past its lifetime is refused and spent", %{email: email, token: token, account: account} do
      later = DateTime.add(DateTime.utc_now(), 121, :second)
      assert {:error, :token_expired} = Accounts.consume_game_token(email, token, now: later)
      assert Repo.get!(Account, account.id).game_token == nil
      # not retried successfully afterwards, even with the clock back
      assert {:error, :invalid_token} = Accounts.consume_game_token(email, token)
    end

    test "the lifetime is configurable per call and just inside it is accepted", %{email: email, token: token} do
      almost = DateTime.add(DateTime.utc_now(), 119, :second)
      assert {:ok, _} = Accounts.consume_game_token(email, token, now: almost)
    end

    test "a wrong token is refused and leaves the real one alone", %{email: email, token: token, account: account} do
      assert {:error, :invalid_token} = Accounts.consume_game_token(email, "WRONG")
      assert Repo.get!(Account, account.id).game_token == token
      assert {:ok, _} = Accounts.consume_game_token(email, token)
    end

    test "a token without an issue time (issued before the migration) is refused", %{email: email, token: token, account: account} do
      account |> Ecto.Changeset.change(game_token_issued_at: nil) |> Repo.update!()
      assert {:error, :token_expired} = Accounts.consume_game_token(email, token)
    end

    test "two concurrent redemptions: exactly one wins", %{email: email, token: token} do
      parent = self()

      results =
        for _ <- 1..8 do
          Task.async(fn ->
            Process.put(:"$callers", [parent])
            Accounts.consume_game_token(email, token)
          end)
        end
        |> Task.await_many()

      assert Enum.count(results, &match?({:ok, _}, &1)) == 1
    end

    test "a new token replaces the old one", %{email: email, token: token, account: account} do
      {:ok, _} = Accounts.update_game_token(account, "NEWER")
      assert {:error, :invalid_token} = Accounts.consume_game_token(email, token)
      assert {:ok, _} = Accounts.consume_game_token(email, "NEWER")
    end
  end

  describe "update_session_key/2" do
    test "updates account session key" do
      email = "session_test#{System.unique_integer([:positive])}@example.com"
      {:ok, account} = create_test_account(email)

      key = "session_key_#{System.unique_integer()}"
      {:ok, updated} = Accounts.update_session_key(account, key)

      assert updated.session_key == key
    end
  end

  describe "create_account/2" do
    test "creates account with salt and verifier" do
      email = "new#{System.unique_integer([:positive])}@example.com"
      password = "test_password123"

      {:ok, account} = Accounts.create_account(email, password)

      assert account.email == String.downcase(email)
      assert account.salt != nil
      assert account.verifier != nil
      assert String.length(account.salt) == 32  # 16 bytes hex encoded
    end

    test "fails with duplicate email" do
      email = "dup#{System.unique_integer([:positive])}@example.com"

      {:ok, _} = Accounts.create_account(email, "pass1")
      {:error, changeset} = Accounts.create_account(email, "pass2")

      assert changeset.errors[:email] != nil
    end
  end

  # Helper to create test accounts
  defp create_test_account(email) do
    salt = Base.encode16(:crypto.strong_rand_bytes(16))
    verifier = Base.encode16(:crypto.strong_rand_bytes(128))

    %Account{}
    |> Account.changeset(%{
      email: email,
      salt: salt,
      verifier: verifier
    })
    |> Repo.insert()
  end
end
