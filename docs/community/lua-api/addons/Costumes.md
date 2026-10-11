# Costumes

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

The Holo-Wardrobe. Players edit and save costumes (item per slot, visibility, dye channels), equip a costume, unlock gear into the wardrobe, and forget unlocked items. The same window edits Housing mannequins.

*Files:* `Costumes.lua`, `Costumes.xml`, `toc.xml` · 2072 lines of Lua

## Server-driven state it needs

- CostumesLib.GetCostume(idx), GetCostumeIndex, GetCostumeCount, GetCostumeMaxCount, GetActiveMannequinCostume
- CostumesLib.GetUnlockedSlotItems(slot, bShowUnusable) and GetUnlockItemCount() {nCurrent, nMax}
- Known dyes (GameLib.GetKnownDyes), costume equip cooldown (CostumesLib.GetCostumeCooldownTimeRemaining)
- Credits and ServiceToken balance; entitlements CostumeSlots and AdditionalCostumeUnlocks
- Events: CostumeSaveResult, CostumeUnlockResult, CostumeForgetResult, CostumeCooldownComplete, DyeLearned, AppearanceChanged, PlayerEquippedItemChanged, HousingMannequinOpen/Close, entitlement updates

## Notable logic

- Opened by GenericEvent_OpenCostumes or ToggleHoloWardrobeWindow. HousingMannequinOpen opens mannequin mode, which uses GameLib.GetTargetUnit() as the preview unit and CostumesLib.GetActiveMannequinCostume().
- All edits are local to the Costume object (SetSlotItem, SetSlotDyes, SetSlotVisible). Cost comes from GetCostOfChanges(false) for credits and GetCostOfChanges(true) for service tokens. Save is a confirm button with action SaveCostumeChanges(costume, bUseServiceTokens).
- CostumeSaveResult(eCostumeType, nCostumeIdx, eResult): Saving is ignored. Saved re-fetches the costume object and resets the editor. Other results show a CostumesLib.CostumeSaveResult string for 2s.
- Equip calls CostumesLib.SetCostumeIndex(idx) and fires the CostumeSet event itself. If GetCostumeCooldownTimeRemaining() > 0, Equip is disabled until CostumeCooldownComplete.
- Item unlock (GenericEvent_CostumeUnlock from inventory or context menu) accepts only Weapon/Armor/Costume families. It blocks bUnlocked, !bCanUnlock and nCurrent >= nMax, and warns when credits fall short of monUnlockCost. Confirm action is UnlockCostumeItem(inventoryId).
- Forget uses confirm action ForgetCostumeItem(itemId). CostumeForgetResult ForgetItemSuccess rebuilds the slot list; other results except ForgetRequested show an error.
- Dye id 0 means 'remove dye'. Closes on ChangeWorld, HousingMannequinClose and CloseVendorWindow.
- The service-token save path opens ServiceTokenConfirmation with strEventName ServiceTokenClosed_Costumes.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [AppearanceChanged](../events/A.md#ev-appearancechanged) | unknown |  |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [CloseVendorWindow](../events/C.md#ev-closevendorwindow) | client (NPC interaction) | NPC interaction: Vendor close |
| [CostumeCooldownComplete](../events/C.md#ev-costumecooldowncomplete) | unknown |  |
| [CostumeForgetResult](../events/C.md#ev-costumeforgetresult) | traced (direct) | ServerCostumeItemUnlockMultiple, ServerCostumeItemUnlock |
| [CostumeSaveResult](../events/C.md#ev-costumesaveresult) | traced (direct) | ServerCostumeSaveResult |
| [CostumeSet](../events/C.md#ev-costumeset) | addon (Lua generic event) |  |
| [CostumeUnlockResult](../events/C.md#ev-costumeunlockresult) | traced (direct) | ServerCostumeItemUnlockMultiple, ServerCostumeItemUnlock |
| [DyeLearned](../events/D.md#ev-dyelearned) | client-internal |  |
| [GenericEvent_CostumeUnlock](../events/G.md#ev-genericevent-costumeunlock) | addon (Lua generic event) |  |
| [GenericEvent_OpenCostumes](../events/G.md#ev-genericevent-opencostumes) | addon (Lua generic event) |  |
| [GenericEvent_ToggleCostumes](../events/G.md#ev-genericevent-togglecostumes) | unknown |  |
| [HousingMannequinClose](../events/H.md#ev-housingmannequinclose) | client (NPC interaction) | NPC interaction: HousingMannequin close |
| [HousingMannequinOpen](../events/H.md#ev-housingmannequinopen) | client (NPC interaction) | NPC interaction: HousingMannequin open |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [PlayerEquippedItemChanged](../events/P.md#ev-playerequippeditemchanged) | traced (direct) | ServerItemSwap |
| [ServiceTokenClosed_Costumes](../events/S.md#ev-servicetokenclosed-costumes) | unknown |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [ToggleHoloWardrobeWindow](../events/T.md#ev-toggleholowardrobewindow) | client-internal |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[CostumeSet](../events/C.md#ev-costumeset), [GenerciEvent_CostumesWindowClosed](../events/G.md#ev-genercievent-costumeswindowclosed), [GenerciEvent_CostumesWindowOpened](../events/G.md#ev-genercievent-costumeswindowopened), [GenericEvent_ServiceTokenPrompt](../events/G.md#ev-genericevent-servicetokenprompt), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetMaxEntitlementCount](../libraries/AccountItemLib.md#fn-getmaxentitlementcount) | 1 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 63 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 25 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 13 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 2 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 4 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 5 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 21 |  |
| [Button](../libraries/Button.md) | [SetNormalTextColor](../libraries/Button.md#m-setnormaltextcolor) | 1 |  |
| [Costume](../libraries/Costume.md) | [DiscardChanges](../libraries/Costume.md#m-discardchanges) | 1 |  |
| [Costume](../libraries/Costume.md) | [GetCostOfChanges](../libraries/Costume.md#m-getcostofchanges) | 2 |  |
| [Costume](../libraries/Costume.md) | [GetSlotDyes](../libraries/Costume.md#m-getslotdyes) | 2 |  |
| [Costume](../libraries/Costume.md) | [GetSlotItem](../libraries/Costume.md#m-getslotitem) | 6 |  |
| [Costume](../libraries/Costume.md) | [HasChanges](../libraries/Costume.md#m-haschanges) | 4 |  |
| [Costume](../libraries/Costume.md) | [IsSlotVisible](../libraries/Costume.md#m-isslotvisible) | 3 |  |
| [Costume](../libraries/Costume.md) | [SetSlotDyes](../libraries/Costume.md#m-setslotdyes) | 1 |  |
| [Costume](../libraries/Costume.md) | [SetSlotItem](../libraries/Costume.md#m-setslotitem) | 3 |  |
| [Costume](../libraries/Costume.md) | [SetSlotVisible](../libraries/Costume.md#m-setslotvisible) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [RemoveItem](../libraries/CostumeWindow.md#m-removeitem) | 3 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostume](../libraries/CostumeWindow.md#m-setcostume) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 8 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItemDye](../libraries/CostumeWindow.md#m-setitemdye) | 3 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetSheathed](../libraries/CostumeWindow.md#m-setsheathed) | 3 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetActiveMannequinCostume](../libraries/CostumesLib.md#fn-getactivemannequincostume) | 2 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostume](../libraries/CostumesLib.md#fn-getcostume) | 4 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostumeCooldownTimeRemaining](../libraries/CostumesLib.md#fn-getcostumecooldowntimeremaining) | 2 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostumeCount](../libraries/CostumesLib.md#fn-getcostumecount) | 1 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostumeIndex](../libraries/CostumesLib.md#fn-getcostumeindex) | 2 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostumeMaxCount](../libraries/CostumesLib.md#fn-getcostumemaxcount) | 1 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetUnlockItemCount](../libraries/CostumesLib.md#fn-getunlockitemcount) | 7 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetUnlockedSlotItems](../libraries/CostumesLib.md#fn-getunlockedslotitems) | 4 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [SetCostumeIndex](../libraries/CostumesLib.md#fn-setcostumeindex) | 2 | ClientCostumeSet |
| [GameLib](../libraries/GameLib.md) | [GetKnownDyes](../libraries/GameLib.md#fn-getknowndyes) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 7 |  |
| [GameLib](../libraries/GameLib.md) | [GetTargetUnit](../libraries/GameLib.md#fn-gettargetunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelHousingMannequin](../libraries/Global.md#fn-event-cancelhousingmannequin) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 7 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 10 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetMannequinPose](../libraries/HousingLib.md#fn-getmannequinpose) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetMannequinPoseList](../libraries/HousingLib.md#fn-getmannequinposelist) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [SetMannequinPose](../libraries/HousingLib.md#fn-setmannequinpose) | 1 | ClientHousingDecorUpdate |
| [Item](../libraries/Item.md) | [GetAvailableDyeChannel](../libraries/Item.md#fn-getavailabledyechannel) | 2 |  |
| [Item](../libraries/Item.md) | [GetCostumeUnlockInfo](../libraries/Item.md#m-getcostumeunlockinfo) | 9 |  |
| [Item](../libraries/Item.md) | [GetInventoryId](../libraries/Item.md#fn-getinventoryid) | 3 |  |
| [Item](../libraries/Item.md) | [GetItemCategory](../libraries/Item.md#fn-getitemcategory) | 3 |  |
| [Item](../libraries/Item.md) | [GetItemFamily](../libraries/Item.md#fn-getitemfamily) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemFromInventoryLoc](../libraries/Item.md#fn-getitemfrominventoryloc) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 5 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 3 |  |
| [Item](../libraries/Item.md) | [GetRequiredClass](../libraries/Item.md#fn-getrequiredclass) | 1 |  |
| [Item](../libraries/Item.md) | [GetSlot](../libraries/Item.md#fn-getslot) | 4 |  |
| [Item](../libraries/Item.md) | [IsDeprecated](../libraries/Item.md#m-isdeprecated) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 7 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Money](../libraries/Money.md) | [GetAccountCurrencyType](../libraries/Money.md#m-getaccountcurrencytype) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 1 |  |
| [Money](../libraries/Money.md) | [SetAccountCurrencyType](../libraries/Money.md#m-setaccountcurrencytype) | 1 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 3 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 3 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetClassId](../libraries/Unit.md#m-getclassid) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetEquippedItems](../libraries/Unit.md#m-getequippeditems) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetGender](../libraries/Unit.md#m-getgender) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetInventoryItems](../libraries/Unit.md#m-getinventoryitems) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 6 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 5 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 24 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 200 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 5 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 42 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 5 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 10 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 7 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 5 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 4 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 4 |  |
| [Window](../libraries/Window.md) | [IsEnabled](../libraries/Window.md#m-isenabled) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 6 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 25 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 6 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 28 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 8 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltipForm](../libraries/Window.md#m-settooltipform) | 2 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 62 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (23), `ButtonCheck` (14), `ButtonUncheck` (9), `WindowClosed` (5), `GenerateTooltip` (2), `MouseButtonDown` (1), `EditBoxChanged` (1), `QueryDragDrop` (1), `DragDrop` (1), `WindowKeyEscape` (1)
