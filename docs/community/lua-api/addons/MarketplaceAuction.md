# MarketplaceAuction

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Item auction house: category/search browsing with paging, sort and property filters; bid/buyout; posting new auctions.

*Files:* `MarketplaceAuction.lua`, `MarketplaceAuction.xml`, `toc.xml` · 1688 lines of Lua

## Server-driven state it needs

- ToggleAuctionWindow / AuctionWindowClose
- ItemAuctionSearchResults(nPage, nTotalResults, arAuctions) replies to RequestItemAuctionsBy{Items,Family,Category,Type}
- OwnedItemAuctions (counts against GetMaxAuctions/GetMaxBids), PostItemAuctionResult, ItemAuctionBidResult, ItemCancelResult, ItemAuctionWon/Outbid/Expired
- ItemAuction objects: GetItem, GetMinBid, GetCurrentBid, GetBuyoutPrice, IsOwned, IsTopBidder, expiration; MarketplaceLib.GetItemAuctionCost(item); AuctionAccess reward property

## Notable logic

- Interaction 0x4c ItemAuctionhouse: client fires ToggleAuctionWindow itself; on open calls MarketplaceLib.RequestOwnedItemAuctions -> ClientRequestOwnedItemAuctions (traced).
- Text search resolves item ids locally (SearchAuctionableItems, no server hit), capped at kAuctionSearchMaxIds; filters capped at kAuctionSearchMaxFilters; then RequestItemAuctionsByItems.
- Search shows WaitScreen until ItemAuctionSearchResults arrives; paging uses kAuctionSearchPageSize and the returned nTotalResults.
- Bid validity: bid >= max(minBid, currentBid), <= player cash, <= buyout; buyout-only when default bid >= buyout; no bid on own auction or when already top bidder; requires AuctionAccess reward property != 0.
- Bid/Buyout use ActionConfirmButton MarketplaceAuctionBuySubmit (aucCurr, bBuyout, monBid); Sell uses MarketplaceAuctionSellSubmit (item, monBid, monBuyout).
- Sell validation: item must be an instance and IsAuctionable, bid >= 1, bid <= buyout (if buyout > 0); default bid = vendor price; amount limit 9999 plat.
- Selecting a sell item requests RequestItemAuctionsByItems({itemId}, 0, AuctionSort.Buyout, reverse) to show similar listings in the sell panel.
- Results mapped from MarketplaceLib.AuctionPostResult; Bid Ok or NotFound re-runs the last search; every result/notification calls RequestOwnedItemAuctions.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [AuctionWindowClose](../events/A.md#ev-auctionwindowclose) | client (NPC interaction) | NPC interaction: ItemAuctionhouse close |
| [ItemAuctionBidResult](../events/I.md#ev-itemauctionbidresult) | traced (direct) | ServerAuctionBidResult |
| [ItemAuctionExpired](../events/I.md#ev-itemauctionexpired) | traced (direct) | ServerAuctionExpired |
| [ItemAuctionOutbid](../events/I.md#ev-itemauctionoutbid) | traced (direct) | ServerAuctionOutbid |
| [ItemAuctionSearchResults](../events/I.md#ev-itemauctionsearchresults) | traced (direct) | ServerAuctionSearchResults |
| [ItemAuctionWon](../events/I.md#ev-itemauctionwon) | traced (direct) | ServerAuctionWon |
| [ItemCancelResult](../events/I.md#ev-itemcancelresult) | traced (direct) | ServerAuctionCancelResult |
| [OwnedItemAuctions](../events/O.md#ev-owneditemauctions) | traced (direct) | ServerOwnedItemAuctions |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [PostItemAuctionResult](../events/P.md#ev-postitemauctionresult) | traced (direct) | ServerAuctionPostResult |
| [PremiumSystemUpdate](../events/P.md#ev-premiumsystemupdate) | unknown |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [ToggleAuctionWindow](../events/T.md#ev-toggleauctionwindow) | client (NPC interaction) | NPC interaction: ItemAuctionhouse open |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ContextMenuItem](../events/G.md#ev-genericevent-contextmenuitem), [GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage), [ToggleListingsFromAuctionHouse](../events/T.md#ev-togglelistingsfromauctionhouse), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetMaxEntitlementCount](../libraries/AccountItemLib.md#fn-getmaxentitlementcount) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPlayerRewardProperty](../libraries/AccountItemLib.md#fn-getplayerrewardproperty) | 4 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTier](../libraries/AccountItemLib.md#fn-getpremiumtier) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTierMax](../libraries/AccountItemLib.md#fn-getpremiumtiermax) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetStaticRewardPropertyForTier](../libraries/AccountItemLib.md#fn-getstaticrewardpropertyfortier) | 4 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 84 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 16 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 16 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 4 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 11 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 8 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 11 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 7 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetAmountLimit](../libraries/CashWindow.md#m-setamountlimit) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelAuctionhouse](../libraries/Global.md#fn-event-cancelauctionhouse) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 7 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 16 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 4 |  |
| [Item](../libraries/Item.md) | [GetSellPrice](../libraries/Item.md#fn-getsellprice) | 3 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 1 |  |
| [Item](../libraries/Item.md) | [IsAuctionable](../libraries/Item.md#fn-isauctionable) | 3 |  |
| [Item](../libraries/Item.md) | [isInstance](../libraries/Item.md#fn-isinstance) | 1 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [GetBuyoutPrice](../libraries/ItemAuction.md#m-getbuyoutprice) | 3 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [GetCurrentBid](../libraries/ItemAuction.md#m-getcurrentbid) | 5 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [GetMinBid](../libraries/ItemAuction.md#m-getminbid) | 4 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [GetTimeRemainingEnum](../libraries/ItemAuction.md#m-gettimeremainingenum) | 1 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [IsOwned](../libraries/ItemAuction.md#m-isowned) | 5 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [IsTopBidder](../libraries/ItemAuction.md#m-istopbidder) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetAuctionableCategories](../libraries/MarketplaceLib.md#fn-getauctionablecategories) | 2 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetAuctionableFamilies](../libraries/MarketplaceLib.md#fn-getauctionablefamilies) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetAuctionableTypes](../libraries/MarketplaceLib.md#fn-getauctionabletypes) | 2 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetItemAuctionCost](../libraries/MarketplaceLib.md#fn-getitemauctioncost) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetItemProperties](../libraries/MarketplaceLib.md#fn-getitemproperties) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetMaxAuctions](../libraries/MarketplaceLib.md#fn-getmaxauctions) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [GetMaxBids](../libraries/MarketplaceLib.md#fn-getmaxbids) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [RequestItemAuctionsByCategory](../libraries/MarketplaceLib.md#fn-requestitemauctionsbycategory) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [RequestItemAuctionsByFamily](../libraries/MarketplaceLib.md#fn-requestitemauctionsbyfamily) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [RequestItemAuctionsByItems](../libraries/MarketplaceLib.md#fn-requestitemauctionsbyitems) | 3 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [RequestItemAuctionsByType](../libraries/MarketplaceLib.md#fn-requestitemauctionsbytype) | 1 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [RequestOwnedItemAuctions](../libraries/MarketplaceLib.md#fn-requestowneditemauctions) | 2 | ClientRequestOwnedItemAuctions |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [SearchAuctionableItems](../libraries/MarketplaceLib.md#fn-searchauctionableitems) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 2 |  |
| [Time](../libraries/Time.md) | [SecondsElapsed](../libraries/Time.md#fn-secondselapsed) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSignatureTooltipForm](../libraries/Tooltip.md#fn-getsignaturetooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetAuctionableItems](../libraries/Unit.md#m-getauctionableitems) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 7 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 6 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 29 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 381 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 5 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 49 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 5 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 14 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 9 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 13 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 48 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 6 |  |
| [Window](../libraries/Window.md) | [SetGlobalRadioSel](../libraries/Window.md#m-setglobalradiosel) | 2 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 4 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 9 |  |
| [Window](../libraries/Window.md) | [SetStyleEx](../libraries/Window.md#m-setstyleex) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 47 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 16 |  |
| [Window](../libraries/Window.md) | [SetTextRaw](../libraries/Window.md#m-settextraw) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 10 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 50 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (28), `ButtonCheck` (16), `ButtonUncheck` (16), `GenerateTooltip` (11), `CashWindowAmountChanged` (4), `MouseButtonUp` (4), `MouseEnter` (4), `AmountChanged` (3), `EditBoxChanged` (3), `MouseExit` (3), `WindowLostFocus` (2), `WindowClosed` (2), `MouseButtonDown` (1), `ItemAuctionSellOrderSubmitted` (1)
