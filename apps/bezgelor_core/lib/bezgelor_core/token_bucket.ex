defmodule BezgelorCore.TokenBucket do
  @moduledoc """
  A token bucket: `burst` tokens at most, refilled at `rate` per second; each
  message takes one. Pure: the caller keeps the bucket and passes the clock (ms).
  """

  @type t :: %{tokens: float(), at: integer()}

  @doc "A full bucket at `now`."
  @spec new(integer(), number()) :: t()
  def new(now, burst), do: %{tokens: burst / 1, at: now}

  @doc "Take one token at `now`: `{:ok, bucket}` or `{:empty, bucket}`."
  @spec take(t(), integer(), number(), number()) :: {:ok, t()} | {:empty, t()}
  def take(bucket, now, rate, burst) do
    elapsed = max(now - bucket.at, 0)
    tokens = min(bucket.tokens + rate * elapsed / 1000, burst / 1)

    if tokens >= 1.0,
      do: {:ok, %{tokens: tokens - 1.0, at: now}},
      else: {:empty, %{tokens: tokens, at: now}}
  end
end
