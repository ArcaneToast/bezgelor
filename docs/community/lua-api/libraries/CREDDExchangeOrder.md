# CREDDExchangeOrder

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `crd`

Individual orders on the CREDD Exchange.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 3 | 11 | 0 | 0 | 0 | 0 |

## Functions

[is](#fn-is) · [newBuyOrder](#fn-newbuyorder) · [newSellOrder](#fn-newsellorder)

## Methods

[GetPrice](#m-getprice) · [GetListTime](#m-getlisttime) · [GetExpirationTime](#m-getexpirationtime) · [IsBuy](#m-isbuy) · [SetPrice](#m-setprice) · [IsPosted](#m-isposted) · [CanPost](#m-canpost) · [Post](#m-post) · [Cancel](#m-cancel) · [__eq](#m-eq) · [__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with CREDDExchangeOrder by name or because one of its functions fires them in the client binary.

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

`CREDDExchangeOrder.is(oVariable) → Boolean`

Checks if the variable that was passed in is a CREDDExchangeOrder.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The variable that this function will check. |

**Returns** *Boolean* — Whether the variable that was passed in is a CREDDExchangeOrder or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-newbuyorder"></a>
### newBuyOrder

`CREDDExchangeOrder.newBuyOrder() → CREDDExchangeOrder`

Creates a new CREDDExchangeOrder that is a buy order.

**Returns** *CREDDExchangeOrder* — A new CREDD Exchange buy order.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-newsellorder"></a>
### newSellOrder

`CREDDExchangeOrder.newSellOrder() → CREDDExchangeOrder`

Creates a new CREDDExchangeOrder that is a sell order.

**Returns** *CREDDExchangeOrder* — A new sell order for the CREDD Exchange.

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getprice"></a>
### GetPrice

`CREDDExchangeOrder:GetPrice() → Money`

Gets the price that the order was set for.

**Returns** *Money* — The amount and type of money that the order is requesting or offering for a CREDD.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlisttime"></a>
### GetListTime

`CREDDExchangeOrder:GetListTime() → Time`

Gets the time that the order was posted.

**Returns** *Time* — A time object for when the order was posted.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getexpirationtime"></a>
### GetExpirationTime

`CREDDExchangeOrder:GetExpirationTime() → Time`

Gets the amount of time that the order will remain on the CREDD Exchange.

**Returns** *Time* — A Time object that states when the order will expire.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isbuy"></a>
### IsBuy

`CREDDExchangeOrder:IsBuy() → Boolean`

Determines if the order is a buy order.

**Returns** *Boolean* — Whether the order is a buy order or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setprice"></a>
### SetPrice

`CREDDExchangeOrder:SetPrice(monPrice) → Boolean`

Sets the price that the order asks for once it is posted on the CREDD Exchange.

| Parameter | Type | Description |
|---|---|---|
| `monPrice` | Money | The amount of money that the order will pay for / accept for CREDD. |

**Returns** *Boolean* — Whether the price was set successfully or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isposted"></a>
### IsPosted

`CREDDExchangeOrder:IsPosted() → Boolean`

Checks if the order is posted on the CREDD Exchange.

**Returns** *Boolean* — Whether the order is posted on the CREDD Exchange or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-canpost"></a>
### CanPost

`CREDDExchangeOrder:CanPost() → Boolean`

Validates that the order is set for a valid number ( > 0 ) of credits and is not currently posted on the CREDD Exchange.

**Returns** *Boolean* — Whether the order can be posted on the CREDD Exchange or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-post"></a>
### Post

`CREDDExchangeOrder:Post()`

Posts the order on the CREDD Exchange.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-cancel"></a>
### Cancel

`CREDDExchangeOrder:Cancel()`

Removes the order from the CREDD Exchange.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`CREDDExchangeOrder:__eq(crdCompare) → Boolean`

*Docs flags:* Deprecated

Determines if another CREDDExchangeOrder is the same as this one.

| Parameter | Type | Description |
|---|---|---|
| `crdCompare` | CREDDExchangeOrder | The CREDDExchangeOrder that is being compared to the one calling this function. |

**Returns** *Boolean* — Whether the two CREDDExchangeOrders are the same order or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`CREDDExchangeOrder:__gc()`

*Docs flags:* Deprecated

Forces the garbage collector to be called on the CREDDExchangeOrder that called the function.

*Used by shipped addons:* not called by any shipped addon.
