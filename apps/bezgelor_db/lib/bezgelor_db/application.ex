defmodule BezgelorDb.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      BezgelorDb.Repo,
      # Encrypted TOTP secrets, used by the portal and the auth server
      BezgelorDb.Vault
    ]

    # Per-character write-behind, after the Repo: it stops first and writes what is queued.
    children = children ++ BezgelorDb.WriteBehind.children()

    opts = [strategy: :one_for_one, name: BezgelorDb.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
