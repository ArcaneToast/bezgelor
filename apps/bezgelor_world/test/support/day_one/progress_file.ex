defmodule BezgelorWorld.DayOne.ProgressFile do
  @moduledoc """
  The live progress file of a bot (`config[:progress_file]`), read while a run is in progress.

  It is written on events (a level-up, a death, a blocker) and as a heartbeat from the bot's receive loop,
  at most once per `interval_ms/0`. Without the heartbeat a bot that was working quietly (no death, no level,
  no blocker yet) had no file at all, which a reader cannot tell from a bot that never started, and a file
  that last changed minutes ago looked like a stalled bot (`minutes_since_level` is brought forward by the
  file's `updated_at`). The write goes through a temporary file and a rename, so a poller never reads half a file.
  """

  @interval_ms 10_000

  @doc "The least time between two writes."
  def interval_ms, do: @interval_ms

  @doc """
  Is a write due? `previous_ms` is the monotonic time of the last write, or nil for none yet (monotonic time can
  be negative, so there is no default of 0 to compare against).
  """
  @spec due?(integer() | nil, integer()) :: boolean()
  def due?(nil, _now_ms), do: true
  def due?(previous_ms, now_ms), do: now_ms - previous_ms >= @interval_ms

  @doc "Write `data` as JSON to `path` (atomically); `:ok`, or `:error` when it cannot be written."
  @spec write(String.t(), map()) :: :ok | :error
  def write(path, data) do
    tmp = path <> ".tmp"
    File.mkdir_p!(Path.dirname(path))
    File.write!(tmp, Jason.encode_to_iodata!(data, pretty: true))
    File.rename!(tmp, path)
    :ok
  rescue
    _ -> :error
  end
end
