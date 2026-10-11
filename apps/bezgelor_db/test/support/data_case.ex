defmodule BezgelorDb.DataCase do
  @moduledoc """
  Case template for tests that touch the database.

  Checks out a sandbox connection for the test and shares it with every process
  the test starts (`shared: true`, unless the test module is `async: true`), and
  removes it again on exit. Tests using this template are tagged `:database`.

  Also provides fixture helpers so that tests do not have to know which attributes
  a valid character needs: a realm, and a `{race, faction}` pair from the client's
  CharacterCreation table (race 0 is not a playable race).

  Other apps can use it too: bezgelor_db compiles `test/support` in the test
  environment.
  """

  use ExUnit.CaseTemplate

  alias BezgelorDb.{Accounts, Characters, Realms, Repo}

  using do
    quote do
      import BezgelorDb.DataCase

      @moduletag :database
    end
  end

  setup tags do
    pid = Ecto.Adapters.SQL.Sandbox.start_owner!(Repo, shared: not tags[:async])
    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(pid) end)
    :ok
  end

  @doc "Returns the first realm, creating one if the table is empty."
  def ensure_realm do
    case Realms.list_realms() do
      [realm | _] ->
        realm

      [] ->
        {:ok, realm} =
          Realms.create_realm(%{name: "Test", address: "127.0.0.1", port: 24000, type: :pve})

        realm
    end
  end

  @doc "Creates an account with a unique email."
  def create_account(prefix \\ "test") do
    email = "#{prefix}#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    account
  end

  @doc """
  Valid attributes for `Characters.create_character/2,3`: a unique name, the first
  realm and an Exile Human (race 1, faction 167; the Dominion side is faction 166).
  Pass `overrides` to change any of them.
  """
  def character_attrs(overrides \\ %{}) do
    Map.merge(
      %{
        realm_id: ensure_realm().id,
        name: "Hero#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        faction_id: 167,
        world_id: 1,
        world_zone_id: 1
      },
      Map.new(overrides)
    )
  end

  @doc "Creates a character for `account_id`; returns the `create_character` result."
  def create_character(account_id, overrides \\ %{}) do
    Characters.create_character(account_id, character_attrs(overrides))
  end

  @doc "Creates a character, raising unless it succeeds."
  def create_character!(account_id, overrides \\ %{}) do
    {:ok, character} = create_character(account_id, overrides)
    character
  end

  @doc "Creates an account and a character on it; returns `{account, character}`."
  def account_with_character(overrides \\ %{}) do
    account = create_account("char")
    {account, create_character!(account.id, overrides)}
  end

  @doc """
  Extracts errors from a changeset as a map of field => [error messages].
  """
  def errors_on(changeset) do
    Ecto.Changeset.traverse_errors(changeset, fn {message, opts} ->
      Regex.replace(~r"%{(\w+)}", message, fn _, key ->
        opts |> Keyword.get(String.to_existing_atom(key), key) |> to_string()
      end)
    end)
  end
end
