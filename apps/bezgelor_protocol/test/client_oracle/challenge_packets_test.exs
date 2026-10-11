defmodule BezgelorProtocol.ClientOracle.ChallengePacketsTest do
  @moduledoc "The challenge server messages against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle

  alias BezgelorProtocol.Packets.World.{
    ServerChallengeResult,
    ServerChallengeShared,
    ServerChallengeShareTimeout,
    ServerChallengeUpdate
  }

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(packet) do
    module = packet.__struct__
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(module.opcode(), payload)
    assert {:error, _} = ClientOracle.accepts?(module.opcode(), cut(payload))
    {:ok, %{struct: struct}} = ClientOracle.unpack(module.opcode(), payload)
    {payload, struct || ""}
  end

  defp hex32(n), do: <<n::little-32>> |> Base.encode16(case: :lower)

  # Challenge 103 "Skeech Slayer" (Combat, TargetGroup target).
  defp entry(extra) do
    Map.merge(
      %{
        id: 103,
        type: 0,
        target_group_id: 4_517,
        current_count: 7,
        goal_count: 15,
        current_tier: 1,
        completion_count: 2,
        unlocked: true,
        activated: true,
        time_activated_dt: 240_000,
        time_total_active: 300_000,
        time_total_cooldown: 1_800_000,
        time_total_area_fail: 10_000,
        tier_goals: [10, 15, 20]
      },
      extra
    )
  end

  describe "ServerChallengeUpdate" do
    test "an active challenge: 598 bits after the count" do
      {payload, struct} = check(%ServerChallengeUpdate{challenges: [entry(%{})]})
      assert byte_size(payload) == div(32 + 598 + 7, 8)
      # The entries live in an array the struct points to; the count is inline.
      assert struct =~ hex32(1)
    end

    test "several: cooldown, left area, time-tiered, empty" do
      check(%ServerChallengeUpdate{
        challenges: [
          entry(%{activated: false, on_cooldown: true, time_cooldown_dt: 600_000}),
          entry(%{id: 1, type: 2, left_area: true, time_area_fail_dt: 8_000}),
          entry(%{id: 22, type: 2, objective_completion: 30_000, tier_goals: [0, 45_000, 120_000]}),
          %{id: 643}
        ]
      })
    end

    test "no challenges" do
      check(%ServerChallengeUpdate{challenges: []})
    end
  end

  test "ServerChallengeResult: every result" do
    for result <- [:unlock, :activate, :abandon, :timer_expired, :left_area, :generic_fail,
                   :area_restriction, :completed, :tier_achieved, :type_already_active,
                   :cooldown_active, :left_area_warning, :reset_all, :remove, :joined_raid] do
      check(%ServerChallengeResult{challenge_id: 103, result: result, data: 2})
    end
  end

  test "ServerChallengeShared" do
    check(%ServerChallengeShared{challenge_id: 103, sharer_unit_id: 0x2000_0001})
  end

  test "ServerChallengeShareTimeout" do
    check(%ServerChallengeShareTimeout{challenge_id: 103})
  end
end
