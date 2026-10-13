defmodule BezgelorWorld.Scripts.CrimelordsOfWhitevale.Event do
  @moduledoc """
  The public events of the Crimelords of Whitevale adventure (the sub-events 109-369, the adventure's own event 146 for its vote).
  One script per running event, bound to every event id of the adventure; the event's data is its entry in the `adventure` block of
  `crimelords-of-whitevale.json` (`tools/research/crimelords_events.py`):

    * a **variant** (the district, the gang, the prison; chosen by the map script and sent as `:begin`) is a **chain** of steps, each a list
      of objectives that are active together; when every objective of a step has succeeded the next step's objectives activate, its
      creatures arrive (the instance spawns of that step's phase, `Scripts.Expedition.phase_actions/3`) and its deadline (a
      failure time the tables give the event as a whole, e.g. Galixio's four lieutenants in 360 s) starts;
    * the last step done wins the event (`{:public_event, :complete, id, :success}`); a deadline missed loses it;
    * when the event ends its creatures are removed;
    * votes of event 146 are relayed to the map script (`:vote`); the finales' onslaught and boss objectives are relayed too (`:finale`).

  The crediting of objectives (a kill, an activation, a conversation, being there) is the event definition's
  (`public_event_dungeons.json`, `credit` / `counts` / `enter`) and `BezgelorWorld.PublicEvent`.
  """
  use BezgelorWorld.Script,
    public_event: [109, 111, 112, 113, 114, 146, 151, 281, 282, 283, 284, 285, 286, 288, 289, 290, 291, 292, 293, 294, 295, 296, 298, 299, 300, 301, 302,
                   308, 309, 310, 313, 315, 317, 320, 321, 338, 339, 340, 350, 367, 368, 369]

  require Logger

  alias BezgelorWorld.Scripts.Expedition
  alias BezgelorWorld.Scripts.CrimelordsOfWhitevale, as: Adventure
  alias BezgelorWorld.Script.Context

  @world 1323

  @impl true
  def on_load(_ctx), do: {[], %{variant: nil, stage: nil, phases: [], done: false}}

  @impl true
  def on_signal(:begin, %{variant: variant}, ctx) do
    case chain(ctx.owner, variant) do
      nil ->
        :ok

      %{"chain" => [first | _]} = v ->
        s = state(ctx)
        Logger.info("[Dungeon] Crimelords: event #{ctx.owner} plays #{v["label"]}", zone_id: @world)
        {activate(ctx.owner, first) ++ spawn_stage(ctx, v, 0) ++ deadline(ctx.owner, 0), %{s | variant: variant, stage: 0, phases: phases_of(v, 0, s.phases)}}
    end
  end

  def on_signal(_name, _data, _ctx), do: :ok

  # A step's objectives succeeded: the next step begins; the last one wins the event.
  @impl true
  def on_objective_status(objective_id, _count, ctx) do
    s = state(ctx)
    event_id = ctx.owner
    relay = relay_finale(ctx, objective_id)

    with true <- s.variant != nil and not s.done,
         %{"chain" => chain} = v <- chain(event_id, s.variant),
         true <- in_chain?(chain, objective_id) do
      {actions, s} = progress(ctx, event_id, s, v, chain)
      {actions ++ relay, s}
    else
      _ -> if relay == [], do: :ok, else: relay
    end
  end

  defp progress(ctx, event_id, s, v, chain) do
    case Enum.find_index(chain, fn step -> not Enum.all?(step, &(status(ctx, event_id, &1) == :succeeded)) end) do
      nil ->
        Logger.info("[Dungeon] Crimelords: event #{event_id} done", zone_id: @world)
        {[{:public_event, :complete, event_id, :success}], %{s | done: true}}

      idx when idx > s.stage ->
        step = Enum.at(chain, idx)
        {activate(event_id, step) ++ spawn_stage(ctx, v, idx) ++ deadline(event_id, idx), %{s | stage: idx, phases: phases_of(v, idx, s.phases)}}

      _ ->
        {[], s}
    end
  end

  defp in_chain?(chain, objective_id), do: Enum.any?(chain, &(objective_id in &1))

  # The finale events tell the map script when their onslaught and their boss are done.
  defp relay_finale(ctx, objective_id) do
    case Adventure.adventure()["finale_objectives"][to_string(ctx.owner)] do
      %{"onslaught" => ^objective_id} -> signal_if_done(ctx, objective_id, "onslaught")
      %{"boss" => ^objective_id} -> signal_if_done(ctx, objective_id, "boss")
      _ -> []
    end
  end

  defp signal_if_done(ctx, objective_id, part) do
    if status(ctx, ctx.owner, objective_id) == :succeeded, do: [{:signal, :map, :finale, %{part: part}}], else: []
  end

  @impl true
  def on_timer({:deadline, stage}, _data, ctx) do
    s = state(ctx)

    if s.stage == stage and not s.done and running?(ctx, ctx.owner) do
      Logger.info("[Dungeon] Crimelords: event #{ctx.owner} ran out of time (step #{stage})", zone_id: @world)
      {[{:public_event, :complete, ctx.owner, :failure}], %{s | done: true}}
    else
      :ok
    end
  end

  def on_timer(_name, _data, _ctx), do: :ok

  @impl true
  def on_vote_finished(vote_id, winner, _ctx), do: [{:signal, :map, :vote, {vote_id, winner}}]

  # The event ended: its creatures go.
  @impl true
  def on_public_event_status(result, ctx) when result in [:success, :failure] do
    s = state(ctx)
    {for(phase <- s.phases, do: {:despawn, {:spawned, :"phase_#{phase}"}}), %{s | done: true}}
  end

  def on_public_event_status(_status, _ctx), do: :ok

  # -- data ----------------------------------------------------------------------------------------------------

  defp chain(event_id, variant), do: get_in(Adventure.adventure(), ["events", to_string(event_id), "variants"]) |> Enum.at(variant)

  defp activate(event_id, step), do: for(objective <- step, do: {:public_event, :activate, event_id, objective})

  defp spawn_stage(ctx, v, stage) do
    case get_in(v, ["phases", to_string(stage)]) do
      nil -> []
      phase -> Expedition.phase_actions(@world, phase, difficulty(ctx))
    end
  end

  defp phases_of(v, stage, known) do
    case get_in(v, ["phases", to_string(stage)]) do
      nil -> known
      phase -> Enum.uniq([phase | known])
    end
  end

  defp deadline(event_id, stage) do
    case get_in(Adventure.adventure(), ["events", to_string(event_id), "deadline_ms", to_string(stage)]) do
      ms when is_integer(ms) -> [{:timer, {:deadline, stage}, ms}]
      _ -> []
    end
  end

  defp difficulty(ctx), do: if((Context.instance(ctx) || %{})[:difficulty] == 1, do: :veteran, else: :normal)

  defp status(ctx, event_id, objective) do
    with %{} = event <- BezgelorWorld.Zone.PublicEvents.get(ctx.z).events[event_id],
         %{status: status} <- event.objectives[objective],
         do: status,
         else: (_ -> nil)
  end

  defp running?(ctx, event_id), do: Map.has_key?(BezgelorWorld.Zone.PublicEvents.get(ctx.z).events, event_id)
end
