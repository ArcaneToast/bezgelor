defmodule BezgelorWorld.Quest.TradeskillEssenceRewardTest do
  @moduledoc """
  Quest2Reward type 5 (GrantTradeskill: quest 6380 teaches a tradeskill) and type 10
  (RotationEssence: the level 50 dailies pay the day's essence), issue #401. Every
  packet the turn-in produces goes through the client's own parser when the oracle
  is available.
  """
  use BezgelorDb.DataCase

  alias BezgelorData.Store
  alias BezgelorDb.{AccountCurrencies, Characters}
  alias BezgelorDb.Tradeskills, as: TradeskillDb
  alias BezgelorProtocol.{ClientOracle, PacketReader}
  alias BezgelorWorld.Quest.{DbStore, QuestLog}
  alias BezgelorWorld.Rewards.RotationEssence
  alias BezgelorWorld.Zone.PlayerQuests

  @tailor 21
  @essences [15, 16, 17, 18]

  setup do
    previous = Application.fetch_env(:bezgelor_world, :quest_store)
    Application.put_env(:bezgelor_world, :quest_store, DbStore)

    on_exit(fn ->
      case previous do
        {:ok, v} -> Application.put_env(:bezgelor_world, :quest_store, v)
        :error -> Application.delete_env(:bezgelor_world, :quest_store)
      end
    end)

    {account, character} = account_with_character()
    {:ok, account: account, character: Characters.get_character(character.id)}
  end

  defp achieve(character, quest_id) do
    DbStore.save_quest(character.id, %{id: quest_id, state: 2, flags: 0, objectives: [], reset: nil})
  end

  defp info(character, account, level) do
    %{
      character: %{
        id: character.id,
        name: character.name,
        account_id: account.id,
        level: level,
        total_xp: character.total_xp || 0,
        rest_bonus_xp: 0,
        race: character.race,
        class: character.class,
        faction_id: 166
      },
      quests: QuestLog.new(DbStore.load(character.id)),
      guid: 1
    }
  end

  defp packets({_info, out}, opcode), do: for({:player, ^opcode, bin} <- out, do: bin)

  defp oracle_accepts!(opcode, bin) do
    if ClientOracle.available?(), do: assert(:ok = ClientOracle.accepts?(opcode, bin), "#{opcode} rejected")
  end

  defp achieved_log(id), do: QuestLog.new([%{id: id, state: 2, flags: 0, objectives: [], reset: nil}])

  describe "the turn-in lists the rewards" do
    test "quest 6380 teaches tradeskill 21 (Tailor)" do
      {:ok, _log, events} = QuestLog.complete(achieved_log(6380), 6380, 0, false, %{scripted: true})
      assert {:grant_tradeskill, @tailor, 6380} in events
      refute Enum.any?(events, &match?({:unhandled_reward, _, _}, &1))
    end

    test "every quest with a type 10 reward lists its amount, none is unhandled" do
      quests =
        for r <- Store.list(:quest_rewards), r.quest2RewardTypeId == 10, do: {r.quest2Id, r.objectAmount}

      assert length(quests) == 86

      for {quest, amount} <- quests do
        {:ok, _log, events} = QuestLog.complete(achieved_log(quest), quest, 0, false, %{scripted: true})
        assert {:rotation_essence, amount, quest} in events, "quest #{quest}"
        refute Enum.any?(events, &match?({:unhandled_reward, _, _}, &1)), "quest #{quest}"
      end
    end
  end

  describe "GrantTradeskill (type 5)" do
    test "the turn-in teaches the tradeskill and tells the client", %{account: account, character: c} do
      achieve(c, 6380)
      result = PlayerQuests.finish(info(c, account, c.level), 6380)

      assert %{active: true, xp: 0} = Enum.find(TradeskillDb.list_tradeskills(c.id), &(&1.tradeskill_id == @tailor))

      assert [bin | _] = packets(result, :server_profession_update)
      assert <<@tailor::little-32, 0::little-32, _::binary>> = bin
      oracle_accepts!(:server_profession_update, bin)
    end

    test "a character with both primary slots taken keeps the quest turn-in and learns nothing",
         %{account: account, character: c} do
      for id <- [1, 12], do: TradeskillDb.put_tradeskill(c.id, id, %{xp: 0, active: true})
      achieve(c, 6380)
      result = PlayerQuests.finish(info(c, account, c.level), 6380)

      refute Enum.any?(TradeskillDb.list_tradeskills(c.id), &(&1.tradeskill_id == @tailor and &1.active))
      assert [] = packets(result, :server_profession_update)
      assert QuestLog.quest_state(elem(result, 0).quests, 6380) != 2
    end
  end

  describe "RotationEssence (type 10)" do
    test "the pure rotation takes the four essences in turn, switching at 10:00 UTC" do
      rows = Store.list(:reward_rotation_essences)
      days = for d <- 0..7, do: DateTime.new!(Date.add(~D[2026-10-14], d), ~T[12:00:00], "Etc/UTC")
      picks = for now <- days, do: elem(RotationEssence.currency(rows, 50, now), 1)

      assert Enum.sort(Enum.take(picks, 4)) == @essences
      assert Enum.take(picks, 4) == Enum.drop(picks, 4)

      before_reset = RotationEssence.currency(rows, 50, ~U[2026-10-15 09:59:59Z])
      after_reset = RotationEssence.currency(rows, 50, ~U[2026-10-15 10:00:00Z])
      assert before_reset == RotationEssence.currency(rows, 50, ~U[2026-10-14 12:00:00Z])
      assert after_reset != before_reset
    end

    test "below the rows' minimum level there is no essence" do
      assert :none = RotationEssence.currency(Store.list(:reward_rotation_essences), 49, DateTime.utc_now())
    end

    test "Frozen Dinners (7068) pays 24 of the day's essence to the account and tells the client",
         %{account: account, character: c} do
      achieve(c, 7068)
      before = RotationEssence.currency(Store.list(:reward_rotation_essences), 50, DateTime.utc_now())
      result = PlayerQuests.finish(info(c, account, 50), 7068)
      expected = RotationEssence.currency(Store.list(:reward_rotation_essences), 50, DateTime.utc_now())

      # (the day only changes at 10:00 UTC; a run across the reset reads the second answer)
      {:ok, currency} = if before == expected, do: before, else: expected
      assert currency in @essences
      assert AccountCurrencies.balance(account.id, currency) == 24

      assert [bin] = packets(result, :server_account_currency_grant)
      {:ok, type, reader} = PacketReader.read_bits(PacketReader.new(bin), 5)
      {:ok, balance, _} = PacketReader.read_bits(reader, 64)
      assert {type, balance} == {currency, 24}
      oracle_accepts!(:server_account_currency_grant, bin)
    end

    test "a level 49 character gets nothing but the quest still completes", %{account: account, character: c} do
      achieve(c, 7068)
      result = PlayerQuests.finish(info(c, account, 49), 7068)
      assert Enum.all?(@essences, &(AccountCurrencies.balance(account.id, &1) == 0))
      assert [] = packets(result, :server_account_currency_grant)
    end
  end
end
