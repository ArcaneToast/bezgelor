defmodule BezgelorData.VendorStockGeneratorTest do
  @moduledoc """
  `vendor_stock.json` is current: `tools/vendor_inventory_generator.py --check`. The generator
  reads client tables (`items.json` and others in priv/data), which a public clone doesn't have,
  so this check runs only with client data (unlike `BezgelorData.VendorStockTest`).
  """
  use ExUnit.Case, async: true

  test "the committed stock is current: vendor_inventory_generator.py --check" do
    if python = System.find_executable("python3") do
      root = Path.expand("../../..", __DIR__)

      {out, status} =
        System.cmd(
          python,
          ["-I", Path.join(root, "tools/vendor_inventory_generator.py"), "--check"],
          stderr_to_stdout: true,
          cd: root
        )

      assert status == 0, out
    else
      IO.puts("python3 not found: skipping the vendor stock check")
    end
  end
end
