# ItemAuction

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `auct`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 14 | 0 | 1 | 27 | 2 |

## Functions

[is](#fn-is)

## Methods

[GetItem](#m-getitem) · [GetCount](#m-getcount) · [GetMinBid](#m-getminbid) · [GetBuyoutPrice](#m-getbuyoutprice) · [GetCurrentBid](#m-getcurrentbid) · [GetExpirationTime](#m-getexpirationtime) · [IsOwned](#m-isowned) · [Bid](#m-bid) · [Buyout](#m-buyout) · [Cancel](#m-cancel) · [GetTimeRemainingEnum](#m-gettimeremainingenum) · [IsTopBidder](#m-istopbidder) · [__eq](#m-eq) · [__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with ItemAuction by name or because one of its functions fires them in the client binary.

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

<a id="fn-is"></a>
### is

`ItemAuction.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceListings](../addons/MarketplaceListings.md) (1).

## Method reference

<a id="m-getitem"></a>
### GetItem

`ItemAuction:GetItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcount"></a>
### GetCount

`ItemAuction:GetCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getminbid"></a>
### GetMinBid

`ItemAuction:GetMinBid()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 2 addons: [MarketplaceAuction](../addons/MarketplaceAuction.md) (4), [MarketplaceListings](../addons/MarketplaceListings.md) (1).

<a id="m-getbuyoutprice"></a>
### GetBuyoutPrice

`ItemAuction:GetBuyoutPrice()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 2 addons: [MarketplaceAuction](../addons/MarketplaceAuction.md) (3), [MarketplaceListings](../addons/MarketplaceListings.md) (1).

<a id="m-getcurrentbid"></a>
### GetCurrentBid

`ItemAuction:GetCurrentBid()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 2 addons: [MarketplaceAuction](../addons/MarketplaceAuction.md) (5), [MarketplaceListings](../addons/MarketplaceListings.md) (1).

<a id="m-getexpirationtime"></a>
### GetExpirationTime

`ItemAuction:GetExpirationTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isowned"></a>
### IsOwned

`ItemAuction:IsOwned()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 2 addons: [MarketplaceAuction](../addons/MarketplaceAuction.md) (5), [MarketplaceListings](../addons/MarketplaceListings.md) (3).

<a id="m-bid"></a>
### Bid

`ItemAuction:Bid()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-buyout"></a>
### Buyout

`ItemAuction:Buyout()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-cancel"></a>
### Cancel

`ItemAuction:Cancel()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientAuctionCancel` (0x094).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettimeremainingenum"></a>
### GetTimeRemainingEnum

`ItemAuction:GetTimeRemainingEnum()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="m-istopbidder"></a>
### IsTopBidder

`ItemAuction:IsTopBidder()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (2).

<a id="m-eq"></a>
### __eq

`ItemAuction:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`ItemAuction:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Enumerations

- **ItemAuction.CodeEnumAuctionRemaining**: `Expiring`, `LessThanHour`, `Short`, `Long`, `Very_Long`
