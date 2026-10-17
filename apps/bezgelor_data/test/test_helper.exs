# Client-data tests need the extracted WildStar client tables (BezgelorData.DataDir);
# without them only the :no_client_data tests run. Third-party files (archived pages,
# vendor stock) absent from the public repository skip their own tests.
{exclude, include} = BezgelorData.DataDir.test_tags()
ExUnit.start(exclude: exclude, include: include)
