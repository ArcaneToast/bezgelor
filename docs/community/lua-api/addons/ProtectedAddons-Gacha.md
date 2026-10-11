# ProtectedAddons/Gacha

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Overlay controls for the Fortunes card-flip lockbox scene: coin count, reward list, buy button and 'view rewards'. The card scene itself is driven by C++.

*Files:* `Gacha.lua`, `Gacha.xml`, `toc.xml` · 357 lines of Lua

## Server-driven state it needs

- MysticShiny (Fortune coin) balance via AccountItemLib.GetAccountCurrency
- FortunesLib.GetFortunesLootList() for the possible-rewards list
- Events: ShowGachaUI, FortuneCoinSpent, TickClaimCount, CardFlipped, FlippedCardMouseEnter/Leave, ShowPurchaseReminder, ShowFraudReminder, StoreLinksRefresh, GameEnd

## Notable logic

- ShowGachaUI attaches the windows to scene attachment points (FortunesLib.CodeEnumModelAttachment), shows the MysticShiny count and resets the rewards-earned counter.
- TickClaimCount increments a local rewards counter and enables the 'View Rewards' button, which opens the regular inventory.
- The Buy button calls OpenLinkToStore(StorefrontLib.CodeEnumStoreLink.MysticShiny) and is enabled only when StorefrontLib.IsLinkValid(MysticShiny).
- ShowFraudReminder opens a blocking prompt. Close calls the global CloseGacha().
- trace_summary.md lists ServerFortuneCards/CardUpdate/Reset/Rewards (0x3cf-0x3d2) with no Lua event traced, so card state reaches the scene natively.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ApplicationWindowSizeChanged](../events/A.md#ev-applicationwindowsizechanged) | unknown |  |
| [CardFlipped](../events/C.md#ev-cardflipped) | client-internal |  |
| [EscapeKeyPressed_Gacha](../events/E.md#ev-escapekeypressed-gacha) | client-internal |  |
| [FlippedCardMouseEnter](../events/F.md#ev-flippedcardmouseenter) | client-internal |  |
| [FlippedCardMouseLeave](../events/F.md#ev-flippedcardmouseleave) | unknown |  |
| [FortuneCoinSpent](../events/F.md#ev-fortunecoinspent) | client-internal |  |
| [GameEnd](../events/G.md#ev-gameend) | client-internal |  |
| [RuneTooltip](../events/R.md#ev-runetooltip) | unknown |  |
| [ShinyTooltip](../events/S.md#ev-shinytooltip) | unknown |  |
| [ShowFraudReminder](../events/S.md#ev-showfraudreminder) | client-internal |  |
| [ShowGachaUI](../events/S.md#ev-showgachaui) | client-internal |  |
| [ShowPurchaseReminder](../events/S.md#ev-showpurchasereminder) | client-internal |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [TickClaimCount](../events/T.md#ev-tickclaimcount) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetDisplaySize](../libraries/Apollo.md#fn-getdisplaysize) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 14 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [FortunesLib](../libraries/FortunesLib.md) | [GetFortunesLootList](../libraries/FortunesLib.md#fn-getfortuneslootlist) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 18 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 5 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 24 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (5), `GenerateTooltip` (1), `ButtonCheck` (1)
