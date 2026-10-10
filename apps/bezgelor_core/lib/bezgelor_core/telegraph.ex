defmodule BezgelorCore.Telegraph do
  @moduledoc """
  Telegraph placement and hit testing, ported from NexusForever `Telegraph` and
  `MathsExtensions`.

  A telegraph is a TelegraphDamage entry placed at a caster's position and yaw,
  shifted by the entry's position/rotation offsets. `inside?/3` tests whether a
  unit (position + hit radius) is inside the shape. Distances and angles are 2D
  in the X/Z plane, as in NexusForever; yaw is the first rotation component.

  Shapes (TelegraphDamage.damageShapeEnum): Circle 0, Ring 1 (unhandled), Square 2,
  Cone 4, Pie 5, Rectangle 7, LongCone 8. Shapes 3 and 6 are unknown; like
  NexusForever, unhandled shapes hit nothing.
  """

  @pi :math.pi()

  @circle 0
  @square 2
  @cone 4
  @pie 5
  @rectangle 7
  @long_cone 8

  defstruct [:telegraph_damage, :position, :yaw, caster_hit_radius: 0.0, caster_is_player: true]

  @type vec3 :: {float(), float(), float()}
  @type t :: %__MODULE__{
          telegraph_damage: map(),
          position: vec3(),
          yaw: float(),
          caster_hit_radius: float(),
          caster_is_player: boolean()
        }

  @doc """
  Place a TelegraphDamage entry at the caster's position and yaw, applying the
  entry's offsets. `opts`: `:caster_hit_radius` (default 0) and
  `:caster_is_player` (players get NexusForever's extended cone edge test).
  """
  @spec new(map(), vec3(), float(), keyword()) :: t()
  def new(telegraph_damage, position, yaw, opts \\ []) do
    %__MODULE__{
      telegraph_damage: telegraph_damage,
      position: apply_position_offsets(telegraph_damage, position, yaw),
      yaw: apply_rotation_offset(telegraph_damage, yaw),
      caster_hit_radius: Keyword.get(opts, :caster_hit_radius, 0.0) * 0.5,
      caster_is_player: Keyword.get(opts, :caster_is_player, true)
    }
  end

  @doc "Radius worth searching around the telegraph's position for candidate targets."
  @spec search_radius(t()) :: float()
  def search_radius(%__MODULE__{telegraph_damage: td}) do
    case shape(td) do
      @circle -> param(td, :param00)
      s when s in [@cone, @long_cone, @square, @rectangle] -> param(td, :param01)
      # Pie: NexusForever returns 0; use its radius so candidates are found.
      @pie -> param(td, :param01)
      _ -> 0.0
    end
  end

  @doc "Is a unit at `position` with `hit_radius` inside the telegraph?"
  @spec inside?(t(), vec3(), number()) :: boolean()
  def inside?(%__MODULE__{telegraph_damage: td} = t, position, hit_radius) do
    hit_radius = hit_radius * 0.5

    case shape(td) do
      @circle ->
        distance(t.position, position) <= param(td, :param00) + hit_radius

      s when s in [@cone, @long_cone] ->
        start = param(td, :param00) - t.caster_hit_radius
        radius = param(td, :param01) + t.caster_hit_radius
        angle = param(td, :param02) + param(td, :param00) / 2
        hit_inside_angle?(t, position, hit_radius, start, radius, angle)

      s when s in [@square, @rectangle] ->
        inside_box?(t, s, position, hit_radius)

      @pie ->
        radius = param(td, :param01)

        if distance(t.position, position) - hit_radius > radius do
          false
        else
          not hit_inside_angle?(t, position, hit_radius, 0.0, radius, param(td, :param02))
        end

      _ ->
        false
    end
  end

  # -- placement ---------------------------------------------------------------

  defp apply_position_offsets(td, position, yaw) do
    x_off = param(td, :xPositionOffset)
    y_off = param(td, :yPositionOffset)
    z_off = param(td, :zPositionOffset)

    if x_off == 0 and y_off == 0 and z_off == 0 do
      position
    else
      start =
        if z_off != 0, do: point_for_telegraph(position, yaw + @pi / 2, z_off), else: position

      {sx, sy, sz} = start
      point_for_telegraph({sx, sy + y_off, sz}, yaw + @pi, x_off)
    end
  end

  defp apply_rotation_offset(td, yaw) do
    case param(td, :rotationDegrees) do
      degrees when degrees == 0 ->
        yaw

      degrees ->
        r = yaw + to_radians(degrees)

        cond do
          r > @pi -> r - 2 * @pi
          r <= -@pi -> r + 2 * @pi
          true -> r
        end
    end
  end

  # -- shapes ------------------------------------------------------------------

  defp inside_box?(t, shape, {_px, py, _pz} = position, hit_radius) do
    td = t.telegraph_damage
    width = param(td, :param00)
    height = param(td, :param01)
    length = param(td, :param02)
    {_tx, ty, _tz} = t.position

    if py >= ty + height or py <= ty - height do
      false
    else
      back = if shape == @rectangle, do: 0.0, else: -length

      polygon =
        [{width, back}, {width, length}, {-width, length}, {-width, back}]
        |> Enum.map(fn {x, z} -> add(rotate_point({x, 0.0, z}, t.yaw), t.position) end)

      point_inside_polygon?(polygon, position) or
        radius_inside_polygon?(polygon, position, hit_radius)
    end
  end

  defp hit_inside_angle?(t, target, hit_radius, start_radius, telegraph_radius, angle) do
    d = distance(t.position, target)

    cond do
      d - hit_radius > telegraph_radius ->
        false

      d + hit_radius < start_radius ->
        false

      true ->
        angle_radian = normalise_rotation_radians(angle_to(t.position, target) - t.yaw)
        angle_degrees = abs(to_degrees(normalise_rotation_radians(angle_radian)))

        if angle_degrees > angle / 2 do
          edge_hit?(
            t,
            target,
            hit_radius,
            start_radius,
            telegraph_radius,
            angle,
            angle_radian,
            angle_degrees
          )
        else
          true
        end
    end
  end

  # Outside the cone's half-angle: players still hit units whose radius crosses the edge.
  defp edge_hit?(
         t,
         target,
         hit_radius,
         start_radius,
         telegraph_radius,
         angle,
         angle_radian,
         angle_degrees
       ) do
    cond do
      not t.caster_is_player ->
        false

      angle_degrees > angle ->
        false

      true ->
        side = if to_degrees(angle_radian) < 0, do: -1, else: 1
        edge_angle = to_radians(angle / 2 * side) + t.yaw + @pi / 2

        origin =
          if start_radius > 0,
            do: point_for_telegraph(t.position, edge_angle, start_radius),
            else: t.position

        edge = point_for_telegraph(origin, edge_angle, telegraph_radius)
        radius_intersecting_line?(t.position, edge, target, hit_radius)
    end
  end

  # -- maths (NexusForever MathsExtensions / Telegraph helpers) ----------------

  defp point_inside_polygon?(polygon, {px, _py, pz}) do
    polygon
    |> Enum.zip(tl(polygon) ++ [hd(polygon)])
    |> Enum.reduce(false, fn {{cx, _, cz}, {nx, _, nz}}, inside ->
      crosses = (cz > pz and nz < pz) or (cz < pz and nz > pz)

      if crosses and px < (nx - cx) * (pz - cz) / (nz - cz) + cx,
        do: not inside,
        else: inside
    end)
  end

  defp radius_inside_polygon?(polygon, position, radius) do
    polygon
    |> Enum.zip(tl(polygon) ++ [hd(polygon)])
    |> Enum.any?(fn {a, b} -> radius_intersecting_line?(a, b, position, radius) end)
  end

  defp radius_intersecting_line?(line_start, line_end, {ox, _, oz} = origin, radius) do
    if distance(line_start, origin) < radius or distance(line_end, origin) < radius do
      true
    else
      {sx, _, sz} = line_start
      {ex, _, ez} = line_end
      {cx, cz} = closest_point({sx, sz}, {ex, ez}, {ox, oz})

      point_on_segment?({sx, sz}, {ex, ez}, {cx, cz}) and
        :math.sqrt((cx - ox) * (cx - ox) + (cz - oz) * (cz - oz)) <= radius
    end
  end

  defp closest_point({sx, sz}, {ex, ez}, {ox, oz}) do
    len_sq = (sx - ex) * (sx - ex) + (sz - ez) * (sz - ez)

    if len_sq == 0 do
      {sx, sz}
    else
      dot = ((ox - sx) * (ex - sx) + (oz - sz) * (ez - sz)) / len_sq
      {sx + dot * (ex - sx), sz + dot * (ez - sz)}
    end
  end

  defp point_on_segment?(a, b, p) do
    d1 = dist2d(p, a)
    d2 = dist2d(p, b)
    len = dist2d(a, b)
    d1 + d2 >= len - 0.1 and d1 + d2 <= len + 0.1
  end

  # NexusForever RotatePoint (rotation about Y, then negated).
  defp rotate_point({x, y, z}, rotation) do
    nx = x * :math.cos(rotation) + z * :math.sin(rotation)
    nz = -x * :math.sin(rotation) + z * :math.cos(rotation)
    {-nx, y, -nz}
  end

  # NexusForever GetPointForTelegraph
  @doc false
  def point_for_telegraph({x, y, z}, angle, distance),
    do: {x + :math.cos(angle) * distance, y, z - :math.sin(angle) * distance}

  # NexusForever GetAngle: left positive, forward neutral, right negative.
  @doc false
  def angle_to({ax, _, az}, {bx, _, bz}) do
    angle = :math.atan2(az - bz, bx - ax) - @pi / 2
    if angle < -@pi, do: @pi * 2 + angle, else: angle
  end

  # NexusForever NormaliseRotationRadians (C# % keeps the dividend's sign, as fmod does).
  defp normalise_rotation_radians(radians) do
    r = :math.fmod(radians, 2 * @pi)

    cond do
      r > @pi -> r - 2 * @pi
      radians < -@pi -> r + 2 * @pi
      true -> r
    end
  end

  # NexusForever GetDistance is 2D (X/Z).
  @doc false
  def distance({ax, _, az}, {bx, _, bz}), do: dist2d({ax, az}, {bx, bz})

  defp dist2d({ax, az}, {bx, bz}), do: :math.sqrt((ax - bx) * (ax - bx) + (az - bz) * (az - bz))

  defp add({ax, ay, az}, {bx, by, bz}), do: {ax + bx, ay + by, az + bz}
  defp to_radians(degrees), do: degrees * @pi / 180
  defp to_degrees(radians), do: radians * 180 / @pi

  defp shape(td), do: Map.get(td, :damageShapeEnum, 0)

  # TelegraphDamage numeric fields as floats (absent = 0).
  defp param(td, key), do: (Map.get(td, key, 0) || 0) / 1
end
