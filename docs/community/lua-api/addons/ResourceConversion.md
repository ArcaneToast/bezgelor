# ResourceConversion

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Resource conversion NPC window: convert items/account currency into other items or reputation in multiples of a source count.

*Files:* `ResourceConversion.lua`, `ResourceConversion.xml`, `toc.xml` · 312 lines of Lua

## Server-driven state it needs

- ResourceConversionOpen(unitVendor) / ResourceConversionClose
- unitVendor:GetResourceConversions(): idConversion, eType (Unit.CodeEnumResourceConversionType Item2Item/Item2Rep/AccountCurrency2Rep), itemSource, itemTarget, nSourceCount, nTargetCount, nAvailableCount, strName, accountCurrencyTooltip
- UpdateInventory and AccountCurrencyChanged (full redraw)

## Notable logic

- Interaction types 0x28 ConvertItem and 0x29 ConvertRep: client fires ResourceConversionOpen itself.
- Slider/edit box limits conversions to nAvailableCount / nSourceCount; rows with nAvailableCount == 0 are blacked out.
- Convert: unitVendor:ConvertResource(idConversion, nConversions * nSourceCount) (passes total source units); -> opcode 0x0d7 (traced).
- No result event: the window simply rebuilds on UpdateInventory/AccountCurrencyChanged, so the server must update inventory/currency (and nAvailableCount) for feedback.
- Close calls Event_CancelConverting.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [ResourceConversionClose](../events/R.md#ev-resourceconversionclose) | client (NPC interaction) | NPC interaction: ConvertItem close, ConvertRep close |
| [ResourceConversionOpen](../events/R.md#ev-resourceconversionopen) | client (NPC interaction) | NPC interaction: ConvertItem open, ConvertRep open |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 12 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 5 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelConverting](../libraries/Global.md#fn-event-cancelconverting) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 10 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [ConvertResource](../libraries/Unit.md#m-convertresource) | 1 | Msg_0x0D7 |
| [Unit](../libraries/Unit.md) | [GetResourceConversions](../libraries/Unit.md#m-getresourceconversions) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 8 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 54 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 10 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 9 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 7 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 18 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipDocSecondary](../libraries/Window.md#m-settooltipdocsecondary) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 4 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (2), `ButtonDown` (2), `WindowClosed` (1), `SliderBarChanged` (1), `EditBoxChanged` (1), `EditBoxReturn` (1), `MouseButtonDown` (1)
