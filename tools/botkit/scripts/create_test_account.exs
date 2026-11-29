# Create a game account for a bot on a server you run (the way the end-to-end tests make theirs:
# BezgelorDb.Accounts.create_account/2, which marks the email verified, since the game login
# refuses an account whose email is not verified). Starts only the database connection, so it
# can run beside a running server. From the repository root:
#
#     MIX_ENV=dev mix run --no-start tools/botkit/scripts/create_test_account.exs EMAIL PASSWORD
#
# An existing account keeps its password; if its email is not verified yet, it is marked
# verified. Players on someone else's server register on its website instead.

[email, password] =
  case System.argv() do
    [email, password] -> [email, password]
    _ -> raise "usage: mix run --no-start tools/botkit/scripts/create_test_account.exs EMAIL PASSWORD"
  end

{:ok, _} = Application.ensure_all_started(:ecto_sql)
{:ok, _} = Application.ensure_all_started(:postgrex)
{:ok, _} = BezgelorDb.Repo.start_link(pool_size: 1)

case BezgelorDb.Accounts.get_by_email(email) do
  nil ->
    {:ok, account} = BezgelorDb.Accounts.create_account(email, password)
    IO.puts("created account #{account.id} for #{email}")

  %{email_verified_at: nil} = account ->
    {:ok, _} = BezgelorDb.Accounts.verify_email(account)
    IO.puts("account #{account.id} for #{email} already exists; its email is now marked verified")

  account ->
    IO.puts("account #{account.id} for #{email} already exists; left as it is")
end
