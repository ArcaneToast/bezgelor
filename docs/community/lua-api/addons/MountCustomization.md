# MountCustomization

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Collectibles tab listing mounts and hoverboards, with a preview and flair customization per slot.

*Files:* `MountCustomization.lua`, `MountCustomization.xml`, `toc.xml` · 490 lines of Lua

## Server-driven state it needs

- CollectiblesLib.GetMountList() (nId, nSpellId, strName, bIsKnown, bIsHoverboard, nPreviewCreatureId...)
- PetCustomizationLib.CanCustomize/GetCustomization(PetType, spellId), GetUnlockedPetFlairByType(eFlairType) with GetUnlockCount
- Events: MountUnlocked, PetFlairUnlocked, StoreLinksRefresh

## Notable logic

- Selecting a flair calls customization:SetFlairInSlot(flair, slot) -> ClientPetCustomisation (traced; ClearFlairInSlot sends the same message).
- Ground-mount side flair with an unlock count of 1 cannot be on both Left and Right at once. The UI rebalances the opposite list.
- Customization is allowed only for known mounts where CanCustomize is true.
- MountUnlocked rebuilds the list (ServerUnlockMount 0x129 -> MountUnlocked per trace).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_CollectablesClose](../events/G.md#ev-genericevent-collectablesclose) | addon (Lua generic event) |  |
| [GenericEvent_CollectablesReady](../events/G.md#ev-genericevent-collectablesready) | addon (Lua generic event) |  |
| [GenericEvent_MountsChecked](../events/G.md#ev-genericevent-mountschecked) | unknown |  |
| [GenericEvent_MountsUnchecked](../events/G.md#ev-genericevent-mountsunchecked) | unknown |  |
| [MountUnlocked](../events/M.md#ev-mountunlocked) | traced (direct) | ServerUnlockMount |
| [PetFlairUnlocked](../events/P.md#ev-petflairunlocked) | client-internal |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_RegisterCollectableWindow](../events/G.md#ev-genericevent-registercollectablewindow), [GenericEvent_RequestCollectablesReady](../events/G.md#ev-genericevent-requestcollectablesready)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [BeginDragDrop](../libraries/Apollo.md#fn-begindragdrop) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 7 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 4 |  |
| [CollectiblesLib](../libraries/CollectiblesLib.md) | [GetMountList](../libraries/CollectiblesLib.md#fn-getmountlist) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetAttachment](../libraries/CostumeWindow.md#m-setattachment) | 4 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [ClearText](../libraries/EditBox.md#m-cleartext) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [PetCustomization](../libraries/PetCustomization.md) | [ClearFlairInSlot](../libraries/PetCustomization.md#m-clearflairinslot) | 1 | ClientPetCustomisation |
| [PetCustomization](../libraries/PetCustomization.md) | [GetPreviewAttachSlot](../libraries/PetCustomization.md#m-getpreviewattachslot) | 3 |  |
| [PetCustomization](../libraries/PetCustomization.md) | [GetSlotFlair](../libraries/PetCustomization.md#m-getslotflair) | 2 |  |
| [PetCustomization](../libraries/PetCustomization.md) | [SetFlairInSlot](../libraries/PetCustomization.md#m-setflairinslot) | 1 | ClientPetCustomisation |
| [PetCustomizationLib](../libraries/PetCustomizationLib.md) | [CanCustomize](../libraries/PetCustomizationLib.md#fn-cancustomize) | 4 |  |
| [PetCustomizationLib](../libraries/PetCustomizationLib.md) | [GetCustomization](../libraries/PetCustomizationLib.md#fn-getcustomization) | 4 |  |
| [PetCustomizationLib](../libraries/PetCustomizationLib.md) | [GetUnlockedPetFlairByType](../libraries/PetCustomizationLib.md#fn-getunlockedpetflairbytype) | 1 |  |
| [PetFlair](../libraries/PetFlair.md) | [GetFlairType](../libraries/PetFlair.md#m-getflairtype) | 2 |  |
| [PetFlair](../libraries/PetFlair.md) | [GetItemDisplay](../libraries/PetFlair.md#m-getitemdisplay) | 2 |  |
| [PetFlair](../libraries/PetFlair.md) | [GetUnlockCount](../libraries/PetFlair.md#m-getunlockcount) | 5 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 6 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 70 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 7 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 17 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 6 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 2 |  |
| [Window](../libraries/Window.md) | [GetSprite](../libraries/Window.md#m-getsprite) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 10 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 5 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 4 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 20 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (3), `ButtonSignal` (3), `ButtonHoldBegin` (2), `ButtonUp` (2), `ButtonUpCancel` (2), `ButtonUncheck` (2), `ModelLoaded` (1), `EditBoxChanged` (1), `QueryBeginDragDrop` (1)
