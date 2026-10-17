# Don't start the application during tests
Application.put_env(:bezgelor_realm, :start_server, false)

# Database tests run when PostgreSQL is reachable (REQUIRE_DATABASE=1 makes that an error);
# client-data tests need the extracted client tables (BezgelorData.DataDir).
# See the Testing section of AGENTS.md.
{client_exclude, client_include} = BezgelorData.DataDir.test_tags()
BezgelorDb.DataCase.start_exunit(exclude: client_exclude, include: client_include)
