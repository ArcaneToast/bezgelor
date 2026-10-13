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

  The chain itself is `Scripts.AdventureChain`, shared with the Malgrave Trail. The crediting of objectives (a kill, an activation, a
  conversation, being there) is the event definition's (`public_event_dungeons.json`, `credit` / `counts` / `enter`) and
  `BezgelorWorld.PublicEvent`.
  """
  use BezgelorWorld.Script,
    public_event: [109, 111, 112, 113, 114, 146, 151, 281, 282, 283, 284, 285, 286, 288, 289, 290, 291, 292, 293, 294, 295, 296, 298, 299, 300, 301, 302,
                   308, 309, 310, 313, 315, 317, 320, 321, 338, 339, 340, 350, 367, 368, 369]

  alias BezgelorWorld.Scripts.AdventureChain
  alias BezgelorWorld.Scripts.CrimelordsOfWhitevale, as: Adventure

  @world 1323

  defp cfg, do: %{world: @world, adventure: &Adventure.adventure/0, name: "Crimelords"}

  @impl true
  def on_load(_ctx), do: {[], AdventureChain.new_state()}

  @impl true
  def on_signal(:begin, %{variant: _} = data, ctx), do: AdventureChain.begin(ctx, cfg(), data)
  def on_signal(_name, _data, _ctx), do: :ok

  # A step's objectives succeeded: the next step begins; the last one wins the event.
  @impl true
  def on_objective_status(objective_id, _count, ctx) do
    relay = relay_finale(ctx, objective_id)

    case AdventureChain.objective_status(ctx, cfg(), objective_id) do
      nil -> if relay == [], do: :ok, else: relay
      {actions, s} -> {actions ++ relay, s}
    end
  end

  # The finale events tell the map script when their onslaught and their boss are done.
  defp relay_finale(ctx, objective_id) do
    case Adventure.adventure()["finale_objectives"][to_string(ctx.owner)] do
      %{"onslaught" => ^objective_id} -> signal_if_done(ctx, objective_id, "onslaught")
      %{"boss" => ^objective_id} -> signal_if_done(ctx, objective_id, "boss")
      _ -> []
    end
  end

  defp signal_if_done(ctx, objective_id, part) do
    if AdventureChain.status(ctx, ctx.owner, objective_id) == :succeeded, do: [{:signal, :map, :finale, %{part: part}}], else: []
  end

  @impl true
  def on_timer({:deadline, stage}, _data, ctx), do: AdventureChain.deadline_passed(ctx, cfg(), stage)
  def on_timer(_name, _data, _ctx), do: :ok

  @impl true
  def on_vote_finished(vote_id, winner, _ctx), do: [{:signal, :map, :vote, {vote_id, winner}}]

  # The event ended: its creatures go.
  @impl true
  def on_public_event_status(result, ctx) when result in [:success, :failure], do: AdventureChain.ended(ctx)
  def on_public_event_status(_status, _ctx), do: :ok
end
