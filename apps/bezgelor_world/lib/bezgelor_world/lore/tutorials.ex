defmodule BezgelorWorld.Lore.Tutorials do
  @moduledoc """
  Which tutorial popups the server sends (pure).

  The client shows a tutorial when the server sends ServerTutorial, or when
  its own UI asks (most of the 298 Tutorial.tbl rows are shown by the client
  itself: opening the inventory, a datacube being collected, ...). What the
  server sends is the **zone welcome tutorials**: Tutorial.tbl category 29
  ("Welcome to the Northern Wilds", 59 rows), on entering the zone
  (NexusForever `Player.OnZoneUpdate` + `AssetManager.GetTutorialIdForZone`).

  The client keeps which tutorials the player has viewed itself, per character,
  in its `Tutorials.xml`; it reports nothing to the server (no client message
  carries it: `GameLib.MarkTutorialViewed` only sets a bit in a local set that
  is saved to that file). So the server tracks what it has **sent**
  (`character_tutorials`): to send each zone tutorial once per character, not on
  every entry; the client drops one it has already viewed. Forgetting the sent
  list (portal) makes the server send them again; the player's client still
  decides whether to show a viewed one (`/tutorials` in the client's menu resets
  its own list).

  Triggering any other tutorial is `BezgelorWorld.Tutorials.send_tutorial/3`.
  """

  alias BezgelorData.Lore
  alias BezgelorProtocol.Packets.World.Lore.Tutorial

  @doc """
  The tutorials a zone entry sends: the welcome tutorials of the zone and its
  parents for the faction (`faction_id` is the player's Faction2 id), whose
  required level the player has reached, that have not been sent yet.
  """
  @spec zone_due([non_neg_integer()], integer() | nil, non_neg_integer(), MapSet.t()) :: [non_neg_integer()]
  def zone_due(zone_ids, faction_id, level, sent) do
    zone_ids
    |> Lore.zone_tutorials(Lore.faction_enum(faction_id))
    |> Enum.filter(fn id ->
      not MapSet.member?(sent, id) and level >= required_level(id)
    end)
  end

  defp required_level(id) do
    case Lore.tutorial(id) do
      %{requiredLevel: level} -> level
      nil -> 0
    end
  end

  @doc "Is this a Tutorial.tbl row?"
  @spec known?(non_neg_integer()) :: boolean()
  def known?(id), do: Lore.tutorial(id) != nil

  @doc "ServerTutorial for a tutorial."
  @spec packet(non_neg_integer()) :: struct()
  def packet(id), do: %Tutorial{tutorial_id: id}
end
