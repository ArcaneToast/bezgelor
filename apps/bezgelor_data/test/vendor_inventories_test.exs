defmodule BezgelorData.VendorInventoriesTest do
  use ExUnit.Case, async: true

  # vendor_inventories.json (tools/vendor_inventory_generator.py): a vendor with an archived
  # retail page has exactly that list (provenance reference); every other vendor keeps a filtered
  # list chosen by vendor type (provenance guess) that the server now offers.
  # The file is quoted third-party material and is absent from the public repository:
  # the tag is excluded when it is not there.
  @moduletag :vendor_data

  alias BezgelorData.Store

  @data Path.join(:code.priv_dir(:bezgelor_data), "data") |> to_string()

  defp load(path), do: @data |> Path.join(path) |> File.read!() |> Jason.decode!()

  setup_all do
    inventories = load("vendor_inventories.json")["vendor_inventories"]
    facts = load("ground_truth/jabbithole_vendors.json")["creatures"]
    items = load("items.json")["items"]
    texts = load("texts.json")["texts"]
    {:ok, inventories: inventories, facts: facts, items: items, texts: texts}
  end

  test "every record says where its stock comes from", %{inventories: inventories} do
    assert inventories != []

    for inv <- inventories do
      assert inv["provenance"] in ["reference", "guess"], "vendor #{inv["vendor_id"]}: provenance"
      assert is_binary(inv["basis"]) and inv["basis"] != "", "vendor #{inv["vendor_id"]}: basis"
    end
  end

  test "a vendor with an archived page sells exactly the page's list, in its order",
       %{inventories: inventories, facts: facts} do
    reference = Enum.filter(inventories, &(&1["provenance"] == "reference"))
    assert length(reference) >= 60

    for inv <- reference do
      fact = Map.fetch!(facts, to_string(inv["creature_id"]))
      retail = fact["stock"]["value"] |> Enum.map(&hd/1) |> Enum.uniq()
      ours = Enum.map(inv["items"], & &1["item_id"])

      assert ours == retail, "#{inv["name"]} (#{inv["creature_id"]}) differs from its archived page"
      assert inv["basis"] =~ fact["stock"]["source"], "#{inv["name"]}: basis cites the page"

      for item_id <- ours, do: assert({:ok, _} = Store.get(:items, item_id))
    end
  end

  test "a vendor with a page has no guess record, and a vendor without one has no page",
       %{inventories: inventories, facts: facts} do
    for inv <- inventories do
      has_page = Map.has_key?(facts, to_string(inv["creature_id"])) and facts[to_string(inv["creature_id"])]["stock"]["value"] != []
      assert has_page == (inv["provenance"] == "reference"), "vendor #{inv["vendor_id"]}"
    end
  end

  test "a guessed list holds no retail-only or unbuyable item, and its basis says what was filtered",
       %{inventories: inventories, items: items, texts: texts} do
    by_id = Map.new(items, &{&1["id"], &1})
    guessed = Enum.filter(inventories, &(&1["provenance"] == "guess"))
    assert length(guessed) >= 300

    for inv <- guessed do
      assert inv["basis"] =~ "filtered", "vendor #{inv["vendor_id"]}: basis does not mention the filter"

      for entry <- inv["items"] do
        item = Map.fetch!(by_id, entry["item_id"])
        name = Map.get(texts, to_string(item["name_text_id"])) || ""
        name = String.trim(name)

        refute String.starts_with?(name, ["Deprecated", "DEPRECATED", "zz", "TEST", "[PH]"]),
               "vendor #{inv["vendor_id"]} offers #{entry["item_id"]} \"#{name}\""

        # The filtered list still names real client items.
        assert {:ok, _item} = Store.get(:items, entry["item_id"])
      end
    end
  end

  test "Amylee Silverstand (the case that opened issue 213) sells her archived 16 items, not 100",
       %{inventories: inventories} do
    amylee = Enum.find(inventories, &(&1["creature_id"] == 312))
    assert amylee["provenance"] == "reference"
    assert length(amylee["items"]) == 16
    assert Enum.all?(amylee["items"], &(&1["retail_price_copper"] > 0))
  end

  test "archived prices are kept beside the client's own, which the server uses",
       %{inventories: inventories} do
    items = for inv <- inventories, inv["provenance"] == "reference", item <- inv["items"], do: item

    # An archived entry shows a price in credits, or none where the item is bought with another currency
    # (then Item2 usually names it: `client_price`); a few have neither (an exchange the page does not
    # price and the client's table does not hold), which the server then sells for the calculated value.
    priced = Enum.filter(items, &Map.has_key?(&1, "retail_price_copper"))
    assert Enum.all?(priced, &(&1["retail_price_copper"] > 0))

    unpriced = Enum.reject(items, &(Map.has_key?(&1, "retail_price_copper") or Map.has_key?(&1, "client_price")))
    assert length(unpriced) < div(length(items), 10)

    for %{"client_price" => pairs, "item_id" => item_id} <- items do
      assert [[type, amount] | _] = pairs
      assert type > 0 and amount > 0
      assert {:ok, row} = Store.get(:item_vendor_prices, item_id)
      assert row.currencyTypeId0 == type or row.currencyTypeId1 == type
    end
  end

  test "the store reaches a creature's inventory", %{inventories: inventories} do
    inv = Enum.find(inventories, &(&1["creature_id"] == 312))
    assert {:ok, record} = Store.get_vendor_inventory_for_creature(312)
    assert record.provenance == "reference"
    assert length(record.items) == length(inv["items"])
    assert Store.get_vendor_inventory_for_creature(1) == :error
  end
end
