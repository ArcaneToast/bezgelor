defmodule BezgelorWorld.Scripts.TutorialMap do
  @moduledoc """
  The tutorial maps' script: the New Player Experience (world 3460; NF
  `TutorialMapScript`, which only queues the awakening cinematic) and the
  Exile arkship (world 1537, `BezgelorWorld.Tutorial.Arkship`). It runs the tutorial chain from
  the world's instance data (`BezgelorWorld.Tutorial`, whose moduledoc lists
  what the server does): arrival, the quests nobody gives or receives, the
  projectors, the Primal Manifestations, the construct and the departure to
  Nexus. One player per instance (the world is a `tutorial` instanced map).

  State: `spawned?` (the instance's extra spawns are out), `construct?` (the
  construct was spawned), `passed` (manifestation guids per player).

  Logging `[Tutorial]`; telemetry `[:bezgelor, :tutorial, :arrival | :step |
  :departure]`.
  """
  use BezgelorWorld.Script, map: [3460, 1537], kind: :instanced_map

  require Logger

  alias BezgelorWorld.Script.Context
  alias BezgelorWorld.Tutorial

  @impl true
  def on_load(ctx) do
    {world_id, _instance} = Context.zone(ctx)
    {[], %{spec: Tutorial.spec(world_id), spawned?: false, construct?: false, passed: %{}}}
  end

  @impl true
  def on_add_to_map(%{type: :player} = player, ctx) do
    s = Context.state(ctx)

    case s.spec do
      nil ->
        :ok

      spec ->
        actions = engine(spec).arrival(spec, player, quests(ctx, player.guid), s.spawned?)
        construct? = s.construct? or Enum.any?(actions, &construct_spawn?/1)

        :telemetry.execute([:bezgelor, :tutorial, :arrival], %{count: 1}, %{
          world_id: spec.world_id,
          character_id: player.character_id,
          first: Enum.any?(actions, &match?({:cinematic, _, _}, &1))
        })

        Logger.info("[Tutorial] #{player.name} entered world #{spec.world_id} (#{length(actions)} actions)",
          character_id: player.character_id
        )

        {actions, %{s | spawned?: true, construct?: construct?}}
    end
  end

  def on_add_to_map(_entity, _ctx), do: :ok

  @impl true
  def on_quest_state_change(player, quest_id, new, old, ctx) do
    s = Context.state(ctx)

    with %{} = spec <- s.spec,
         [_ | _] = actions <- engine(spec).quest_changed(spec, player, quest_id, new, quests(ctx, player.guid)) do
      :telemetry.execute([:bezgelor, :tutorial, :step], %{count: 1}, %{quest_id: quest_id, state: new, character_id: player.character_id})

      Logger.info("[Tutorial] #{player.name}: quest #{quest_id} #{inspect(old)} -> #{inspect(new)}",
        character_id: player.character_id
      )

      actions
    else
      _ -> :ok
    end
  end

  @impl true
  def on_objective_update(player, quest_id, index, _progress, ctx) do
    s = Context.state(ctx)

    with %{} = spec <- s.spec,
         [_ | _] = actions <-
           engine(spec).objective_changed(spec, player, quest_id, index, quests(ctx, player.guid), s.construct?) do
      construct? = Enum.any?(actions, &construct_spawn?/1)
      if construct?, do: Logger.info("[Tutorial] #{player.name}: the construct appears", character_id: player.character_id)
      {actions, %{s | construct?: s.construct? or construct?}}
    else
      _ -> :ok
    end
  end

  @impl true
  def on_activate(player, unit, kind, ctx) do
    s = Context.state(ctx)

    with %{} = spec <- s.spec,
         [_ | _] = actions <- engine(spec).activated(spec, player, unit, kind, quests(ctx, player.guid)) do
      if Enum.any?(actions, &match?({:teleport, _, %{world_id: w}} when w != spec.world_id, &1)),
        do: :telemetry.execute([:bezgelor, :tutorial, :departure], %{count: 1}, %{character_id: player.character_id, creature_id: unit.creature_id})

      actions
    else
      _ -> :ok
    end
  end

  @impl true
  def on_unit_death(%{type: :creature, creature_id: 73_499}, _killer, ctx) do
    # The construct is gone: a reset (another visit) may spawn it again.
    {[], %{Context.state(ctx) | construct?: false}}
  end

  def on_unit_death(_unit, _killer, _ctx), do: :ok

  @impl true
  def update(_elapsed_ms, ctx) do
    s = Context.state(ctx)

    with %{manifestations: %{creature_id: id}} = spec <- s.spec,
         players when players != [] <- Context.players(ctx) do
      {actions, passed} =
        Enum.reduce(players, {[], s.passed}, fn player, {actions, passed} ->
          q = quests(ctx, player.guid)
          actions = actions ++ guide(spec, player, q, ctx)

          if Tutorial.manifestations_pending?(spec, player, q) do
            mine = Map.get(passed, player.guid, MapSet.new())
            {more, mine} = Tutorial.manifestations(spec, player, Context.creatures(ctx, id), mine, q)
            {actions ++ more, Map.put(passed, player.guid, mine)}
          else
            {actions, passed}
          end
        end)

      if actions == [], do: :ok, else: {actions, %{s | passed: passed}}
    else
      _ -> :ok
    end
  end

  # "Accept the quest from the guide": met by coming near her (the client can't talk to her then).
  defp guide(spec, player, q, ctx) do
    if Tutorial.guide_pending?(spec, player, q) do
      units = Enum.flat_map(Tutorial.guides(spec, player), &Context.creatures(ctx, &1))
      Tutorial.guide(spec, player, units, q)
    else
      []
    end
  end

  # The New Player Experience's rules, or the arkships'.
  defp engine(%{variant: "arkship"}), do: BezgelorWorld.Tutorial.Arkship
  defp engine(_spec), do: Tutorial

  defp quests(ctx, guid) do
    fn quest_id ->
      case Context.quest_state(ctx, guid, quest_id) do
        nil -> nil
        state -> {state, Context.quest_objectives(ctx, guid, quest_id) || []}
      end
    end
  end

  defp construct_spawn?({:spawn, _id, _pos, opts}), do: opts[:tag] == :npe_construct
  defp construct_spawn?(_), do: false
end
