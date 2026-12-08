defmodule BezgelorDb.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      BezgelorDb.Repo,
      # Encrypted TOTP secrets, used by the portal and the auth server
      BezgelorDb.Vault,
      # What characters wear, in memory
      BezgelorDb.WornCache
    ]

    # Per-character write-behind, after the Repo: it stops first and writes what is queued.
    children = children ++ BezgelorDb.WriteBehind.children()

    # The permission registry and role rules into the database (BezgelorDb.Authorization.Sync).
    children =
      if Application.get_env(:bezgelor_db, :sync_permissions_at_boot, true),
        do: children ++ [BezgelorDb.Authorization.Sync],
        else: children

    opts = [strategy: :one_for_one, name: BezgelorDb.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
