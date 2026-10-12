defmodule BezgelorWorld.Scripts.Skullcano.Gruhar do
  @moduledoc """
  Quartermaster Gruh'ar (objective 440, optional; Creature2 24490 / 24896): the
  encounter block in `skullcano.json` plus the veteran **Fatal Shot** (Spell4
  63677: 3 s cast, 6 s channel): his target dies when the channel ends unless
  the cast was interrupted (reference: wildstaronline-archive Skullcano). He
  has 3 interrupt armor (reference), so it takes three interrupts and then a
  fourth that gets through. Research: `docs/dungeons/skullcano.md`.

  Events: `encounter.mechanic` (`fatal_shot`: `started`, `interrupted`, `killed`).
  """
  use BezgelorWorld.Script.Encounter

  require Logger

  alias BezgelorWorld.Script.{Context, Encounter}

  @fatal_shot 63_677
  @fatal_ms 9_300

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
            Encounter.chain(result, ctx, fn ctx -> {[{:timer, :fatal_end, @fatal_ms}], %{state(ctx) | fatal: guid}} end)

          _ ->
            result
        end

      _ ->
        result
    end
  end

  def on_timer(:fatal_end, _data, ctx) do
    s = state(ctx)

    case s.fatal && Context.player(ctx, s.fatal) do
      %{alive?: true, guid: guid} ->
        Logger.info("[Script] Gruh'ar's Fatal Shot kills player #{guid}", zone_id: ctx.world_id)
        mechanic("fatal_shot", "killed")
        {[{:hurt, guid, 100_000_000, ctx.owner}], %{s | fatal: nil}}

      _ ->
        {[], %{s | fatal: nil}}
    end
  end

  def on_timer(name, data, ctx), do: super(name, data, ctx)

  @impl true
  def on_interrupted(spell4_ids, ctx) do
    if state(ctx).fatal && @fatal_shot in spell4_ids do
      mechanic("fatal_shot", "interrupted")
      {[{:cancel_timer, :fatal_end}], %{state(ctx) | fatal: nil}}
    else
      :ok
    end
  end

  @impl true
  def on_evade(ctx), do: Encounter.chain(super(ctx), ctx, fn ctx -> {[{:cancel_timer, :fatal_end}], %{state(ctx) | fatal: nil}} end)

  @impl true
  def on_death(killer, ctx), do: Encounter.chain(super(killer, ctx), ctx, fn ctx -> {[], %{state(ctx) | fatal: nil}} end)

  defp mechanic(mechanic, outcome),
    do: Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: "Quartermaster Gruh'ar", mechanic: mechanic, outcome: outcome})
end
