defmodule BezgelorWorld.Scripts.EvilFromTheEther do
  @moduledoc """
  Evil from the Ether (world 3404, expedition): NexusForever
  `EvilFromTheEtherMapScript`, an `EventBaseContentMapScript` whose OnLoad
  creates public event 781 and whose OnAddToMap puts players on its public
  team. Runs once per instance of the expedition (instanced maps, F4): each
  group's instance has its own event.

  NF has no encounter AI for it; the bosses (Security Chief Kondovich 71287,
  Katja Zarkhov 71037) fight with the default creature AI, and killing them is
  saved progress (`BezgelorWorld.Zone.InstanceHooks`). The NF capture's event
  phases (which creatures exist when) are not imported, so every phase's
  creatures stand at once (docs/research/2026-10-11-instances.md).
  """
  use BezgelorWorld.Script, map: 3404

  @public_event 781

  @doc "The expedition's public event."
  def public_event, do: @public_event

  @impl true
  def on_load(ctx) do
    instance = BezgelorWorld.Script.Context.instance(ctx)
    {[{:public_event, :start, @public_event}, {:log, :info, "Evil from the Ether started (#{inspect(instance && instance.owner)})"}], %{}}
  end
end
