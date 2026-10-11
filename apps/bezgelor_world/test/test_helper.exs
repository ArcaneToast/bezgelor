# Client-oracle tests need the local WildStar client; see BezgelorProtocol.ClientOracle.
oracle_exclude = if BezgelorProtocol.ClientOracle.available?(), do: [], else: [:client_oracle]

# Quest logs, experience and currency of players in zone instances are kept in
# memory (no database in these tests).
Application.put_env(:bezgelor_world, :quest_store, BezgelorWorld.Quest.MemoryStore)

ExUnit.start(exclude: oracle_exclude)
