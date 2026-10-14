defmodule BezgelorWorld.Semantics.PrereqDifferentialTest do
  @moduledoc """
  The client differential for prerequisites (docs/design/semantic-registry.md).

  `test/fixtures/semantics/prereq_differential.json` holds the WildStar
  client's own verdicts (its prerequisite evaluator run under Unicorn by
  `tools/semantics/prereq_differential.py`) for real Prerequisite.tbl rows and
  sampled character states. This replays every case through
  `BezgelorWorld.Spell.Prerequisite.met?/2` and requires the same answer,
  except for the differences the registry records under `differential.known`
  in `apps/bezgelor_data/priv/semantics/prerequisites.json` (each with its
  reason). No client is needed to run it.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Quest.QuestLog
  alias BezgelorWorld.Spell.Prerequisite

  @fixture Path.expand("../fixtures/semantics/prereq_differential.json", __DIR__)
  @registry Path.expand("../../../bezgelor_data/priv/semantics/prerequisites.json", __DIR__)

  defp unit(u) do
    %{
      level: u["level"],
      race: u["race"],
      class: u["class"],
      faction: u["faction"],
      path: u["path"],
      world_id: u["world_id"],
      in_combat?: u["in_combat"],
      stealthed?: u["stealthed"],
      auras: u["auras"],
      quests: QuestLog.new(for {id, state} <- u["quests"], do: %{id: String.to_integer(id), state: state}),
      # the client knows these events; ours lists the active ones the player is in, with its team
      public_event_teams:
        for({id, %{"active" => true, "team" => team}} <- Map.get(u, "events", %{}), into: %{}, do: {String.to_integer(id), team})
    }
  end

  defp known_ids do
    @registry |> File.read!() |> Jason.decode!() |> get_in(["differential", "known"]) |> List.wrap() |> Enum.flat_map(& &1["ids"]) |> MapSet.new()
  end

  test "our evaluator agrees with the client's on every recorded case" do
    doc = @fixture |> File.read!() |> Jason.decode!()
    known = known_ids()

    results =
      for c <- doc["cases"] do
        ours = Prerequisite.met?(c["id"], unit(c["unit"]))
        {c, ours == c["client"]}
      end

    disagreements = for {c, false} <- results, do: c
    unexplained = Enum.reject(disagreements, &MapSet.member?(known, &1["id"]))

    assert length(results) > 1000

    assert unexplained == [],
           "#{length(unexplained)} of #{length(results)} cases differ from the client " <>
             "(first: #{inspect(Enum.take(unexplained, 5))}); fix the evaluator or record the " <>
             "difference with its reason under differential.known in priv/semantics/prerequisites.json"
  end
end
