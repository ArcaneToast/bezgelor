defmodule BezgelorWorld.DayOne.GearTest do
  @moduledoc """
  The gear mode of a day-one run (`DAY_ONE_GEAR`, `BezgelorWorld.DayOne.Gear`): the environment value,
  the boost on a player's properties and entity, and the field the report records.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.{Gear, Report}

  @props %{7 => 600.0, 35 => 54.0, 36 => 54.0, 101 => 0.05}

  defp state(entity_overrides \\ %{}) do
    entity = Map.merge(%{health: 12, max_health: 600, is_dead: false}, entity_overrides)
    %{player_info: %{5 => %{properties: @props, other: :kept}}, entities: %{5 => entity}, unrelated: 1}
  end

  describe "DAY_ONE_GEAR" do
    test "unset or empty is levelling, the default" do
      assert Gear.parse(nil) == {:ok, :levelling}
      assert Gear.parse("") == {:ok, :levelling}
      assert Gear.parse("  ") == {:ok, :levelling}
    end

    test "the two modes, in any case" do
      assert Gear.parse("levelling") == {:ok, :levelling}
      assert Gear.parse("overkill") == {:ok, :overkill}
      assert Gear.parse(" Overkill ") == {:ok, :overkill}
    end

    test "anything else is refused, not guessed" do
      assert Gear.parse("leveling") == :error
      assert Gear.parse("god") == :error
    end

    test "the report's label" do
      assert Gear.label(:overkill) == "overkill"
      assert Gear.label(:levelling) == "levelling"
      assert Gear.label(nil) == "levelling"
    end
  end

  describe "the boost" do
    test "health is set and the power ratings are multiplied; nothing else changes" do
      boosted = Gear.boost(@props)
      assert boosted[7] == Gear.health() / 1
      assert boosted[35] == 54.0 * Gear.power_factor()
      assert boosted[36] == 54.0 * Gear.power_factor()
      assert boosted[101] == 0.05
      assert Gear.boosted?(boosted)
      refute Gear.boosted?(@props)
    end

    test "boosting twice does not multiply the power twice" do
      once = Gear.boost(@props)
      assert Gear.boost(once) == once
    end

    test "a zone state: the player's properties and entity are boosted, the rest is left alone" do
      %{player_info: %{5 => info}, entities: %{5 => entity}, unrelated: 1} = Gear.boost_state(state(), 5)
      assert Gear.boosted?(info.properties)
      assert info.other == :kept
      assert entity.health == Gear.health()
      assert entity.max_health == Gear.health()
    end

    test "a player that is not in the zone changes nothing" do
      assert Gear.boost_state(state(), 6) == state()
      assert Gear.boost_state(%{}, 5) == %{}
    end

    test "a dead player stays dead: the maximum is raised, the health is not" do
      %{entities: %{5 => entity}} = Gear.boost_state(state(%{health: 0, is_dead: true}), 5)
      assert entity.health == 0
      assert entity.max_health == Gear.health()
    end
  end

  describe "the report" do
    @cfg %{class_name: "engineer", faction_name: "Exile", mode: :fast}

    test "the config records the gear and the markdown header says so" do
      for {gear, label} <- [overkill: "overkill", levelling: "levelling"] do
        report = Report.new(Map.put(@cfg, :gear, gear))
        json = report |> Report.to_map() |> Jason.encode!() |> Jason.decode!()
        assert %{"config" => %{"gear" => ^label}} = json
        assert report |> Report.markdown() |> String.split("\n") |> hd() =~ "#{label} gear"
      end
    end

    test "an overkill report says it is not a verdict on the level; a levelling one does not" do
      assert Report.new(Map.put(@cfg, :gear, :overkill)) |> Report.markdown() =~ "not a verdict on the level"
      refute Report.new(Map.put(@cfg, :gear, :levelling)) |> Report.markdown() =~ "verdict"
    end
  end
end
