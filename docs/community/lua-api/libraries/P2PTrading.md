# P2PTrading

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 17 | 0 | 4 | 0 | 32 | 4 |

## Functions

[CanInitiateTrade](#fn-caninitiatetrade) · [IsTrading](#fn-istrading) · [InitiateTrade](#fn-initiatetrade) · [AcceptInvite](#fn-acceptinvite) · [DeclineInvite](#fn-declineinvite) · [AddItem](#fn-additem) · [RemoveItem](#fn-removeitem) · [GetTradeItems](#fn-gettradeitems) · [CancelTrade](#fn-canceltrade) · [IsPartnerCommitted](#fn-ispartnercommitted) · [AmICommitted](#fn-amicommitted) · [SetMoney](#fn-setmoney) · [UnCommit](#fn-uncommit) · [GetMyTradeMoney](#fn-getmytrademoney) · [GetPartnerTradeMoney](#fn-getpartnertrademoney) · [PrepareInfractionReport](#fn-prepareinfractionreport) · [GetMinimumTradeLevel](#fn-getminimumtradelevel)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [P2PTradeInvite](../events/P.md#ev-p2ptradeinvite) |  | traced (direct) | ServerP2PTradeInvite |
| [P2PCancelTrade](../events/P.md#ev-p2pcanceltrade) |  | traced (direct) | ServerChangeWorld, ServerP2PTradeResult |
| [P2PTradeResult](../events/P.md#ev-p2ptraderesult) | nTradeResult: Integer | traced (direct) | ServerP2PTradeResult |
| [P2PTradeChange](../events/P.md#ev-p2ptradechange) |  | traced (direct) | ServerP2PTradeUpdateItem, ServerP2PTradeUpdateMoney, ServerP2PTradeItemRemoved |

## Related global events

The client documents most events in a single global namespace. These are associated with P2PTrading by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AlwaysHideTradeskills](../events/A.md#ev-alwayshidetradeskills) | *(not in the client docs)* | addon (Lua generic event) |  |
| [AlwaysShowTradeskills](../events/A.md#ev-alwaysshowtradeskills) | *(not in the client docs)* | addon (Lua generic event) |  |
| [CloseTradeskillTrainerWindow](../events/C.md#ev-closetradeskilltrainerwindow) | Fired if the player interacts with another unit while interacting with a tradeskill trainer. It's also fired when the Event_CloseTradeskill… | client (NPC interaction) | NPC interaction TradeskillTrainer close |
| [GenericEvent_InitializeTradeskillTalents](../events/G.md#ev-genericevent-initializetradeskilltalents) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerTrade](../events/G.md#ev-genericevent-reportplayertrade) | *(not in the client docs)* | addon (Lua generic event) |  |
| [InvokeTradeskillTrainerWindow](../events/I.md#ev-invoketradeskilltrainerwindow) | Fires whenever the player interacts with a tradeskill trainer. | client (NPC interaction) | NPC interaction TradeskillTrainer open |
| [LootStackItemSentToTradeskillBag](../events/L.md#ev-lootstackitemsenttotradeskillbag) | *(not in the client docs)* | addon (Lua generic event) |  |
| [MoneyTradeLimitChanged](../events/M.md#ev-moneytradelimitchanged) | *(not in the client docs)* | unknown |  |
| [P2PTradeCommit](../events/P.md#ev-p2ptradecommit) | Fired whenever the player commits to a trade using a TradeCommitButton or an ActionConfirmButton whose data is set to GameLib.CodeEnumConfi… | client-internal |  |
| [P2PTradeWithTarget](../events/P.md#ev-p2ptradewithtarget) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ToggleTradeSkillsInventory](../events/T.md#ev-toggletradeskillsinventory) | Fires whenever the ToggleTradeSkillsInventory() function is called from the UI. This is only sent to the player whose UI called the functio… | client-internal |  |
| [ToggleTradeskillInventoryFromBag](../events/T.md#ev-toggletradeskillinventoryfrombag) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ToggleTradeskills](../events/T.md#ev-toggletradeskills) | Fires whenever the player presses the key bound to Tradeskills. This only fires for the player that pressed the key. | client-internal |  |
| [TradeSkillFloater](../events/T.md#ev-tradeskillfloater) | *(not in the client docs)* | client-internal |  |
| [TradeSkillSigilResult](../events/T.md#ev-tradeskillsigilresult) | Fires whenever the player attempts to add a rune to a rune slot on a piece of equipment. | traced (direct) | ServerTradeskillSigilResult |
| [TradeSkillsBreakdown_Show](../events/T.md#ev-tradeskillsbreakdown-show) |  | unknown |  |
| [TradeSkillsItemBreakdown_BreakCompleted](../events/T.md#ev-tradeskillsitembreakdown-breakcompleted) |  | unknown |  |
| [TradeSkills_Crafting](../events/T.md#ev-tradeskills-crafting) |  | unknown |  |
| [TradeSkills_Learned](../events/T.md#ev-tradeskills-learned) | Fires whenever the player learns a new crafting tradeskill. This does not get fired for learning Runecrafting or harvesting (Mining, Surviv… | client-internal |  |
| [TradeSkills_Show](../events/T.md#ev-tradeskills-show) |  | unknown |  |
| [TradeSkills_UpdateQuantities](../events/T.md#ev-tradeskills-updatequantities) |  | unknown |  |
| [TradeskillAchievementComplete](../events/T.md#ev-tradeskillachievementcomplete) | Fires whenever the player finishes an entry on a tradeskill's tech tree. | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [TradeskillAchievementUpdate](../events/T.md#ev-tradeskillachievementupdate) | Fires whenever progress is made on an entry in the player's tech tree. | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [TradeskillEngravingStationClose](../events/T.md#ev-tradeskillengravingstationclose) | Fires whenever the player interacts with another NPC or moves away from the Engraving Station while they are interacting with it. | client (NPC interaction) | NPC interaction EngravingStation close |
| [TradeskillEngravingStationOpen](../events/T.md#ev-tradeskillengravingstationopen) | Fires whenever the player interacts with an Engraving Station NPC. | client (NPC interaction) | NPC interaction EngravingStation open |
| [TradeskillLearnedFromTHOR](../events/T.md#ev-tradeskilllearnedfromthor) | *(not in the client docs)* | addon (Lua generic event) |  |

## Function reference

<a id="fn-caninitiatetrade"></a>
### CanInitiateTrade

`P2PTrading.CanInitiateTrade(unitP)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the result of CanInitiateP2PTrade, or a boolean false if null.

| Parameter | Type | Description |
|---|---|---|
| `unitP` | CUnit |  |

*Used by shipped addons:* 3 call sites in 2 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2), [Trading](../addons/Trading.md) (1).

<a id="fn-istrading"></a>
### IsTrading

`P2PTrading.IsTrading()`

*Docs flags:* Incomplete

Does a lua_pushboolean of IsP2PTrading.

*Used by shipped addons:* 1 call site in 1 addon: [Trading](../addons/Trading.md) (1).

<a id="fn-initiatetrade"></a>
### InitiateTrade

`P2PTrading.InitiateTrade(unitP)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the result of P2PTradeInitiate.

| Parameter | Type | Description |
|---|---|---|
| `unitP` | CUnit |  |

*Client binary trace:* sends `ClientP2PTradingInitiateTrade` (0x192).

*Used by shipped addons:* 1 call site in 1 addon: [Trading](../addons/Trading.md) (1).

<a id="fn-acceptinvite"></a>
### AcceptInvite

`P2PTrading.AcceptInvite()`

*Docs flags:* Incomplete

Does a lua_pushinteger of P2PTradeAcceptInvite.

*Client binary trace:* sends `ClientP2PTradingAcceptInvite` (0x18C).

*Used by shipped addons:* 1 call site in 1 addon: [Trading](../addons/Trading.md) (1).

<a id="fn-declineinvite"></a>
### DeclineInvite

`P2PTrading.DeclineInvite()`

*Docs flags:* Incomplete

Does a lua_pushinteger of P2PTradeDeclineInvite.

*Client binary trace:* sends `ClientP2PTradingDeclineInvite` (0x191).

*Used by shipped addons:* 3 call sites in 2 addons: [Trading](../addons/Trading.md) (2), [ReportPlayer](../addons/ReportPlayer.md) (1).

<a id="fn-additem"></a>
### AddItem

`P2PTrading.AddItem(nInventoryItem)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the result of P2PTradeAddItem of item location specified by nInventoryItem.

| Parameter | Type | Description |
|---|---|---|
| `nInventoryItem` | Integer |  |

*Client binary trace:* sends `ClientP2PTradingAddItem` (0x18D).

*Used by shipped addons:* 2 call sites in 1 addon: [Trading](../addons/Trading.md) (2).

<a id="fn-removeitem"></a>
### RemoveItem

`P2PTrading.RemoveItem(nInventoryItem)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the result of P2PTradeRemoveItem of item location specified by nInventoryItem.

| Parameter | Type | Description |
|---|---|---|
| `nInventoryItem` | Integer |  |

*Client binary trace:* sends `ClientP2PTradingRemoveItem` (0x194).

*Used by shipped addons:* 1 call site in 1 addon: [Trading](../addons/Trading.md) (1).

<a id="fn-gettradeitems"></a>
### GetTradeItems

`P2PTrading.GetTradeItems()`

*Docs flags:* Incomplete

Does a lua_newtable with an index and tradeable items.

*Used by shipped addons:* 2 call sites in 1 addon: [Trading](../addons/Trading.md) (2).

<a id="fn-canceltrade"></a>
### CancelTrade

`P2PTrading.CancelTrade()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the result of P2PTradeCancel.

*Client binary trace:* sends `ClientP2PTradingCancelTrade` (0x18F).

*Used by shipped addons:* 3 call sites in 1 addon: [Trading](../addons/Trading.md) (3).

<a id="fn-ispartnercommitted"></a>
### IsPartnerCommitted

`P2PTrading.IsPartnerCommitted()`

*Docs flags:* Incomplete

Does a lua_pushboolean of the trade partner's bCommited.

*Used by shipped addons:* 3 call sites in 1 addon: [Trading](../addons/Trading.md) (3).

<a id="fn-amicommitted"></a>
### AmICommitted

`P2PTrading.AmICommitted()`

*Docs flags:* Incomplete

Does a lua_pushboolean of GetCharacterUnit's trade bCommited.

*Used by shipped addons:* 3 call sites in 1 addon: [Trading](../addons/Trading.md) (3).

<a id="fn-setmoney"></a>
### SetMoney

`P2PTrading.SetMoney()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientP2PTradingSetMoney` (0x197).

*Used by shipped addons:* 2 call sites in 1 addon: [Trading](../addons/Trading.md) (2).

<a id="fn-uncommit"></a>
### UnCommit

`P2PTrading.UnCommit()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientP2PTradingCommit` (0x190).

*Used by shipped addons:* 1 call site in 1 addon: [Trading](../addons/Trading.md) (1).

<a id="fn-getmytrademoney"></a>
### GetMyTradeMoney

`P2PTrading.GetMyTradeMoney()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Trading](../addons/Trading.md) (2).

<a id="fn-getpartnertrademoney"></a>
### GetPartnerTradeMoney

`P2PTrading.GetPartnerTradeMoney()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Trading](../addons/Trading.md) (1).

<a id="fn-prepareinfractionreport"></a>
### PrepareInfractionReport

`P2PTrading.PrepareInfractionReport()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (1).

<a id="fn-getminimumtradelevel"></a>
### GetMinimumTradeLevel

`P2PTrading.GetMinimumTradeLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Mail](../addons/Mail.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-p2ptradeinvite"></a>
### P2PTradeInvite

- `idInvitor` *Unit* 

[Full entry →](../events/P.md#ev-p2ptradeinvite)

<a id="ev-p2pcanceltrade"></a>
### P2PCancelTrade


[Full entry →](../events/P.md#ev-p2pcanceltrade)

<a id="ev-p2ptraderesult"></a>
### P2PTradeResult

nTradeResult: Integer


[Full entry →](../events/P.md#ev-p2ptraderesult)

<a id="ev-p2ptradechange"></a>
### P2PTradeChange


[Full entry →](../events/P.md#ev-p2ptradechange)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for P2PTrading or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetMinimumTradeLevel`](#fn-getminimumtradelevel)

## Constants

`P2PTradeError_PrivilegeRestricted`, `P2PTradeResultCode_ErrorInitiating`, `P2PTradeResultCode_PlayerLogOut`, `P2PTradeResultCode_PlayerCanceled`, `P2PTradeResultCode_PlayerAcceptedInvite`, `P2PTradeResultCode_PlayerDeclinedInvite`, `P2PTradeResultCode_MissingPlayer`, `P2PTradeResultCode_InitiatorCommitted`, `P2PTradeResultCode_InitiatorUnCommitted`, `P2PTradeResultCode_TargetCommitted`, `P2PTradeResultCode_TargetUnCommitted`, `P2PTradeResultCode_NothingToTrade`, `P2PTradeResultCode_FinishedSuccess`, `P2PTradeResultCode_DbFailedToInit`, `P2PTradeResultCode_DbFailed`, `P2PTradeResultCode_ErrorAddingItem`, `P2PTradeResultCode_ErrorRemovingItem`, `P2PTradeResultCode_TargetBusy`, `P2PTradeResultCode_TargetNotAllowedToTrade`, `P2PTradeError_Ok`, `P2PTradeError_Params`, `P2PTradeError_MissingPlayer`, `P2PTradeError_NoTarget`, `P2PTradeError_AlreadyTrading`, `P2PTradeError_Looting`, `P2PTradeError_Vending`, `P2PTradeError_InVehicle`, `P2PTradeError_TargetRangeMax`, `P2PTradeError_TargetCannotAddToInventory`, `P2PTradeError_InCombat`, `P2PTradeError_Dead`, `P2PTradeError_TargetFaction`, `P2PTradeError_ItemAlreadyInTradeSession`, `P2PTradeError_ItemNotInTradeSession`, `P2PTradeError_ItemNotFoundInInventory`, `P2PTradeError_ItemCannotBeAddedToOthersInventory`, `P2PTradeError_ItemLocked`, `P2PTradeError_BindUnique`, `P2PTradeError_UniqueMoneyConstraint`, `P2PTradeError_NotEnoughMoney`, `P2PTradeError_PlayerHasNotAccepted`, `P2PTradeError_PlayerNotOwnerOfItem`, `P2PTradeError_WaitingOnDbTransaction`, `kMaxTradeItems`
