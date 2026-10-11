# ErrorDialog

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Bug report and Lua error dialog: shows addon errors (with suspend/disable options) and submits in-game bug reports.

*Files:* `ErrorDialog.lua`, `ErrorDialog.xml`, `toc.xml` · 443 lines of Lua

## Server-driven state it needs

- GameLib.GetErrorCategories for report categories; QuestLib.GetAllEpisodes for quest context

## Notable logic

- LuaError(tAddon, strError, bCanIgnore) offers Apollo.SuspendAddon or Apollo.DisableAddon; Carbine addons get different wording than third-party ones
- Reports are sent with GameLib.ReportBug(categoryId, unitSelected, questId, text); GameClickUnit, GameClickProp and GameClickWorld let the player pick a target

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ErrorDialogSetSelection](../events/E.md#ev-errordialogsetselection) | unknown |  |
| [GameClickProp](../events/G.md#ev-gameclickprop) | unknown |  |
| [GameClickUnit](../events/G.md#ev-gameclickunit) | unknown |  |
| [GameClickWorld](../events/G.md#ev-gameclickworld) | unknown |  |
| [LuaError](../events/L.md#ev-luaerror) | unknown |  |
| [TicketToBugDialog](../events/T.md#ev-tickettobugdialog) | addon (Lua generic event) |  |
| [ToggleErrorDialog](../events/T.md#ev-toggleerrordialog) | client-internal |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [DisableAddon](../libraries/Apollo.md#fn-disableaddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetDisplaySize](../libraries/Apollo.md#fn-getdisplaysize) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [SuspendAddon](../libraries/Apollo.md#fn-suspendaddon) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [InsertText](../libraries/EditBox.md#m-inserttext) | 2 |  |
| [Episode](../libraries/Episode.md) | [GetVisibleQuests](../libraries/Episode.md#m-getvisiblequests) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetErrorCategories](../libraries/GameLib.md#fn-geterrorcategories) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [ReportBug](../libraries/GameLib.md#fn-reportbug) | 1 | ClientReportBug |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [Print](../libraries/Global.md#fn-print) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 8 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellData](../libraries/GridWindow.md#m-getcelldata) | 5 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellText](../libraries/GridWindow.md#m-getcelltext) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCurrentRow](../libraries/GridWindow.md#m-getcurrentrow) | 5 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCurrentRow](../libraries/GridWindow.md#m-setcurrentrow) | 3 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetAllEpisodes](../libraries/QuestLib.md#fn-getallepisodes) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 3 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 9 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 6 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 39 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 2 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetPos](../libraries/Window.md#m-getpos) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 3 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 13 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 3 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (9), `GridSelChange` (3), `WindowClosed` (1), `WindowMove` (1), `ButtonCheck` (1), `ButtonUncheck` (1), `EditBoxReturn` (1), `EditBoxChanged` (1)
