defmodule BezgelorProtocol.MovementCheckTest do
  @moduledoc """
  The movement check over time (`BezgelorProtocol.MovementCheck`, with the clock
  passed in): a long walk, run or sprint at the allowed speed passes; the
  day-one bot's 60 m hops 30 ms apart don't; a change of the controlled unit
  lets the next position stand.
  """
  use ExUnit.Case, async: false
  @moduletag :no_client_data

  import ExUnit.CaptureLog

  alias BezgelorProtocol.MovementCheck

  setup do
    previous = Application.get_env(:bezgelor_protocol, :trust_checks)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_protocol, :trust_checks, previous),
        else: Application.delete_env(:bezgelor_protocol, :trust_checks)
    end)

    :ok
  end

  defp state(extra \\ %{}) do
    %{
      session_data:
        Map.merge(
          %{
            entity_guid: 7,
            character_name: "Walker",
            entity: %{position: {0.0, 0.0, 0.0}, rotation: {0.0, 0.0, 0.0}}
          },
          extra
        )
    }
  end

  # Move along x at `speed` m/s, one packet every `step_ms`, for `seconds`; the
  # handler applies each accepted position (the anchor). {state, violations}.
  defp run(state, speed, seconds, step_ms, from_ms \\ 0) do
    steps = div(seconds * 1000, step_ms)

    Enum.reduce(1..steps, {state, 0}, fn i, {state, violations} ->
      {x, y, z} = state.session_data.entity.position
      to = {x + speed * step_ms / 1000, y, z}

      {state, violations} =
        case MovementCheck.check(state, to, from_ms + i * step_ms) do
          {:ok, state} -> {state, violations + new_violations(state, violations)}
          {:reject, state, _packets} -> {state, violations + 1}
        end

      {put_in(state.session_data.entity.position, to), violations}
    end)
  end

  defp new_violations(state, counted) do
    case MovementCheck.totals(state.session_data) do
      %{violations: n} -> n - counted
      nil -> 0
    end
  end

  test "running at 10 m/s for two minutes, eight packets a second, passes" do
    assert {_, 0} = run(state(), 10.0, 120, 125)
  end

  test "sprinting (MoveSpeedMultiplier 1.5) passes; the same speed without it doesn't" do
    sprinting = MovementCheck.speed_property(state(), 100, 1.5)
    assert {_, 0} = run(sprinting, 15.0, 60, 125)

    capture_log(fn ->
      {_, violations} = run(state(), 15.0, 60, 125)
      assert violations > 100
    end)
  end

  test "the day-one bot's 60 m hops every 30 ms: a violation nearly every packet" do
    log =
      capture_log(fn ->
        {state, violations} = run(state(), 2000.0, 3, 30)
        assert violations >= 95
        assert %{violations: ^violations} = MovementCheck.totals(state.session_data)
        MovementCheck.log_totals(state.session_data)
      end)

    # The first with its details, then the session's total.
    assert log =~ "[MoveCheck] Walker (7) moved 60.0 m in "
    assert log =~ "movement violations this session"
  end

  test "a slow (multiplier below 1) is not enforced" do
    slowed = MovementCheck.speed_property(state(), 100, 0.5)
    assert {_, 0} = run(slowed, 10.0, 30, 125)
  end

  test "after a change of the controlled unit the next position stands as it is" do
    state = MovementCheck.control_changed(state(), 0)
    assert {:ok, state} = MovementCheck.check(state, {300.0, 0.0, 0.0}, 100)
    assert MovementCheck.totals(state.session_data) == nil
  end

  test ":off checks nothing" do
    Application.put_env(:bezgelor_protocol, :trust_checks, movement: [mode: :off])
    assert {:ok, state} = MovementCheck.check(state(), {5000.0, 0.0, 0.0}, 0)
    refute Map.has_key?(state.session_data, :move_check)
  end
end
