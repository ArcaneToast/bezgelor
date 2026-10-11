# Keybinding

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Keybinding editor (/keybind) for input actions across account, character and default key sets.

*Files:* `Keybind.lua`, `KeybindingForms.xml`, `toc.xml` · 1317 lines of Lua

## Server-driven state it needs

- KeyBindingUpdated fires when the server has sent the key set; GameLib.SetCurrInputKeySet returns false until that arrives

## Notable logic

- Key sets are Default1, Account and Character (CodeEnumInputSets); custom sets are stored server-side
- Saving uses the protected ActionConfirmButton type SaveKeyBinding; GameLib.CanEditKeySet blocks edits to default sets
- Game input is paused while capturing a key (GameLib.PauseGameActionInput)

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [InterfaceMenu_Keybindings](../events/I.md#ev-interfacemenu-keybindings) | unknown |  |
| [KeyBindingUpdated](../events/K.md#ev-keybindingupdated) | traced (direct) | BiInputKeySet |
| [MouseButtonUp](../events/M.md#ev-mousebuttonup) | unknown |  |
| [MouseWheel](../events/M.md#ev-mousewheel) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[KeybindInterfaceClosed](../events/K.md#ev-keybindinterfaceclosed), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetMetaKeysDown](../libraries/Apollo.md#fn-getmetakeysdown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetMouseTargetWindow](../libraries/Apollo.md#fn-getmousetargetwindow) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 26 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [GetContentId](../libraries/Button.md#m-getcontentid) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 12 |  |
| [GameLib](../libraries/GameLib.md) | [CanEditKeySet](../libraries/GameLib.md#fn-caneditkeyset) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrInputKeySet](../libraries/GameLib.md#fn-getcurrinputkeyset) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetInputActionCategories](../libraries/GameLib.md#fn-getinputactioncategories) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetInputKeyNameText](../libraries/GameLib.md#fn-getinputkeynametext) | 12 |  |
| [GameLib](../libraries/GameLib.md) | [GetInputKeySet](../libraries/GameLib.md#fn-getinputkeyset) | 2 | ClientRequestInputKeySet |
| [GameLib](../libraries/GameLib.md) | [GetKeyBindings](../libraries/GameLib.md#fn-getkeybindings) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [IsKeyBindable](../libraries/GameLib.md#fn-iskeybindable) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [PauseGameActionInput](../libraries/GameLib.md#fn-pausegameactioninput) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [SetCurrInputKeySet](../libraries/GameLib.md#fn-setcurrinputkeyset) | 2 | ClientSetInputKeySet, ClientRequestInputKeySet |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [Global](../libraries/Global.md) | [Print](../libraries/Global.md#fn-print) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 8 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 11 |  |
| [Window](../libraries/Window.md) | [EnsureChildVisible](../libraries/Window.md#m-ensurechildvisible) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 47 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 19 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 12 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 4 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsEnabled](../libraries/Window.md#m-isenabled) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 5 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 9 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 31 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 26 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (30), `ButtonCheck` (14), `WindowClosed` (7), `WindowKeyDown` (4), `KeyBindingSaved` (2), `MouseWheel` (1), `MouseButtonUp` (1), `ButtonUncheck` (1), `ButtonUp` (1)
