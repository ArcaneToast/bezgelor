defmodule BezgelorWorld.Scripts.RedmoonTerror.Laveka do
  @moduledoc """
  Laveka the Dark-Hearted (objective 4621; Creature2 65997): the encounter block in `redmoon-terror.json` plus
  the barriers. Research: `docs/raids/redmoon-terror.md` ("7. Laveka the Dark-Hearted").

    * **The barriers** (reference: RaidCore `Laveka.lua`, midphases at 75, 50 and 25 %; Spell4 87774 Barrier of
      Souls "Invulnerability", the transitions Cacophony of Souls 75591 and Rend the Spirit Veil 75595, both
      10 s casts): Laveka can't be hurt and a host of Tortured Apparitions (65998) comes out of the Realm of the
      Dead. Our reading is designed: twenty-five Apparitions (the number "Destroy 25 Tortured Apparitions
      within 15 seconds, then defeat Laveka", 5354, asks for) ring her at 14 m; the barrier falls when they are
      all dead or after 45 s, and she comes back. The map script counts the Apparitions killed within 15 s for
      the challenge.
    * The first adds (35 s), the Risen Titan (75 s in a midphase, 90 s), Soul Eater (76 s, then 61 s), Soulfire,
      Expulsion of Souls and Essence Void are the JSON's.

  The two realms (Spell4 75440 Realm of the Living, 75528 Realm of the Dead, a ChangePhase effect: what dies
  in the one goes to the other), Echoes of the Afterlife (75525), the Soul Eaters' orbits and Laveka's Furnace
  are not built; the Shade of Laveka (74830, "Spirit Form", the hard mode of 5268) neither.

  Script state for the simulator: `barrier` (`%{n, until}`), `barriers`.
  """
  use BezgelorWorld.Script.Encounter

  require Logger

  alias BezgelorWorld.Script.{Context, Encounter}
  alias BezgelorWorld.Scripts.RedmoonTerror.Fight

  @apparition 65_998
  @ghosts 25
  @ring 14.0
  @barrier_ms 45_000
  @check_ms 1_000
  @transitions [75_591, 75_595, 87_789]

  def ghosts, do: @ghosts

  @impl true
  def on_load(ctx), do: Encounter.chain(super(ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), %{barrier: nil, barriers: 0})} end)

  @impl true
  def on_signal("barrier", _data, ctx) do
    s = state(ctx)

    if s.barrier != nil do
      :ok
    else
      n = s.barriers + 1
      at = Context.owner(ctx).position
      Logger.info("[Script] Laveka: barrier #{n}, #{@ghosts} Apparitions", zone_id: ctx.world_id)
      Fight.mechanic(ctx, "Laveka the Dark-Hearted", "barrier", "started_#{n}")

      ghosts = for p <- Fight.ring(at, @ghosts, @ring), do: {:spawn, @apparition, p, %{tag: {:ghosts, n}, faction: 1209, level: 50, aggro: true}}

      {[{:set_flags, :self, %{invulnerable: true}}] ++ ghosts ++ [{:cast, :self, Enum.at(@transitions, n - 1), :self}, {:timer, :ghost_check, @check_ms}, {:timer, :barrier_end, @barrier_ms}],
       %{s | barrier: %{n: n, until: now(ctx) + @barrier_ms}, barriers: n}}
    end
  end

  def on_signal(name, data, ctx), do: super(name, data, ctx)

  @impl true
  def on_timer(:ghost_check, _data, ctx) do
    s = state(ctx)

    cond do
      s.barrier == nil ->
        :ok

      ghosts_alive(ctx, s.barrier.n) == 0 ->
        Logger.info("[Script] Laveka: the Apparitions are all dead, the barrier falls", zone_id: ctx.world_id)
        end_barrier(ctx, s, "cleared")

      true ->
        [{:timer, :ghost_check, @check_ms}]
    end
  end

  def on_timer(:barrier_end, _data, ctx) do
    s = state(ctx)
    if s.barrier != nil, do: end_barrier(ctx, s, "timeout"), else: :ok
  end

  def on_timer(name, data, ctx), do: super(name, data, ctx)

  defp ghosts_alive(ctx, n) do
    ctx |> Context.spawned({:ghosts, n}) |> Enum.count(fn g -> match?(%{alive?: true}, Context.creature(ctx, g)) end)
  end

  defp end_barrier(ctx, s, how) do
    Fight.mechanic(ctx, "Laveka the Dark-Hearted", "barrier", "over_#{how}")

    {[
       {:cancel_timer, :ghost_check},
       {:cancel_timer, :barrier_end},
       {:despawn, {:spawned, {:ghosts, s.barrier.n}}},
       {:set_flags, :self, %{invulnerable: false}},
       {:signal, :self, :phase, s.barrier.n + 1}
     ], %{s | barrier: nil}}
  end

  @impl true
  def on_evade(ctx) do
    Encounter.chain(super(ctx), ctx, fn ctx ->
      {for(n <- 1..3, do: {:despawn, {:spawned, {:ghosts, n}}}) ++
         [{:despawn, {:spawned, :boneclaws}}, {:despawn, {:spawned, :titans}}, {:set_flags, :self, %{invulnerable: false}}], Map.merge(state(ctx), %{barrier: nil, barriers: 0})}
    end)
  end
end
