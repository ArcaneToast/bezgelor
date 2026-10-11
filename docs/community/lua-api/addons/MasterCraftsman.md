# MasterCraftsman

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Master Craftsman NPC window listing owned universal schematic items (e.g. crafting vouchers) and starting a universal circuit craft.

*Files:* `MasterCraftsman.lua`, `MasterCraftsman.xml`, `toc.xml` · 233 lines of Lua

## Server-driven state it needs

- MasterCraftsmanOpen / MasterCraftsmanClose events
- CraftingLib.GetUniversalSchematicsOwned() (list of Item objects)
- CraftingUpdateCurrent and GetCurrentCraft (to hand off to the Crafting window)

## Notable logic

- Interaction type 0x57 MasterCraftsman: client fires MasterCraftsmanOpen itself; close via MasterCraftsmanClose.
- On open, if a craft is already in progress it fires GenericEvent_CraftFromPL to resume instead of listing.
- Craft button calls CraftingLib.CraftItem(item) with the selected Item object (not a schematic id).
- The window waits for CraftingUpdateCurrent with a non-zero current schematic, then fires GenericEvent_StartCircuitCraft and closes; no reply means the window just sits there.
- Items whose equip prerequisites fail (IsEquippable and not CanEquip) are shown in red but still craftable.
- On close, Event_CancelMasterCraftsman unless the current craft is a universal schematic.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CraftingUpdateCurrent](../events/C.md#ev-craftingupdatecurrent) | unknown |  |
| [MasterCraftsmanClose](../events/M.md#ev-mastercraftsmanclose) | client (NPC interaction) | NPC interaction: MasterCraftsman close |
| [MasterCraftsmanOpen](../events/M.md#ev-mastercraftsmanopen) | client (NPC interaction) | NPC interaction: MasterCraftsman open |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_CraftFromPL](../events/G.md#ev-genericevent-craftfrompl), [GenericEvent_StartCircuitCraft](../events/G.md#ev-genericevent-startcircuitcraft)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [AddAddonErrorText](../libraries/Apollo.md#fn-addaddonerrortext) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 3 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [CraftItem](../libraries/CraftingLib.md#fn-craftitem) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetCurrentCraft](../libraries/CraftingLib.md#fn-getcurrentcraft) | 4 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetSchematicInfo](../libraries/CraftingLib.md#fn-getschematicinfo) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetUniversalSchematicsOwned](../libraries/CraftingLib.md#fn-getuniversalschematicsowned) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelMasterCraftsman](../libraries/Global.md#fn-event-cancelmastercraftsman) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Item](../libraries/Item.md) | [CanEquip](../libraries/Item.md#fn-canequip) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 5 |  |
| [Item](../libraries/Item.md) | [GetItemTypeName](../libraries/Item.md#fn-getitemtypename) | 1 |  |
| [Item](../libraries/Item.md) | [IsEquippable](../libraries/Item.md#fn-isequippable) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 13 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 5 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 3 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 4 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 5 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (2), `WindowClosed` (1), `ButtonCheck` (1), `GenerateTooltip` (1)
