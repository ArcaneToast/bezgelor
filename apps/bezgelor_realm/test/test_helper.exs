# Don't start the application during tests
Application.put_env(:bezgelor_realm, :start_server, false)

# Database tests (BezgelorDb.DataCase) are excluded unless run with `--include database`;
# see the Testing section of AGENTS.md.
ExUnit.start(exclude: [:database])

Ecto.Adapters.SQL.Sandbox.mode(BezgelorDb.Repo, :manual)
