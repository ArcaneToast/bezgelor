# Database tests are excluded unless run with `--include database`; see the Testing
# section of AGENTS.md. Each one checks out its own sandbox connection (BezgelorDb.DataCase).
ExUnit.start(exclude: [:database])

Ecto.Adapters.SQL.Sandbox.mode(BezgelorDb.Repo, :manual)
