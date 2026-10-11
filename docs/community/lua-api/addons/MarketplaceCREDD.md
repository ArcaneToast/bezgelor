# MarketplaceCREDD

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

CREDD exchange: buy/sell CREDD now or via orders for in-game credits, with market stats and a transaction log.

*Files:* `MarketplaceCREDD.lua`, `MarketplaceCREDD.xml`, `toc.xml` · 543 lines of Lua

## Server-driven state it needs

- ToggleCREDDExchangeWindow / CREDDExchangeWindowClose
- CREDDExchangeInfoResults(arMarketStats, arOrders): arBuyOrderPrices/arSellOrderPrices[1..3] monPrice/nCount, player's orders
- AccountOperationResults(eOperationType, eResult) with CREDDExchangeLib.CodeEnumAccountOperationResult
- CREDDOperationHistoryResults(tHistory); bound CREDD account currency; pending account item groups (escrow)

## Notable logic

- Requires EconomyParticipation entitlement; interaction 0x52 CREDDExchange is client-fired ToggleCREDDExchangeWindow.
- On show: CREDDExchangeLib.RequestExchangeInfo -> ClientCreddExchangeInfoRequest (traced); Log tab: GetCREDDHistory -> ClientCreddHistoryRequest (traced).
- Refresh button is disabled until CREDDExchangeInfoResults arrives; Act Now price is pre-filled from the top sell (buy tab) or top buy (sell tab) order.
- Buy-now enabled only if price > 0 and <= cash; sell buttons need bound CREDD count > 0.
- Submit via ActionConfirmButton CREDDExchangeSubmit (bBuy, monAmount, bNow) with the pre-tax amount; buy total shown as amount + amount*kfCREDDExchangeBuyTaxMultiplier + kCREDDExchangeBuyRake.
- After submit a WaitingScreen is shown until AccountOperationResults arrives (2s result notification), and RequestExchangeInfo is re-sent.
- Escrowed CREDD count derives from AccountItemLib.GetPendingAccountItemGroups entries with CREDD account currency.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountInventoryUpdate](../events/A.md#ev-accountinventoryupdate) | unknown |  |
| [AccountOperationResults](../events/A.md#ev-accountoperationresults) | traced (direct) | ServerAccountOperationResult |
| [CREDDExchangeInfoResults](../events/C.md#ev-creddexchangeinforesults) | traced (direct) | ServerCreddExchangeInfo |
| [CREDDExchangeWindowClose](../events/C.md#ev-creddexchangewindowclose) | client (NPC interaction) | NPC interaction: CREDDExchange close |
| [CREDDOperationHistoryResults](../events/C.md#ev-creddoperationhistoryresults) | inferred from naming | ServerCreddOperationHistory |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [ToggleCREDDExchangeWindow](../events/T.md#ev-togglecreddexchangewindow) | client (NPC interaction) | NPC interaction: CREDDExchange open |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [GenericEvent_ToggleAccountInventory](../events/G.md#ev-genericevent-toggleaccountinventory), [ToggleListingsFromCREDD](../events/T.md#ev-togglelistingsfromcredd), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPendingAccountItemGroups](../libraries/AccountItemLib.md#fn-getpendingaccountitemgroups) | 1 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 37 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 10 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [CREDDExchangeLib](../libraries/CREDDExchangeLib.md) | [GetCREDDHistory](../libraries/CREDDExchangeLib.md#fn-getcreddhistory) | 1 | ClientCreddHistoryRequest |
| [CREDDExchangeLib](../libraries/CREDDExchangeLib.md) | [RequestExchangeInfo](../libraries/CREDDExchangeLib.md#fn-requestexchangeinfo) | 4 | ClientCreddExchangeInfoRequest |
| [CashWindow](../libraries/CashWindow.md) | [GetAMLDocForAmount](../libraries/CashWindow.md#m-getamldocforamount) | 2 |  |
| [CashWindow](../libraries/CashWindow.md) | [GetCurrency](../libraries/CashWindow.md#m-getcurrency) | 3 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetAmountLimit](../libraries/CashWindow.md#m-setamountlimit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 2 |  |
| [Global](../libraries/Global.md) | [Event_CancelCREDDExchange](../libraries/Global.md#fn-event-cancelcreddexchange) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 5 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 3 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 3 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 7 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 56 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 3 |  |
| [Window](../libraries/Window.md) | [LoadTooltipForm](../libraries/Window.md#m-loadtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 13 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 5 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 24 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (10), `ButtonCheck` (3), `WindowClosed` (2), `CashWindowAmountChanged` (1), `AmountChanged` (1), `GenerateTooltip` (1), `MouseExit` (1), `CREDDExchangeOrderSubmitted` (1), `MouseButtonUp` (1)
