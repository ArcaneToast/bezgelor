# Client-oracle tests need the local WildStar client; see BezgelorProtocol.ClientOracle.
oracle_exclude = if BezgelorProtocol.ClientOracle.available?(), do: [], else: [:client_oracle]

# Quest logs, experience and currency of players in zone instances are kept in
# memory (no database in these tests).
Application.put_env(:bezgelor_world, :quest_store, BezgelorWorld.Quest.MemoryStore)
Application.put_env(:bezgelor_world, :path_store, BezgelorWorld.Path.MemoryStore)
Application.put_env(:bezgelor_world, :duel_store, BezgelorWorld.Duel.MemoryStore)
Application.put_env(:bezgelor_world, :progress_store, BezgelorWorld.Progress.MemoryStore)
Application.put_env(:bezgelor_world, :ability_store, :memory)

# Spell effects land after their Spell4Effects delayTime (Kick: 166 ms).
BezgelorDb.DataCase.start_exunit(exclude: oracle_exclude, assert_receive_timeout: 1_000)
