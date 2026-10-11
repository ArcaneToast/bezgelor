defmodule BezgelorProtocol.ClientOracle.DuelPacketsTest do
  @moduledoc """
  The duel family's server messages, checked against the client's parser:
  accepted whole, rejected when cut short, and the values the client decoded
  (its unpacked struct) are the ones we sent.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle

  alias BezgelorProtocol.Packets.World.{
    ServerDuelCancelWarning,
    ServerDuelChallenge,
    ServerDuelCountdown,
    ServerDuelFailure,
    ServerDuelLeftArea,
    ServerDuelResult,
    ServerDuelStart
  }

  @challenger 0x2000_0011
  @opponent 0x2000_0022

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(opcode, module, packet) do
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(opcode, payload)

    if byte_size(payload) > 0,
      do: assert({:error, _} = ClientOracle.accepts?(opcode, cut(payload)))

    {:ok, %{struct: struct}} = ClientOracle.unpack(opcode, payload)
    {payload, struct}
  end

  defp hex32(n), do: <<n::little-32>> |> Base.encode16(case: :lower)

  for {opcode, module} <- [
        server_duel_challenge: ServerDuelChallenge,
        server_duel_countdown: ServerDuelCountdown,
        server_duel_start: ServerDuelStart
      ] do
    test "#{opcode}: challenger and opponent unit ids" do
      {payload, struct} =
        check(unquote(opcode), unquote(module), %unquote(module){
          challenger_unit_id: @challenger,
          opponent_unit_id: @opponent
        })

      assert payload == <<@challenger::little-32, @opponent::little-32>>
      # The handlers read struct[0] (challenger) and struct[1] (opponent).
      assert struct == hex32(@challenger) <> hex32(@opponent)
    end
  end

  test "ServerDuelResult: winner, loser and a 3-bit reason, for every reason" do
    for reason <- 0..5 do
      {payload, struct} =
        check(:server_duel_result, ServerDuelResult, %ServerDuelResult{
          winner_unit_id: @challenger,
          loser_unit_id: @opponent,
          reason: reason
        })

      assert byte_size(payload) == 9
      assert struct == hex32(@challenger) <> hex32(@opponent) <> hex32(reason)
    end
  end

  test "ServerDuelFailure: a 5-bit reason, 1-18" do
    for reason <- [1, 11, 15, 18] do
      {payload, struct} =
        check(:server_duel_failure, ServerDuelFailure, %ServerDuelFailure{reason: reason})

      assert payload == <<reason>>
      # (the oracle dumps at least 8 bytes of struct)
      assert String.starts_with?(struct, hex32(reason))
    end
  end

  test "ServerCharacterFlagsUpdated with IgnoreDuelRequests (0x8), the ClientSetIgnoreDuelRequests answer" do
    alias BezgelorProtocol.Packets.World.ServerCharacterFlagsUpdated

    {payload, struct} =
      check(
        :server_character_flags_updated,
        ServerCharacterFlagsUpdated,
        %ServerCharacterFlagsUpdated{flags: 0x8}
      )

    assert payload == <<8, 0, 0, 0>>
    assert String.starts_with?(struct, hex32(8))
  end

  test "ServerDuelLeftArea and ServerDuelCancelWarning have no payload" do
    assert {<<>>, _} = check(:server_duel_left_area, ServerDuelLeftArea, %ServerDuelLeftArea{})

    assert {<<>>, _} =
             check(
               :server_duel_cancel_warning,
               ServerDuelCancelWarning,
               %ServerDuelCancelWarning{}
             )
  end
end
