# RuneSets

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Character-window panel listing active rune set bonuses from equipped items.

*Files:* `RuneSets.lua`, `RuneSets.xml`, `toc.xml` · 123 lines of Lua

## Server-driven state it needs

- Item.GetSetBonuses() (strName, nPower, nMaxPower, arBonuses with nPower, bIsActive, splBonus, eProperty, nValue/nScalar, strName, strFlavor)
- UpdateRuneSets, PlayerEquippedItemChanged, ItemModified

## Notable logic

- Drawn on UpdateRuneSets(wndParent); redrawn on PlayerEquippedItemChanged/ItemModified only while visible.
- Purely client-side computation from equipped items' rune data; no requests.
- Bonuses sorted by nPower; active ones colored ItemQuality_Good.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ItemModified](../events/I.md#ev-itemmodified) | traced (direct) | Msg_0x07E, Msg_0x56B, Msg_0x56D |
| [PlayerEquippedItemChanged](../events/P.md#ev-playerequippeditemchanged) | traced (direct) | ServerItemSwap |
| [ToggleCharacterWindow](../events/T.md#ev-togglecharacterwindow) | client-internal |  |
| [UpdateRuneSets](../events/U.md#ev-updaterunesets) | addon (Lua generic event) |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [Item](../libraries/Item.md) | [GetPropertyName](../libraries/Item.md#fn-getpropertyname) | 1 |  |
| [Item](../libraries/Item.md) | [GetSetBonuses](../libraries/Item.md#fn-getsetbonuses) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 5 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 4 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`WindowClosed` (1)
