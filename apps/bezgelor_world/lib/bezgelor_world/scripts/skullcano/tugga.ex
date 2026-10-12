defmodule BezgelorWorld.Scripts.Skullcano.Tugga do
  @moduledoc """
  Stew-Shaman Tugga (objective 321, optional; Creature2 24493 / 24898): the
  encounter block in `skullcano.json` (phases, rotation, tuning) plus what data
  can't say. Research: `docs/dungeons/skullcano.md`, `docs/research/2026-10-12-skullcano.md`.

    * **Into the Stew**: the cast (Spell4 63303, 1.5 s, interruptible through his
      interrupt armor) roots a random player in the pot (63304: Root and no abilities,
      20 s) when it completes; an interrupt that gets through stops it. The
      quick-time break of retail is not built (the root runs its 20 s: guess).
    * **Feeding Frenzy** (75%): his interrupt armor goes to 0 (Spell4 43556) and each
      interrupt that gets through raises it by one (74841), falling back after 20 s
      without one (74842 "Remove Increased Interrupt Armor": the 20 s is a guess).
    * **Devour Flesh** (41010): cast only when a piece of Flesh of the Fallen lies on the
      floor. When the cast ends the nearest piece still there is eaten (it
      goes, he is healed by the spell, challenge 941 "Stew-Shaman Tugga's Diet" is
      lost). A piece a player used first (`Skullcano.Meat`) is not his.

  Signals to the map script: `boss_engaged` / `boss_reset` / `boss_down` (the JSON's) and
  `meat_eaten`. Events: `encounter.mechanic`.
  """
  use BezgelorWorld.Script.Encounter

  require Logger

  alias BezgelorWorld.Script.{Context, Encounter}

  @stew 63_303
  @stew_root 63_304
  @stew_cast_ms 1_600
  @stew_root_ms 20_000
  @devour 41_010
  @devour_ms 2_100
  @meat 32_616
  @armor_decay_ms 20_000

  @impl true
  def on_load(ctx) do
    Encounter.chain(super(ctx), ctx, fn ctx ->
      {[], Map.merge(state(ctx), %{stew: nil, rooted: nil, interrupts: 0, frenzy: false})}
    end)
  end

  @impl true
  def on_damaged(attacker, amount, ctx) do
    result = super(attacker, amount, ctx)

    Encounter.chain(result, ctx, fn ctx ->
      if state(ctx).phase == 2 and not state(ctx).frenzy, do: {[], %{state(ctx) | frenzy: true}}, else: :ok
    end)
  end

  @impl true
  def on_timer({:ability, index} = name, data, ctx) do
    ability = Enum.at(args(ctx).abilities, index)
    result = super(name, data, ctx)

    case ability && ability.name do
      "Into the Stew" -> Encounter.chain(result, ctx, &stew_start(&1, result))
      "Devour Flesh" -> devour(ctx, result)
      _ -> result
    end
  end

  def on_timer(:stew_go, _data, ctx) do
    s = state(ctx)

    case s.stew do
      guid when is_integer(guid) ->
        case Context.player(ctx, guid) do
          %{alive?: true} ->
            Logger.info("[Script] Tugga: player #{guid} is rooted in the stew", zone_id: ctx.world_id)
            mechanic("into_the_stew", "rooted")
            {[{:apply_aura, guid, @stew_root}, {:timer, :stew_free, @stew_root_ms}], %{s | stew: nil, rooted: guid}}

          _ ->
            {[], %{s | stew: nil}}
        end

      _ ->
        :ok
    end
  end

  def on_timer(:stew_free, _data, ctx) do
    s = state(ctx)
    {free(s.rooted), %{s | rooted: nil}}
  end

  def on_timer({:eat, guid}, _data, ctx) do
    case Context.creature(ctx, guid) do
      %{alive?: true} ->
        Logger.info("[Script] Tugga eats a piece of meat", zone_id: ctx.world_id)
        mechanic("devour_flesh", "eaten")
        [{:despawn, guid}, {:signal, :map, "meat_eaten", %{"boss" => "tugga"}}]

      _ ->
        # a player used it first
        mechanic("devour_flesh", "denied")
        :ok
    end
  end

  def on_timer(:armor_decay, _data, ctx) do
    s = state(ctx)
    if s.frenzy, do: {[{:set_interrupt_armor, :self, 0}], %{s | interrupts: 0}}, else: :ok
  end

  def on_timer(name, data, ctx), do: super(name, data, ctx)

  @impl true
  def on_interrupted(spell4_ids, ctx) do
    s = state(ctx)
    stew = if @stew in spell4_ids and s.stew, do: [{:cancel_timer, :stew_go}], else: []
    if stew != [], do: mechanic("into_the_stew", "interrupted")

    if s.frenzy do
      n = s.interrupts + 1
      {stew ++ [{:set_interrupt_armor, :self, n}, {:timer, :armor_decay, @armor_decay_ms}], %{s | stew: nil, interrupts: n}}
    else
      {stew, %{s | stew: nil}}
    end
  end

  @impl true
  def on_evade(ctx) do
    Encounter.chain(super(ctx), ctx, fn ctx -> {free(state(ctx).rooted), reset(state(ctx))} end)
  end

  @impl true
  def on_death(killer, ctx) do
    Encounter.chain(super(killer, ctx), ctx, fn ctx -> {free(state(ctx).rooted), reset(state(ctx))} end)
  end

  defp reset(s), do: %{s | stew: nil, rooted: nil, interrupts: 0, frenzy: false}

  defp free(guid) when is_integer(guid), do: [{:remove_aura, guid, @stew_root}, {:cancel_timer, :stew_free}]
  defp free(_), do: [{:cancel_timer, :stew_free}]

  # The Into the Stew cast the rotation just made: the victim is the cast's target.
  defp stew_start(ctx, result) do
    case Enum.find(actions_of(result), &match?({:cast, :self, @stew, _}, &1)) do
      {:cast, :self, @stew, guid} when is_integer(guid) -> {[{:timer, :stew_go, @stew_cast_ms}], %{state(ctx) | stew: guid}}
      _ -> :ok
    end
  end

  # Devour Flesh needs meat on the floor: without it the cast is dropped (the rotation goes on); with it the
  # nearest piece is eaten when the cast ends.
  defp devour(ctx, result) do
    meat = for c <- Context.creatures(ctx, @meat), c.alive?, do: c

    cast? = Enum.any?(actions_of(result), &match?({:cast, :self, @devour, _}, &1))

    case {meat, owner(ctx)} do
      {[], _} ->
        without_cast(result, @devour)

      {pieces, %{position: position}} when cast? ->
        piece = Enum.min_by(pieces, &Context.distance(&1.position, position))
        Encounter.chain(result, ctx, fn _ctx -> [{:timer, {:eat, piece.guid}, @devour_ms}] end)

      _ ->
        # (he is busy: the rotation tries again)
        result
    end
  end

  defp without_cast({actions, st}, spell) when is_list(actions), do: {without_cast(actions, spell), st}
  defp without_cast(actions, spell) when is_list(actions), do: Enum.reject(actions, &match?({:cast, :self, ^spell, _}, &1))
  defp without_cast(other, _spell), do: other

  defp actions_of({actions, _state}) when is_list(actions), do: actions
  defp actions_of(actions) when is_list(actions), do: actions
  defp actions_of(_), do: []

  defp mechanic(mechanic, outcome),
    do: Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: "Stew-Shaman Tugga", mechanic: mechanic, outcome: outcome})
end

defmodule BezgelorWorld.Scripts.Skullcano.Meat do
  @moduledoc """
  Flesh of the Fallen (Creature2 32616), the meat Tugga's Meat Wave spills in the
  frenzy: a player who uses it eats it (Spell4 80371 "Feeling... full?", +15%
  damage dealt) and Tugga does not.
  """
  use BezgelorWorld.Script, creature: 32_616

  @eat_buff 80_371

  @impl true
  def on_load(_ctx), do: {[{:set_flags, :self, %{invulnerable: true, passive: true, stationary: true}}, {:auto_attack, :self, false}], %{}}

  @impl true
  def on_activate(player, _unit, kind, ctx) when kind in [:activate, :plain, :interact] do
    if owner(ctx) && player.alive?, do: [{:apply_aura, player.guid, @eat_buff}, {:despawn, :self}], else: :ok
  end

  def on_activate(_player, _unit, _kind, _ctx), do: :ok
end
