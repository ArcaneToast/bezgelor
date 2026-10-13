defmodule BezgelorWorld.Scripts.MalgraveTrail.Event do
  @moduledoc """
  The public events of the Malgrave Trail (the adventure's own event 53 for its votes, the intro Exodus 56, the 20 destinations'
  events, the three ships and the road and camp events). One script per running event, bound to every event id of the adventure; the
  event's data is its entry in the `adventure` block of `malgrave-trail.json` (`tools/research/malgrave_events.py`):

    * a **variant** (the destination's alternatives: a Draken clan, a gang of ambushers) is a **chain** of steps, played by
      `Scripts.AdventureChain` (shared with the Crimelords of Whitevale): a step's objectives are active together, the next step's
      creatures arrive when it is done, a deadline loses the event, the creatures go when the event ends;
    * a **road event** has `relative` spawns: its creatures arrive around the place where the caravan stopped;
    * the objectives that **gather resources** (`gain`) are relayed to the map script as they progress;
    * votes of event 53 are relayed to the map script (`:vote`).
  """
  use BezgelorWorld.Script,
    public_event: [28, 29, 33, 34, 35, 36, 37, 38, 40, 41, 45, 46, 47, 48, 50, 51, 53, 54, 55, 56, 77, 79, 82, 101, 102, 103, 104, 219, 220, 234, 239, 513, 514, 515]

  alias BezgelorWorld.Scripts.AdventureChain
  alias BezgelorWorld.Scripts.MalgraveTrail, as: Adventure

  @world 1181

  defp cfg, do: %{world: @world, adventure: &Adventure.adventure/0, name: "Malgrave Trail"}

  @impl true
  def on_load(_ctx), do: {[], AdventureChain.new_state()}

  @impl true
  def on_signal(:begin, %{variant: _} = data, ctx), do: AdventureChain.begin(ctx, cfg(), data)
  def on_signal(_name, _data, _ctx), do: :ok

  @impl true
  def on_objective_status(objective_id, count, ctx) do
    relay = relay_gain(ctx, objective_id, count)

    case AdventureChain.objective_status(ctx, cfg(), objective_id) do
      nil -> if relay == [], do: :ok, else: relay
      {actions, s} -> {actions ++ relay, s}
    end
  end

  # A gathering objective tells the caravan how far it is.
  defp relay_gain(ctx, objective_id, count) do
    gain = get_in(AdventureChain.spec(cfg(), ctx.owner) || %{}, ["gain"]) || []

    if Enum.any?(gain, &(&1["objective"] == objective_id)),
      do: [{:signal, :map, :progress, %{event: ctx.owner, objective: objective_id, count: count}}],
      else: []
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
