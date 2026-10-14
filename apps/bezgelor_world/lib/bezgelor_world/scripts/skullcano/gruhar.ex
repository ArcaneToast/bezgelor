defmodule BezgelorWorld.Scripts.Skullcano.Gruhar do
  @moduledoc """
  Quartermaster Gruh'ar (objective 440, optional; Creature2 24490 / 24896): the
  encounter block in `skullcano.json` plus the veteran **Fatal Shot** (Spell4
  63677): his target dies when the cast completes unless it was interrupted
  (reference: wildstaronline-archive Skullcano, which describes "a 3 s cast,
  then a channel"). The spell is a Normal cast of 3 s; its channel columns
  (1 / 6 / 1 s) are not read by the client, which builds channel data only for
  Channeled spells (`BezgelorWorld.Spell.CastMethod`, #293), so the cast bar,
  the interrupt window and the shot all end at 3 s (`on_cast_completed`). He
  has 3 interrupt armor (reference), so it takes three interrupts and then a
  fourth that gets through. Research: `docs/dungeons/skullcano.md`.

  Events: `encounter.mechanic` (`fatal_shot`: `started`, `interrupted`, `killed`).
  """
  use BezgelorWorld.Script.Encounter

  require Logger

  alias BezgelorWorld.Script.{Context, Encounter}

  @fatal_shot 63_677
  # Safety net only: the cast completes (`on_cast_completed`) or is interrupted at 3 s at the latest;
  # this forgets a Fatal Shot whose cast never started (he was busy or crowd controlled).
  @fatal_forget_ms 5_000

  @impl true
  def on_load(ctx) do
    Encounter.chain(super(ctx), ctx, fn ctx -> {[], Map.put(state(ctx), :fatal, nil)} end)
  end

  @impl true
  def on_timer({:ability, index} = name, data, ctx) do
    ability = Enum.at(args(ctx).abilities, index)
    result = super(name, data, ctx)

    case ability && ability.name do
      "Fatal Shot" ->
        actions =
          case result do
            {list, _} when is_list(list) -> list
            list when is_list(list) -> list
            _ -> []
          end

        case Enum.find(actions, &match?({:cast, :self, @fatal_shot, guid} when is_integer(guid), &1)) do
          {:cast, :self, _, guid} ->
            mechanic("fatal_shot", "started")
            Encounter.chain(result, ctx, fn ctx -> {[{:timer, :fatal_forget, @fatal_forget_ms}], %{state(ctx) | fatal: guid}} end)

          _ ->
            result
        end

      _ ->
        result
    end
  end

  def on_timer(:fatal_forget, _data, ctx) do
    if state(ctx).fatal, do: {[], %{state(ctx) | fatal: nil}}, else: :ok
  end

  def on_timer(name, data, ctx), do: super(name, data, ctx)

  # The cast bar ran out and nothing interrupted it: the shot kills its target.
  @impl true
  def on_cast_completed(@fatal_shot, _hit, ctx) do
    s = state(ctx)

    case s.fatal && Context.player(ctx, s.fatal) do
      %{alive?: true, guid: guid} ->
        Logger.info("[Script] Gruh'ar's Fatal Shot kills player #{guid}", zone_id: ctx.world_id)
        mechanic("fatal_shot", "killed")
        {[{:cancel_timer, :fatal_forget}, {:hurt, guid, 100_000_000, ctx.owner}], %{s | fatal: nil}}

      _ ->
        {[{:cancel_timer, :fatal_forget}], %{s | fatal: nil}}
    end
  end

  def on_cast_completed(_spell, _hit, _ctx), do: :ok

  @impl true
  def on_interrupted(spell4_ids, ctx) do
    if state(ctx).fatal && @fatal_shot in spell4_ids do
      mechanic("fatal_shot", "interrupted")
      {[{:cancel_timer, :fatal_forget}], %{state(ctx) | fatal: nil}}
    else
      :ok
    end
  end

  @impl true
  def on_evade(ctx), do: Encounter.chain(super(ctx), ctx, fn ctx -> {[{:cancel_timer, :fatal_forget}], %{state(ctx) | fatal: nil}} end)

  @impl true
  def on_death(killer, ctx), do: Encounter.chain(super(killer, ctx), ctx, fn ctx -> {[], %{state(ctx) | fatal: nil}} end)

  defp mechanic(mechanic, outcome),
    do: Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: "Quartermaster Gruh'ar", mechanic: mechanic, outcome: outcome})
end
