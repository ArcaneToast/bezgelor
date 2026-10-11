defmodule BezgelorWorld.BankTest do
  @moduledoc "The bank's pure rules: bankers, bag slots and their price, and which moves touch the bank."
  use ExUnit.Case, async: true

  alias BezgelorWorld.Bank

  describe "bankers" do
    test "Banker NPCs and Personal Depositron terminals are bankers (Creature2.activationFlags bit 0)" do
      assert Bank.banker?(40_530)
      assert Bank.banker?(34_606)
      assert Bank.banker?(45_057)
    end

    test "other creatures are not" do
      # a Transmat Terminal, a vendor, a guild banker (bit 15) and nothing
      refute Bank.banker?(20_897)
      refute Bank.banker?(24_491)
      refute Bank.banker?(52_533)
      refute Bank.banker?(nil)
    end
  end

  describe "bank bag slots" do
    test "two free ones, up to eight bought, ten in all" do
      assert Bank.bag_slots(0) == 2
      assert Bank.bag_slots(3) == 5
      assert Bank.bag_slots(8) == 10
      assert Bank.bag_slots(99) == 10
      assert Bank.bag_slots(-1) == 2
    end

    test "the n-th bought slot costs 5 gold times n" do
      assert Bank.slot_price(0) == 50_000
      assert Bank.slot_price(1) == 100_000
      assert Bank.slot_price(7) == 400_000
      assert Bank.slot_price(8) == :none
    end

    test "bank bag slots are EquippedItem 21-30; only unlocked ones take a bag" do
      refute Bank.bank_bag_index?(20)
      assert Bank.bank_bag_index?(21)
      assert Bank.bank_bag_index?(30)
      refute Bank.bank_bag_index?(31)

      # inventory bag slots are always fine
      assert Bank.bag_slot_unlocked?(17, 2)
      # two slots: BankBag0 and BankBag1
      assert Bank.bag_slot_unlocked?(21, 2)
      assert Bank.bag_slot_unlocked?(22, 2)
      refute Bank.bag_slot_unlocked?(23, 2)
      assert Bank.bag_slot_unlocked?(30, 10)
    end
  end

  describe "moves that touch the bank" do
    defp loc(location, bag_index), do: %{location: location, bag_index: bag_index}

    test "the bank, and bank bag slots" do
      assert Bank.touches_bank?(loc(1, 3), loc(2, 0))
      assert Bank.touches_bank?(loc(2, 5), loc(1, 0))
      assert Bank.touches_bank?(loc(1, 3), loc(0, 21))
      assert Bank.touches_bank?(loc(0, 25), loc(2, 1))
    end

    test "not the inventory, the equipment or the inventory bag slots" do
      refute Bank.touches_bank?(loc(1, 3), loc(1, 4))
      refute Bank.touches_bank?(loc(1, 3), loc(0, 16))
      refute Bank.touches_bank?(loc(1, 3), loc(0, 17))
    end
  end

  test "the client reads GetNumBankBagSlots from reward property 13 and the entitlement is 27" do
    assert Bank.reward_property() == 13
    assert Bank.entitlement() == 27
    assert Bank.interaction_type() == 0x42
  end
end
