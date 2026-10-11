# Client-oracle tests need the (non-redistributable) WildStar client binary and the
# local reverse-engineering workspace; see BezgelorProtocol.ClientOracle.
exclude = if BezgelorProtocol.ClientOracle.available?(), do: [], else: [:client_oracle]
BezgelorDb.DataCase.start_exunit(exclude: exclude)
