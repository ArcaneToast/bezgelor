defmodule BezgelorWorld.Zone.SceneProps do
  @moduledoc """
  Scene props: creatures a quest scene shows as part of the scenery - the
  Stormwing Striker projected by Skywatch's Holographic Data Transmitter, the
  dead and the prisoners of a scene - that are units in the data but not
  combatants.

  What marks them (client tables; derived):

    * Creature2 `prerequisiteIdVisibility`: shown only for a quest state, a
      scene (`Zone.CreatureCombat.scene_creature?/1`);
    * Creature2 `uiFlags` with all of 0xAF, the display flags of the object
      archetype (6,934 of the 7,599 creatures with 0xAF are archetype 29
      "object"; 0x20 is "no nameplate", `Unit:ShouldShowNamePlate`); the
      Holographic Data Transmitter has 0xAF, a fighting Stormwing Striker
      (Creature2 23953) has 0;
    * an archetype other than 29 (objects are props already);
    * nothing to use: no activate spell or activate text, no activation flags,
      no interaction context, no quest given or received, no trainer, station,
      taxi, archive unlock, path mission link (`pathMissionIdSoldier`,
      datacube, experiment), and not a path mission unit at all
      (`BezgelorData.Paths.path_unit?/1`: beacons, holdout units, scan
      targets, resource nodes). A unit the player uses or scans is left as it
      is (2026-10-14: the first rule also caught prisoners and corpses that
      quests activate, and a scan target).

  9 creatures with 24 captured spawns match: the Striker, Deceased Deadstars,
  Cartel outlaws, Megadroids, a Dak-Buun Relic, a Mysterious Apparition.

  A **display** is the same shape without the visibility prerequisite: a unit
  every player sees, laid out as scenery (the dead of a battle). It has all of
  `uiFlags` 0x1AF: the object display flags 0xAF and 0x100, which 65% of the
  771 Creature2 rows named as dead (dead, corpse, deceased, body) have and 1% of
  the others (derived from the tables; the client's reading of 0x100 is not
  traced). 73 captured creatures, 722 spawns: the Dead Chua Scientists of
  Celestion and the Firestorm Scouts lying in Everstar Grove (reports 569 and
  571: faction 170, so Exiles' enemies, they aggroed, slid along the floor after
  the player and died like creatures), slain soldiers and fodder of scripted
  battles. None is a kill target of a quest, challenge, public event or holdout
  (`BezgelorWorld.Faction.kill_target?/1`), and one that becomes one is left a
  combatant. A display a path mission names (the Firestorm Scouts are among
  the guessed scan targets of a Scientist mission) is still one: it is only
  not attackable, and a scan does not need that.

  What the server does with one (designed; docs/design/designed-values.md,
  Combat: creatures): it is not attackable (`BezgelorWorld.Spell.Unit.attackable?/1`
  is false, so it never aggroes, fights back or takes damage). A scene prop is
  also sent at its captured height (`spawn_def.keep_height`: ServerEntityCreate's
  explicit state, without the Walk state bit 0x100 that makes the client lower a
  unit onto the terrain - the Striker was captured 1.6 m above the transmitter's
  base, on the projector, and was drawn sunk into the device); a display keeps
  the usual state. Its faction is the captured one: retail sent it
  (NexusForever capture: Faction1/2 278).
  """

  alias BezgelorData.Store

  @object_archetype 29
  @object_ui_flags 0xAF
  # The object display flags and 0x100: the dead and other scenery every player sees.
  @display_ui_flags 0x1AF

  @interaction_fields [
                        :spell4IdActivate00,
                        :spell4IdActivate01,
                        :spell4IdActivate02,
                        :spell4IdActivate03,
                        :localizedTextIdActivateSpellText,
                        :activationFlags,
                        :genericStringGroupsIdInteractContext,
                        :pathMissionIdSoldier,
                        :datacubeId,
                        :pathScientistExperimentationId,
                        :tradeSkillIdStation,
                        :trainerClassIdMask,
                        :taxiNodeId,
                        :archiveArticleIdInteractUnlock
                      ] ++
                        for(
                          i <- 0..24,
                          do: String.to_atom("questIdGiven" <> String.pad_leading("#{i}", 2, "0"))
                        ) ++
                        for(
                          i <- 0..24,
                          do:
                            String.to_atom("questIdReceive" <> String.pad_leading("#{i}", 2, "0"))
                        )

  @doc "Is Creature2 `creature_id` a scene prop (see the moduledoc)?"
  @spec scene_prop?(non_neg_integer() | nil) :: boolean()
  def scene_prop?(creature_id), do: kind(creature_id) == :scene

  @doc "Is Creature2 `creature_id` a display: scenery every player sees (see the moduledoc)?"
  @spec display?(non_neg_integer() | nil) :: boolean()
  def display?(creature_id), do: kind(creature_id) == :display

  # :scene, :display or nil.
  defp kind(creature_id) when is_integer(creature_id) do
    with {:ok, row} <- Store.get_creature_full(creature_id),
         kind when kind != nil <- row_kind(row),
         false <- kind == :scene and BezgelorData.Paths.path_unit?(creature_id),
         false <- kind == :display and BezgelorWorld.Faction.kill_target?(creature_id) do
      kind
    else
      _ -> nil
    end
  rescue
    ArgumentError -> nil
  end

  defp kind(_creature_id), do: nil

  @doc "The rule on a Creature2 row (atom keys, as the data store holds it), without the path unit check."
  @spec row_scene_prop?(map()) :: boolean()
  def row_scene_prop?(row), do: row_kind(row) == :scene

  defp row_kind(row) do
    visibility = Map.get(row, :prerequisiteIdVisibility, 0) || 0
    ui_flags = Map.get(row, :uiFlags, 0) || 0
    archetype = Map.get(row, :creature2ArcheTypeId, 0) || 0

    cond do
      Bitwise.band(ui_flags, @object_ui_flags) != @object_ui_flags or
        archetype == @object_archetype or
          interactive?(row) ->
        nil

      visibility != 0 ->
        :scene

      Bitwise.band(ui_flags, @display_ui_flags) == @display_ui_flags ->
        :display

      true ->
        nil
    end
  end

  @doc "Does the Creature2 row give the unit something to use (see the moduledoc)?"
  @spec interactive?(map()) :: boolean()
  def interactive?(row),
    do: Enum.any?(@interaction_fields, &((Map.get(row, &1) || 0) not in [0, 0.0]))

  @doc """
  A spawn definition marked as a scene prop (`scene_prop`, `keep_height`) when its creature is
  one, as a non-combatant only (`scene_prop`) when it is a display.
  """
  @spec mark(map(), non_neg_integer() | nil) :: map()
  def mark(spawn_def, creature_id) do
    case kind(creature_id) do
      :scene -> spawn_def |> Map.put(:scene_prop, true) |> Map.put(:keep_height, true)
      :display -> Map.put(spawn_def, :scene_prop, true)
      nil -> spawn_def
    end
  end
end
