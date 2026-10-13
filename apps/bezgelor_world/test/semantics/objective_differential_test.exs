defmodule BezgelorWorld.Semantics.ObjectiveDifferentialTest do
  @moduledoc """
  The client differential for public event objectives (docs/design/semantic-registry.md): the WildStar
  client's own display functions (`PublicEventObjective:GetCount`, `GetRequiredCount`, `ShowPercent`,
  `ShowHealthBar`, `ShouldShowRequiredCount`, `IsHidden`, `GetTotalTime`, `GetMedalPoints`,
  `ShouldShowOnMinimap` and its edge variant), run under the Unicorn emulator
  (`tools/semantics/objective_oracle.py`) on sampled real rows and on a synthetic grid of every type,
  flag and status shape (`tools/semantics/objective_differential.py`), are replayed against
  `BezgelorWorld.ClientObjectiveDisplay`. No client is needed to run this.

  The second half asks what the tracker would show for what our event engine sends: the status of a
  generic-route objective is fed through the same model.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.PublicEvents, as: Data
  alias BezgelorData.Store
  alias BezgelorProtocol.Packets.World
  alias BezgelorWorld.ClientObjectiveDisplay, as: Display
  alias BezgelorWorld.PublicEvent
  alias BezgelorWorld.PublicEvent.Definitions

  @fixture Path.expand("../fixtures/semantics/objective_differential.json", __DIR__)
  @doc_data @fixture |> File.read!() |> Jason.decode!()

  @columns %{
    "type" => :publicEventObjectiveTypeEnum,
    "flags" => :publicEventObjectiveFlags,
    "tflags" => :publicEventObjectiveTypeSpecificFlags,
    "count" => :count,
    "fail" => :failureTimeMs,
    "live" => :liveEventIdCounter,
    "medal" => :medalPointValue
  }

  defp row(compact), do: Map.new(compact, fn {k, v} -> {Map.fetch!(@columns, k), v} end)

  defp status(s) do
    %{
      count: s["count"],
      dynamic_max: s["dynamic_max"],
      ratio: s["ratio"],
      busy: s["busy"],
      elapsed_ms: s["elapsed_ms"],
      live_value: 7
    }
  end

  defp same?(a, b) when is_float(a) or is_float(b), do: abs(a - b) < 1.0e-5
  defp same?(a, b), do: a == b

  defp check(cases) do
    for %{"row" => r, "status" => s, "team" => team, "client" => client} = c <- cases,
        {key, wanted} <- client,
        got = Map.fetch!(Display.display(row(r), status(s), team), String.to_existing_atom(key)),
        not same?(got, wanted) do
      %{id: c["id"], row: r, status: s, team: team, key: key, client: wanted, model: got}
    end
  end

  test "the model agrees with the client on #{length(@doc_data["cases"])} statuses of sampled real rows" do
    assert @doc_data["errors"] == 0
    assert length(@doc_data["cases"]) > 1_000
    assert check(@doc_data["cases"]) |> Enum.take(5) == []
  end

  test "the model agrees with the client on the synthetic grid of types, flags and statuses (#{length(@doc_data["grid"])} cases)" do
    types = @doc_data["grid"] |> Enum.map(& &1["row"]["type"]) |> Enum.uniq() |> Enum.sort()
    assert types == Enum.to_list(0..34)
    assert check(@doc_data["grid"]) |> Enum.take(5) == []
  end

  describe "what the tracker shows for what the engine sends" do
    defp packets(out, type), do: for({:members, %^type{} = p} <- out, do: p)

    # The first objective of `type` with a count of 3 to 8 that no flag turns into a percent bar.
    defp sample(type) do
      Store.list(:public_event_objectives)
      |> Enum.find(fn r ->
        Map.get(r, :publicEventObjectiveTypeEnum, 0) == type and r.count in 3..8 and
          Bitwise.band(Map.get(r, :publicEventObjectiveFlags, 0), 0x4080) == 0 and
          Map.get(r, :liveEventIdCounter, 0) == 0 and Data.template(r.publicEventId) != nil
      end)
    end

    # Advance the objective one at a time; return what the client would show after each step.
    defp shown(r) do
      template = Data.template(r.publicEventId)
      {e, _} = PublicEvent.new(template, Definitions.get(template.id), 0)
      {e, _} = PublicEvent.activate(e, r.id, 0)
      client_row = Map.take(r, Map.values(@columns))

      {_e, steps} =
        Enum.reduce(1..r.count, {e, []}, fn n, {e, acc} ->
          {e, out} = PublicEvent.advance(e, r.id, 1, n * 10)
          {e, more} = PublicEvent.tick(e, n * 10 + 1)

          sent =
            case packets(out ++ more, World.ServerPublicEventObjectiveUpdate) ++ packets(out ++ more, World.ServerPublicEventObjectiveStatusUpdate) do
              [%{objective: %{status: s}} | _] -> s
              [%{status: s} | _] -> s
            end

          shown = Display.display(client_row, %{count: sent.count, dynamic_max: sent.dynamic_max, ratio: sent.ratio, elapsed_ms: 0, busy: false}, 0)
          {e, acc ++ [{n, shown.get_count, shown.required}]}
        end)

      steps
    end

    # (type, an objective counted by the generic engine rules) -> the tracker reads "n of count" at every step.
    for type <- [0, 3, 4, 7, 14, 17, 18] do
      test "type #{type}: the tracker counts 1, 2, 3 ... of the table count" do
        r = sample(unquote(type))
        assert r, "no sample objective of type #{unquote(type)}"

        for {n, count, required} <- shown(r) do
          assert {count, required} == {n, r.count}, "objective #{r.id}: after #{n} steps the client shows #{count} of #{required}"
        end
      end
    end
  end
end
