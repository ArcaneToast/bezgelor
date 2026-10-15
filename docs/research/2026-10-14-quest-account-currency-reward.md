# Quest2Reward type 7 (account currency) and the Exo-Lab area objectives (2026-10-14)

Two gaps found by the day-one levelling runs (#308): quests that gave nothing (#384) and two quests with area
objectives that were reported as having no trigger marker (5758, 5693).

## 1. Quest2Reward type 7 is an account currency (#384)

**What it is.** The client's reward windows (the UI addons `QuestLog`, `Dialog`, `CommDisplay`) switch on
`Quest.Quest2RewardType_*`: Item, Reputation, TradeSkillXp, Money, GrantTradeskill, AccountItem, AccountCurrency,
GenericUnlockAccount, GenericUnlockCharacter, RotationEssence (the names are in the client's string table). For
`AccountCurrency` they build a `Money` object with `SetAccountCurrencyType(reward.eAccountCurrencyType)` and
`SetAmount(reward.nAmount)`, and draw it with the currency's own icon from AccountCurrencyType.tbl. NexusForever's
`QuestRewardType` numbers them 1 Item, 2 Reputation, 3 Money, 4 TradeSkillXp, 5 TradeSkill, 6 AccountItem,
7 AccountCurrency, 8 AccountGenericUnlock, 9 GenericUnlock, 10 RotationEssence, so type 7 is `AccountCurrency`.
The window is drawn from the client's own Quest2Reward table: the server sends nothing to show it.

**The ten rows.** `objectId` is an AccountCurrencyType, `objectAmount` the amount:

| Quest | Reward |
|---|---|
| 10525, 10526 A Claim to Stake (Exile, Dominion housing tutorial) | 1 OmniBits (6) |
| 10600 Pell Freezes Over, 10601 A Cold Day in Pell | 100 each of Crimson (15), Cobalt (16) and Viridian (17) Essence |
| 10604, 10605 The Primal Matrix | 5000 Violet Essence (18) |

The quest text of The Primal Matrix says the NPC "has even given you some Primal Essences so that you can start
unlocking your full potential right away": the essences are the currency of the Primal Matrix.

**What retail gave.** The amounts above, to the account (AccountCurrency is shared by all characters of an
account). Whether retail told the client by ServerAccountCurrencyGrant at the turn-in is the NexusForever model
(`AccountCurrencyManager.CurrencyAddAmount` sends it) and our reading; the client handler stores the new balance and
shows the difference as a "currency gained" notice. Not verified in retail.

**Fix.** `Quest.QuestLog.reward_entry/2` turns a type 7 reward into `{:account_currency, currency_id, amount,
quest_id}`; `Zone.PlayerQuests.perform/2` adds it through the new store callback `Quest.Store.add_account_currency/4`
(`DbStore` goes through `Account.Currencies.grant/5`, which writes the balance, a transaction row with the quest id
and the economy event) and sends the grant packet to the player. It is one of the turn-in's writes: a failed grant
rolls the whole turn-in back (the quest stays Achieved) like a failed credit write. Log tag `[Quest]`, telemetry
`[:bezgelor, :quest, :account_currency_reward]`. A character without an account (tests with the in-memory store)
logs a warning and gets nothing.

**Evidence.** The packet is `ServerAccountCurrencyGrant`, oracle-tested in
`apps/bezgelor_protocol/test/client_oracle/account_packets_test.exs` (5-bit type, three u64). Tests:
`apps/bezgelor_world/test/quest/account_currency_reward_test.exs` (all six quests list their currencies, the turn-in
of 10526 gives 1 OmniBit once and sends a packet with type 6 and balance 1, 10604 gives 5000, a failed grant undoes
the turn-in and a retry grants once).

**Not done (filed as #401).** Types 5 (GrantTradeskill, 1 row) and 10 (RotationEssence, 86 rows, the level 50
dailies) also fall through as unhandled; types 6, 8 and 9 do not occur in the data.

### Client check

Dominion or Exile character in the NPE: finish "A Claim to Stake". The reward window lists "1 OmniBits"; after the
turn-in the OmniBits count (`/c account currency list`, or the account page in the portal) is 1, and a second
character of the same account sees it too. "The Primal Matrix" (level 50 capital city) shows 5000 Violet Essence.

## 2. 5758 and 5693: already placed (#342, #383); six other EnterArea objectives are not

The report that 5758 Mitey Infestation (objective 8609) and 5693 Into the Lab Below (objective 8489) had "no trigger
marker" described the data before #342: both are EnterArea (22) objectives with no `worldLocationsIdIndicator`.

* **What retail used.** `data` is a TriggerVolume2 id (2853 for 8489, 2899 for 8609), a server table that is not in
  the client data; the objective text says "Look for Researcher Martinus inside Exo-Lab 79" and "Enter Exo-Lab 78
  using the Eldan Teleporter". Retail completed them when the player was inside that volume. The client has the
  direction arrow (`questDirectionId` 64 and 2113) but evaluates nothing itself.
* **What we do.** `Quest.Info.put_direction/2` places a marker-less EnterArea at the first entry of its
  QuestDirection (entries: for 8489 the lab's depths where Martinus stands first, then corridors, the door, the
  hillside); 8609 is placed beyond the Eldan Teleporter pad (`Teleporters.beyond/1`, #383). Designed values are
  already in designed-values.md, Quests. Both are covered by `test/quest/levelling_blockers_test.exs` (re-run
  today, 20 tests green: a zone instance with the real data completes 8489 at Martinus and 8609 inside the lab).
* **Remaining.** Of the 43 EnterArea rows without a marker, 34 have a direction. Three are test rows. Six belong to
  real quests with neither marker nor direction: 3302 Mojo Moodies (level 7), 6897 Decontamination (13), 8183, 8185,
  8259 (29 to 30) and 9690 (50). Filed as #400.
