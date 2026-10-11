# MarketplaceListings

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

My Listings window aggregating the player's item auctions/bids, commodity buy/sell orders and CREDD orders, with cancel buttons.

*Files:* `MarketplaceListings.lua`, `MarketplaceListings.xml`, `toc.xml` · 766 lines of Lua

## Server-driven state it needs

- OwnedItemAuctions, OwnedCommodityOrders, CREDDExchangeInfoResults
- Incremental events: CommodityAuctionRemoved, CommodityAuctionFilledPartial, PostCommodityOrderResult, ItemAuctionWon/Outbid/Expired, ItemCancelResult, ItemAuctionBidPosted, PostItemAuctionResult, ItemAuctionBidResult
- Order/auction expiration times (GetExpirationTime) and reward-property slot limits

## Notable logic

- At addon load it already calls RequestOwnedCommodityOrders, RequestOwnedItemAuctions and RequestExchangeInfo (for the interface-menu alert count), so these requests arrive right after login.
- Opening shows WaitScreen and re-requests all three; the screen hides when any of the three replies is drawn.
- Auction cancel: ItemAuction:Cancel() -> ClientAuctionCancel (traced); commodity cancel: CommodityOrder:Cancel() -> ClientCommodityOrderCancel (traced), only if IsPosted().
- CREDD cancel: CREDDExchangeLib.CancelOrder(order) -> ClientCreddExchangeOrderCancel (traced), then re-requests everything.
- ItemCancelResult with AuctionPostResult.AlreadyHasBid prints MarketplaceListings_CantCancelHasBid; only Ok removes the row.
- Partial fills and new posts are merged into the cached list (compared by object equality) and redrawn; if no cache exists it re-requests.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [CREDDExchangeInfoResults](../events/C.md#ev-creddexchangeinforesults) | traced (direct) | ServerCreddExchangeInfo |
| [CommodityAuctionFilledPartial](../events/C.md#ev-commodityauctionfilledpartial) | traced (direct) | ServerCommodityAuctionFilledPartial |
| [CommodityAuctionRemoved](../events/C.md#ev-commodityauctionremoved) | inferred from naming | ServerCommodityAuctionRemoved |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [InterfaceMenu_ToggleMarketplaceListings](../events/I.md#ev-interfacemenu-togglemarketplacelistings) | addon (Lua generic event) |  |
| [ItemAuctionBidPosted](../events/I.md#ev-itemauctionbidposted) | traced (direct) | ServerAuctionBidPosted |
| [ItemAuctionBidResult](../events/I.md#ev-itemauctionbidresult) | traced (direct) | ServerAuctionBidResult |
| [ItemAuctionExpired](../events/I.md#ev-itemauctionexpired) | traced (direct) | ServerAuctionExpired |
| [ItemAuctionOutbid](../events/I.md#ev-itemauctionoutbid) | traced (direct) | ServerAuctionOutbid |
| [ItemAuctionWon](../events/I.md#ev-itemauctionwon) | traced (direct) | ServerAuctionWon |
| [ItemCancelResult](../events/I.md#ev-itemcancelresult) | traced (direct) | ServerAuctionCancelResult |
| [OwnedCommodityOrders](../events/O.md#ev-ownedcommodityorders) | traced (direct) | ServerOwnedCommodityOrders |
| [OwnedItemAuctions](../events/O.md#ev-owneditemauctions) | traced (direct) | ServerOwnedItemAuctions |
| [PostCommodityOrderResult](../events/P.md#ev-postcommodityorderresult) | traced (direct) | ServerCommodityOrderResult |
| [PostItemAuctionResult](../events/P.md#ev-postitemauctionresult) | traced (direct) | ServerAuctionPostResult |
| [PremiumSystemUpdate](../events/P.md#ev-premiumsystemupdate) | unknown |  |
| [ToggleListingsFromAuctionHouse](../events/T.md#ev-togglelistingsfromauctionhouse) | addon (Lua generic event) |  |
| [ToggleListingsFromCREDD](../events/T.md#ev-togglelistingsfromcredd) | addon (Lua generic event) |  |
| [ToggleListingsFromCommodities](../events/T.md#ev-togglelistingsfromcommodities) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage), [InterfaceMenuList_AlertAddOn](../events/I.md#ev-interfacemenulist-alertaddon), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPlayerRewardProperty](../libraries/AccountItemLib.md#fn-getplayerrewardproperty) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetStaticRewardPropertyForTier](../libraries/AccountItemLib.md#fn-getstaticrewardpropertyfortier) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 29 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 21 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 3 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 7 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 8 |  |
| [CREDDExchangeLib](../libraries/CREDDExchangeLib.md) | [CancelOrder](../libraries/CREDDExchangeLib.md#fn-cancelorder) | 1 | ClientCreddExchangeOrderCancel |
| [CREDDExchangeLib](../libraries/CREDDExchangeLib.md) | [RequestExchangeInfo](../libraries/CREDDExchangeLib.md#fn-requestexchangeinfo) | 1 | ClientCreddExchangeInfoRequest |
| [CommodityOrder](../libraries/CommodityOrder.md) | [GetPricePerUnit](../libraries/CommodityOrder.md#m-getpriceperunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 6 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 6 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 2 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [GetBuyoutPrice](../libraries/ItemAuction.md#m-getbuyoutprice) | 1 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [GetCurrentBid](../libraries/ItemAuction.md#m-getcurrentbid) | 1 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [GetMinBid](../libraries/ItemAuction.md#m-getminbid) | 1 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [IsOwned](../libraries/ItemAuction.md#m-isowned) | 3 |  |
| [ItemAuction](../libraries/ItemAuction.md) | [is](../libraries/ItemAuction.md#fn-is) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 2 |  |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [RequestOwnedCommodityOrders](../libraries/MarketplaceLib.md#fn-requestownedcommodityorders) | 1 | ClientRequestOwnedCommodityOrders |
| [MarketplaceLib](../libraries/MarketplaceLib.md) | [RequestOwnedItemAuctions](../libraries/MarketplaceLib.md#fn-requestowneditemauctions) | 1 | ClientRequestOwnedItemAuctions |
| [Time](../libraries/Time.md) | [SecondsElapsed](../libraries/Time.md#fn-secondselapsed) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 4 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 4 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 99 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 6 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 4 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 7 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 16 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 7 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 14 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetTextRaw](../libraries/Window.md#m-settextraw) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 44 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (9), `ButtonCheck` (4), `WindowClosed` (1), `ButtonUncheck` (1)
