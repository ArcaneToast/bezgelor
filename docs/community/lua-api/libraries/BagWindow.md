# BagWindow

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 56 | 28 | 1 | 0 | 39 | 6 |

## Functions

[AddLine](#fn-addline) · [AddObject](#fn-addobject) · [AddPathIndicator](#fn-addpathindicator) · [AddQuestIndicator](#fn-addquestindicator) · [AddUnit](#fn-addunit) · [AreButtonsLocked](#fn-arebuttonslocked) · [ClearInfo](#fn-clearinfo) · [ClientPointToWorldLoc](#fn-clientpointtoworldloc) · [CreateOverlayType](#fn-createoverlaytype) · [DisableRemoval](#fn-disableremoval) · [Enable](#fn-enable) · [GetContent](#fn-getcontent) · [GetLineInfo](#fn-getlineinfo) · [GetObjectsAtPoint](#fn-getobjectsatpoint) · [GetSprWhenEmpty](#fn-getsprwhenempty) · [GetUnit](#fn-getunit) · [GetZoomLevel](#fn-getzoomlevel) · [HideObjectsByType](#fn-hideobjectsbytype) · [HideObjectsByUserData](#fn-hideobjectsbyuserdata) · [IsOccluded](#fn-isoccluded) · [IsOnScreen](#fn-isonscreen) · [LockButtons](#fn-lockbuttons) · [NextActionBar](#fn-nextactionbar) · [PreviousActionBar](#fn-previousactionbar) · [RemoveAllLines](#fn-removealllines) · [RemoveAllObjects](#fn-removeallobjects) · [RemoveLine](#fn-removeline) · [RemoveObject](#fn-removeobject) · [RemoveObjectsByType](#fn-removeobjectsbytype) · [RemoveObjectsByUserData](#fn-removeobjectsbyuserdata) · [RemoveUnit](#fn-removeunit) · [SetContentId](#fn-setcontentid) · [SetIcon](#fn-seticon) · [SetItemInfo](#fn-setiteminfo) · [SetMapOrientation](#fn-setmaporientation) · [SetMessageAttachments](#fn-setmessageattachments) · [SetMessageGift](#fn-setmessagegift) · [SetMessageInfo](#fn-setmessageinfo) · [SetMoneyInfo](#fn-setmoneyinfo) · [SetNowhere](#fn-setnowhere) · [SetReputationInfo](#fn-setreputationinfo) · [SetSpellInfo](#fn-setspellinfo) · [SetStockCnt](#fn-setstockcnt) · [SetTradeSkillInfo](#fn-settradeskillinfo) · [SetTradeSkillXpInfo](#fn-settradeskillxpinfo) · [SetUnit](#fn-setunit) · [SetWorldLocation](#fn-setworldlocation) · [SetXpInfo](#fn-setxpinfo) · [SetZoomLevel](#fn-setzoomlevel) · [ShowBuyPrice](#fn-showbuyprice) · [ShowBuybackPrice](#fn-showbuybackprice) · [ShowObjectsByType](#fn-showobjectsbytype) · [ShowObjectsByUserData](#fn-showobjectsbyuserdata) · [ShowSellPrice](#fn-showsellprice) · [ZoomIn](#fn-zoomin) · [ZoomOut](#fn-zoomout)

## Methods

[AreAnyItemsNew](#m-areanyitemsnew) · [AssignBag](#m-assignbag) · [CanAssignBag](#m-canassignbag) · [CanRemoveBag](#m-canremovebag) · [CanDropItemInBag](#m-candropiteminbag) · [GetItem](#m-getitem) · [DropItemInBag](#m-dropiteminbag) · [GetBagCapacity](#m-getbagcapacity) · [GetBagId](#m-getbagid) · [GetTotalBagSlots](#m-gettotalbagslots) · [GetTotalEmptyBagSlots](#m-gettotalemptybagslots) · [GetInventoryIdForBag](#m-getinventoryidforbag) · [IsBagEquipped](#m-isbagequipped) · [IsItemABag](#m-isitemabag) · [MarkAllItemsAsSeen](#m-markallitemsasseen) · [SetBagId](#m-setbagid) · [SetBoxesPerRow](#m-setboxesperrow) · [SetSquareSize](#m-setsquaresize) · [SwapBagItems](#m-swapbagitems) · [DoAnyItemsBeginQuest](#m-doanyitemsbeginquest) · [SetNewQuestOverlaySprite](#m-setnewquestoverlaysprite) · [StartSplitStack](#m-startsplitstack) · [GetBagItem](#m-getbagitem) · [SetCannotUseSprite](#m-setcannotusesprite) · [SetCannotUseColor](#m-setcannotusecolor) · [SetNewItemOverlaySprite](#m-setnewitemoverlaysprite) · [SetItemSortComparer](#m-setitemsortcomparer) · [SetSort](#m-setsort)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ItemClick](../events/I.md#ev-itemclick) |  | unknown |  |

## Related global events

The client documents most events in a single global namespace. These are associated with BagWindow by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ItemConfirmClearRestockOnEquip](../events/I.md#ev-itemconfirmclearrestockonequip) |  | client-internal |  |
| [ItemConfirmSoulboundOnEquip](../events/I.md#ev-itemconfirmsoulboundonequip) |  | client-internal |  |

## Function reference

<a id="fn-addline"></a>
### AddLine

`BagWindow.AddLine()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-addobject"></a>
### AddObject

`BagWindow.AddObject()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-addpathindicator"></a>
### AddPathIndicator

`BagWindow.AddPathIndicator()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-addquestindicator"></a>
### AddQuestIndicator

`BagWindow.AddQuestIndicator()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-addunit"></a>
### AddUnit

`BagWindow.AddUnit()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-arebuttonslocked"></a>
### AreButtonsLocked

`BagWindow.AreButtonsLocked()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-clearinfo"></a>
### ClearInfo

`BagWindow.ClearInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-clientpointtoworldloc"></a>
### ClientPointToWorldLoc

`BagWindow.ClientPointToWorldLoc()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-createoverlaytype"></a>
### CreateOverlayType

`BagWindow.CreateOverlayType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-disableremoval"></a>
### DisableRemoval

`BagWindow.DisableRemoval()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-enable"></a>
### Enable

`BagWindow.Enable()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcontent"></a>
### GetContent

`BagWindow.GetContent()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getlineinfo"></a>
### GetLineInfo

`BagWindow.GetLineInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getobjectsatpoint"></a>
### GetObjectsAtPoint

`BagWindow.GetObjectsAtPoint()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getsprwhenempty"></a>
### GetSprWhenEmpty

`BagWindow.GetSprWhenEmpty()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getunit"></a>
### GetUnit

`BagWindow.GetUnit()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getzoomlevel"></a>
### GetZoomLevel

`BagWindow.GetZoomLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-hideobjectsbytype"></a>
### HideObjectsByType

`BagWindow.HideObjectsByType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-hideobjectsbyuserdata"></a>
### HideObjectsByUserData

`BagWindow.HideObjectsByUserData()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isoccluded"></a>
### IsOccluded

`BagWindow.IsOccluded()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isonscreen"></a>
### IsOnScreen

`BagWindow.IsOnScreen()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-lockbuttons"></a>
### LockButtons

`BagWindow.LockButtons()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-nextactionbar"></a>
### NextActionBar

`BagWindow.NextActionBar()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-previousactionbar"></a>
### PreviousActionBar

`BagWindow.PreviousActionBar()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-removealllines"></a>
### RemoveAllLines

`BagWindow.RemoveAllLines()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-removeallobjects"></a>
### RemoveAllObjects

`BagWindow.RemoveAllObjects()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-removeline"></a>
### RemoveLine

`BagWindow.RemoveLine()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-removeobject"></a>
### RemoveObject

`BagWindow.RemoveObject()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-removeobjectsbytype"></a>
### RemoveObjectsByType

`BagWindow.RemoveObjectsByType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-removeobjectsbyuserdata"></a>
### RemoveObjectsByUserData

`BagWindow.RemoveObjectsByUserData()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-removeunit"></a>
### RemoveUnit

`BagWindow.RemoveUnit()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcontentid"></a>
### SetContentId

`BagWindow.SetContentId()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-seticon"></a>
### SetIcon

`BagWindow.SetIcon()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setiteminfo"></a>
### SetItemInfo

`BagWindow.SetItemInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setmaporientation"></a>
### SetMapOrientation

`BagWindow.SetMapOrientation()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setmessageattachments"></a>
### SetMessageAttachments

`BagWindow.SetMessageAttachments()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setmessagegift"></a>
### SetMessageGift

`BagWindow.SetMessageGift()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setmessageinfo"></a>
### SetMessageInfo

`BagWindow.SetMessageInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setmoneyinfo"></a>
### SetMoneyInfo

`BagWindow.SetMoneyInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setnowhere"></a>
### SetNowhere

`BagWindow.SetNowhere()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setreputationinfo"></a>
### SetReputationInfo

`BagWindow.SetReputationInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setspellinfo"></a>
### SetSpellInfo

`BagWindow.SetSpellInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setstockcnt"></a>
### SetStockCnt

`BagWindow.SetStockCnt()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-settradeskillinfo"></a>
### SetTradeSkillInfo

`BagWindow.SetTradeSkillInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-settradeskillxpinfo"></a>
### SetTradeSkillXpInfo

`BagWindow.SetTradeSkillXpInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setunit"></a>
### SetUnit

`BagWindow.SetUnit()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setworldlocation"></a>
### SetWorldLocation

`BagWindow.SetWorldLocation()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setxpinfo"></a>
### SetXpInfo

`BagWindow.SetXpInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setzoomlevel"></a>
### SetZoomLevel

`BagWindow.SetZoomLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showbuyprice"></a>
### ShowBuyPrice

`BagWindow.ShowBuyPrice()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showbuybackprice"></a>
### ShowBuybackPrice

`BagWindow.ShowBuybackPrice()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showobjectsbytype"></a>
### ShowObjectsByType

`BagWindow.ShowObjectsByType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showobjectsbyuserdata"></a>
### ShowObjectsByUserData

`BagWindow.ShowObjectsByUserData()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showsellprice"></a>
### ShowSellPrice

`BagWindow.ShowSellPrice()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-zoomin"></a>
### ZoomIn

`BagWindow.ZoomIn()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-zoomout"></a>
### ZoomOut

`BagWindow.ZoomOut()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-areanyitemsnew"></a>
### AreAnyItemsNew

`BagWindow:AreAnyItemsNew(nNewBagSlot)`

*Docs flags:* Incomplete

Does a lua_pushboolean if there are new items in a bag slot specified by nNewBagSlot.

| Parameter | Type | Description |
|---|---|---|
| `nNewBagSlot` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-assignbag"></a>
### AssignBag

`BagWindow:AssignBag(nData, nWhichBag)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nData` | Integer |  |
| `nWhichBag` | Integer |  |

*Client binary trace:* sends `ClientItemMove` (0x182); fires [ItemConfirmSoulboundOnEquip](../events/I.md#ev-itemconfirmsoulboundonequip), [ItemConfirmClearRestockOnEquip](../events/I.md#ev-itemconfirmclearrestockonequip).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-canassignbag"></a>
### CanAssignBag

`BagWindow:CanAssignBag(nSource, nDest)`

*Docs flags:* Incomplete

Does a lua_pushboolean if the bag can be assigned.

| Parameter | Type | Description |
|---|---|---|
| `nSource` | Integer |  |
| `nDest` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-canremovebag"></a>
### CanRemoveBag

`BagWindow:CanRemoveBag(nWhichBag)`

*Docs flags:* Incomplete

Does a lua_pushboolean if the bag can be removed.

| Parameter | Type | Description |
|---|---|---|
| `nWhichBag` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-candropiteminbag"></a>
### CanDropItemInBag

`BagWindow:CanDropItemInBag(nData, nWhichBag)`

*Docs flags:* Incomplete

Does a lua_pushboolean if an item can be dropped in a bag.

| Parameter | Type | Description |
|---|---|---|
| `nData` | Integer |  |
| `nWhichBag` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getitem"></a>
### GetItem

`BagWindow:GetItem(nData)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nData` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-dropiteminbag"></a>
### DropItemInBag

`BagWindow:DropItemInBag(nData, nWhichBag)`

*Docs flags:* Incomplete

Does a lua_pushboolean of true if successful (was not trying to drop a bag in a bag or etc.)

| Parameter | Type | Description |
|---|---|---|
| `nData` | Integer |  |
| `nWhichBag` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbagcapacity"></a>
### GetBagCapacity

`BagWindow:GetBagCapacity()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's capacity.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbagid"></a>
### GetBagId

`BagWindow:GetBagId()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's id.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettotalbagslots"></a>
### GetTotalBagSlots

`BagWindow:GetTotalBagSlots()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the total bag slots.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettotalemptybagslots"></a>
### GetTotalEmptyBagSlots

`BagWindow:GetTotalEmptyBagSlots()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the total empty bag slots.

*Used by shipped addons:* 4 call sites in 3 addons: [Crafting](../addons/Crafting.md) (2), [CraftingGrid](../addons/CraftingGrid.md) (1), [HUDAlerts](../addons/HUDAlerts.md) (1).

<a id="m-getinventoryidforbag"></a>
### GetInventoryIdForBag

`BagWindow:GetInventoryIdForBag(nBag)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the inventory id.

| Parameter | Type | Description |
|---|---|---|
| `nBag` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isbagequipped"></a>
### IsBagEquipped

`BagWindow:IsBagEquipped(nWhichBag)`

*Docs flags:* Incomplete

Does a lua_pushboolean if a bag is equipped.

| Parameter | Type | Description |
|---|---|---|
| `nWhichBag` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isitemabag"></a>
### IsItemABag

`BagWindow:IsItemABag(nData)`

*Docs flags:* Incomplete

Does a lua_pushboolean if nData is a bag.

| Parameter | Type | Description |
|---|---|---|
| `nData` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-markallitemsasseen"></a>
### MarkAllItemsAsSeen

`BagWindow:MarkAllItemsAsSeen()`

*Docs flags:* Incomplete

Runs the caller's MarkAllItems method.

*Used by shipped addons:* 1 call site in 1 addon: [Inventory](../addons/Inventory.md) (1).

<a id="m-setbagid"></a>
### SetBagId

`BagWindow:SetBagId(nBagSlot)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nBagSlot` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setboxesperrow"></a>
### SetBoxesPerRow

`BagWindow:SetBoxesPerRow(nBoxesPerRow?)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nBoxesPerRow` | Integer |  (default: `4`) |

*Used by shipped addons:* 2 call sites in 2 addons: [BankViewer](../addons/BankViewer.md) (1), [RealmBankViewer](../addons/RealmBankViewer.md) (1).

<a id="m-setsquaresize"></a>
### SetSquareSize

`BagWindow:SetSquareSize(nX?, nY?)`

*Docs flags:* Incomplete

Sets the square size of the caller to nX and nY.

| Parameter | Type | Description |
|---|---|---|
| `nX` | Integer |  (default: `current X`) |
| `nY` | Integer |  (default: `current Y`) |

*Used by shipped addons:* 1 call site in 1 addon: [Inventory](../addons/Inventory.md) (1).

<a id="m-swapbagitems"></a>
### SwapBagItems

`BagWindow:SwapBagItems()`

*Docs flags:* Incomplete

Currently has no implementation

*Used by shipped addons:* not called by any shipped addon.

<a id="m-doanyitemsbeginquest"></a>
### DoAnyItemsBeginQuest

`BagWindow:DoAnyItemsBeginQuest()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setnewquestoverlaysprite"></a>
### SetNewQuestOverlaySprite

`BagWindow:SetNewQuestOverlaySprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-startsplitstack"></a>
### StartSplitStack

`BagWindow:StartSplitStack()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Inventory](../addons/Inventory.md) (1).

<a id="m-getbagitem"></a>
### GetBagItem

`BagWindow:GetBagItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Inventory](../addons/Inventory.md) (1).

<a id="m-setcannotusesprite"></a>
### SetCannotUseSprite

`BagWindow:SetCannotUseSprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setcannotusecolor"></a>
### SetCannotUseColor

`BagWindow:SetCannotUseColor()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setnewitemoverlaysprite"></a>
### SetNewItemOverlaySprite

`BagWindow:SetNewItemOverlaySprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setitemsortcomparer"></a>
### SetItemSortComparer

`BagWindow:SetItemSortComparer()`

*Docs flags:* Incomplete

*Used by shipped addons:* 13 call sites in 3 addons: [Inventory](../addons/Inventory.md) (5), [BankViewer](../addons/BankViewer.md) (4), [RealmBankViewer](../addons/RealmBankViewer.md) (4).

<a id="m-setsort"></a>
### SetSort

`BagWindow:SetSort()`

*Docs flags:* Incomplete

*Used by shipped addons:* 16 call sites in 3 addons: [Inventory](../addons/Inventory.md) (6), [BankViewer](../addons/BankViewer.md) (5), [RealmBankViewer](../addons/RealmBankViewer.md) (5).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-itemclick"></a>
### ItemClick


[Full entry →](../events/I.md#ev-itemclick)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for BagWindow or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`AddLine`](#fn-addline), [`AddObject`](#fn-addobject), [`AddPathIndicator`](#fn-addpathindicator), [`AddQuestIndicator`](#fn-addquestindicator), [`AddUnit`](#fn-addunit), [`AreButtonsLocked`](#fn-arebuttonslocked), [`ClearInfo`](#fn-clearinfo), [`ClientPointToWorldLoc`](#fn-clientpointtoworldloc), [`CreateOverlayType`](#fn-createoverlaytype), [`DisableRemoval`](#fn-disableremoval), [`Enable`](#fn-enable), [`GetContent`](#fn-getcontent), [`GetLineInfo`](#fn-getlineinfo), [`GetObjectsAtPoint`](#fn-getobjectsatpoint), [`GetSprWhenEmpty`](#fn-getsprwhenempty), [`GetUnit`](#fn-getunit), [`GetZoomLevel`](#fn-getzoomlevel), [`HideObjectsByType`](#fn-hideobjectsbytype), [`HideObjectsByUserData`](#fn-hideobjectsbyuserdata), [`IsOccluded`](#fn-isoccluded), [`IsOnScreen`](#fn-isonscreen), [`LockButtons`](#fn-lockbuttons), [`NextActionBar`](#fn-nextactionbar), [`PreviousActionBar`](#fn-previousactionbar), [`RemoveAllLines`](#fn-removealllines), [`RemoveAllObjects`](#fn-removeallobjects), [`RemoveLine`](#fn-removeline), [`RemoveObject`](#fn-removeobject), [`RemoveObjectsByType`](#fn-removeobjectsbytype), [`RemoveObjectsByUserData`](#fn-removeobjectsbyuserdata), [`RemoveUnit`](#fn-removeunit), [`SetContentId`](#fn-setcontentid), [`SetIcon`](#fn-seticon), [`SetItemInfo`](#fn-setiteminfo), [`SetMapOrientation`](#fn-setmaporientation), [`SetMessageAttachments`](#fn-setmessageattachments), [`SetMessageGift`](#fn-setmessagegift), [`SetMessageInfo`](#fn-setmessageinfo), [`SetMoneyInfo`](#fn-setmoneyinfo), [`SetNowhere`](#fn-setnowhere), [`SetReputationInfo`](#fn-setreputationinfo), [`SetSpellInfo`](#fn-setspellinfo), [`SetStockCnt`](#fn-setstockcnt), [`SetTradeSkillInfo`](#fn-settradeskillinfo), [`SetTradeSkillXpInfo`](#fn-settradeskillxpinfo), [`SetUnit`](#fn-setunit), [`SetWorldLocation`](#fn-setworldlocation), [`SetXpInfo`](#fn-setxpinfo), [`SetZoomLevel`](#fn-setzoomlevel), [`ShowBuyPrice`](#fn-showbuyprice), [`ShowBuybackPrice`](#fn-showbuybackprice), [`ShowObjectsByType`](#fn-showobjectsbytype), [`ShowObjectsByUserData`](#fn-showobjectsbyuserdata), [`ShowSellPrice`](#fn-showsellprice), [`ZoomIn`](#fn-zoomin), [`ZoomOut`](#fn-zoomout)
