defmodule BezgelorWorld.Path.Missions do
  @moduledoc """
  Path mission progress rules (pure). NexusForever has no path missions; this
  is designed from the client tables and from how the client reads a mission's
  progress (decompiled PathMission methods, see `ServerPathMissionUpdate`).

  A mission's progress is what the client is sent:
  `%{mission_id, completed, objective_flags, state_flags}`.

  Driven server-side so far (PathMission.pathMissionTypeEnum -> target table):

    * 4 Soldier Assassinate (PathSoldierAssassinate) and 7 Soldier SWAT
      (PathSoldierSWAT): a kill of the target creature (`creature2Id`, or any
      creature of `targetGroupId`) adds one; complete at `count`.
    * 5 Soldier Demolition and 6 Soldier Rescue (PathSoldierActivate): an
      activation (ClientActivateUnitCast) of the target adds one, or - when
      the row has a `soldierActivateModeEnum` - sets one checklist bit per
      distinct unit (the client counts set bits for these); complete at `count`.
    * 17 Explorer ActivateChecklist (PathExplorerActivate): one checklist bit
      per distinct activated target unit; complete at `count`.

  `objective_flags` holds the count or the checklist bits. `state_flags` bit 0
  is "started": the client shows Assassinate/Demolition/Rescue/SWAT as
  Unlocked until it is set (set by the first progress here), and hides Scan /
  ScanChecklist missions (shows them as NoMission) unless it is set (set from
  the start here, so they are listed). Every other type reads as Started.

  Other mission types (holdouts, scans, vistas, datacubes, settler builds,
  power maps, ...) need systems that don't exist yet; they are listed in the
  path log and can be completed with the `!path mission complete` GM command.
  """

  import Bitwise

  alias BezgelorData.Paths, as: PathData

  @type progress :: %{
          mission_id: non_neg_integer(),
          completed: boolean(),
          objective_flags: non_neg_integer(),
          state_flags: non_neg_integer()
        }

  @started 1

  @assassinate 4
  @demolition 5
  @rescue_mission 6
  @swat 7
  @scan 2
  @scan_checklist 14
  @explorer_activate_checklist 17

  @doc "Progress of a mission the player has just been given."
  @spec new(map()) :: progress()
  def new(%{id: id} = row) do
    %{
      mission_id: id,
      completed: false,
      objective_flags: 0,
      state_flags: if(row.pathMissionTypeEnum in [@scan, @scan_checklist], do: @started, else: 0)
    }
  end

  @doc """
  How a mission is driven: `{:kill, target}`, `{:activate, target}`,
  `{:activate_checklist, target}` or `:none`.
  """
  @spec driver(map()) :: {:kill | :activate | :activate_checklist, map()} | :none
  def driver(%{pathMissionTypeEnum: type} = row) do
    case {type, PathData.target(row)} do
      {_, nil} -> :none
      {t, target} when t in [@assassinate, @swat] -> {:kill, target}
      {t, %{soldierActivateModeEnum: 0} = target} when t in [@demolition, @rescue_mission] -> {:activate, target}
      {t, target} when t in [@demolition, @rescue_mission] -> {:activate_checklist, target}
      {@explorer_activate_checklist, target} -> {:activate_checklist, target}
      _ -> :none
    end
  end

  def driver(_row), do: :none

  @doc "Does a target row name this creature (directly or by its target group)?"
  @spec targets?(map(), non_neg_integer()) :: boolean()
  def targets?(target, creature_id) do
    Map.get(target, :creature2Id, 0) == creature_id or
      creature_id in PathData.target_group_creatures(Map.get(target, :targetGroupId, 0))
  end

  @doc "How many the mission needs (the target row's count; at least 1)."
  @spec needed(map()) :: pos_integer()
  def needed(target), do: max(Map.get(target, :count, 1), 1)

  @doc "One more of a counted mission (kill / plain activate)."
  @spec add_one(progress(), map()) :: progress()
  def add_one(%{completed: true} = progress, _target), do: progress

  def add_one(progress, target) do
    count = min(progress.objective_flags + 1, needed(target))

    %{
      progress
      | objective_flags: count,
        state_flags: bor(progress.state_flags, @started),
        completed: count >= needed(target)
    }
  end

  @doc "One more checklist bit (the lowest clear one) of a checklist mission."
  @spec add_check(progress(), map()) :: progress()
  def add_check(%{completed: true} = progress, _target), do: progress

  def add_check(progress, target) do
    bit = Enum.find(0..31, &(band(progress.objective_flags, bsl(1, &1)) == 0))

    flags =
      if bit && bit < needed(target),
        do: bor(progress.objective_flags, bsl(1, bit)),
        else: progress.objective_flags

    %{
      progress
      | objective_flags: flags,
        state_flags: bor(progress.state_flags, @started),
        completed: popcount(flags) >= needed(target)
    }
  end

  @doc "Mark a mission complete (all its objectives, for the GM command)."
  @spec complete(progress(), map()) :: progress()
  def complete(progress, row) do
    flags =
      case driver(row) do
        {:activate_checklist, target} -> bsl(1, min(needed(target), 31)) - 1
        {_, target} -> needed(target)
        :none -> progress.objective_flags
      end

    %{progress | completed: true, objective_flags: flags, state_flags: bor(progress.state_flags, @started)}
  end

  defp popcount(n), do: n |> Integer.digits(2) |> Enum.sum()

  @doc """
  Path XP for completing a mission at path `level` (designed): a fifth of the
  XP between the current path level and the next (PathLevel.tbl), and at least
  the client's own mission XP figure (PathMission `GetRewardXp` returns
  GameFormula 378 dataint0, 25; no UI shows it). Five missions per path level
  takes a player who does most of a zone's missions to path level 30 around
  the level cap, as on live.
  """
  @spec reward_xp(0..3, pos_integer()) :: non_neg_integer()
  def reward_xp(path, level) do
    floor_xp =
      case BezgelorData.Store.get_game_formula(378) do
        {:ok, %{dataint0: xp}} when xp > 0 -> xp
        _ -> 25
      end

    case {PathData.xp_for_level(path, level), PathData.xp_for_level(path, level + 1)} do
      {current, next} when is_integer(current) and is_integer(next) ->
        max(floor_xp, round((next - current) / 5))

      _ ->
        floor_xp
    end
  end
end
