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
end
