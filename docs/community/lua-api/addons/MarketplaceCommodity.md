# MarketplaceCommodity

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Commodities exchange: Buy Now / Buy Order / Sell Now / Sell Order tabs for stackable commodity items with live top-of-book prices.

*Files:* `MarketplaceCommodity.lua`, `MarketplaceCommodity.xml`, `toc.xml` · 1297 lines of Lua

## Server-driven state it needs

- ToggleMarketplaceWindow / MarketplaceWindowClose
- CommodityInfoResults(nItemId, tStats, tOrders) per item (tStats.nSellOrderCount, arBuyOrderPrices/arSellOrderPrices top 1/10/50 with monPrice and nCount)
- OwnedCommodityOrders, PostCommodityOrderResult(eResult, order, nActualCost), CommodityAuctionRemoved
- Static category tree (GetCommodityFamilies/Categories/Types), SearchCommodityItems, player inventory + supply satchel, CommodityAccess/CommodityOrders reward properties

## Notable logic

- Refuses to open without the EconomyParticipation entitlement (guest accounts).
- On open: RequestOwnedCommodityOrders -> ClientRequestOwnedCommodityOrders (traced) to count used order slots.
- Every listed item calls MarketplaceLib.RequestCommodityInfo(itemId) -> ClientRequestCommodityInfo (traced); list rows are created hidden and only shown when the matching CommodityInfoResults arrives.
- Sell tabs list non-soulbound commodity items from inventory and supply satchel; buy tabs use local SearchCommodityItems with rarity/level filters (levels 1-300).
- Submit enabled only if price > 0, 1 <= qty <= MarketplaceLib.kMaxCommodityOrder, available > 0, can afford (price*qty + max(price*qty*kfCommodityBuyOrderTaxMultiplier, knCommodityBuyOrderTaxMinimum)), CommodityAccess != 0 and CommodityOrder:CanPost().
- Order built client-side with CommodityOrder.newBuyOrder/newSellOrder, SetCount, SetPrices, SetForceImmediate(Buy Now/Sell Now) and posted via ActionConfirmButton MarketplaceCommoditiesSubmit.
- PostCommodityOrderResult shows a 4s notification mapped from MarketplaceLib.AuctionPostResult (CannotFillOrder has Buy-Now/Sell-Now specific text), re-requests CommodityInfo for the item and bumps the slot count if IsPosted().
- Sell order confirm tooltip shows the kCommodityAuctionRake cut and kCommodityOrderListTimeDays duration.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [CommodityAuctionRemoved](../events/C.md#ev-commodityauctionremoved) | inferred from naming | ServerCommodityAuctionRemoved |
| [CommodityInfoResults](../events/C.md#ev-commodityinforesults) | traced (direct) | ServerCommodityInfoResults |
| [MarketplaceWindowClose](../events/M.md#ev-marketplacewindowclose) | client (NPC interaction) | NPC interaction: CommodityMarketplace close |
| [OwnedCommodityOrders](../events/O.md#ev-ownedcommodityorders) | traced (direct) | ServerOwnedCommodityOrders |
| [PostCommodityOrderResult](../events/P.md#ev-postcommodityorderresult) | traced (direct) | ServerCommodityOrderResult |
| [PremiumSystemUpdate](../events/P.md#ev-premiumsystemupdate) | unknown |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [ToggleMarketplaceWindow](../events/T.md#ev-togglemarketplacewindow) | client (NPC interaction) | NPC interaction: CommodityMarketplace open |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ContextMenuItem](../events/G.md#ev-genericevent-contextmenuitem), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [InterfaceMenu_ToggleMarketplaceListings](../events/I.md#ev-interfacemenu-togglemarketplacelistings), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetMaxEntitlementCount](../libraries/AccountItemLib.md#fn-getmaxentitlementcount) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPlayerRewardProperty](../libraries/AccountItemLib.md#fn-getplayerrewardproperty) | 3 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTier](../libraries/AccountItemLib.md#fn-getpremiumtier) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTierMax](../libraries/AccountItemLib.md#fn-getpremiumtiermax) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetStaticRewardPropertyForTier](../libraries/AccountItemLib.md#fn-getstaticrewardpropertyfortier) | 4 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 59 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [StringToLower](../libraries/Apollo.md#fn-stringtolower) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 43 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 4 |  |
| [CashWindow](../libraries/CashWindow.md) | [GetAMLDocForAmount](../libraries/CashWindow.md#m-getamldocforamount) | 2 |  |
| [CommodityOrder](../libraries/CommodityOrder.md) | [SetCount](../libraries/CommodityOrder.md#m-setcount) | 2 |  |
| [CommodityOrder](../libraries/CommodityOrder.md) | [SetForceImmediate](../libraries/CommodityOrder.md#m-setforceimmediate) | 2 |  |
| [CommodityOrder](../libraries/CommodityOrder.md) | [SetPrices](../libraries/CommodityOrder.md#m-setprices) | 2 |  |
| [CommodityOrder](../libraries/CommodityOrder.md) | [newBuyOrder](../libraries/CommodityOrder.md#fn-newbuyorder) | 2 |  |
| [CommodityOrder](../libraries/CommodityOrder.md) | [newSellOrder](../libraries/CommodityOrder.md#fn-newsellorder) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelCommodities](../libraries/Global.md#fn-event-cancelcommodities) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 5 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 11 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 3 |  |
| [Item](../libraries/Item.md) | [GetBackpackCount](../libraries/Item.md#fn-getbackpackcount) | 1 |  |
| [Item](../libraries/Item.md) | [GetDataFromId](../libraries/Item.md#fn-getdatafromid) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemCategory](../libraries/Item.md#fn-getitemcategory) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemCategoryName](../libraries/Item.md#fn-getitemcategoryname) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemFamily](../libraries/Item.md#fn-getitemfamily) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 7 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemType](../libraries/Item.md#fn-getitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetPowerLevel](../libraries/Item.md#fn-getpowerlevel) | 1 |  |
| [Item](../libraries/Item.md) | [GetSellPrice](../libraries/Item.md#fn-getsellprice) | 2 |  |
| [Item](../libraries/Item.md) | [IsCommodity](../libraries/Item.md#fn-iscommodity) | 1 |  |
| [Item](../libraries/Item.md) | [IsSoulbound](../libraries/Item.md#fn-issoulbound) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetCommodityCategories](../libraries/MarketplaceLib.md#fn-getcommoditycategories) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetCommodityFamilies](../libraries/MarketplaceLib.md#fn-getcommodityfamilies) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetCommodityTypes](../libraries/MarketplaceLib.md#fn-getcommoditytypes) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetMaxCommodityOrders](../libraries/MarketplaceLib.md#fn-getmaxcommodityorders) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [RequestCommodityInfo](../libraries/MarketplaceLib.md#fn-requestcommodityinfo) | 3 | ClientRequestCommodityInfo |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [RequestOwnedCommodityOrders](../libraries/MarketplaceLib.md#fn-requestownedcommodityorders) | 4 | ClientRequestOwnedCommodityOrders |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [SearchCommodityItems](../libraries/MarketplaceLib.md#fn-searchcommodityitems) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSignatureTooltipForm](../libraries/Tooltip.md#fn-getsignaturetooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetInventoryItems](../libraries/Unit.md#m-getinventoryitems) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetSupplySatchelItems](../libraries/Unit.md#m-getsupplysatchelitems) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 5 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 19 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 223 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 6 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 31 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 7 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 3 |  |
| [Window](../libraries/Window.md) | [GetRadioSelButton](../libraries/Window.md#m-getradioselbutton) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 18 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 12 |  |
| [Window](../libraries/Window.md) | [LoadTooltipForm](../libraries/Window.md#m-loadtooltipform) | 3 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 25 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 3 |  |
| [Window](../libraries/Window.md) | [SetGlobalRadioSel](../libraries/Window.md#m-setglobalradiosel) | 1 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 2 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 4 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 42 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 3 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 28 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (18), `ButtonCheck` (7), `ButtonUncheck` (7), `GenerateTooltip` (7), `EditBoxChanged` (5), `WindowLostFocus` (3), `EditBoxReturn` (3), `WindowClosed` (3), `MouseButtonUp` (3), `MouseButtonDown` (2), `AmountChanged` (2)
