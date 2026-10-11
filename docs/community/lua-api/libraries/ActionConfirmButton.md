# ActionConfirmButton

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 1 | 30 | 0 | 51 | 25 |

## Methods

[SetActionData](#m-setactiondata)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [SalvageItemRequested](../events/S.md#ev-salvageitemrequested) |  | unknown |  |
| [DeleteItemRequested](../events/D.md#ev-deleteitemrequested) |  | unknown |  |
| [EmailSent](../events/E.md#ev-emailsent) |  | unknown |  |
| [AccountPendingItemsClaimed](../events/A.md#ev-accountpendingitemsclaimed) |  | unknown |  |
| [AccountPendingItemsGifted](../events/A.md#ev-accountpendingitemsgifted) |  | unknown |  |
| [AccountPendingItemsReturned](../events/A.md#ev-accountpendingitemsreturned) |  | unknown |  |
| [AccountPendingItemTook](../events/A.md#ev-accountpendingitemtook) |  | unknown |  |
| [CREDDExchangeOrderSubmitted](../events/C.md#ev-creddexchangeordersubmitted) |  | unknown |  |
| [ItemAuctionSellOrderSubmitted](../events/I.md#ev-itemauctionsellordersubmitted) |  | unknown |  |
| [ItemAuctionBuyOrderSubmitted](../events/I.md#ev-itemauctionbuyordersubmitted) |  | unknown |  |
| [MarketplaceCommoditiesSubmitted](../events/M.md#ev-marketplacecommoditiessubmitted) |  | unknown |  |
| [AccountCREDDRedeemed](../events/A.md#ev-accountcreddredeemed) |  | unknown |  |
| [CraftingBotched](../events/C.md#ev-craftingbotched) |  | unknown |  |
| [MatchingGameRespondedToPending](../events/M.md#ev-matchinggamerespondedtopending) |  | unknown |  |
| [ItemConfirmSoulboundOnEquip](../events/I.md#ev-itemconfirmsoulboundonequip) |  | client-internal |  |
| [GenericMapNodeChosen](../events/G.md#ev-genericmapnodechosen) |  | inferred from naming | (inferred) ServerGenericMapNode |
| [EquipItemRequested](../events/E.md#ev-equipitemrequested) |  | unknown |  |
| [StringCopiedToClipboard](../events/S.md#ev-stringcopiedtoclipboard) |  | unknown |  |
| [ReportPlayerComplete](../events/R.md#ev-reportplayercomplete) |  | unknown |  |
| [SupportTicketSubmitted](../events/S.md#ev-supportticketsubmitted) |  | unknown |  |
| [LootItemRequested](../events/L.md#ev-lootitemrequested) |  | unknown |  |
| [RuneSlotRerolled](../events/R.md#ev-runeslotrerolled) |  | unknown |  |
| [EldanForgeRequested](../events/E.md#ev-eldanforgerequested) |  | unknown |  |
| [RuneSlotCleared](../events/R.md#ev-runeslotcleared) |  | unknown |  |
| [RuneSlotAdded](../events/R.md#ev-runeslotadded) |  | unknown |  |
| [CommitCustomizationChangesResult](../events/C.md#ev-commitcustomizationchangesresult) |  | unknown |  |
| [RapidTransportResult](../events/R.md#ev-rapidtransportresult) |  | unknown |  |
| [ServiceTokenCastResult](../events/S.md#ev-servicetokencastresult) |  | unknown |  |
| [WakeHereServiceTokenCompleted](../events/W.md#ev-wakehereservicetokencompleted) |  | unknown |  |
| [KeyBindingSaved](../events/K.md#ev-keybindingsaved) | Fired when when keybinding is saved after clicking the ActionConfirmButton | unknown |  |

## Method reference

<a id="m-setactiondata"></a>
### SetActionData

`ActionConfirmButton:SetActionData()`

*Docs flags:* Incomplete

*Used by shipped addons:* 51 call sites in 25 addons: [Housing](../addons/Housing.md) (7), [Inventory](../addons/Inventory.md) (5), [Costumes](../addons/Costumes.md) (4), [PrimalMatrix](../addons/PrimalMatrix.md) (4), [Runecrafting](../addons/Runecrafting.md) (4), [MarketplaceAuction](../addons/MarketplaceAuction.md) (3), [Keybinding](../addons/Keybinding.md) (2), [LootConfirm](../addons/LootConfirm.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2), [MatchMaker](../addons/MatchMaker.md) (2), [ReportPlayer](../addons/ReportPlayer.md) (2), [Character](../addons/Character.md) (1) …and 13 more.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-salvageitemrequested"></a>
### SalvageItemRequested


[Full entry →](../events/S.md#ev-salvageitemrequested)

<a id="ev-deleteitemrequested"></a>
### DeleteItemRequested


[Full entry →](../events/D.md#ev-deleteitemrequested)

<a id="ev-emailsent"></a>
### EmailSent


[Full entry →](../events/E.md#ev-emailsent)

<a id="ev-accountpendingitemsclaimed"></a>
### AccountPendingItemsClaimed


[Full entry →](../events/A.md#ev-accountpendingitemsclaimed)

<a id="ev-accountpendingitemsgifted"></a>
### AccountPendingItemsGifted


[Full entry →](../events/A.md#ev-accountpendingitemsgifted)

<a id="ev-accountpendingitemsreturned"></a>
### AccountPendingItemsReturned


[Full entry →](../events/A.md#ev-accountpendingitemsreturned)

<a id="ev-accountpendingitemtook"></a>
### AccountPendingItemTook


[Full entry →](../events/A.md#ev-accountpendingitemtook)

<a id="ev-creddexchangeordersubmitted"></a>
### CREDDExchangeOrderSubmitted


[Full entry →](../events/C.md#ev-creddexchangeordersubmitted)

<a id="ev-itemauctionsellordersubmitted"></a>
### ItemAuctionSellOrderSubmitted


[Full entry →](../events/I.md#ev-itemauctionsellordersubmitted)

<a id="ev-itemauctionbuyordersubmitted"></a>
### ItemAuctionBuyOrderSubmitted

- `bSuccess` *Boolean* 

[Full entry →](../events/I.md#ev-itemauctionbuyordersubmitted)

<a id="ev-marketplacecommoditiessubmitted"></a>
### MarketplaceCommoditiesSubmitted

- `bSuccess` *Boolean* 

[Full entry →](../events/M.md#ev-marketplacecommoditiessubmitted)

<a id="ev-accountcreddredeemed"></a>
### AccountCREDDRedeemed


[Full entry →](../events/A.md#ev-accountcreddredeemed)

<a id="ev-craftingbotched"></a>
### CraftingBotched


[Full entry →](../events/C.md#ev-craftingbotched)

<a id="ev-matchinggamerespondedtopending"></a>
### MatchingGameRespondedToPending

- `bResponse` *Boolean* Was the matching game accepted or declined

[Full entry →](../events/M.md#ev-matchinggamerespondedtopending)

<a id="ev-itemconfirmsoulboundonequip"></a>
### ItemConfirmSoulboundOnEquip


[Full entry →](../events/I.md#ev-itemconfirmsoulboundonequip)

<a id="ev-genericmapnodechosen"></a>
### GenericMapNodeChosen


[Full entry →](../events/G.md#ev-genericmapnodechosen)

<a id="ev-equipitemrequested"></a>
### EquipItemRequested


[Full entry →](../events/E.md#ev-equipitemrequested)

<a id="ev-stringcopiedtoclipboard"></a>
### StringCopiedToClipboard


[Full entry →](../events/S.md#ev-stringcopiedtoclipboard)

<a id="ev-reportplayercomplete"></a>
### ReportPlayerComplete


[Full entry →](../events/R.md#ev-reportplayercomplete)

<a id="ev-supportticketsubmitted"></a>
### SupportTicketSubmitted


[Full entry →](../events/S.md#ev-supportticketsubmitted)

<a id="ev-lootitemrequested"></a>
### LootItemRequested


[Full entry →](../events/L.md#ev-lootitemrequested)

<a id="ev-runeslotrerolled"></a>
### RuneSlotRerolled


[Full entry →](../events/R.md#ev-runeslotrerolled)

<a id="ev-eldanforgerequested"></a>
### EldanForgeRequested


[Full entry →](../events/E.md#ev-eldanforgerequested)

<a id="ev-runeslotcleared"></a>
### RuneSlotCleared


[Full entry →](../events/R.md#ev-runeslotcleared)

<a id="ev-runeslotadded"></a>
### RuneSlotAdded


[Full entry →](../events/R.md#ev-runeslotadded)

<a id="ev-commitcustomizationchangesresult"></a>
### CommitCustomizationChangesResult


[Full entry →](../events/C.md#ev-commitcustomizationchangesresult)

<a id="ev-rapidtransportresult"></a>
### RapidTransportResult


[Full entry →](../events/R.md#ev-rapidtransportresult)

<a id="ev-servicetokencastresult"></a>
### ServiceTokenCastResult


[Full entry →](../events/S.md#ev-servicetokencastresult)

<a id="ev-wakehereservicetokencompleted"></a>
### WakeHereServiceTokenCompleted


[Full entry →](../events/W.md#ev-wakehereservicetokencompleted)

<a id="ev-keybindingsaved"></a>
### KeyBindingSaved

Fired when when keybinding is saved after clicking the ActionConfirmButton


[Full entry →](../events/K.md#ev-keybindingsaved)
