# Client-data and third-party tests skip themselves when their files are absent
# (BezgelorData.DataDir); only the :no_client_data tests then run.
{client_exclude, client_include} = BezgelorData.DataDir.test_tags()

# Client-oracle tests need the (non-redistributable) WildStar client binary and the
# local reverse-engineering workspace; see BezgelorProtocol.ClientOracle.
exclude = if BezgelorProtocol.ClientOracle.available?(), do: [], else: [:client_oracle]
BezgelorDb.DataCase.start_exunit(exclude: client_exclude ++ exclude, include: client_include)
