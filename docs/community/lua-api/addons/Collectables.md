# Collectables

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Tabbed container window ('Collectibles') that hosts the VanityPets and MountCustomization pages.

*Files:* `Collectables.lua`, `Collectables.xml`, `toc.xml` · 195 lines of Lua

## Server-driven state it needs

- None directly; child addons register their tabs through GenericEvent_RegisterCollectableWindow

## Notable logic

- Fires GenericEvent_CollectablesReady(container) when loaded or on GenericEvent_RequestCollectablesReady. Tab check/uncheck fires GenericEvent_<Tab>Checked / <Tab>Unchecked.
- Opened by ToggleCollectiblesWindow, GenericEvent_ToggleCollectiblesWindow or GenericEvent_OpenTo<Tab>. Close fires GenericEvent_CollectablesClose.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_CloseCollectablesWindow](../events/G.md#ev-genericevent-closecollectableswindow) | addon (Lua generic event) |  |
| [GenericEvent_OpenCollectables](../events/G.md#ev-genericevent-opencollectables) | addon (Lua generic event) |  |
| [GenericEvent_OpenTo](../events/G.md#ev-genericevent-opento) | unknown |  |
| [GenericEvent_RegisterCollectableWindow](../events/G.md#ev-genericevent-registercollectablewindow) | addon (Lua generic event) |  |
| [GenericEvent_RequestCollectablesReady](../events/G.md#ev-genericevent-requestcollectablesready) | addon (Lua generic event) |  |
| [GenericEvent_ToggleCollectiblesWindow](../events/G.md#ev-genericevent-togglecollectibleswindow) | unknown |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [ToggleCollectiblesWindow](../events/T.md#ev-togglecollectibleswindow) | client-internal |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_](../events/G.md#ev-genericevent), [GenericEvent_CollectablesClose](../events/G.md#ev-genericevent-collectablesclose), [GenericEvent_CollectablesReady](../events/G.md#ev-genericevent-collectablesready), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 9 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 8 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 3 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorPoints](../libraries/Window.md#m-setanchorpoints) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`WindowClosed` (1), `ButtonSignal` (1), `ButtonCheck` (1)
