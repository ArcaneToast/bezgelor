# PreGame/Microstore

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Front-end store used from character select (NCoin and Omnibit offers, top-up, needs-funds dialogs).

*Files:* `AddFunds.lua`, `AddFunds.xml`, `MicroStore.lua`, `MicroStore.xml`, `toc.xml` · 849 lines of Lua

## Server-driven state it needs

- StoreCatalogReady and AccountCurrencyChanged; StorefrontLib.GetOfferGroupInfo, GetOfferInfo, GetVirtualCurrencyPackages, GetBalance
- OpenStoreLinkSingle(nOfferGroupId, nVariant)

## Notable logic

- Purchases call StorefrontLib.PurchaseOffer and PurchaseVirtualCurrencyPackage; Steam builds redirect with RedirectToSteamNCoinPurchase

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [CloseDialog](../events/C.md#ev-closedialog) | addon (Lua generic event) |  |
| [CloseNeedsFunds](../events/C.md#ev-closeneedsfunds) | addon (Lua generic event) |  |
| [CloseStore](../events/C.md#ev-closestore) | addon (Lua generic event) |  |
| [HideFullDialog](../events/H.md#ev-hidefulldialog) | addon (Lua generic event) |  |
| [OpenStoreLinkSingle](../events/O.md#ev-openstorelinksingle) | client-internal |  |
| [RequestFullDialogPrompt](../events/R.md#ev-requestfulldialogprompt) | addon (Lua generic event) |  |
| [RequestFullDialogSpinner](../events/R.md#ev-requestfulldialogspinner) | addon (Lua generic event) |  |
| [RequestTopupDialog](../events/R.md#ev-requesttopupdialog) | addon (Lua generic event) |  |
| [ShowDialog](../events/S.md#ev-showdialog) | addon (Lua generic event) |  |
| [ShowNeedsFunds](../events/S.md#ev-showneedsfunds) | addon (Lua generic event) |  |
| [StoreCatalogReady](../events/S.md#ev-storecatalogready) | traced (direct) | ServerStoreFinalise |

## Events it fires (Event_FireGenericEvent)

[CloseDialog](../events/C.md#ev-closedialog), [CloseNeedsFunds](../events/C.md#ev-closeneedsfunds), [HideFullDialog](../events/H.md#ev-hidefulldialog), [RequestContinueOffer](../events/R.md#ev-requestcontinueoffer), [RequestFullDialogPrompt](../events/R.md#ev-requestfulldialogprompt), [RequestFullDialogSpinner](../events/R.md#ev-requestfulldialogspinner), [RequestTopupDialog](../events/R.md#ev-requesttopupdialog), [ShowDialog](../events/S.md#ev-showdialog), [ShowNeedsFunds](../events/S.md#ev-showneedsfunds)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAlternativeCurrency](../libraries/AccountItemLib.md#fn-getalternativecurrency) | 3 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetExternalCurrency](../libraries/AccountItemLib.md#fn-getexternalcurrency) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumCurrency](../libraries/AccountItemLib.md#fn-getpremiumcurrency) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 41 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 12 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 3 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [CashWindow](../libraries/CashWindow.md) | [GetDisplayWidth](../libraries/CashWindow.md#m-getdisplaywidth) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetToolEquipped](../libraries/CostumeWindow.md#m-settoolequipped) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemFamily](../libraries/Item.md#fn-getitemfamily) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 3 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 3 |  |
| [Money](../libraries/Money.md) | [GetDenomInfo](../libraries/Money.md#m-getdenominfo) | 3 |  |
| [Money](../libraries/Money.md) | [SetAccountCurrencyType](../libraries/Money.md#m-setaccountcurrencytype) | 6 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 6 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [Event_FireGenericEvent](../libraries/PreGameLib.md#fn-event-firegenericevent) | 12 |  |
| [PreGameLib](../libraries/PreGameLib.md) | [String_GetWeaselString](../libraries/PreGameLib.md#fn-string-getweaselstring) | 16 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetBalance](../libraries/StorefrontLib.md#fn-getbalance) | 6 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetIsPTR](../libraries/StorefrontLib.md#fn-getisptr) | 4 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetMannequins](../libraries/StorefrontLib.md#fn-getmannequins) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetOfferGroupInfo](../libraries/StorefrontLib.md#fn-getoffergroupinfo) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetOfferInfo](../libraries/StorefrontLib.md#fn-getofferinfo) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetProtobucksOffers](../libraries/StorefrontLib.md#fn-getprotobucksoffers) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [GetVirtualCurrencyPackages](../libraries/StorefrontLib.md#fn-getvirtualcurrencypackages) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsSteam](../libraries/StorefrontLib.md#fn-issteam) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [PurchaseOffer](../libraries/StorefrontLib.md#fn-purchaseoffer) | 1 | ClientStorefrontPurchaseCharacter |
| [StorefrontLib](../libraries/StorefrontLib.md) | [PurchaseVirtualCurrencyPackage](../libraries/StorefrontLib.md#fn-purchasevirtualcurrencypackage) | 1 | Msg_0x82C |
| [StorefrontLib](../libraries/StorefrontLib.md) | [RedirectToAccountSettings](../libraries/StorefrontLib.md#fn-redirecttoaccountsettings) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [RedirectToSteamNCoinPurchase](../libraries/StorefrontLib.md#fn-redirecttosteamncoinpurchase) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 3 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 7 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 65 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 5 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 8 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 7 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 7 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 15 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 6 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 41 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 2 |  |

## Window events used in its forms

`ButtonSignal` (10), `ButtonCheck` (3)
