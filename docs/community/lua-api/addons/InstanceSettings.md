# InstanceSettings

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Instance difficulty and entry dialog shown at dungeon or adventure portals (normal, veteran or prime level, rally/scaling, reset), plus the pending-removal countdown when a player no longer belongs in an instance.

*Files:* `InstanceSettings.lua`, `InstanceSettings.xml`, `toc.xml` · 445 lines of Lua

## Server-driven state it needs

- ShowInstanceGameModeDialog(tData): bDifficultyNormal, bDifficultyVeteran, bPrimeAllowed, bFlagsScaling, bHasPrimeLevels, nMaxPrimeLevelWorld, nMaxPrimeLevelGroup, bIsRaid, nExistingDifficulty (GroupLib.Difficulty.Count means no existing instance), bExistingScaling, nExistingPrimeLevel
- ShowInstanceRestrictedDialog, HideInstanceGameModeDialog(bNeedToNotifyServer), OnInstanceResetResult(bSuccess)
- PendingWorldRemovalWarning(eRemovalReason as GameLib.WorldRemovalReason), PendingWorldRemovalCancel, GameLib.GetPendingRemovalWarningRemaining

## Notable logic

- Trace: 0x164 ServerShowInstanceGameModeDialog -> ShowInstanceGameModeDialog and also closes the current NPC interaction window. NPC interaction type 0x24 InstancePortal is opened by the server reply and closed by HideInstanceGameModeDialog.
- If an instance already exists, the options are locked to its settings and only Enter/Reset are offered.
- Enter calls GameLib.SetInstanceSettings(eDifficulty, nRally, nPrimeLevel). Prime is sent as GroupLib.Difficulty.Veteran with a prime level and rally 0. Veteran sends rally 0 and prime 0. (Traced: ClientSetInstanceSettings.)
- Reset disables both buttons and calls GameLib.ResetSingleInstance (traced: ClientResetSingleInstance). The buttons come back only through OnInstanceResetResult, or through the 4-second error timer after a failed reset, so the server must answer.
- Closing the window calls GameLib.OnClosedInstanceSettings(true) (traced: ClientClosedInstanceSettings). A server-driven hide passes the server's bNeedToNotifyServer through.
- The pending-removal countdown runs locally from GetPendingRemovalWarningRemaining. The Leave button calls GameLib.LeavePendingRemovalInstance (traced: ClientLeavePendingRemovalInstance). The countdown is re-checked on ChangeWorld.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [HideInstanceGameModeDialog](../events/H.md#ev-hideinstancegamemodedialog) | traced (direct) | NPC interaction: InstancePortal close |
| [OnInstanceResetResult](../events/O.md#ev-oninstanceresetresult) | traced (direct) | ServerInstanceResetFailed, ServerInstanceResetResult |
| [PendingWorldRemovalCancel](../events/P.md#ev-pendingworldremovalcancel) | traced (direct) | ServerChangeWorld, Msg_0x687, ServerPendingWorldRemovalCancel |
| [PendingWorldRemovalWarning](../events/P.md#ev-pendingworldremovalwarning) | traced (direct) | ServerPendingWorldRemoval |
| [ShowInstanceGameModeDialog](../events/S.md#ev-showinstancegamemodedialog) | traced (indirect) | ServerShowInstanceGameModeDialog |
| [ShowInstanceRestrictedDialog](../events/S.md#ev-showinstancerestricteddialog) | traced (direct) | ServerShowInstanceRestrictedDialog |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 21 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPendingRemovalWarningRemaining](../libraries/GameLib.md#fn-getpendingremovalwarningremaining) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [LeavePendingRemovalInstance](../libraries/GameLib.md#fn-leavependingremovalinstance) | 1 | ClientLeavePendingRemovalInstance |
| [GameLib](../libraries/GameLib.md) | [OnClosedInstanceSettings](../libraries/GameLib.md#fn-onclosedinstancesettings) | 1 | ClientClosedInstanceSettings |
| [GameLib](../libraries/GameLib.md) | [ResetSingleInstance](../libraries/GameLib.md#fn-resetsingleinstance) | 1 | ClientResetSingleInstance |
| [GameLib](../libraries/GameLib.md) | [SetInstanceSettings](../libraries/GameLib.md#fn-setinstancesettings) | 1 | ClientSetInstanceSettings |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [BringDescendantToTop](../libraries/Window.md#m-bringdescendanttotop) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 13 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 60 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 4 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetRadioSel](../libraries/Window.md#m-getradiosel) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 3 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 3 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 3 |  |
| [Window](../libraries/Window.md) | [SetRadioSel](../libraries/Window.md#m-setradiosel) | 8 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 12 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 20 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (6), `ButtonCheck` (4), `WindowClosed` (2)
