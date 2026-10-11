# CommodityOrder

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `order`

A buy or sell order on the commodities exchange.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 3 | 18 | 0 | 0 | 11 | 2 |

## Functions

[is](#fn-is) · [newBuyOrder](#fn-newbuyorder) · [newSellOrder](#fn-newsellorder)

## Methods

[GetItem](#m-getitem) · [GetCount](#m-getcount) · [GetPricePerUnit](#m-getpriceperunit) · [GetReservePricePerUnit](#m-getreservepriceperunit) · [GetListTime](#m-getlisttime) · [GetExpirationTime](#m-getexpirationtime) · [IsBuy](#m-isbuy) · [IsForceImmediate](#m-isforceimmediate) · [SetCount](#m-setcount) · [SetPrices](#m-setprices) · [SetForceImmediate](#m-setforceimmediate) · [IsPosted](#m-isposted) · [CanPost](#m-canpost) · [Post](#m-post) · [Cancel](#m-cancel) · [__eq](#m-eq) · [__gc](#m-gc) · [GetTax](#m-gettax)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with CommodityOrder by name or because one of its functions fires them in the client binary.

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

`CommodityOrder.is(oVariable) → Boolean`

Determines if a variable is a CommodityOrder or not.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The variable that the function will check. |

**Returns** *Boolean* — Whether the variable is a CommodityOrder or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-newbuyorder"></a>
### newBuyOrder

`CommodityOrder.newBuyOrder(itemTarget) → CommodityOrder`

Creates a new Buy order for the given item.

| Parameter | Type | Description |
|---|---|---|
| `itemTarget` | Item | The item that the buy order will try to purchase. |

**Returns** *CommodityOrder* — The new buy order that was created.

*Remarks:* The new order will have a count, and price per unit of 1 after it is created.

*Used by shipped addons:* 2 call sites in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2).

<a id="fn-newsellorder"></a>
### newSellOrder

`CommodityOrder.newSellOrder(itemSelling) → CommodityOrder`

*Docs flags:* Incomplete

Creates a new Sell order for the given item.

| Parameter | Type | Description |
|---|---|---|
| `itemSelling` | Item | The item that the sell order will attempt to sell. |

**Returns** *CommodityOrder* — A new Sell order for the given item.

*Remarks:* The new order will have a count, and price per unit of 1 after it is created.

*Used by shipped addons:* 2 call sites in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2).

## Method reference

<a id="m-getitem"></a>
### GetItem

`CommodityOrder:GetItem() → Item`

Gets the item that the CommodityOrder is trying to buy or sell.

**Returns** *Item* — The item that the CommodityOrder is looking for or selling.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcount"></a>
### GetCount

`CommodityOrder:GetCount() → Integer`

Gets the number of items left in the CommodityOrder

**Returns** *Integer* — The number of items that the CommodityOrder will try to buy or sell before it ends.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpriceperunit"></a>
### GetPricePerUnit

`CommodityOrder:GetPricePerUnit() → Money`

*Docs flags:* Incomplete

Gets the amount of money that the CommodityOrder is buying or selling its associated item for.

**Returns** *Money* — How much the Commodity Order is trying to buy or sell its item for.

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceListings](../addons/MarketplaceListings.md) (1).

<a id="m-getreservepriceperunit"></a>
### GetReservePricePerUnit

`CommodityOrder:GetReservePricePerUnit()`

*Docs flags:* Deprecated

*Developer note (from the docs):* Unsure, but I don't think these have a reserve price.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlisttime"></a>
### GetListTime

`CommodityOrder:GetListTime() → Time`

*Docs flags:* NotStandard

Gets the amount of time between Jan 1st, 1970 and when the Commodity Order was posted, in seconds.

**Returns** *Time* — The number of seconds between Jan 1st, 1970 and when the Commodity Order was posted

*Developer note (from the docs):* Why are Time objects so bad!?!?!

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getexpirationtime"></a>
### GetExpirationTime

`CommodityOrder:GetExpirationTime() → Integer`

*Docs flags:* NotStandard

Gets the number of seconds between Jan 1st, 1970 and when the commodity order will expire.

**Returns** *Integer* — The number of seconds between Jan 1st, 1970 and when the commodity order will expire.

*Developer note (from the docs):* We should really be getting the exact number of seconds before passing this to Lua

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isbuy"></a>
### IsBuy

`CommodityOrder:IsBuy() → Boolean`

*Docs flags:* Incomplete

Determines if a CommodityOrder is a buy order or sell order.

**Returns** *Boolean* — If this is true, then the order is a buy order. Otherwise, it's a sell order.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isforceimmediate"></a>
### IsForceImmediate

`CommodityOrder:IsForceImmediate() → Boolean`

Determines if the buy or sell order is set up to find the CommodityOrder of the opposite type with the best price for the same item so it completes immediately.

**Returns** *Boolean* — Whether the CommodityOrder is trying to buy or sell the item immediately.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setcount"></a>
### SetCount

`CommodityOrder:SetCount(nNewCount) → Boolean`

Sets the number of items that the CommodityOrder is looking to buy or sell before it is completed.

| Parameter | Type | Description |
|---|---|---|
| `nNewCount` | Integer | The value that the function will try to change the CommodityOrder's count to. |

**Returns** *Boolean* — Whether the count was successfully updated or not.

*Used by shipped addons:* 2 call sites in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2).

<a id="m-setprices"></a>
### SetPrices

`CommodityOrder:SetPrices(monPrice) → Boolean`

Sets the price that the CommodityOrder will try to buy or sell its items for.

| Parameter | Type | Description |
|---|---|---|
| `monPrice` | Money | The amount that the commodity order will attempt to buy or sell its items for per unit. |

**Returns** *Boolean* — Whether the price was successfully set or not.

*Used by shipped addons:* 2 call sites in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2).

<a id="m-setforceimmediate"></a>
### SetForceImmediate

`CommodityOrder:SetForceImmediate(bSellNow) → Boolean`

Changes the CommodityOrder so it attempts to buy or sell its items for the best price when it is posted.

| Parameter | Type | Description |
|---|---|---|
| `bSellNow` | Boolean | The value that the CommodityOrder's "force immediate" flag will be changed to. |

**Returns** *Boolean* — Whether the CommodityOrder's "force immediate" flag was successfully set or not.

*Used by shipped addons:* 2 call sites in 1 addon: [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2).

<a id="m-isposted"></a>
### IsPosted

`CommodityOrder:IsPosted() → Boolean`

*Docs flags:* Incomplete

Determines if the CommodityOrder is already posted or not.

**Returns** *Boolean* — Whether the CommodityOrder was already posted or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-canpost"></a>
### CanPost

`CommodityOrder:CanPost() → Boolean`

Determines if the CommodityOrder can be posted.

**Returns** *Boolean* — Whether the CommodityOrder can be posted or not.

*Remarks:* A CommodityOrder cannot be posted if it is already posted, if the order is for less than 1 item, if the price per unit is less than 1 copper, or if the player is already at their maximum number of commodity orders.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-post"></a>
### Post

`CommodityOrder:Post()`

*Docs flags:* Deprecated

Attempts to post the CommodityOrder on the Commodities Market.

*Remarks:* The PostCommodityOrderResult event will fire in response to this function.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-cancel"></a>
### Cancel

`CommodityOrder:Cancel()`

Cancels an active CommodityOrder

*Remarks:* Any items or money remaining in the order will be mailed to the player after it is canceled.

*Client binary trace:* sends `ClientCommodityOrderCancel` (0x093).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`CommodityOrder:__eq(orderCompare) → Boolean`

*Docs flags:* Deprecated

Checks whether the given CommodityOrder is equal to the one that called this function.

| Parameter | Type | Description |
|---|---|---|
| `orderCompare` | CommodityOrder | The CommodityOrder that will be compared to the one that called this function. |

**Returns** *Boolean* — Whether the two CommodityOrders are the same.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`CommodityOrder:__gc()`

*Docs flags:* Deprecated

The garbage collection function for the CommodityOrder. This should never have to be called from Lua.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettax"></a>
### GetTax

`CommodityOrder:GetTax() → Money`

Gets the amount of money that the player has to pay to post a Sell order.

**Returns** *Money* — The amount of money that is required to post the sell order.

*Used by shipped addons:* not called by any shipped addon.
