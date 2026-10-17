defmodule BezgelorWorld.Memory.TriageTest do
  @moduledoc "`mix bezgelor.memories` pure parts: grouping by creature, quest and zone; flagging labelled guesses."
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorDb.Schema.PlayerMemory
  alias BezgelorWorld.Memory.Triage

  @delta """
  ## Instances and bosses

  ### Dungeons

  Guesses (2 of 10 records; reference 3, derived 5, guess 2):

  **Stormtalon's Lair** (`instances/stormtalons-lair.json`):

  * `encounters[0]` Blade-Wind the Invoker: Lightning Strike cadence guess
  * `encounters[1]` Aethros: the tornado cadence is a guess

  ### Chosen in code

  * Respawn timers are designed (guess)
  """

  defp memory(id, overrides) do
    struct(
      PlayerMemory,
      Map.merge(
        %{
          id: id,
          text: "he did it every 30 seconds",
          zone_id: 648,
          status: "new",
          inserted_at: ~U[2026-10-13 12:00:00.000000Z],
          context: %{"world" => %{"zone_name" => "Northern Wilds"}}
        },
        overrides
      )
    )
  end

  test "memories group under their creature, quest and zone, biggest group first" do
    a = memory(1, %{target_creature_id: 17_160, target_name: "Blade-Wind the Invoker", quest_id: 3480})
    b = memory(2, %{encounter_creature_id: 17_160, encounter_name: "Blade-Wind the Invoker", zone_id: 271})
    c = memory(3, %{zone_id: 648})

    groups = Triage.group([a, b, c])
    creature = Enum.filter(groups, &(&1.kind == :creature))
    quest = Enum.filter(groups, &(&1.kind == :quest))
    zone = Enum.filter(groups, &(&1.kind == :zone))

    assert [%{key: 17_160, memories: [%{id: 1}, %{id: 2}], label: "Blade-Wind the Invoker (creature 17160)"}] = creature
    assert [%{key: 3480, memories: [%{id: 1}]}] = quest
    assert [%{key: 648, memories: [%{id: 1}, %{id: 3}], label: "Northern Wilds (zone 648)"}, %{key: 271}] = zone
  end

  test "a memory about a labelled guess is flagged, with the bullet and the term" do
    index = BezgelorWorld.BugReport.Triage.parse_delta(@delta)
    assert length(index) == 3

    about_guess = memory(1, %{target_creature_id: 17_160, target_name: "Blade-Wind the Invoker"})
    other = memory(2, %{target_name: "Metal Maw"})

    assert [%{term: "Blade-Wind the Invoker", text: text}] = Triage.guesses_for(about_guess, index)
    assert text =~ "Lightning Strike cadence guess"
    assert Triage.guesses_for(other, index) == []
  end

  test "the zone name and an encounter's name flag as well" do
    index = BezgelorWorld.BugReport.Triage.parse_delta(@delta)
    assert [%{term: "Aethros"}] = Triage.guesses_for(memory(1, %{encounter_name: "Aethros"}), index)
  end

  test "render lists the groups and the flags, and says a memory is a lead" do
    index = BezgelorWorld.BugReport.Triage.parse_delta(@delta)
    m = memory(7, %{target_creature_id: 17_160, target_name: "Blade-Wind the Invoker", text: "every 30 seconds"})
    out = Triage.render([m], index)

    assert out =~ "1 unreviewed memory, 1 touching a labelled guess"
    assert out =~ "a lead, not a fact"
    assert out =~ "== By creature"
    assert out =~ "== By zone"
    assert out =~ "#7 2026-10-13"
    assert out =~ "\"every 30 seconds\""
    assert out =~ "GUESS"
    assert Triage.render([], index) == "No unreviewed memories."
  end
end
