defmodule BezgelorWorld.Scripts.WarOfTheWilds.Event do
  @moduledoc """
  The intro of War of the Wilds: "The Short Straw" (events 170 for an Exile group, 171 for a Dominion one). One script per running event; the event's data is its
  entry in the `adventure` block of `war-of-the-wilds.json` (`tools/research/wotw_events.py`): a **chain** of ten steps, each a list of objectives that are active
  together (meet the professor, kill the rootbrutes, build a totem, observe, kill the Moodies, follow, retake the control point, kill the warrior, meet the commander,
  the 41 s briefing). The chain itself is `Scripts.AdventureChain`, shared with the Crimelords of Whitevale and the Malgrave Trail; the crediting of the objectives
  (a kill, an activation, a conversation, being there) is the event definition's (`public_event_dungeons.json`, `credit` / `counts` / `enter`).

  The strategy events (175 / 176) and the assist event (165) are driven by the map script (`Scripts.WarOfTheWilds`) directly.
  """
  use BezgelorWorld.Script, public_event: [170, 171]

  alias BezgelorWorld.Scripts.AdventureChain
  alias BezgelorWorld.Scripts.WarOfTheWilds, as: Adventure

  @world 1393

  defp cfg, do: %{world: @world, adventure: &Adventure.adventure/0, name: "War of the Wilds"}

  @impl true
  def on_load(_ctx), do: {[], AdventureChain.new_state()}

  @impl true
  def on_signal(:begin, %{variant: _} = data, ctx), do: AdventureChain.begin(ctx, cfg(), data)
  def on_signal(_name, _data, _ctx), do: :ok

  # A step's objectives succeeded: the next step begins; the last one wins the event.
  @impl true
  def on_objective_status(objective_id, _count, ctx) do
    case AdventureChain.objective_status(ctx, cfg(), objective_id) do
      nil -> :ok
      {actions, s} -> {actions, s}
    end
  end

  @impl true
  def on_timer({:deadline, stage}, _data, ctx), do: AdventureChain.deadline_passed(ctx, cfg(), stage)
  def on_timer(_name, _data, _ctx), do: :ok

  # The event ended: its creatures go.
  @impl true
  def on_public_event_status(result, ctx) when result in [:success, :failure], do: AdventureChain.ended(ctx)
  def on_public_event_status(_status, _ctx), do: :ok
end
