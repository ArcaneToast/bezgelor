# Inventory

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Player bag window (InventoryBag) plus salvage-all (ImprovedSalvage) and item preview; drag to trash/salvage, stack split, bag slots, supply satchel shortcut.

*Files:* `ImprovedSalvage.lua`, `ImprovedSalvage.xml`, `InventoryBag.lua`, `InventoryBag.xml`, `InventorySprites.xml`, `ItemPreview.lua`, `ItemPreview.xml`, `toc.xml` · 1316 lines of Lua

## Server-driven state it needs

- UpdateInventory, PlayerEquippedItemChanged (bag changes), ItemModified
- Bag items via the native BagWindow control; GetBagItem/GetBagSlots
- GameLib.SalvageKeyCount, item:DoesSalvageRequireKey, item:CanDelete; SalvageKeyRequiresConfirm event
- LootStackItemSentToTradeskillBag, SupplySatchelOpen/Closed, CraftingLib.GetUniversalSchematicsOwned

## Notable logic

- Auto-opens on InvokeVendorWindow, ShowBank and GuildBank_ShowPersonalInventory.
- knMaxBags = 4 equipped bag slots.
- Delete (drag to trash or drop on world) uses ActionConfirmButton CodeEnumConfirmButtonType.DeleteItem; salvage uses SalvageItem (with a key variant when DoesSalvageRequireKey).
- Code comment: these confirmations are entirely a UI concept; the server must enforce delete/salvage rules itself.
- Stack split via BagWindow:StartSplitStack(item, n) with 1..stack-1.
- ImprovedSalvage (RequestSalvageAll) lists inventory items with CanSalvage() and not CanAutoSalvage(), and salvages the selected one via a SalvageItem confirm button (item:GetInventoryId()).
- Shows the CraftingImprint tutorial when GetUniversalSchematicsOwned is non-empty.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChallengeUpdated](../events/C.md#ev-challengeupdated) | traced (direct) | ServerChallengeUpdate |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [DragDropSysBegin](../events/D.md#ev-dragdropsysbegin) | unknown |  |
| [DragDropSysEnd](../events/D.md#ev-dragdropsysend) | unknown |  |
| [GenerciEvent_CostumesWindowClosed](../events/G.md#ev-genercievent-costumeswindowclosed) | addon (Lua generic event) |  |
| [GenerciEvent_CostumesWindowOpened](../events/G.md#ev-genercievent-costumeswindowopened) | addon (Lua generic event) |  |
| [GenericEvent_LoadItemPreview](../events/G.md#ev-genericevent-loaditempreview) | addon (Lua generic event) |  |
| [GenericEvent_SplitItemStack](../events/G.md#ev-genericevent-splititemstack) | addon (Lua generic event) |  |
| [GuildBank_ShowPersonalInventory](../events/G.md#ev-guildbank-showpersonalinventory) | addon (Lua generic event) |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [InterfaceMenu_ToggleInventory](../events/I.md#ev-interfacemenu-toggleinventory) | addon (Lua generic event) |  |
| [InvokeVendorWindow](../events/I.md#ev-invokevendorwindow) | traced (direct) | ServerVendorItemsUpdated |
| [LevelUpUnlock_Inventory_Salvage](../events/L.md#ev-levelupunlock-inventory-salvage) | unknown |  |
| [LevelUpUnlock_Path_Item](../events/L.md#ev-levelupunlock-path-item) | unknown |  |
| [LootStackItemSentToTradeskillBag](../events/L.md#ev-lootstackitemsenttotradeskillbag) | addon (Lua generic event) |  |
| [PlayerEquippedItemChanged](../events/P.md#ev-playerequippeditemchanged) | traced (direct) | ServerItemSwap |
| [PlayerPathMissionUpdate](../events/P.md#ev-playerpathmissionupdate) | traced (direct) | ServerQuestSpellShortcut, ServerPathSoldierHoldoutEnd, ServerPathMissionActivate |
| [PlayerPathRefresh](../events/P.md#ev-playerpathrefresh) | traced (direct) | ServerPathRefresh, ServerPathSetCurrentEpisode, ServerChangeWorld |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [QuestObjectiveUpdated](../events/Q.md#ev-questobjectiveupdated) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [QuestStateChanged](../events/Q.md#ev-queststatechanged) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [RequestSalvageAll](../events/R.md#ev-requestsalvageall) | addon (Lua generic event) |  |
| [SalvageKeyRequiresConfirm](../events/S.md#ev-salvagekeyrequiresconfirm) | client-internal |  |
| [ShowBank](../events/S.md#ev-showbank) | client (NPC interaction) | NPC interaction: Bank open |
| [ShowInventory](../events/S.md#ev-showinventory) | client-internal |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [SupplySatchelClosed](../events/S.md#ev-supplysatchelclosed) | addon (Lua generic event) |  |
| [SupplySatchelOpen](../events/S.md#ev-supplysatchelopen) | addon (Lua generic event) |  |
| [ToggleInventory](../events/T.md#ev-toggleinventory) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_CostumeUnlock](../events/G.md#ev-genericevent-costumeunlock), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [RequestSalvageAll](../events/R.md#ev-requestsalvageall), [ToggleTradeskillInventoryFromBag](../events/T.md#ev-toggletradeskillinventoryfrombag), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTier](../libraries/AccountItemLib.md#fn-getpremiumtier) | 1 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 34 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [BagWindow](../libraries/BagWindow.md) | [GetBagItem](../libraries/BagWindow.md#m-getbagitem) | 1 |  |
| [BagWindow](../libraries/BagWindow.md) | [MarkAllItemsAsSeen](../libraries/BagWindow.md#m-markallitemsasseen) | 1 |  |
| [BagWindow](../libraries/BagWindow.md) | [SetItemSortComparer](../libraries/BagWindow.md#m-setitemsortcomparer) | 5 |  |
| [BagWindow](../libraries/BagWindow.md) | [SetSort](../libraries/BagWindow.md#m-setsort) | 6 |  |
| [BagWindow](../libraries/BagWindow.md) | [SetSquareSize](../libraries/BagWindow.md#m-setsquaresize) | 1 |  |
| [BagWindow](../libraries/BagWindow.md) | [StartSplitStack](../libraries/BagWindow.md#m-startsplitstack) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 3 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 4 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 18 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostume](../libraries/CostumeWindow.md#m-setcostume) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetSheathed](../libraries/CostumeWindow.md#m-setsheathed) | 3 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetUniversalSchematicsOwned](../libraries/CraftingLib.md#fn-getuniversalschematicsowned) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [SalvageKeyCount](../libraries/GameLib.md#fn-salvagekeycount) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 9 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 4 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 2 |  |
| [Item](../libraries/Item.md) | [CanAutoSalvage](../libraries/Item.md#fn-canautosalvage) | 2 |  |
| [Item](../libraries/Item.md) | [CanDelete](../libraries/Item.md#fn-candelete) | 1 |  |
| [Item](../libraries/Item.md) | [CanEquip](../libraries/Item.md#fn-canequip) | 1 |  |
| [Item](../libraries/Item.md) | [CanSalvage](../libraries/Item.md#fn-cansalvage) | 3 |  |
| [Item](../libraries/Item.md) | [GetBagSlots](../libraries/Item.md#fn-getbagslots) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 2 |  |
| [Item](../libraries/Item.md) | [GetInventoryId](../libraries/Item.md#fn-getinventoryid) | 3 |  |
| [Item](../libraries/Item.md) | [GetItemCategoryName](../libraries/Item.md#fn-getitemcategoryname) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemFromInventoryLoc](../libraries/Item.md#fn-getitemfrominventoryloc) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 7 |  |
| [Item](../libraries/Item.md) | [GetItemType](../libraries/Item.md#fn-getitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemTypeName](../libraries/Item.md#fn-getitemtypename) | 1 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 1 |  |
| [Item](../libraries/Item.md) | [GetVirtualItems](../libraries/Item.md#fn-getvirtualitems) | 1 |  |
| [Item](../libraries/Item.md) | [IsEquippable](../libraries/Item.md#fn-isequippable) | 2 |  |
| [Item](../libraries/Item.md) | [PlayEquipSound](../libraries/Item.md#fn-playequipsound) | 2 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 6 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetInventoryItems](../libraries/Unit.md#m-getinventoryitems) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 5 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 5 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 126 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 19 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 8 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 3 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 6 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 4 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 17 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 10 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 2 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 40 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 3 |  |

## Window events used in its forms

`ButtonSignal` (16), `ButtonCheck` (13), `ButtonUncheck` (4), `WindowClosed` (4), `SalvageItemRequested` (3), `GenerateTooltip` (3), `DragDrop` (3), `QueryDragDrop` (3), `DragDropTargetNotify` (3), `DragDropNothingCursor` (2), `DragDropCancel` (2), `ItemClick` (1), `WindowMove` (1), `DeleteItemRequested` (1)
