# Client-oracle tests need the local WildStar client; see BezgelorProtocol.ClientOracle.
oracle_exclude = if BezgelorProtocol.ClientOracle.available?(), do: [], else: [:client_oracle]
ExUnit.start(exclude: oracle_exclude)
