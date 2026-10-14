defmodule BezgelorWorld.GuessTest do
  @moduledoc "`!guess`: how complete the place is, the labelled guesses of the target or the fight, the closing line (docs/design/player-commands.md)."
  use ExUnit.Case, async: true

  import BezgelorWorld.WhyFixtures, only: [snap: 1]

  alias BezgelorData.Guesses
  alias BezgelorWorld.Guess

  @closing "Remember something different? !remember <what you remember>"

  defp northern_wilds_zone do
    {id, _} = Guesses.all()["zones"] |> Enum.find(fn {_id, name} -> name == "Northern Wilds" end)
    String.to_integer(id)
  end

  defp target(overrides),
    do: Map.merge(%{guid: 9, type: :creature, creature_id: 1, name: "Grunt", level: 5, faction: 0, dead?: false, distance: 3.0}, overrides)

  test "an open-world zone: its level on the fidelity scale with the one-line meaning" do
    {lines, meta} = Guess.lines(snap(%{zone_id: northern_wilds_zone()}))
    assert hd(lines) =~ ~r/^You are in Northern Wilds: Level 1\+? \(.*\)\.$/
    assert meta.scope == :zone and meta.level in ~w(0 0+ 1 1+ 2 2+ 3)
    assert List.last(lines) == @closing
  end

  test "an instance: the instance's level, not the zone's" do
    {lines, meta} = Guess.lines(snap(%{world_id: 382, zone_id: 271}))
    assert hd(lines) == "You are in Stormtalon's Lair: Level 3 (checked against retail evidence)."
    assert meta.scope == :instance and meta.level == "3"
  end

  test "an unrated place says so" do
    {lines, meta} = Guess.lines(snap(%{world_id: 424_242, zone_id: 424_242}))
    assert hd(lines) =~ "not rated this place yet"
    assert meta.scope == :none and meta.level == nil
  end

  test "a boss as target: a few of its labelled guesses and how many more" do
    {lines, meta} = Guess.lines(snap(%{world_id: 382, zone_id: 271, target: target(%{creature_id: 17_160, name: "Blade-Wind the Invoker"})}))
    text = Enum.join(lines, "\n")
    assert text =~ "Blade-Wind the Invoker (your target):"
    assert text =~ "we guessed"
    assert Enum.count(lines, &String.starts_with?(&1, "- ")) in 1..4
    assert meta.guesses in 1..3
    assert length(lines) <= 8
    assert List.last(lines) == @closing
  end

  test "in an encounter with nothing targeted: the boss of the fight" do
    {lines, _} = Guess.lines(snap(%{world_id: 382, zone_id: 271, encounter_creature_id: 17_160}))
    assert Enum.join(lines, "\n") =~ "(the fight you are in)"
  end

  test "a creature the data has no guesses about: says so" do
    {lines, meta} = Guess.lines(snap(%{zone_id: northern_wilds_zone(), target: target(%{creature_id: 1, name: "Grunt"})}))
    assert Enum.join(lines, "\n") =~ "Grunt (your target): nothing about it is marked as a guess."
    assert meta.guesses == 0
  end

  test "no target: tells the player to target a boss" do
    {lines, _} = Guess.lines(snap(%{zone_id: northern_wilds_zone()}))
    assert Enum.join(lines, "\n") =~ "Target a boss or a creature"
  end

  test "a vendor whose stock is our own choice" do
    id = hd(Guesses.all()["vendors_guessed"])
    {lines, _} = Guess.lines(snap(%{zone_id: northern_wilds_zone(), target: target(%{creature_id: id, name: "Merchant"})}))
    assert Enum.join(lines, "\n") =~ "our own choice"
  end

  test "another player as target is not described" do
    {lines, _} = Guess.lines(snap(%{zone_id: northern_wilds_zone(), target: target(%{type: :player, creature_id: nil})}))
    refute Enum.join(lines, "\n") =~ "your target"
  end

  test "help" do
    assert Enum.join(Guess.help(), " ") =~ "!remember"
  end
end
