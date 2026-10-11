# SupplySatchel

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Tradeskill materials satchel: category grid of crafting materials with counts vs max stack, drag in from bags, click to take out.

*Files:* `SupplySatchel.lua`, `SupplySatchel.xml`, `toc.xml` · 454 lines of Lua

## Server-driven state it needs

- unitPlayer:GetSupplySatchelItems(0) per category: itemMaterial, nCount, nMaxStackCount, idLocation
- UpdateInventory, PlayerEnteredWorld, LootStackItemSentToTradeskillBag, PremiumTierChanged (VIP stack increase)

## Notable logic

- Drop a bag item: item:CanMoveToSupplySatchel() then item:MoveToSupplySatchel() -> ClientItemMoveToSupplySatchel (traced).
- Click: itemMaterial:TakeFromSupplySatchel(nCount) -> ClientItemMoveFromSupplySatchel (traced).
- Counts colored red at max, orange at >= 90%, warning frame if nCount > nMaxStackCount.
- Window unloads from memory 300s after close; fires SupplySatchelOpen/Closed generic events for the bag window.
- ServerSupplySatchelUpdate has no traced Lua event; refresh relies on UpdateInventory.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [LootStackItemSentToTradeskillBag](../events/L.md#ev-lootstackitemsenttotradeskillbag) | addon (Lua generic event) |  |
| [PlayerEnteredWorld](../events/P.md#ev-playerenteredworld) | traced (direct) | ServerPlayerEnteredWorld |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [ToggleTradeSkillsInventory](../events/T.md#ev-toggletradeskillsinventory) | client-internal |  |
| [ToggleTradeskillInventoryFromBag](../events/T.md#ev-toggletradeskillinventoryfrombag) | addon (Lua generic event) |  |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[SupplySatchelClosed](../events/S.md#ev-supplysatchelclosed), [SupplySatchelOpen](../events/S.md#ev-supplysatchelopen), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTier](../libraries/AccountItemLib.md#fn-getpremiumtier) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [BeginDragDrop](../libraries/Apollo.md#fn-begindragdrop) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [Item](../libraries/Item.md) | [CanMoveToSupplySatchel](../libraries/Item.md#fn-canmovetosupplysatchel) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 2 |  |
| [Item](../libraries/Item.md) | [MoveToSupplySatchel](../libraries/Item.md#fn-movetosupplysatchel) | 1 | ClientItemMoveToSupplySatchel |
| [Item](../libraries/Item.md) | [TakeFromSupplySatchel](../libraries/Item.md#fn-takefromsupplysatchel) | 1 | ClientItemMoveFromSupplySatchel |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetSupplySatchelItems](../libraries/Unit.md#m-getsupplysatchelitems) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 17 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 4 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetSprite](../libraries/Window.md#m-getsprite) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 4 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 7 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 9 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 5 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 3 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 9 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 7 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 13 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (3), `GenerateTooltip` (2), `DragDrop` (2), `QueryDragDrop` (2), `EditBoxChanged` (1), `ButtonCheck` (1), `ButtonUncheck` (1), `WindowClosed` (1), `WindowMove` (1), `MouseButtonDown` (1), `MouseMove` (1), `MouseButtonUp` (1)
