defmodule BezgelorWorld.Spell.AoeTargets do
  @moduledoc """
  The units a spell placed at a point takes when it has no telegraph to take them with: its AoE
  target constraints.

  Spell4 `spell4AoeTargetConstraintsId` names a Spell4AoeTargetConstraints row (690 rows: `angle`
  in degrees, `targetCount`, `minRange`, `maxRange`, `targetSelection`). Some spells whose effect
  rows aim at "telegraph" targets (targetFlags 0x4) have no Spell4Telegraph row at all, so only
  the constraints say whom they reach: Tether Mine's tether (38861, the spell its mine casts:
  CCStateSet Tether, constraints 108: 360 degrees, 1 target, 0-5 m) and Eldan EMP's pulse (34169,
  proxied by 34168 at its point: constraints 277, 360 degrees, 3 targets, 0-5 m).

  **Designed** (docs/design/designed-values.md, "Spells: auras and effects"), for a cast placed at a
  point (a ground cast, the casts it proxies at its point, a trap's spell: the cast's
  `ground_position`) with no telegraph:

    * the units within `minRange`..`maxRange` of the point (plus their hit radius), and within
      `angle` of the caster's facing when it is under 360 degrees;
    * only units the caster may hurt (`can_hurt.(unit, caster)`), never the caster nor a field unit
      (`Spell.FieldUnit`);
    * the nearest first, at most `targetCount` (0: no limit).

  `targetSelection` (1 for the four rows above) is not read. A cast without a point keeps the old
  reading: no telegraph, no telegraph targets (creatures: their primary target, `Spell.Caster`).
  """

  alias BezgelorCore.Telegraph
  alias BezgelorData.Store
  alias BezgelorWorld.Spell.FieldUnit

  # Units are searched this far beyond the constraints' range (hit radii).
  @search_margin 20.0

  @doc """
  The units (Spell.Unit snapshots) a cast placed at a point takes by its spell's AoE target
  constraints, nearest first; `[]` for a cast without a point or a spell without constraints.
  `world` is the caster's (`units_near`), `can_hurt.(unit, caster)` the caster's hostility rule.
  """
  @spec select(map(), map(), map(), (map(), map() -> boolean())) :: [map()]
  def select(%{ground_position: {_, _, _} = point, spell4: spell4}, caster, world, can_hurt) do
    case Store.spell4_aoe_target_constraints(spell4.id) do
      %{maxRange: max} = constraints when is_number(max) and max > 0 ->
        min = Map.get(constraints, :minRange) || 0.0
        count = Map.get(constraints, :targetCount) || 0
        angle = Map.get(constraints, :angle) || 360.0

        world
        |> units_near(point, max + @search_margin)
        |> Enum.filter(&(&1.guid != caster.guid and not FieldUnit.field_unit?(&1)))
        |> Enum.map(&{Telegraph.distance(point, &1.position), &1})
        |> Enum.filter(fn {d, u} ->
          d >= min and d <= max + (Map.get(u, :hit_radius) || 1.0) and
            in_arc?(point, u, caster, angle) and
            can_hurt.(u, caster)
        end)
        |> Enum.sort_by(&elem(&1, 0))
        |> Enum.map(&elem(&1, 1))
        |> then(&if(count > 0, do: Enum.take(&1, count), else: &1))

      _ ->
        []
    end
  end

  def select(_cast, _caster, _world, _can_hurt), do: []

  defp in_arc?(_point, _unit, _caster, angle) when angle >= 360, do: true

  defp in_arc?(point, unit, caster, angle) do
    yaw =
      case Map.get(caster, :rotation) do
        {yaw, _, _} when is_number(yaw) -> yaw
        _ -> 0.0
      end

    off = Telegraph.angle_to(point, unit.position) - yaw
    abs(:math.atan2(:math.sin(off), :math.cos(off))) * 180 / :math.pi() <= angle / 2
  end

  defp units_near(world, position, radius) do
    case Map.get(world, :units_near) do
      fun when is_function(fun, 2) -> fun.(position, radius)
      _ -> []
    end
  end
end
