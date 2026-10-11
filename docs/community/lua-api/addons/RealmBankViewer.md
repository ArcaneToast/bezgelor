# RealmBankViewer

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Account-shared realm bank window gated by entitlements.

*Files:* `RealmBankViewer.lua`, `RealmBankViewer.xml`, `toc.xml` · 355 lines of Lua

## Server-driven state it needs

- ShowRealmBank / HideRealmBank
- Entitlements SharedRealmBankUnlock and SharedRealmBankSlots (GetEntitlementCount/GetEntitlementInfo), store links UnlockRealmBank/RealmBankSlots

## Notable logic

- Interaction 0x43 SharedRealmBank: client fires ShowRealmBank itself.
- LockedBlocker shown if SharedRealmBankUnlock entitlement count <= 0.
- Close calls Event_CancelRealmBanking; CloseVendorWindow also hides it.
- Contents use the native BagWindow control; no Lua requests.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [CloseVendorWindow](../events/C.md#ev-closevendorwindow) | client (NPC interaction) | NPC interaction: Vendor close |
| [HideRealmBank](../events/H.md#ev-hiderealmbank) | client (NPC interaction) | NPC interaction: SharedRealmBank close |
| [ShowRealmBank](../events/S.md#ev-showrealmbank) | client (NPC interaction) | NPC interaction: SharedRealmBank open |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [ToggleRealmBank](../events/T.md#ev-togglerealmbank) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementInfo](../libraries/AccountItemLib.md#fn-getentitlementinfo) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 8 |  |
| [BagWindow](../libraries/BagWindow.md) | [SetBoxesPerRow](../libraries/BagWindow.md#m-setboxesperrow) | 1 |  |
| [BagWindow](../libraries/BagWindow.md) | [SetItemSortComparer](../libraries/BagWindow.md#m-setitemsortcomparer) | 4 |  |
| [BagWindow](../libraries/BagWindow.md) | [SetSort](../libraries/BagWindow.md#m-setsort) | 5 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 8 |  |
| [GameLib](../libraries/GameLib.md) | [GetNumBankBagSlots](../libraries/GameLib.md#fn-getnumbankbagslots) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemCategoryName](../libraries/Item.md#fn-getitemcategoryname) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 2 |  |
| [SoldierImprovement](../libraries/SoldierImprovement.md) | [Build](../libraries/SoldierImprovement.md#m-build) | 3 | ClientPathSoldierImprovementBuild |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 4 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 23 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 6 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 4 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (4), `ButtonSignal` (3), `WindowClosed` (1), `GenerateTooltip` (1), `DragDropNothingCursor` (1), `DragDropCancel` (1), `WindowMove` (1)
