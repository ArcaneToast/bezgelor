defmodule BezgelorWorld.ClientObjectiveDisplay do
  @moduledoc """
  What the WildStar client's tracker shows for a public event objective: a model of the
  Lua methods of `PublicEventObjective` (GetCount, GetRequiredCount, ShowPercent,
  ShowHealthBar, ShouldShowRequiredCount, IsHidden, GetTotalTime, GetMedalPoints,
  ShouldShowOnMinimap and its edge variant) over the table row and the status the server
  last sent (`ServerPublicEventObjectiveUpdate` / `StatusUpdate`: status, count, dynamic
  max, ratio).

  The rules are the client's (WildStar64.exe 1.7.8.16042: the binding functions at
  0x14068E020-0x140690E80 and the objective class's virtual methods, vtable 0x140B6E670).
  `apps/bezgelor_world/test/semantics/objective_differential_test.exs` replays what the
  client itself answered under the emulator (`tools/semantics/objective_oracle.py`,
  `objective_differential.py`) for sampled real rows and a synthetic grid of every type,
  flag and status shape, and requires this model to agree. The registry
  (`apps/bezgelor_data/priv/semantics/public_event_objectives.json`) cites the rules.

  A row is a map with the PublicEventObjective column names as atoms (`:publicEventObjectiveTypeEnum`,
  `:publicEventObjectiveFlags`, `:publicEventObjectiveTypeSpecificFlags`, `:count`,
  `:failureTimeMs`, `:liveEventIdCounter`, `:medalPointValue`); a status is
  `%{count, dynamic_max, ratio, elapsed_ms, busy, live_value}` as the client holds it.
  """

  import Bitwise

  # Types whose objective flag 0x80 (DynamicMax) makes the client draw a percent bar; the
  # unit types with a health bar (type flag 0x2) do not.
  @flag_percent_types MapSet.new([0, 1, 2, 3, 5, 7, 8, 10, 13, 14, 15, 16, 17, 22, 28, 29, 33, 34])
  # Unit types that can draw a health bar (type specific flag 0x2).
  @health_types MapSet.new([1, 8, 12, 15, 16, 20])
  # Types that are always drawn as a percent.
  @always_percent MapSet.new([11, 23, 27, 32])
  # Types whose requirement never follows the status' dynamic max (the table count).
  @never_dynamic MapSet.new([9, 25, 31])

  @type_checklist [4, 18]

  @doc """
  The client's answers for `row` with `status` (`team_size`: the participants of the
  objective's team, which a Turnstile multiplies its count by).
  """
  @spec display(map(), map(), non_neg_integer()) :: map()
  def display(row, status, team_size \\ 0) do
    type = Map.get(row, :publicEventObjectiveTypeEnum, 0)
    flags = Map.get(row, :publicEventObjectiveFlags, 0)
    type_flags = Map.get(row, :publicEventObjectiveTypeSpecificFlags, 0)
    failure = Map.get(row, :failureTimeMs, 0)
    busy = Map.get(status, :busy, false)

    health = band(type_flags, 2) != 0 and MapSet.member?(@health_types, type)
    vt_percent = vt_percent?(type, flags, type_flags)
    force_percent = band(flags, 0x4000) != 0
    internal = internal_required(type, row, status, team_size, health)

    %{
      get_total_time: failure,
      get_count: get_count(type, status, internal, health, vt_percent, force_percent, failure),
      show_percent: vt_percent or force_percent,
      show_health_bar: health,
      required: required(type, internal, health, vt_percent, force_percent, failure),
      should_show_on_minimap: band(flags, 0x400) != 0,
      should_show_on_minimap_edge: band(flags, 0x10000) != 0,
      hidden: band(flags, 0x200) != 0 or (busy and band(flags, 0x800) != 0),
      show_required_count: type not in [24, 25, 31],
      medal_points: Map.get(row, :medalPointValue, 0)
    }
  end

  # ShowPercent's virtual method (vtable +0x1D8): Exterminate and Turnstile never,
  # ContestedArea, CapturePointDefend and VictoryPool (and 11) always, the rest by flag 0x80.
  defp vt_percent?(type, flags, type_flags) do
    cond do
      MapSet.member?(@always_percent, type) -> true
      type in [19, 20] -> false
      MapSet.member?(@flag_percent_types, type) and band(flags, 0x80) != 0 -> not (band(type_flags, 2) != 0 and MapSet.member?(@health_types, type))
      true -> false
    end
  end

  # vtable +0xD0: a live event counter, else the status' dynamic max (unless the type
  # ignores it; a health bar always uses it), else a Turnstile's team size times the
  # count (flag 0x80), else the table count.
  defp internal_required(type, row, status, team_size, health) do
    dynamic = Map.get(status, :dynamic_max, 0)
    count = Map.get(row, :count, 0)
    flags = Map.get(row, :publicEventObjectiveFlags, 0)

    value =
      cond do
        Map.get(row, :liveEventIdCounter, 0) != 0 -> Map.get(status, :live_value, 0)
        not MapSet.member?(@never_dynamic, type) and (dynamic != 0 or health) -> dynamic
        type == 19 and band(flags, 0x80) != 0 and team_size > 0 -> team_size * count
        true -> count
      end

    # the client reads it as a signed 32-bit integer (some rows hold 4294967295: -1)
    s32(value)
  end

  defp s32(value) do
    value = band(value, 0xFFFF_FFFF)
    if value >= 0x8000_0000, do: value - 0x1_0000_0000, else: value
  end

  # PublicEventObjective:GetRequiredCount (binding 0x14068EF30).
  defp required(type, internal, health, vt_percent, force_percent, failure) do
    cond do
      type in [24, 25, 30] -> 0
      type in [27, 32] -> f32(internal * 0.001)
      vt_percent or health or force_percent -> 100
      type == 13 -> div(failure, 1000)
      true -> internal
    end
  end

  # PublicEventObjective:GetCount (binding 0x14068E110). Checklist types (4 and 18) hold a
  # bitmask: the count is its set bits (vtable +0x98).
  defp get_count(type, status, internal, health, vt_percent, force_percent, failure) do
    raw = Map.get(status, :count, 0)
    raw = if type in @type_checklist, do: popcount(raw), else: raw
    ratio = Map.get(status, :ratio, 0.0)
    elapsed = Map.get(status, :elapsed_ms, 0)

    cond do
      type in [24, 30] -> 0
      type == 23 -> trunc(f32(ratio) * 100.0)
      type in [27, 32] -> f32(raw * 0.001)
      health -> percent_of(raw, internal)
      vt_percent -> trunc(f32(ratio) * 100.0)
      type == 13 and force_percent -> if failure == 0, do: 0, else: div(elapsed, failure) * 100
      type == 13 -> div(elapsed, 1000)
      force_percent -> percent_of(raw, internal)
      true -> s32(raw)
    end
  end

  defp percent_of(_raw, 0), do: 0
  defp percent_of(raw, internal), do: f32(trunc(f32(raw * 100.0)) / f32(internal * 1.0))

  @doc "The number of set bits of a u32."
  def popcount(n), do: n |> band(0xFFFF_FFFF) |> Integer.digits(2) |> Enum.sum()

  # A single precision float, as the client computes with.
  defp f32(x) do
    <<y::float-32>> = <<x::float-32>>
    y
  end
end
