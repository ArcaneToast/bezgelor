defmodule BezgelorWorld.Scripts.BayOfBetrayal.Event do
  @moduledoc """
  The sub-events of the Bay of Betrayal: the intro (672), the Trials of Will (674), Cunning (675) and Endurance (676) and the Charging Station (695). Each is a
  **chain** of steps played by `Scripts.AdventureChain` (shared with the other adventures): the map script (`Scripts.BayOfBetrayal`) starts an event and tells
  it to `:begin`; when the objectives of a step have succeeded the next step's objectives activate and its creatures arrive (the instance spawns of that step's
  phase); the last step done wins the event; when the event ends its living creatures go.

  The data is the `events` of the adventure block of `bay-of-betrayal.json` (`tools/research/bay_events.py`); what the objectives credit (kills, talks, counts)
  is the event definitions' (`public_event_dungeons.json`).
  """
  use BezgelorWorld.Script, public_event: [672, 674, 675, 676, 695]

  alias BezgelorWorld.Scripts.AdventureChain
  alias BezgelorWorld.Scripts.BayOfBetrayal, as: Adventure

  @world 3176

  defp cfg, do: %{world: @world, adventure: &Adventure.adventure/0, name: "Bay of Betrayal"}

  @impl true
  def on_load(_ctx), do: {[], AdventureChain.new_state()}

  @impl true
  def on_signal(:begin, %{variant: _} = data, ctx), do: AdventureChain.begin(ctx, cfg(), data)
  def on_signal(_name, _data, _ctx), do: :ok

  @impl true
  def on_objective_status(objective_id, _count, ctx) do
    case AdventureChain.objective_status(ctx, cfg(), objective_id) do
      nil -> :ok
      result -> result
    end
  end

  @impl true
  def on_timer({:deadline, stage}, _data, ctx), do: AdventureChain.deadline_passed(ctx, cfg(), stage)
  def on_timer(_name, _data, _ctx), do: :ok

  # The event ended: a lost one loses its creatures at once; a won one keeps its dead (the kill that completed it is credited before the dying creature's
  # own hooks run) and the map script clears what is left.
  @impl true
  def on_public_event_status(result, ctx) when result in [:success, :failure], do: AdventureChain.ended(ctx)
  def on_public_event_status(_status, _ctx), do: :ok
end
