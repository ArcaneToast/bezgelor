defmodule BezgelorWorld.Scripts.DustStalker do
  @moduledoc """
  The Dust Stalker (world 1138, `dust-stalker.json`): the interior of Boss Xagg's ship, which
  "Boss Xagg's Due" (quest 4516, Galeras) sends the player into. The way in is the click on
  "The Dust Stalker's Access Panel" (Creature2 16670, `BezgelorWorld.Zone.PortalPads`), the way
  out the click on the exit control panel (23758), both listed in the instance data.

  The map has no zone file the server could work the player's WorldZone out from
  (`BezgelorData.ZoneMap.available?/1`), so arriving counts as entering WorldZone 950 (the
  quest's EnterZone objective 7633): designed (docs/design/designed-values.md, "Instanced
  maps"), the way the Combat Training Room's rooms are.
  """
  use BezgelorWorld.Script, map: 1138, kind: :instanced_map

  @enter_zone 17
  @zone 950

  @impl true
  def on_add_to_map(%{type: :player, guid: guid}, _ctx),
    do: [{:quest_objective, guid, @enter_zone, @zone, 1}]

  def on_add_to_map(_entity, _ctx), do: :ok
end
