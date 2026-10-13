defmodule BezgelorWorld.Scripts.WarOfTheWilds.Champion do
  @moduledoc """
  The ten classes of enemy champions of War of the Wilds (the Moodies' AI team: `units` of `war-of-the-wilds.json`): the data-driven kit (`Script.Encounter`) plus
  the one cast that matters to the others, **Request Assistance** (the AI version, Spell4 32069: a 5 s cast, cooldown 45 s). When it is cast to the end the map script
  puts the AI Portable Teleporter Pad down and the other champions come to the one that asked ([AW]: "interrupt it"); an interrupted cast does nothing
  (#287: the end of a cast is `on_cast_completed`, never the first `on_spell_hit`).
  """
  use BezgelorWorld.Script.Encounter

  alias BezgelorWorld.Script.Context

  @request_assistance 32_069

  @impl true
  def on_cast_completed(@request_assistance, _hits, ctx) do
    case Context.owner(ctx) do
      %{guid: guid, position: pos} -> [{:signal, :map, "champion_assist", %{guid: guid, pos: pos}}]
      _ -> :ok
    end
  end

  def on_cast_completed(_spell, _hits, _ctx), do: :ok
end
