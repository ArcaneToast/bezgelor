# ContextMenuItem

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Right-click item context menu: link to chat, preview or dressing room, split stack, edit runes, unlock costume, decor preview.

*Files:* `ContextMenuItem.lua`, `ContextMenuItem.xml`, `toc.xml` · 151 lines of Lua

## Notable logic

- Opened by ToggleItemContextMenu(item); Shift-click on a stack goes straight to SplitItemStack
- Options are validated against item properties (rune slots, costume unlock eligibility, previewable for this race)

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [DecorPreviewOpen](../events/D.md#ev-decorpreviewopen) | client-internal |  |
| [GenericEvent_ContextMenuItem](../events/G.md#ev-genericevent-contextmenuitem) | addon (Lua generic event) |  |
| [ItemLink](../events/I.md#ev-itemlink) | client-internal |  |
| [ShowItemInDressingRoom](../events/S.md#ev-showitemindressingroom) | client-internal |  |
| [SplitItemStack](../events/S.md#ev-splititemstack) | client-internal |  |
| [ToggleItemContextMenu](../events/T.md#ev-toggleitemcontextmenu) | client-internal |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_CostumeUnlock](../events/G.md#ev-genericevent-costumeunlock), [GenericEvent_LinkItemToChat](../events/G.md#ev-genericevent-linkitemtochat), [GenericEvent_LoadDecorPreview](../events/G.md#ev-genericevent-loaddecorpreview), [GenericEvent_LoadItemPreview](../events/G.md#ev-genericevent-loaditempreview), [GenericEvent_RightClick_OpenEngraving](../events/G.md#ev-genericevent-rightclick-openengraving), [GenericEvent_SplitItemStack](../events/G.md#ev-genericevent-splititemstack)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 8 |  |
| [Item](../libraries/Item.md) | [GetCostumeUnlockInfo](../libraries/Item.md#m-getcostumeunlockinfo) | 1 |  |
| [Item](../libraries/Item.md) | [GetHousingDecorInfoId](../libraries/Item.md#fn-gethousingdecorinfoid) | 1 |  |
| [Item](../libraries/Item.md) | [GetInventoryId](../libraries/Item.md#fn-getinventoryid) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemType](../libraries/Item.md#fn-getitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetRuneSlots](../libraries/Item.md#m-getruneslots) | 1 |  |
| [Item](../libraries/Item.md) | [GetSlot](../libraries/Item.md#fn-getslot) | 2 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetRaceId](../libraries/Unit.md#m-getraceid) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 5 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 5 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (5), `WindowClosed` (1)
