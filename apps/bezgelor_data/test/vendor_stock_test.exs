defmodule BezgelorData.VendorStockTest do
  @moduledoc """
  `vendor_stock.json` (tools/vendor_inventory_generator.py): the rule-built layer a public clone ships
  when `vendor_inventories.json` (the archived stock) is not there. It must carry no third-party
  material, and `Store` must serve it when the private file is absent (one loader, one ETS table, the
  same record shape).
  """
  use ExUnit.Case, async: false

  alias BezgelorData.{DataDir, Store}

  # Needs no client data: it reads the designed rule-built file only.
  @moduletag :no_client_data

  @data Path.join(:code.priv_dir(:bezgelor_data), "data") |> to_string()
  @stock Path.join(@data, "vendor_stock.json")
  @inventories Path.join(@data, "vendor_inventories.json")

  @scratch Path.join(
             System.tmp_dir!(),
             "bezgelor_vendor_stock_test_#{System.unique_integer([:positive])}"
           )

  setup_all do
    {:ok, doc: File.read!(@stock) |> Jason.decode!()}
  end

  test "every record's provenance is derived or guess, never reference", %{doc: doc} do
    stock = doc["vendor_stock"]
    assert stock != []

    for record <- stock do
      assert record["provenance"] in ["derived", "guess"],
             "vendor #{record["vendor_id"]}: provenance"

      assert is_binary(record["basis"]) and record["basis"] != "",
             "vendor #{record["vendor_id"]}: basis"

      assert is_list(record["items"])
    end

    provenances = MapSet.new(stock, & &1["provenance"])
    assert "derived" in provenances
    assert "guess" in provenances
  end

  test "the file holds no citation, no URL and no copied price list" do
    text = File.read!(@stock)

    refute text =~ "http", "vendor_stock.json cites a URL"
    refute text =~ "reference", "vendor_stock.json says reference"

    doc = Jason.decode!(text)
    assert Enum.sort(Map.keys(doc)) == ["metadata", "vendor_stock"]
  end

  test "the record shape is the one vendor_inventories.json uses", %{doc: doc} do
    for record <- doc["vendor_stock"] do
      for key <- ~w(vendor_id creature_id vendor_type provenance basis items) do
        assert Map.has_key?(record, key), "vendor #{record["vendor_id"]}: no #{key}"
      end

      for item <- record["items"] do
        assert item["item_id"] > 0
        assert item["quantity"] == -1
        assert item["price_multiplier"] == 1.0
      end
    end
  end

  test "the file is committed in the designed directory" do
    assert File.regular?(@stock)
    assert Path.dirname(@stock) == DataDir.designed()
  end

  test "the committed stock is current: vendor_inventory_generator.py --check" do
    # The generator reads the committed client tables in priv/data, so a clone can regenerate and
    # check the published file without the extracted ones.
    if python = System.find_executable("python3") do
      root = Path.expand("../../..", __DIR__)

      {out, status} =
        System.cmd(python, ["-I", Path.join(root, "tools/vendor_inventory_generator.py"), "--check"],
          stderr_to_stdout: true,
          cd: root
        )

      assert status == 0, out
    else
      IO.puts("python3 not found: skipping the vendor stock check")
    end
  end

  test "the Store reads vendor_stock.json when vendor_inventories.json is absent" do
    isolate_designed()

    # A private checkout has the archived file there: it wins over the rule stock.
    if File.exists?(@inventories) do
      File.cp!(@inventories, Path.join(@scratch, "vendor_inventories.json"))
      assert {:ok, path} = Store.vendor_inventory_source()
      assert Path.basename(path) == "vendor_inventories.json"
      File.rm!(Path.join(@scratch, "vendor_inventories.json"))
    end

    # The public one ships the rule stock; the Store then serves that, through the same reader.
    File.cp!(@stock, Path.join(@scratch, "vendor_stock.json"))

    assert {:ok, path} = Store.vendor_inventory_source()
    assert Path.basename(path) == "vendor_stock.json"

    assert :ok = Store.reload_vendor_inventories()
    assert {:ok, record} = Store.get_vendor_inventory(1)
    assert record.provenance in ["derived", "guess"]
    assert record.items != []

    # With neither file there is nothing to read, not a wrong file.
    File.rm!(Path.join(@scratch, "vendor_stock.json"))
    assert Store.vendor_inventory_source() == :none
  end

  # Points the designed directory at a scratch one so the test does not depend on the checkout's
  # private/third-party files. On exit the real directory is restored and the table reloaded, so the
  # other tests still see the private stock.
  defp isolate_designed do
    File.mkdir_p!(@scratch)
    previous = Application.get_env(:bezgelor_data, :designed_dir)
    Application.put_env(:bezgelor_data, :designed_dir, @scratch)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_data, :designed_dir, previous),
        else: Application.delete_env(:bezgelor_data, :designed_dir)

      File.rm_rf!(@scratch)
      Store.reload_vendor_inventories()
    end)
  end
end
