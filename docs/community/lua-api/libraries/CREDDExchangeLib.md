# CREDDExchangeLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

This library is one of the primary ways that the player interacts with the CREDD Exchange. This does not include creating and fulfilling orders, which is handled by the ActionConfirmButton.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 3 | 0 | 0 | 2 | 7 | 2 |

## Functions

[RequestExchangeInfo](#fn-requestexchangeinfo) · [CancelOrder](#fn-cancelorder) · [GetCREDDHistory](#fn-getcreddhistory)

## Related global events

The client documents most events in a single global namespace. These are associated with CREDDExchangeLib by name or because one of its functions fires them in the client binary.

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

<a id="fn-requestexchangeinfo"></a>
### RequestExchangeInfo

`CREDDExchangeLib.RequestExchangeInfo()`

Requests a list for the CREDD Exchange's stats and CREDDExchangeOrders.

*Client binary trace:* sends `ClientCreddExchangeInfoRequest` (0x269).

*Used by shipped addons:* 5 call sites in 2 addons: [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (4), [MarketplaceListings](../addons/MarketplaceListings.md) (1).

<a id="fn-cancelorder"></a>
### CancelOrder

`CREDDExchangeLib.CancelOrder(crdOrder)`

Removes a CREDD Exchange Order from the Exchange.

| Parameter | Type | Description |
|---|---|---|
| `crdOrder` | CREDDExchangeOrder | The order that the player wishes to cancel. |

*Client binary trace:* sends `ClientCreddExchangeOrderCancel` (0x267).

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceListings](../addons/MarketplaceListings.md) (1).

<a id="fn-getcreddhistory"></a>
### GetCREDDHistory

`CREDDExchangeLib.GetCREDDHistory()`

Requests player's buy and sell history from the server.

*Client binary trace:* sends `ClientCreddHistoryRequest` (0x3E7).

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (1).

## Enumerations

- **CREDDExchangeLib.CodeEnumAccountOperationResult** — Results of various account operations. This includes reasons the operation might have failed, as well as "Ok" for successful operations.: `Ok`, `GenericFail`, `DBError`, `MTXError`, `InvalidOffer`, `InvalidPrice`, `NotEnoughCurrency`, `NeedTransaction`, `InvalidAccountItem`, `InvalidPendingItem`, `InvalidInventoryItem`, `NoConnection`, `NoCharacter`, `AlreadyClaimed`, `MaxEntitlementCount`, `NoRegift`, `NoGifting`, `InvalidFriend`, `InvalidCoupon`, `CannotReturn`, `Prereq`, `CREDDExchangeNotLoaded`, `NoCREDD`, `NoMatchingOrder`, `InvalidCREDDOrder`, `Cooldown`, `MissingEntitlement`, `AlreadyClaimedMultiRedeem`
- **CREDDExchangeLib.CodeEnumAccountOperation** — The different types of account operations that the player can perform.: `MTXPurchase`, `ClaimPending`, `ReturnPending`, `TakeItem`, `GiftItem`, `RedeemCoupon`, `GetCREDDExchangeInfo`, `SellCREDD`, `BuyCREDD`, `CancelCREDDOrder`, `ExpireCREDDOrder`, `SellCREDDComplete`, `BuyCREDDComplete`, `CREDDRedeem`, `RequestDailyLoginRewards`

## Constants

`kCREDDExchangeBuyRake`, `kfCREDDExchangeBuyTaxMultiplier`
