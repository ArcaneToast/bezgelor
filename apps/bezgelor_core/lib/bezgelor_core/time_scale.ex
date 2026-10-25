defmodule BezgelorCore.TimeScale do
  @moduledoc """
  TEST-ONLY time scale: the waits that exist only to pass time can be shortened by a
  factor, so the day-one levelling bot and the scenario drills are not slowed by real
  time (a creature's 300 s respawn is 30 s at a factor of 10).

  Fidelity: a scaled run is for drills and bug-hunting only. Never use it for the
  confirming release runs, for the levelling pages, or for any comparison with retail.

  What is scaled is decided by the names in `@names`, and only through `scale_ms/2`, so
  every call site is found by grepping for `TimeScale.scale_ms(`. Cast times, combat
  timings, cooldowns and gameplay numbers (regeneration rates, deadlines, travel) are
  never scaled.

  The factor can be above 1 only in a build made with `MIX_ENV=test`. `@test_build` is
  evaluated when this module is compiled: in every other build (dev, prod, releases)
  `factor/0` is 1 and the application environment is not read at all. In a test build the
  factor is `config :bezgelor_core, :time_scale` (1 in `config/test.exs`), changed by the
  day-one e2e test from `DAY_ONE_TIME_SCALE` through `put_factor!/1`.
  """

  @test_build Mix.env() == :test

  # The scaled waits. :respawn is every creature respawn delay, the period a used quest unit
  # stays used, and a harvest node's respawn: the one time a unit comes back.
  @names [:respawn]

  @doc "The factor now in force: 1 (off) unless a test build has set one."
  @spec factor() :: number()
  def factor do
    if @test_build, do: Application.get_env(:bezgelor_core, :time_scale, 1), else: 1
  end

  @doc """
  `ms` shortened by the factor. A nil, a non-integer or a value of 0 or less passes through
  unchanged; a positive `ms` never becomes less than 1. An unknown `name` raises.
  """
  @spec scale_ms(atom(), term()) :: term()
  def scale_ms(name, ms) when name in @names do
    case {factor(), ms} do
      {1, ms} -> ms
      {_factor, ms} when not is_integer(ms) or ms <= 0 -> ms
      {factor, ms} -> max(round(ms / factor), 1)
    end
  end

  def scale_ms(name, _ms) do
    raise(ArgumentError, "unknown time scale #{inspect(name)}, known: #{inspect(@names)}")
  end

  @doc """
  Sets the factor. Test builds only: any other build raises. The factor is a number of at
  least 1 (1 is off); anything else raises.
  """
  @spec put_factor!(number()) :: number()
  def put_factor!(n) do
    unless @test_build, do: raise(ArgumentError, "the time scale exists only in a test build")

    unless is_number(n) and n >= 1,
      do: raise(ArgumentError, "a time scale is a number of at least 1, got: #{inspect(n)}")

    Application.put_env(:bezgelor_core, :time_scale, n)
  end

  @doc "Reads a factor from its text (`DAY_ONE_TIME_SCALE`): a number of at least 1, or `:error`."
  @spec parse(String.t()) :: {:ok, number()} | :error
  def parse(text) when is_binary(text) do
    text = String.trim(text)

    case {Integer.parse(text), Float.parse(text)} do
      {{n, ""}, _} when n >= 1 -> {:ok, n}
      {_, {n, ""}} when n >= 1 -> {:ok, n}
      _ -> :error
    end
  end
end
