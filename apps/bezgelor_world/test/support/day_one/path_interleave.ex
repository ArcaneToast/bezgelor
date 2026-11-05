defmodule BezgelorWorld.DayOne.PathInterleave do
  @moduledoc """
  The path interleave mode of the day-one bot (`DAY_ONE_PATH_INTERLEAVE`, config `:path_interleave`).

  A level-capped run always has quests to do until it reaches its target level, so the bot never runs out
  of quest work and never looks at path missions (`Bot.side_content/1` runs only when it has nothing else).
  With the interleave on, the bot tries one open path mission of the zone it is in after every N quest
  turn-ins, with a bounded time slice, then goes back to questing. Off (the setting is nil) the bot plays as
  it always did.

  The setting is `turnin` (N = 1) or a whole number N >= 1. This module holds the pure parts: parsing,
  the trigger and the slice.
  """

  @default_slice_s 300

  @doc """
  Parse the environment value: `nil` (or an empty string) is `{:ok, nil}` (off), `"turnin"` is `{:ok, 1}`,
  a whole number of 1 or more is `{:ok, n}`; anything else is `:error`.
  """
  @spec parse(String.t() | nil) :: {:ok, pos_integer() | nil} | :error
  def parse(nil), do: {:ok, nil}

  def parse(text) when is_binary(text) do
    case text |> String.trim() |> String.downcase() do
      "" ->
        {:ok, nil}

      "turnin" ->
        {:ok, 1}

      other ->
        case Integer.parse(other) do
          {n, ""} when n >= 1 -> {:ok, n}
          _ -> :error
        end
    end
  end

  @doc "Whether a path mission is due: the mode is on and `turn_ins` quests were handed in since the last one."
  @spec due?(pos_integer() | nil, non_neg_integer()) :: boolean()
  def due?(n, turn_ins) when is_integer(n) and n >= 1, do: turn_ins >= n
  def due?(_off, _turn_ins), do: false

  @doc "The default time slice of one interleaved mission, in seconds."
  def default_slice_s, do: @default_slice_s

  @doc "The end (monotonic ms) of a slice of `slice_s` seconds that starts at `now_ms`, never past `deadline_ms`."
  @spec slice_until(integer(), number(), integer()) :: integer()
  def slice_until(now_ms, slice_s, deadline_ms), do: min(now_ms + round(slice_s * 1000), deadline_ms)

  @doc "`time_ms` capped by the end of the slice in hand (`nil`: no slice, `time_ms` unchanged)."
  @spec cap(integer(), integer() | nil) :: integer()
  def cap(time_ms, nil), do: time_ms
  def cap(time_ms, until_ms), do: min(time_ms, until_ms)

  @default_soldier_grace_s 600

  @doc """
  The extra time, in seconds, a started Soldier mission (Assassinate, Demolition, Rescue, SWAT) that keeps
  gaining progress may run past its slice. A SWAT mission wants several kills, a Rescue several units from
  different places: in the first Soldier round 18 of 20 missions ran out of their five minutes. The other
  paths' missions are cut at the slice as before.
  """
  def default_soldier_grace_s, do: @default_soldier_grace_s

  @doc "Is this a Soldier mission type that continues past the slice while it gains (4, 5, 6, 7)?"
  @spec soldier_extends?(integer()) :: boolean()
  def soldier_extends?(type), do: type in [4, 5, 6, 7]

  @doc """
  The end of the extension: `grace_s` after the slice, never past the run's deadline; nil when there is no
  slice (the mission is not played inside an interleave, so nothing is extended).
  """
  @spec extension_until(integer() | nil, number(), integer()) :: integer() | nil
  def extension_until(nil, _grace_s, _deadline_ms), do: nil
  def extension_until(slice_until_ms, grace_s, deadline_ms), do: min(slice_until_ms + round(grace_s * 1000), deadline_ms)

  @doc """
  Whether a mission whose time ran out goes on: its progress (`flags`) changed since the time was last
  armed (`seen`) and the extension (`until_ms`, nil: none) has not ended at `now_ms`. A mission that
  stood still for a whole budget stops, so a stuck one is not given the whole grace.
  """
  @spec continue?(integer(), integer(), integer(), integer() | nil) :: boolean()
  def continue?(_flags, _seen, _now_ms, nil), do: false
  def continue?(flags, seen, now_ms, until_ms), do: flags != seen and now_ms < until_ms
end
