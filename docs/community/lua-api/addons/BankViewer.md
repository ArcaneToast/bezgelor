# BankViewer

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Personal bank window: bank bag grid, bank bag slots (with store unlock), sorting.

*Files:* `BankViewer.lua`, `BankViewer.xml`, `toc.xml` · 375 lines of Lua

## Server-driven state it needs

- ShowBank / HideBank (and ToggleBank)
- GameLib.GetNumBankBagSlots, GameLib.knMaxBankBagSlots, bank bag items (bag ids 21+) via BagBtn windows
- AccountEntitlementUpdate (ExtraBankSlots), PersonaUpdateCharacterStats

## Notable logic

- Interaction 0x42 Bank: client fires ShowBank itself; HideBank (and CloseVendorWindow) close it.
- Slots beyond GetNumBankBagSlots are disabled; next slot shows a store unlock when the BankSlots store link is valid.
- ExtraBankSlots entitlement update triggers a rebuild and a 12s 'new bag purchased' alert.
- Item moves are handled by the native bag controls (no Lua requests).
- Close calls Event_CancelBanking.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [CloseVendorWindow](../events/C.md#ev-closevendorwindow) | client (NPC interaction) | NPC interaction: Vendor close |
| [HideBank](../events/H.md#ev-hidebank) | client (NPC interaction) | NPC interaction: Bank close |
| [PersonaUpdateCharacterStats](../events/P.md#ev-personaupdatecharacterstats) | client-internal |  |
| [ShowBank](../events/S.md#ev-showbank) | client (NPC interaction) | NPC interaction: Bank open |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [ToggleBank](../events/T.md#ev-togglebank) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 9 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [BagWindow](../libraries/BagWindow.md) | [SetBoxesPerRow](../libraries/BagWindow.md#m-setboxesperrow) | 1 |  |
| [BagWindow](../libraries/BagWindow.md) | [SetItemSortComparer](../libraries/BagWindow.md#m-setitemsortcomparer) | 4 |  |
| [BagWindow](../libraries/BagWindow.md) | [SetSort](../libraries/BagWindow.md#m-setsort) | 5 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 8 |  |
| [GameLib](../libraries/GameLib.md) | [GetNumBankBagSlots](../libraries/GameLib.md#fn-getnumbankbagslots) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelBanking](../libraries/Global.md#fn-event-cancelbanking) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Item](../libraries/Item.md) | [GetBagSlots](../libraries/Item.md#fn-getbagslots) | 2 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemCategoryName](../libraries/Item.md#fn-getitemcategoryname) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 2 |  |
| [SoldierImprovement](../libraries/SoldierImprovement.md) | [Build](../libraries/SoldierImprovement.md#m-build) | 3 | ClientPathSoldierImprovementBuild |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 31 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 6 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 5 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 4 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (4), `ButtonSignal` (3), `WindowClosed` (1), `GenerateTooltip` (1), `DragDropNothingCursor` (1), `DragDropCancel` (1), `WindowMove` (1)
