# InterfaceMenuList

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Bottom-left main menu bar listing addon windows, with alert badges, store and marketplace buttons and keybind hints.

*Files:* `InterfaceMenuList.lua`, `InterfaceMenuList.xml`, `toc.xml` · 541 lines of Lua

## Server-driven state it needs

- AccountCurrencyChanged for the NCoin/Omnibit display

## Notable logic

- Addons register themselves with Event_FireGenericEvent('InterfaceMenuList_NewAddOn', name, {toggleEvent, keybind, icon}) and raise badges with InterfaceMenuList_AlertAddOn
- Store buttons call GameLib.OpenStore or GameLib.OpenFortunes

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [ApplicationWindowSizeChanged](../events/A.md#ev-applicationwindowsizechanged) | unknown |  |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [InterfaceMenuList_AlertAddOn](../events/I.md#ev-interfacemenulist-alertaddon) | addon (Lua generic event) |  |
| [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon) | addon (Lua generic event) |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded), [OpenDailyLogin](../events/O.md#ev-opendailylogin), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [StringToLower](../libraries/Apollo.md#fn-stringtolower) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [OpenFortunes](../libraries/GameLib.md#fn-openfortunes) | 1 | ClientFortuneNotifyStorefront, ClientFortuneNotifyGame |
| [GameLib](../libraries/GameLib.md) | [OpenStore](../libraries/GameLib.md#fn-openstore) | 3 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 5 |  |
| [Global](../libraries/Global.md) | [InvokeOptionsScreen](../libraries/Global.md#fn-invokeoptionsscreen) | 4 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 7 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 73 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 6 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 4 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 3 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 8 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 9 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (8), `MouseExit` (3), `ButtonCheck` (2), `ButtonUncheck` (1), `MouseEnter` (1), `EditBoxChanged` (1), `WindowShow` (1), `WindowClosed` (1)
