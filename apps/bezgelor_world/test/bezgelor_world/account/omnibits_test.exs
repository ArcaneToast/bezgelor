defmodule BezgelorWorld.Account.OmniBitsTest do
  use BezgelorDb.DataCase

  alias BezgelorWorld.Account.OmniBits

  test "a drop is 1 OmniBit, 3 for a Signature account (2 as its bonus), one more with the Cosmic drop rate" do
    assert OmniBits.split(0, 0, false, 120) == {1, 0}
    assert OmniBits.split(0, 1, false, 360) == {1, 2}
    assert OmniBits.split(0, 0, true, 120) == {2, 0}
    assert OmniBits.split(0, 1, true, 360) == {2, 2}
  end

  test "the week's limit (120, Signature 360) cuts the base first, then the bonus, and nothing past it" do
    assert OmniBits.weekly_limit(0) == 120 and OmniBits.weekly_limit(1) == 360
    assert OmniBits.split(119, 0, true, 120) == {1, 0}
    assert OmniBits.split(358, 1, false, 360) == {1, 1}
    assert OmniBits.split(360, 1, false, 360) == {0, 0}
  end

  test "the OmniBits burst out of the player, one bit per OmniBit" do
    [notify] = OmniBits.pinata(77, 3)
    assert notify.owner_unit_id == 77 and notify.explosion
    assert length(notify.items) == 3
    assert Enum.all?(notify.items, &(&1.type == :account_currency and &1.item_id == 6 and &1.amount == 1))
    assert OmniBits.pinata(nil, 3) == []
  end

  describe "the Cosmic Reward \"OmniBit Drop Rate\"" do
    # Entitlement 35 (CosmicRewardsOmnibitDropRate): the reward of Cosmic track 13 (AccountItem 174),
    # claimed by the player; Cosmic Reward Points alone don't give it.
    test "is the entitlement, not a Cosmic Reward Points balance" do
      {account, _character} = account_with_character()
      {:ok, _} = BezgelorDb.AccountCurrencies.add(account.id, 8, 56_000, "test")
      refute OmniBits.cosmic?(account.id)

      :ok = BezgelorDb.Entitlements.set_account(account.id, 35, 1)
      assert OmniBits.cosmic?(account.id)
    end
  end

  describe "never in the way of world entry or a kill" do
    test "world entry without an account sends no weekly packet and does not raise" do
      assert OmniBits.weekly_packets(nil) == []
    end

    test "a kill for an account that is gone drops nothing and does not raise (the zone keeps running)" do
      assert OmniBits.earn(-1, 77, DateTime.utc_now()) == []
    end
  end
end
