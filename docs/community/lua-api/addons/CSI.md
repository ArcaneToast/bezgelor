# CSI

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Client-side interaction (CSI) minigames: yes/no prompts, memory, keypad, press-and-hold, rapid tapping, precision tapping and metronome.

*Files:* `CSI.lua`, `CSI.xml`, `toc.xml` · 913 lines of Lua

## Server-driven state it needs

- CSIsLib.GetActiveCSI returns eType, strContext and timing data; ProgressClickWindowDisplay(bShow) opens or closes it
- SetProgressClickTimes, ProgressClickWindowCompletionLevel, HighlightProgressOption, AcceptProgressInput

## Notable logic

- Input is sent with CSIsLib.CSIProcessInteraction(bool), SelectCSIOption, StartActiveCSI and CancelActiveCSI; the server decides success
- Metronome and PrecisionTapping must call StartActiveCSI before input; PressAndHold and RapidTapping send input right away

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AcceptProgressInput](../events/A.md#ev-acceptprogressinput) | client-internal |  |
| [CSIKeyPressed](../events/C.md#ev-csikeypressed) | client-internal |  |
| [HighlightProgressOption](../events/H.md#ev-highlightprogressoption) | client-internal |  |
| [ProgressClickHighlightTime](../events/P.md#ev-progressclickhighlighttime) | client-internal |  |
| [ProgressClickWindowCompletionLevel](../events/P.md#ev-progressclickwindowcompletionlevel) | client-internal |  |
| [ProgressClickWindowDisplay](../events/P.md#ev-progressclickwindowdisplay) | client-internal |  |
| [SetProgressClickTimes](../events/S.md#ev-setprogressclicktimes) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_HideInteractPrompt](../events/G.md#ev-genericevent-hideinteractprompt), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [CSIsLib](../libraries/CSIsLib.md) | [CSIProcessInteraction](../libraries/CSIsLib.md#fn-csiprocessinteraction) | 4 |  |
| [CSIsLib](../libraries/CSIsLib.md) | [CancelActiveCSI](../libraries/CSIsLib.md#fn-cancelactivecsi) | 1 |  |
| [CSIsLib](../libraries/CSIsLib.md) | [GetActiveCSI](../libraries/CSIsLib.md#fn-getactivecsi) | 15 |  |
| [CSIsLib](../libraries/CSIsLib.md) | [GetTimeRemainingForActiveCSI](../libraries/CSIsLib.md#fn-gettimeremainingforactivecsi) | 1 |  |
| [CSIsLib](../libraries/CSIsLib.md) | [IsCSIRunning](../libraries/CSIsLib.md#fn-iscsirunning) | 12 |  |
| [CSIsLib](../libraries/CSIsLib.md) | [SelectCSIOption](../libraries/CSIsLib.md#fn-selectcsioption) | 2 |  |
| [CSIsLib](../libraries/CSIsLib.md) | [StartActiveCSI](../libraries/CSIsLib.md#fn-startactivecsi) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 3 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [MLWindow](../libraries/MLWindow.md) | [BeginDoogie](../libraries/MLWindow.md#m-begindoogie) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 4 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFloor](../libraries/ProgressBar.md#m-setfloor) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetGlowSprite](../libraries/ProgressBar.md#m-setglowsprite) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 7 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 7 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 7 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 15 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 153 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 16 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 6 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 3 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 5 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 23 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 13 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 4 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 2 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 19 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 18 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 60 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (22), `WindowClosed` (6), `ButtonDown` (5), `ButtonUp` (5), `MouseExit` (2)
