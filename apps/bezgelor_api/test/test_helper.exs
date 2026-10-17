# Health checks query the database; tests tagged :database run when PostgreSQL answers.
{client_exclude, client_include} = BezgelorData.DataDir.test_tags()
BezgelorDb.DataCase.start_exunit(exclude: client_exclude, include: client_include)
