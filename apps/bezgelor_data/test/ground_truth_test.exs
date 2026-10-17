defmodule BezgelorData.GroundTruthTest do
  use ExUnit.Case, async: true

  # priv/data/ground_truth/*.json: facts harvested from archived retail sources
  # (tools/ground_truth). Each fact carries its citation: the archived page (a
  # Wayback URL that contains the snapshot time), the snapshot time, the game
  # version the source records, and provenance "reference". Keys are client ids.
  # The public repository ships neither these pages nor the extracted tables:
  # the tag is excluded when priv/data/ground_truth is absent.
  @moduletag :ground_truth

  alias BezgelorData.Store

  @dir Path.join([:code.priv_dir(:bezgelor_data), "data", "ground_truth"]) |> to_string()

  defp load(name), do: @dir |> Path.join(name) |> File.read!() |> Jason.decode!()

  defp assert_fact(fact, where) do
    for key <- ~w(value source snapshot game_version provenance) do
      assert Map.has_key?(fact, key), "#{where}: fact lacks #{key}"
    end

    assert fact["provenance"] == "reference", "#{where}: provenance"

    assert fact["source"] =~ ~r"^https://web\.archive\.org/web/\d{14}/",
           "#{where}: source is a Wayback URL"

    assert fact["game_version"] != "", "#{where}: game version"

    [_, ts] = Regex.run(~r"/web/(\d{14})/", fact["source"])
    <<y::binary-4, mo::binary-2, d::binary-2, h::binary-2, mi::binary-2, s::binary-2>> = ts

    assert fact["snapshot"] == "#{y}-#{mo}-#{d}T#{h}:#{mi}:#{s}Z",
           "#{where}: snapshot matches the URL"
  end

  defp facts_of(record) when is_map(record) do
    Enum.filter(record, fn {_k, v} -> is_map(v) and Map.has_key?(v, "value") end)
  end

  test "the files exist and say what they are" do
    for f <-
          ~w(jabbithole_creatures jabbithole_drops jabbithole_vendors jabbithole_quests guide_facts) do
      doc = load(f <> ".json")
      assert doc["schema"] == "bezgelor.ground_truth.v1"
      assert doc["provenance"] == "reference"
      assert is_binary(doc["how_to_read"])
    end
  end

  test "every creature fact is cited, and the keys are Creature2 ids" do
    for {id, rec} <- load("jabbithole_creatures.json")["creatures"] do
      assert {:ok, _} = Store.get(:creatures, String.to_integer(id)), "creature #{id}"
      facts = facts_of(rec)
      assert facts != [], "creature #{id} has no facts"
      for {k, fact} <- facts, do: assert_fact(fact, "creature #{id} #{k}")
    end
  end

  test "drops and vendor stock are cited and name real items" do
    for {file, field} <- [
          {"jabbithole_drops.json", "drops"},
          {"jabbithole_vendors.json", "stock"}
        ],
        {id, rec} <- load(file)["creatures"] do
      assert {:ok, _} = Store.get(:creatures, String.to_integer(id))
      assert_fact(rec[field], "#{file} #{id}")
      rows = if field == "drops", do: rec[field]["value"]["items"], else: rec[field]["value"]

      for [item_id | _] <- rows do
        assert is_integer(item_id), "#{file} #{id}: item id"
      end
    end
  end

  test "drop rows are shares of recorded drops" do
    for {id, rec} <- load("jabbithole_drops.json")["creatures"] do
      total = rec["drops"]["value"]["of"]

      for [_item, recorded | rest] <- rec["drops"]["value"]["items"] do
        total = List.first(rest) || total
        assert recorded >= 1 and recorded <= total, "creature #{id}: #{recorded}/#{total}"
      end
    end
  end

  test "quest facts are cited and keyed by Quest2 id" do
    for {id, rec} <- load("jabbithole_quests.json")["quests"] do
      assert {:ok, _} = Store.get(:quests, String.to_integer(id)), "quest #{id}"
      for {k, fact} <- facts_of(rec), do: assert_fact(fact, "quest #{id} #{k}")
    end
  end

  test "guide facts are cited" do
    for fact <- load("guide_facts.json")["facts"] do
      assert_fact(fact, "guide fact #{fact["kind"] || fact["topic"]}")
    end
  end
end
