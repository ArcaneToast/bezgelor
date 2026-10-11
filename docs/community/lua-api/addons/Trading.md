# Trading

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Player-to-player secure trade: invite dialog, 8 item slots per side, money offer, commit/accept, decline/error notices.

*Files:* `TradingForms.xml`, `toc.xml`, `trading.lua` · 616 lines of Lua

## Server-driven state it needs

- P2PTradeInvite(unitInviter), P2PTradeResult(eResult), P2PTradeChange, P2PCancelTrade(eResult), P2PTradeCommit, MoneyTradeLimitChanged
- P2PTrading.GetTradeItems (bIsMine, nId, itemTrading, nQuantity, strIcon, itemModData), GetPartnerTradeMoney, GetMyTradeMoney, IsPartnerCommitted, AmICommitted, IsTrading, CanInitiateTrade
- GameLib.GetMoneyTradeLimit (VIP premium), Trading reward property, EconomyParticipation entitlement

## Notable logic

- knMaxTradeItems = 8 per side; money amount limit 2147483648 copper, clamped to current cash, or to GetMoneyTradeLimit under the VIP premium system.
- Initiator: P2PTradeWithTarget -> P2PTrading.InitiateTrade(unit) -> ClientP2PTradingInitiateTrade (traced); window opens locked (ConfirmBlocker) until P2PTradeResult PlayerAcceptedInvite; items dropped before that are queued and added after acceptance.
- Target: P2PTradeInvite shows invite; Accept -> AcceptInvite (ClientP2PTradingAcceptInvite, traced); Decline -> DeclineInvite (ClientP2PTradingDeclineInvite, traced).
- Drag-drop only accepts items with IsAlwaysTradeable or IsTradeableTo(partner); AddItem(invLoc) -> ClientP2PTradingAddItem (traced); clicking an own slot -> RemoveItem(nId) -> ClientP2PTradingRemoveItem (traced).
- Commit is an ActionConfirmButton CommitTrade (P2PTradeCommit event fires); button text switches Commit->Accept when the partner is committed.
- Cancel while committed: SetMoney(0), UnCommit (ClientP2PTradingCommit, traced) then CancelTrade (ClientP2PTradingCancelTrade, traced).
- Starting any craft UI (StartCircuitCraft/StartCraftingGrid/OpenEngraving) cancels and declines trades; crafting windows likewise close on P2PTradeInvite.
- On reload the addon resumes an active trade using CanInitiateTrade == P2PTradeError_AlreadyTrading.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_CraftingResume_OpenEngraving](../events/G.md#ev-genericevent-craftingresume-openengraving) | addon (Lua generic event) |  |
| [GenericEvent_StartCircuitCraft](../events/G.md#ev-genericevent-startcircuitcraft) | addon (Lua generic event) |  |
| [GenericEvent_StartCraftingGrid](../events/G.md#ev-genericevent-startcraftinggrid) | addon (Lua generic event) |  |
| [MoneyTradeLimitChanged](../events/M.md#ev-moneytradelimitchanged) | unknown |  |
| [P2PCancelTrade](../events/P.md#ev-p2pcanceltrade) | traced (direct) | ServerChangeWorld, ServerP2PTradeResult |
| [P2PTradeChange](../events/P.md#ev-p2ptradechange) | traced (direct) | ServerP2PTradeUpdateItem, ServerP2PTradeUpdateMoney, ServerP2PTradeItemRemoved |
| [P2PTradeCommit](../events/P.md#ev-p2ptradecommit) | client-internal |  |
| [P2PTradeInvite](../events/P.md#ev-p2ptradeinvite) | traced (direct) | ServerP2PTradeInvite |
| [P2PTradeResult](../events/P.md#ev-p2ptraderesult) | traced (direct) | ServerP2PTradeResult |
| [P2PTradeWithTarget](../events/P.md#ev-p2ptradewithtarget) | addon (Lua generic event) |  |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ReportPlayerTrade](../events/G.md#ev-genericevent-reportplayertrade), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPlayerRewardProperty](../libraries/AccountItemLib.md#fn-getplayerrewardproperty) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 12 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetAmountLimit](../libraries/CashWindow.md#m-setamountlimit) | 2 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetMoneyTradeLimit](../libraries/GameLib.md#fn-getmoneytradelimit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTargetUnit](../libraries/GameLib.md#fn-gettargetunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetUnitById](../libraries/GameLib.md#fn-getunitbyid) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 6 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemFromInventoryLoc](../libraries/Item.md#fn-getitemfrominventoryloc) | 1 |  |
| [Item](../libraries/Item.md) | [IsAlwaysTradeable](../libraries/Item.md#m-isalwaystradeable) | 1 |  |
| [Item](../libraries/Item.md) | [IsTradeableTo](../libraries/Item.md#m-istradeableto) | 1 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [AcceptInvite](../libraries/P2PTrading.md#fn-acceptinvite) | 1 | ClientP2PTradingAcceptInvite |
| [P2PTrading](../libraries/P2PTrading.md) | [AddItem](../libraries/P2PTrading.md#fn-additem) | 2 | ClientP2PTradingAddItem |
| [P2PTrading](../libraries/P2PTrading.md) | [AmICommitted](../libraries/P2PTrading.md#fn-amicommitted) | 3 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [CanInitiateTrade](../libraries/P2PTrading.md#fn-caninitiatetrade) | 1 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [CancelTrade](../libraries/P2PTrading.md#fn-canceltrade) | 3 | ClientP2PTradingCancelTrade |
| [P2PTrading](../libraries/P2PTrading.md) | [DeclineInvite](../libraries/P2PTrading.md#fn-declineinvite) | 2 | ClientP2PTradingDeclineInvite |
| [P2PTrading](../libraries/P2PTrading.md) | [GetMyTradeMoney](../libraries/P2PTrading.md#fn-getmytrademoney) | 2 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [GetPartnerTradeMoney](../libraries/P2PTrading.md#fn-getpartnertrademoney) | 1 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [GetTradeItems](../libraries/P2PTrading.md#fn-gettradeitems) | 2 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [InitiateTrade](../libraries/P2PTrading.md#fn-initiatetrade) | 1 | ClientP2PTradingInitiateTrade |
| [P2PTrading](../libraries/P2PTrading.md) | [IsPartnerCommitted](../libraries/P2PTrading.md#fn-ispartnercommitted) | 3 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [IsTrading](../libraries/P2PTrading.md#fn-istrading) | 1 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [RemoveItem](../libraries/P2PTrading.md#fn-removeitem) | 1 | ClientP2PTradingRemoveItem |
| [P2PTrading](../libraries/P2PTrading.md) | [SetMoney](../libraries/P2PTrading.md#fn-setmoney) | 2 | ClientP2PTradingSetMoney |
| [P2PTrading](../libraries/P2PTrading.md) | [UnCommit](../libraries/P2PTrading.md#fn-uncommit) | 1 | ClientP2PTradingCommit |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 5 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 33 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 6 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 3 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 7 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 7 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 14 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 33 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`MouseButtonDown` (24), `ButtonSignal` (12), `AmountChanged` (2), `CashWindowAmountChanged` (1), `QueryDragDrop` (1), `DragDrop` (1), `MouseExit` (1)
