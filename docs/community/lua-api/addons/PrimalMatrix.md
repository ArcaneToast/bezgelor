# PrimalMatrix

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Primal Matrix (elder-game hex node grid) allocation window with an essence exchange (transducer).

*Files:* `PrimalMatrix.lua`, `PrimalMatrix.xml`, `toc.xml` · 1170 lines of Lua

## Server-driven state it needs

- Matrix window data (pending/allocated nodes), Red/Blue/Green/Purple essence balances, ServiceToken balance, resource conversions (idConversion, nSourceCount, nTargetCount, monSurcharge)
- Events: PrimalMatrixUpdated, PlayerCurrencyChanged, PersonaUpdateCharacterStats, UnitEnteredCombat

## Notable logic

- Save uses confirm action SavePrimalMatrix(wndMatrix). PrimalMatrixUpdated reverts pending state to server state (unnamed server message 0x6df fires PrimalMatrixUpdated and CharacterEldanAugmentationsUpdated, per trace).
- Exchange uses confirm action ResourceConversion(idConversion, count). Conversions to the same currency, or with insufficient source currency, are disabled client-side.
- Closes immediately when the player enters combat. Tutorial gating keeps the Exchange button disabled until the PrimalMatrixPending tutorial has been viewed.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [PersonaUpdateCharacterStats](../events/P.md#ev-personaupdatecharacterstats) | client-internal |  |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [PrimalMatrixUpdated](../events/P.md#ev-primalmatrixupdated) | traced (direct) | Msg_0x6DF |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [TogglePrimalMatrix](../events/T.md#ev-toggleprimalmatrix) | client-internal |  |
| [Tutorial_CalloutClosed](../events/T.md#ev-tutorial-calloutclosed) | addon (Lua generic event) |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |

## Events it fires (Event_FireGenericEvent)

[InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [Tutorial_HideCallout](../events/T.md#ev-tutorial-hidecallout), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AbilityBook](../libraries/AbilityBook.md) | [GetAbilityInfo](../libraries/AbilityBook.md#fn-getabilityinfo) | 3 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 6 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetRewardPropertyName](../libraries/AccountItemLib.md#fn-getrewardpropertyname) | 2 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 17 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 45 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 17 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 9 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 6 |  |
| [CashWindow](../libraries/CashWindow.md) | [GetDisplayWidth](../libraries/CashWindow.md#m-getdisplaywidth) | 1 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 13 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [IsTutorialViewed](../libraries/GameLib.md#fn-istutorialviewed) | 5 |  |
| [GameLib](../libraries/GameLib.md) | [MarkTutorialViewed](../libraries/GameLib.md#fn-marktutorialviewed) | 9 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 6 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 8 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 17 |  |
| [Item](../libraries/Item.md) | [GetPropertyName](../libraries/Item.md#fn-getpropertyname) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [GetContentSize](../libraries/MLWindow.md#m-getcontentsize) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Money](../libraries/Money.md) | [GetDenomInfo](../libraries/Money.md#m-getdenominfo) | 7 |  |
| [Money](../libraries/Money.md) | [GetTypeString](../libraries/Money.md#m-gettypestring) | 7 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 5 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 4 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetRewardType](../libraries/PublicEvent.md#m-getrewardtype) | 3 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [GetAllRewards](../libraries/RewardTrack.md#m-getallrewards) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetLasTierDesc](../libraries/Spell.md#m-getlastierdesc) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetResourceConversions](../libraries/Unit.md#m-getresourceconversions) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsThePlayer](../libraries/Unit.md#m-istheplayer) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 7 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 4 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 3 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 13 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 111 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 8 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 7 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 4 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 4 |  |
| [Window](../libraries/Window.md) | [GetMouse](../libraries/Window.md#m-getmouse) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 7 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 17 |  |
| [Window](../libraries/Window.md) | [LoadTooltipForm](../libraries/Window.md#m-loadtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 8 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 13 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 7 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 47 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 15 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 16 |  |
| [Window](../libraries/Window.md) | [SetTooltipType](../libraries/Window.md#m-settooltiptype) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 38 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (11), `ButtonCheck` (3), `PrimalMatrixSaving` (2), `EditBoxChanged` (2), `WindowGainedFocus` (2), `MouseEnter` (2), `MouseExit` (2), `MouseMove` (1), `CantAffordNodeAllocation` (1), `NodeAllocationChanged` (1), `NodeDeallocationPrevented` (1), `SliderBarChanged` (1), `ResourceConversioning` (1), `WindowClosed` (1)
