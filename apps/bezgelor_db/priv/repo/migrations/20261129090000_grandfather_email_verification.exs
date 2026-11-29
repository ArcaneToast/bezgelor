defmodule BezgelorDb.Repo.Migrations.GrandfatherEmailVerification do
  @moduledoc """
  Signing in (the website and the game login) now requires a verified email address. Accounts
  that exist when this migration runs were made while verification was not required, so they are
  marked verified now and nobody who signed up before the change is locked out.

  Sets `email_verified_at` to the current UTC time, truncated to whole seconds, on every account
  where it is NULL. Accounts that are already verified keep their date. Only rows that are NULL
  are touched, so running the statement again changes nothing that is already set; Ecto runs the
  migration once. How many rows it changes depends on the database it runs on; the count is in
  the log line below.

  Down does nothing: once applied, a grandfathered row cannot be told apart from an account that
  verified by email, and clearing dates would lock real players out.
  """
  use Ecto.Migration

  require Logger

  def up do
    execute(fn -> grandfather(repo()) end)
  end

  def down, do: :ok

  @doc false
  # The statement, callable from a test with the test repo.
  def grandfather(repo) do
    %{num_rows: count} =
      repo.query!(
        """
        UPDATE accounts
        SET email_verified_at = date_trunc('second', now() AT TIME ZONE 'UTC')
        WHERE email_verified_at IS NULL
        """,
        []
      )

    Logger.info("grandfathered #{count} account(s) without a verified email")
    count
  end
end
