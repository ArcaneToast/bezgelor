defmodule BezgelorDb.Release do
  @moduledoc """
  Database tasks for a `mix release`, where Mix is not available. Run them with the
  release's `eval` command; the release reads its configuration (DATABASE_URL and the rest)
  from the environment as it does when it starts:

      bin/bezgelor eval "BezgelorDb.Release.migrate()"
      bin/bezgelor eval "BezgelorDb.Release.seed()"
      bin/bezgelor eval 'BezgelorDb.Release.grant_role("me@example.com", "Super Admin")'
      bin/bezgelor eval "BezgelorDb.Release.rollback(BezgelorDb.Repo, 20260101000000)"

  `deploy/deploy.sh` runs `migrate/0` and `seed/0` on every deploy (docs/deploy/README.md).
  """

  require Logger

  @app :bezgelor_db

  @doc "Run every pending migration of every repository."
  @spec migrate() :: :ok
  def migrate do
    load_app()

    for repo <- repos() do
      {:ok, _, _} = Ecto.Migrator.with_repo(repo, &Ecto.Migrator.run(&1, :up, all: true))
    end

    :ok
  end

  @doc "Roll `repo` back to (and including the down of everything after) migration `version`."
  @spec rollback(module(), integer()) :: :ok
  def rollback(repo, version) do
    load_app()
    {:ok, _, _} = Ecto.Migrator.with_repo(repo, &Ecto.Migrator.run(&1, :down, to: version))
    :ok
  end

  @doc """
  The idempotent production seeds: the permissions and roles (`priv/repo/seeds/`, through
  `BezgelorDb.Authorization.Sync`; docs/design/roles-and-permissions.md) and this
  server's realm row, whose address and port come from the world server's configuration
  (`WORLD_PUBLIC_ADDRESS`, `WORLD_PORT`, `REALM_ID`, `REALM_NAME`). Unlike `priv/repo/seeds.exs`
  it adds no second (test) realm, which would show players an unreachable realm.
  """
  @spec seed() :: :ok
  def seed do
    load_app()

    for app <- [:bezgelor_realm, :bezgelor_world], do: Application.load(app)

    {:ok, _, _} =
      Ecto.Migrator.with_repo(BezgelorDb.Repo, fn _repo ->
        seeds = Application.app_dir(@app, "priv/repo/seeds")

        for file <- ["permissions.exs", "roles.exs"] do
          Code.eval_file(Path.join(seeds, file))
        end

        upsert_realm()
      end)

    :ok
  end

  @doc """
  Give the account with `email` the role `role_name` (a built-in role: "Player", "Moderator",
  "Game Master", "Senior GM", "Admin" or "Super Admin", see `BezgelorDb.Authorization.Rules`; or
  one made on the website). Used once for the first administrator after they have signed up on the
  website.
  """
  @spec grant_role(String.t(), String.t()) :: :ok | {:error, term()}
  def grant_role(email, role_name) do
    load_app()

    {:ok, result, _} =
      Ecto.Migrator.with_repo(BezgelorDb.Repo, fn _repo ->
        with {:account, account} when not is_nil(account) <-
               {:account, BezgelorDb.Accounts.get_by_email(email)},
             {:role, role} when not is_nil(role) <-
               {:role, BezgelorDb.Authorization.get_role_by_name(role_name)} do
          case BezgelorDb.Authorization.assign_role(account, role) do
            {:ok, _} -> :ok
            {:error, :already_assigned} -> :ok
            {:error, changeset} -> {:error, changeset}
          end
        else
          {:account, nil} -> {:error, {:no_account, email}}
          {:role, nil} -> {:error, {:no_role, role_name}}
        end
      end)

    IO.puts("grant_role #{email} #{role_name}: #{inspect(result)}")
    result
  end

  defp upsert_realm do
    alias BezgelorDb.Repo
    alias BezgelorDb.Schema.Realm

    world = Application.get_all_env(:bezgelor_world)
    id = BezgelorCore.Realm.id()

    attrs = %{
      # The realm list shows the instance label after the name ("Bezgelor - Testing").
      name: BezgelorCore.Realm.display_name(),
      address: Keyword.get(world, :public_address, "127.0.0.1"),
      port: Keyword.get(world, :port, 24000),
      type: Application.get_env(:bezgelor_realm, :realm_type, :pve),
      flags: Application.get_env(:bezgelor_realm, :realm_flags, 0),
      note_text_id: Application.get_env(:bezgelor_realm, :realm_note_text_id, 0)
    }

    realm = Repo.get(Realm, id) || %Realm{id: id}

    realm
    |> Realm.changeset(attrs)
    |> Repo.insert_or_update!()

    IO.puts("Realm #{id} #{attrs.name}: #{attrs.address}:#{attrs.port} (#{attrs.type})")
  end

  defp repos, do: Application.fetch_env!(@app, :ecto_repos)

  defp load_app do
    # `eval` does not start the applications; :ssl is started for a DATABASE_URL with ssl=true.
    Application.ensure_all_started(:ssl)
    Application.load(@app)
  end
end
