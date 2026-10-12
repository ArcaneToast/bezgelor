defmodule BezgelorWorld.Scripts.OutpostM13 do
  @moduledoc """
  Outpost M-13 (world 1319, an expedition): NexusForever
  `OutpostM13MapScript`, an `EventBaseContentMapScript` for public event 108,
  extended as designed in `docs/research/2026-10-11-matching.md` (NexusForever
  has no spawns for this map). The event is
  `Scripts.OutpostM13.Event`'s: it spawns each phase's creatures around the
  objectives' anchors and takes the group from the Steady Traveler through
  its airlock to the outpost.
  """
  use BezgelorWorld.Script, map: 1319

  @public_event 108

  @doc "The expedition's public event."
  def public_event, do: @public_event

  @impl true
  def on_load(ctx) do
    instance = BezgelorWorld.Script.Context.instance(ctx)
    {[{:public_event, :start, @public_event}, {:log, :info, "Outpost M-13 started (#{inspect(instance && instance.owner)})"}], %{}}
  end

  @impl true
  def on_public_event_finish(@public_event, result, _ctx),
    do: [{:match, :finish, if(result == :success, do: :success, else: :failure)}]

  def on_public_event_finish(_event, _result, _ctx), do: :ok
end

defmodule BezgelorWorld.Scripts.OutpostM13.Event do
  @moduledoc """
  Outpost M-13's public event 108: phase spawns, and the airlock (phase 2
  begins when the Exit Panel is used: the group is taken to the outpost,
  WorldLocation2 33042).
  """
  use BezgelorWorld.Script, public_event: 108

  alias BezgelorWorld.Scripts.Expedition

  @world 1319
  @outpost_arrival 33042

  @impl true
  def on_public_event_phase(phase, _ctx), do: Expedition.phase_actions(@world, phase) ++ special(phase)

  defp special(2), do: [{:teleport, :players, {:world_location, @outpost_arrival}}]
  defp special(_), do: []
end
