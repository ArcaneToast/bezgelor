# Don't start the application during tests
Application.put_env(:bezgelor_realm, :start_server, false)

# Database tests run when PostgreSQL is reachable (REQUIRE_DATABASE=1 makes that an error);
# see the Testing section of AGENTS.md.
BezgelorDb.DataCase.start_exunit()
