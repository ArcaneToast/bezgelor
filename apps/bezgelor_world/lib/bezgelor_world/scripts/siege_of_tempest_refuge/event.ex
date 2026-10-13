defmodule BezgelorWorld.Scripts.SiegeOfTempestRefuge.Event do
  @moduledoc """
  The ten divisions of each side of the Siege of Tempest Refuge (public events 57-66 when the Exile defend, 67-76 when the Dominion do): four waves and a
  boss, a **chain** of objectives played by `Scripts.AdventureChain` (shared with the Crimelords of Whitevale and the Malgrave Trail). The map script
  (`Scripts.SiegeOfTempestRefuge`) starts a division and tells it which **variant** to play (`:begin`): 0 at the first generator, 1 at Skywatch after the
  fall back; when a step's objectives have succeeded the next step's objectives activate and its attackers arrive (the instance spawns of that step's phase);
  the last step wins the event; when the event ends its creatures go.

  The data is the `events` of the adventure block of `siege-of-tempest-refuge.json` (`tools/research/siege_events.py`). What the objectives credit (the
  kills of the wave's creatures) is the event definition's (`public_event_dungeons.json`, `credit` / `counts`).
  """
  use BezgelorWorld.Script, public_event: Enum.to_list(57..76)

  alias BezgelorWorld.Scripts.AdventureChain
  alias BezgelorWorld.Scripts.SiegeOfTempestRefuge, as: Adventure

  @world 1233

  defp cfg, do: %{world: @world, adventure: &Adventure.adventure/0, name: "Siege of Tempest Refuge"}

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

  # The event ended. A division that was lost (the generator fell) loses its creatures at once; one that was won keeps them for a moment: the dying boss's own
  # death hooks (the encounter's game event, the A-team's rage) run after the event has ended, and the map script removes what is left.
  @impl true
  def on_public_event_status(:failure, ctx), do: AdventureChain.ended(ctx)
  def on_public_event_status(_status, _ctx), do: :ok
end
