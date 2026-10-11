# Util

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Shared Lua utilities loaded for other addons: string and time helpers, TableUtil:Copy, a Queue class, a Promise implementation and the ItemWindowSubclass window subclass.

*Files:* `ItemWindowSubclass.lua`, `Promise.lua`, `Util.lua`, `toc.xml` · 613 lines of Lua

## Notable logic

- Defines globals (ConvertSecondsToTimer, GetPluralizeActor, FixXMLString, TableUtil, Queue, Promise) that many addons depend on

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ContextMenuItem](../events/G.md#ev-genericevent-contextmenuitem)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [IsAltKeyDown](../libraries/Apollo.md#fn-isaltkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [IsControlKeyDown](../libraries/Apollo.md#fn-iscontrolkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [IsShiftKeyDown](../libraries/Apollo.md#fn-isshiftkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterWindowSubclass](../libraries/Apollo.md#fn-registerwindowsubclass) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 8 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Item](../libraries/Item.md) | [GetDetailedInfo](../libraries/Item.md#fn-getdetailedinfo) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [Item](../libraries/Item.md) | [isData](../libraries/Item.md#fn-isdata) | 2 |  |
| [Item](../libraries/Item.md) | [isInstance](../libraries/Item.md#fn-isinstance) | 2 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [Remove](../libraries/ScreenModelActor.md#m-remove) | 1 |  |
| [Window](../libraries/Window.md) | [AddEventHandler](../libraries/Window.md#m-addeventhandler) | 1 |  |
| [Window](../libraries/Window.md) | [AddPixie](../libraries/Window.md#m-addpixie) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetWindowSubclass](../libraries/Window.md#m-setwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [UpdatePixie](../libraries/Window.md#m-updatepixie) | 1 |  |
