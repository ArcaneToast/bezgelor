# MarketplaceLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 33 | 0 | 0 | 4 | 32 | 3 |

## Functions

[GetCommodityFamilies](#fn-getcommodityfamilies) · [GetCommodityCategories](#fn-getcommoditycategories) · [GetCommodityTypes](#fn-getcommoditytypes) · [GetCommodityItems](#fn-getcommodityitems) · [SearchCommodityItems](#fn-searchcommodityitems) · [RequestCommodityInfo](#fn-requestcommodityinfo) · [RequestOwnedCommodityOrders](#fn-requestownedcommodityorders) · [GetAuctionableFamilies](#fn-getauctionablefamilies) · [GetAuctionableCategories](#fn-getauctionablecategories) · [GetAuctionableTypes](#fn-getauctionabletypes) · [GetAuctionableItems](#fn-getauctionableitems) · [SearchAuctionableItems](#fn-searchauctionableitems) · [RequestItemAuctionsByFamily](#fn-requestitemauctionsbyfamily) · [RequestItemAuctionsByCategory](#fn-requestitemauctionsbycategory) · [RequestItemAuctionsByType](#fn-requestitemauctionsbytype) · [RequestItemAuctionsByItems](#fn-requestitemauctionsbyitems) · [RequestOwnedItemAuctions](#fn-requestowneditemauctions) · [PostItemAuction](#fn-postitemauction) · [GetItemAuctionCost](#fn-getitemauctioncost) · [GetItemProperties](#fn-getitemproperties) · [kCommodityOrderListTimeDays](#fn-kcommodityorderlisttimedays) · [GetBaseAuctions](#fn-getbaseauctions) · [GetMaxAuctions](#fn-getmaxauctions) · [GetSignatureAuctionsLimit](#fn-getsignatureauctionslimit) · [GetAuctionsLimit](#fn-getauctionslimit) · [GetBaseBids](#fn-getbasebids) · [GetMaxBids](#fn-getmaxbids) · [GetSignatureBidsLimit](#fn-getsignaturebidslimit) · [GetBidsLimit](#fn-getbidslimit) · [GetBaseCommodityOrders](#fn-getbasecommodityorders) · [GetMaxCommodityOrders](#fn-getmaxcommodityorders) · [GetSignatureCommodityLimit](#fn-getsignaturecommoditylimit) · [GetCommodityLimit](#fn-getcommoditylimit)

## Related global events

The client documents most events in a single global namespace. These are associated with MarketplaceLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AccountCREDDRedeemed](../events/A.md#ev-accountcreddredeemed) |  | unknown |  |
| [AuctionWindowClose](../events/A.md#ev-auctionwindowclose) | Fires whent he player moves out of range of an Auctioneer NPC. | client (NPC interaction) | NPC interaction ItemAuctionhouse close |
| [CREDDExchangeInfoResults](../events/C.md#ev-creddexchangeinforesults) | Returns results for the CREDDExchangeLib.RequestExchangeInfo() call from the server. | traced (direct) | ServerCreddExchangeInfo |
| [CREDDExchangeOperationResults](../events/C.md#ev-creddexchangeoperationresults) |  | unknown |  |
| [CREDDExchangeOrderSubmitted](../events/C.md#ev-creddexchangeordersubmitted) |  | unknown |  |
| [CREDDExchangeWindowClose](../events/C.md#ev-creddexchangewindowclose) | Fires when the player changes their interaction target from a CREDD Exchange to another NPC, when a player moves far enough away from a CRE… | client (NPC interaction) | NPC interaction CREDDExchange close |
| [CREDDOperationHistoryResults](../events/C.md#ev-creddoperationhistoryresults) | Returns the results of the CREDDExchangeLib.GetCREDDHistory() call. | inferred from naming | (inferred) ServerCreddOperationHistory |
| [CREDDRedeemResult](../events/C.md#ev-creddredeemresult) |  | traced (direct) | ServerCreddRedeemResult |
| [CommodityAuctionFilledPartial](../events/C.md#ev-commodityauctionfilledpartial) | Fires whenever a buy or sell order on the Commodities Exchange is partially filled by another player. | traced (direct) | ServerCommodityAuctionFilledPartial |
| [CommodityAuctionRemoved](../events/C.md#ev-commodityauctionremoved) | Fires whenever a buy or sell order is removed from the Commodities Exchange. | inferred from naming | (inferred) ServerCommodityAuctionRemoved |
| [CommodityAuctionsDisabled](../events/C.md#ev-commodityauctionsdisabled) | Fired when the Commodity Exchange gets disabled or enabled. | traced (indirect) | ServerMarketplaceStatus |
| [CommodityInfoResults](../events/C.md#ev-commodityinforesults) | Fires for each item returned by MarketplaceLib.RequestCommodityInfo(). It contains information on all of the buy and sell orders out for th… | traced (direct) | ServerCommodityInfoResults |
| [InterfaceMenu_ToggleMarketplaceListings](../events/I.md#ev-interfacemenu-togglemarketplacelistings) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ItemAuctionBidPosted](../events/I.md#ev-itemauctionbidposted) | Fires whenever someone places a bid on an item that the player has posted on the Auction House. This does not apply for items where the per… | traced (direct) | ServerAuctionBidPosted |
| [ItemAuctionBidResult](../events/I.md#ev-itemauctionbidresult) | Fires whenever the player places a bid or selects the "Buy Now" option for an item on the auction house. | traced (direct) | ServerAuctionBidResult |
| [ItemAuctionBuyOrderSubmitted](../events/I.md#ev-itemauctionbuyordersubmitted) |  | unknown |  |
| [ItemAuctionExpired](../events/I.md#ev-itemauctionexpired) | Fires whenever an auction's listing expires. | traced (direct) | ServerAuctionExpired |
| [ItemAuctionOutbid](../events/I.md#ev-itemauctionoutbid) | Fires whenever someone else places a higher bid or buys an auction that the player had bid on. | traced (direct) | ServerAuctionOutbid |
| [ItemAuctionSearchResults](../events/I.md#ev-itemauctionsearchresults) | Returns results from the the MarketplaceLib.SearchAuctionableItems() function. | traced (direct) | ServerAuctionSearchResults |
| [ItemAuctionSellOrderSubmitted](../events/I.md#ev-itemauctionsellordersubmitted) |  | unknown |  |
| [ItemAuctionWon](../events/I.md#ev-itemauctionwon) | Fires whenever the player wins an auction. | traced (direct) | ServerAuctionWon |
| [ItemAuctionsDisabled](../events/I.md#ev-itemauctionsdisabled) | Fires if the Auction House is disabled or re-enabled by the server. | traced (direct) | ServerMarketplaceStatus |
| [MarketplaceCommoditiesSubmitted](../events/M.md#ev-marketplacecommoditiessubmitted) |  | unknown |  |
| [MarketplaceWindowClose](../events/M.md#ev-marketplacewindowclose) | Fires whenever the player is interacting with the Commodities Exchange NPC, then interacts with another NPC or moves too far from the Commo… | client (NPC interaction) | NPC interaction CommodityMarketplace close |
| [OwnedCommodityOrders](../events/O.md#ev-ownedcommodityorders) | Fires in response to MarketplaceLib.RequestOwnedCommodityOrders(). | traced (direct) | ServerOwnedCommodityOrders |
| [OwnedItemAuctions](../events/O.md#ev-owneditemauctions) | Fires in response to the MarketplaceLib.RequestOwnedItemAuctions() function. | traced (direct) | ServerOwnedItemAuctions |
| [PostCommodityOrderResult](../events/P.md#ev-postcommodityorderresult) | Fires whenever the player attempts to post a buy or sell order on the commodities exchange. Informs the player if the order was successfull… | traced (direct) | ServerCommodityOrderResult |
| [PostItemAuctionResult](../events/P.md#ev-postitemauctionresult) | Fires when the player attempts to post an auction on the Auction House. | traced (direct) | ServerAuctionPostResult |
| [ToggleAuctionList](../events/T.md#ev-toggleauctionlist) | Fires whenever the player presses the keybinding tied to the Marketplace Listings. This event is only fired for the player who presses the… | client-internal |  |
| [ToggleAuctionWindow](../events/T.md#ev-toggleauctionwindow) | Fires when the player interacts with an auctioneer NPC. This is only fired for the player who pressed the keybinding. | client (NPC interaction) | NPC interaction ItemAuctionhouse open |
| [ToggleCREDDExchangeWindow](../events/T.md#ev-togglecreddexchangewindow) | Fires when the player interacts with a CREDD Exchange NPC. | client (NPC interaction) | NPC interaction CREDDExchange open |
| [ToggleListingsFromAuctionHouse](../events/T.md#ev-togglelistingsfromauctionhouse) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ToggleListingsFromCREDD](../events/T.md#ev-togglelistingsfromcredd) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ToggleMarketplaceWindow](../events/T.md#ev-togglemarketplacewindow) | Fires whenever the player interacts with a Commodities Marketplace NPC. This is only handled by the player who triggered the event. | client (NPC interaction) | NPC interaction CommodityMarketplace open |

## Function reference

<a id="fn-getcommodityfamilies"></a>
### GetCommodityFamilies

`MarketplaceLib.GetCommodityFamilies()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="fn-getcommoditycategories"></a>
### GetCommodityCategories

`MarketplaceLib.GetCommodityCategories()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="fn-getcommoditytypes"></a>
### GetCommodityTypes

`MarketplaceLib.GetCommodityTypes()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="fn-getcommodityitems"></a>
### GetCommodityItems

`MarketplaceLib.GetCommodityItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-searchcommodityitems"></a>
### SearchCommodityItems

`MarketplaceLib.SearchCommodityItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="fn-requestcommodityinfo"></a>
### RequestCommodityInfo

`MarketplaceLib.RequestCommodityInfo()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientRequestCommodityInfo` (0x3E6).

*Used by shipped addons:* 3 call sites in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (3).

<a id="fn-requestownedcommodityorders"></a>
### RequestOwnedCommodityOrders

`MarketplaceLib.RequestOwnedCommodityOrders()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientRequestOwnedCommodityOrders` (0x3EC).

*Used by shipped addons:* 5 call sites in 2 addons: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (4), [MarketplaceListings](../addons/MarketplaceListings.md) (1).

<a id="fn-getauctionablefamilies"></a>
### GetAuctionableFamilies

`MarketplaceLib.GetAuctionableFamilies()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-getauctionablecategories"></a>
### GetAuctionableCategories

`MarketplaceLib.GetAuctionableCategories()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (2).

<a id="fn-getauctionabletypes"></a>
### GetAuctionableTypes

`MarketplaceLib.GetAuctionableTypes()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (2).

<a id="fn-getauctionableitems"></a>
### GetAuctionableItems

`MarketplaceLib.GetAuctionableItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-searchauctionableitems"></a>
### SearchAuctionableItems

`MarketplaceLib.SearchAuctionableItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-requestitemauctionsbyfamily"></a>
### RequestItemAuctionsByFamily

`MarketplaceLib.RequestItemAuctionsByFamily()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-requestitemauctionsbycategory"></a>
### RequestItemAuctionsByCategory

`MarketplaceLib.RequestItemAuctionsByCategory()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-requestitemauctionsbytype"></a>
### RequestItemAuctionsByType

`MarketplaceLib.RequestItemAuctionsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-requestitemauctionsbyitems"></a>
### RequestItemAuctionsByItems

`MarketplaceLib.RequestItemAuctionsByItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (3).

<a id="fn-requestowneditemauctions"></a>
### RequestOwnedItemAuctions

`MarketplaceLib.RequestOwnedItemAuctions()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientRequestOwnedItemAuctions` (0x3ED).

*Used by shipped addons:* 3 call sites in 2 addons: [MarketplaceAuction](../addons/MarketplaceAuction.md) (2), [MarketplaceListings](../addons/MarketplaceListings.md) (1).

<a id="fn-postitemauction"></a>
### PostItemAuction

`MarketplaceLib.PostItemAuction()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getitemauctioncost"></a>
### GetItemAuctionCost

`MarketplaceLib.GetItemAuctionCost()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-getitemproperties"></a>
### GetItemProperties

`MarketplaceLib.GetItemProperties()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-kcommodityorderlisttimedays"></a>
### kCommodityOrderListTimeDays

`MarketplaceLib.kCommodityOrderListTimeDays()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbaseauctions"></a>
### GetBaseAuctions

`MarketplaceLib.GetBaseAuctions()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxauctions"></a>
### GetMaxAuctions

`MarketplaceLib.GetMaxAuctions()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-getsignatureauctionslimit"></a>
### GetSignatureAuctionsLimit

`MarketplaceLib.GetSignatureAuctionsLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getauctionslimit"></a>
### GetAuctionsLimit

`MarketplaceLib.GetAuctionsLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbasebids"></a>
### GetBaseBids

`MarketplaceLib.GetBaseBids()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxbids"></a>
### GetMaxBids

`MarketplaceLib.GetMaxBids()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="fn-getsignaturebidslimit"></a>
### GetSignatureBidsLimit

`MarketplaceLib.GetSignatureBidsLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbidslimit"></a>
### GetBidsLimit

`MarketplaceLib.GetBidsLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbasecommodityorders"></a>
### GetBaseCommodityOrders

`MarketplaceLib.GetBaseCommodityOrders()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxcommodityorders"></a>
### GetMaxCommodityOrders

`MarketplaceLib.GetMaxCommodityOrders()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="fn-getsignaturecommoditylimit"></a>
### GetSignatureCommodityLimit

`MarketplaceLib.GetSignatureCommodityLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcommoditylimit"></a>
### GetCommodityLimit

`MarketplaceLib.GetCommodityLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Enumerations

- **MarketplaceLib.AuctionEventType**: `Post`, `Bid`, `Fill`, `Expire`, `Cancel`
- **MarketplaceLib.AuctionPostResult**: `Ok`, `DbFailure`, `Item_BadId`, `NotReady`, `CannotFillOrder`, `TooManyOrders`, `OrderTooBig`, `NotFound`, `BidTooLow`, `OwnItem`, `BidTooHigh`, `AlreadyHasBid`, `NotEnoughToFillQuantity`, `NotEnoughCash`, `ItemAuctionDisabled`, `CommodityDisabled`, `TooManyBids`
- **MarketplaceLib.AuctionSort**: `MinBid`, `Buyout`, `TimeLeft`, `Property`
- **MarketplaceLib.ItemAuctionFilterData**: `ItemAuctionFilterPropertyMin`, `ItemAuctionFilterPropertyMax`, `ItemAuctionFilterLevel`, `ItemAuctionFilterQuality`, `ItemAuctionFilterGlyphSlot`, `ItemAuctionFilterBuyoutMax`, `ItemAuctionFilterEquippableBy`, `ItemAuctionFilterRuneSlot`

## Constants

`kMaxCommodityOrder`, `kAuctionSearchMaxIds`, `kAuctionSearchMaxFilters`, `kAuctionSearchPageSize`, `kAuctionSearchMaxResults`, `kItemAuctionRake`, `kCommodityAuctionRake`, `knCommodityBuyOrderTaxMinimum`, `kfCommodityBuyOrderTaxMultiplier`, `kItemAuctionListTimeDays`, `kCommodityOrderListTimeDays`
