defmodule BezgelorWorld.Housing.Exit do
  @moduledoc """
  Leaving a residence: the exit teleporter and where it sends the player. Pure.

  ## Retail

  Every island (the sky plot, world 1229) has a teleporter pad by its entrance,
  with the housing buff board next to it (player reviews of the retail game).
  The client tables name it: Creature2 6153 "Exit Teleporter" (text 61095)
  carries the generic activate spell, Spell4 1817 "Activate" (a 2 s cast, 5 m
  range), so the player uses it (F); standing on it does nothing. The housing
  bar's Escape button and the Recall menu's "Escape House" cast Spell4 41323,
  whose base spell is named "Return to Teleporter" (HousingEscape): they and
  the pad do the same, so the pad and the button share one destination.

  The destination is where the player came from. `Instances.track_return/3`
  stores the place left when a player enters any instanced world from the open
  world (a Recall - House, `/c house`, a visit, the Take me home button), in the
  session and in `character_instance_returns`; `Instances.exit_instance/2`
  reads it back.

  ## Designed

  * The pad's creature stands at WorldLocation2 20537 (1567.4, -707.2, 1323.1),
    6 m from the arrival point (17419) and where the first player to report
    the pad stood. The table has no spawn for it: the retail spawns were server
    data. See `docs/design/designed-values.md`, "Housing".
  * The unit is invisible (Creature2DisplayInfo 21780, the invisible man): the
    pad's model is part of the client's map, and the creature's own display
    (Creature2DisplayGroup 23946) is a keg.
  * With no stored place (the server restarted, the row is gone) the player goes
    to its bind point, else to the capital of its faction (`fallback/1`).
  """

  alias BezgelorWorld.BindPoint

  # Creature2 "Exit Teleporter" and the WorldLocation2 it stands at.
  @creature 6153
  @location 20537
  # Creature2DisplayInfo of Art\NPC\InvisibleMan\InvisibleMan.m3.
  @invisible_display 21780

  # BindPoint.tbl: the capitals' Transmat Terminals (Thayd for the Exile, Illium for the Dominion).
  @thayd 21
  @illium 56
  @dominion 166

  @doc "The Creature2 id of the exit teleporter."
  @spec creature_id() :: pos_integer()
  def creature_id, do: @creature

  @doc "The WorldLocation2 the exit teleporter stands at."
  @spec location_id() :: pos_integer()
  def location_id, do: @location

  @doc "The Creature2DisplayInfo the unit is shown with (invisible)."
  @spec display_info() :: pos_integer()
  def display_info, do: @invisible_display

  @doc """
  The creature spawn definition of the pad (for `Zone.Creatures.spawn_dynamic/2`),
  or nil when the location is not in the data.
  """
  @spec spawn_def() :: map() | nil
  def spawn_def do
    case BezgelorProtocol.Teleport.world_location(@location) do
      {:ok, %{position: {x, y, z}, rotation: rotation}} ->
        %{
          entity_type: 0,
          creature_id: @creature,
          position: [x, y, z],
          rotation: rotation,
          area_id: 0,
          display_info: @invisible_display,
          outfit_info: 0,
          faction1: 0,
          faction2: 0,
          respawn_time_ms: 0,
          designed: true,
          housing: %{kind: :exit_teleporter}
        }

      :error ->
        nil
    end
  end

  @doc """
  Where a player goes out of a residence when no place to return to is stored:
  its bind point, else the capital of its faction (Thayd / Illium), else the
  faction's starting location. A teleport location
  (`%{world_id, zone_id, position, rotation}`).
  """
  @spec fallback(map()) :: map()
  def fallback(character) do
    with nil <- bind_point(Map.get(character, :bind_point_id)),
         nil <- bind_point(capital(Map.get(character, :faction_id))) do
      BezgelorCore.Zone.default_spawn(Map.get(character, :faction_id))
    end
  end

  @doc "The BindPoint.tbl id of a faction's capital terminal."
  @spec capital(non_neg_integer() | nil) :: pos_integer()
  def capital(@dominion), do: @illium
  def capital(_), do: @thayd

  defp bind_point(id) when is_integer(id) and id > 0 do
    case BindPoint.get(id) do
      nil -> nil
      bind_point -> BindPoint.arrival(bind_point)
    end
  end

  defp bind_point(_), do: nil
end
