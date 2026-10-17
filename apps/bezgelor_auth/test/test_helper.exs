# Don't start the application's listener during tests (integration tests start their own).
Application.put_env(:bezgelor_auth, :start_server, false)

# Database tests run when PostgreSQL is reachable (REQUIRE_DATABASE=1 makes that an error).
{client_exclude, client_include} = BezgelorData.DataDir.test_tags()
BezgelorDb.DataCase.start_exunit(exclude: client_exclude, include: client_include)
