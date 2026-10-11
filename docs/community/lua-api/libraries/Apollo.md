# Apollo

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

A library that primarily contains system-level functionality, such as registering events, controling addons, detecting key presses, and manipulating console variables.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 70 | 0 | 8 | 3 | 9503 | 160 |

## Functions

[StartTimer](#fn-starttimer) · [StopTimer](#fn-stoptimer) · [RegisterSlashCommand](#fn-registerslashcommand) · [RegisterEventHandler](#fn-registereventhandler) · [RegisterTimerHandler](#fn-registertimerhandler) · [CreateTimer](#fn-createtimer) · [ParseInput](#fn-parseinput) · [LoadSprites](#fn-loadsprites) · [LoadAnimations](#fn-loadanimations) · [LoadGlobalAnchors](#fn-loadglobalanchors) · [BeginDragDrop](#fn-begindragdrop) · [BeginClickStick](#fn-beginclickstick) · [DPF](#fn-dpf) · [GetGameFonts](#fn-getgamefonts) · [SetConsoleVariable](#fn-setconsolevariable) · [GetConsoleVariable](#fn-getconsolevariable) · [NoOp](#fn-noop) · [AssetFileSizeString](#fn-assetfilesizestring) · [AssetFileTimeString](#fn-assetfiletimestring) · [GetString](#fn-getstring) · [GetScreenSize](#fn-getscreensize) · [CloseEscapableWindows](#fn-closeescapablewindows) · [FindWindowByName](#fn-findwindowbyname) · [SetGlobalAnchor](#fn-setglobalanchor) · [IsShiftKeyDown](#fn-isshiftkeydown) · [IsControlKeyDown](#fn-iscontrolkeydown) · [IsAltKeyDown](#fn-isaltkeydown) · [GetAssetFolder](#fn-getassetfolder) · [SetCursor](#fn-setcursor) · [GetTickCount](#fn-gettickcount) · [RegisterAddon](#fn-registeraddon) · [SuspendAddon](#fn-suspendaddon) · [LinkAddon](#fn-linkaddon) · [GetAddon](#fn-getaddon) · [GetObjectSize](#fn-getobjectsize) · [LoadForm](#fn-loadform) · [GetMouseTargetWindow](#fn-getmousetargetwindow) · [GetMouse](#fn-getmouse) · [GetDisplaySize](#fn-getdisplaysize) · [DisableAddon](#fn-disableaddon) · [UnlinkAddon](#fn-unlinkaddon) · [GetTextWidth](#fn-gettextwidth) · [IsCapsLockOn](#fn-iscapslockon) · [GetAddonInfo](#fn-getaddoninfo) · [AlertAppWindow](#fn-alertappwindow) · [SetMaxResolutionWidth](#fn-setmaxresolutionwidth) · [GetMaxResolutionWidth](#fn-getmaxresolutionwidth) · [SetMinResolutionWidth](#fn-setminresolutionwidth) · [GetMinResolutionWidth](#fn-getminresolutionwidth) · [RemoveEventHandler](#fn-removeeventhandler) · [ResetConsoleVariable](#fn-resetconsolevariable) · [SetNavTextAnchor](#fn-setnavtextanchor) · [GetMetaKeysDown](#fn-getmetakeysdown) · [AddAddonErrorText](#fn-addaddonerrortext) · [DoesSpriteExist](#fn-doesspriteexist) · [IsSpriteLoaded](#fn-isspriteloaded) · [RegisterWindowSubclass](#fn-registerwindowsubclass) · [IsWindowSubclassRegistered](#fn-iswindowsubclassregistered) · [GetAPIVersion](#fn-getapiversion) · [GetPackage](#fn-getpackage) · [GetStrata](#fn-getstrata) · [GetWindowsInStratum](#fn-getwindowsinstratum) · [RegisterPackage](#fn-registerpackage) · [FormatNumber](#fn-formatnumber) · [StringToLower](#fn-stringtolower) · [SetMoveMetaKey](#fn-setmovemetakey) · [GetMoveMetaKey](#fn-getmovemetakey) · [LoadTemplates](#fn-loadtemplates) · [StringLength](#fn-stringlength) · [GetAddonPods](#fn-getaddonpods)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [TextMessage](../events/T.md#ev-textmessage) |  | unknown |  |
| [SystemKeyDown](../events/S.md#ev-systemkeydown) | Fires whenever the player presses a key. | unknown |  |
| [DragDropSysBegin](../events/D.md#ev-dragdropsysbegin) | Fires when the player starts a drag-drop operation by holding the mouse button down while the cursor is over a BagWindow or ActionBarButton. | unknown |  |
| [DragDropSysEnd](../events/D.md#ev-dragdropsysend) | Fires whenever the player lets go of the mouse button during a drag-drop operation. | unknown |  |
| [LuaError](../events/L.md#ev-luaerror) | Fires whenever an error is thrown in an addon's code. | unknown |  |
| [ModuleLoaded](../events/M.md#ev-moduleloaded) | Fires when every addon has finished loading. | unknown |  |
| [ModuleRestore](../events/M.md#ev-modulerestore) |  | unknown |  |
| [SaveModules](../events/S.md#ev-savemodules) | Fires immediately before any addon calls its OnSave() function. | unknown |  |

## Function reference

<a id="fn-starttimer"></a>
### StartTimer

`Apollo.StartTimer(strTimerName)`

Starts a timer that is not currently running.

| Parameter | Type | Description |
|---|---|---|
| `strTimerName` | String | The name of the timer that the function should start. |

*Remarks:* Timers created by Apollo are being replaced by ApolloTimer objects in the default UI. That does not mean that this functionality is being depricated.

*Used by shipped addons:* 76 call sites in 35 addons: [Housing](../addons/Housing.md) (9), [GroupFrame](../addons/GroupFrame.md) (5), [OptionsInterface](../addons/OptionsInterface.md) (5), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (5), [ZoneMap](../addons/ZoneMap.md) (5), [Communities](../addons/Communities.md) (4), [MiniMap](../addons/MiniMap.md) (4), [RaidFrameReady](../addons/RaidFrameReady.md) (3), [SocialPanel](../addons/SocialPanel.md) (3), [Inventory](../addons/Inventory.md) (2), [NeedVsGreed](../addons/NeedVsGreed.md) (2), [PreGame/Character](../addons/PreGame-Character.md) (2) …and 23 more.

<a id="fn-stoptimer"></a>
### StopTimer

`Apollo.StopTimer(strTimerName)`

Stops a timer that is currently running.

| Parameter | Type | Description |
|---|---|---|
| `strTimerName` | String | The name of the timer that the function should stop. |

*Used by shipped addons:* 146 call sites in 45 addons: [ZoneMap](../addons/ZoneMap.md) (13), [GroupFrame](../addons/GroupFrame.md) (11), [HUDAlerts](../addons/HUDAlerts.md) (10), [Housing](../addons/Housing.md) (10), [OptionsInterface](../addons/OptionsInterface.md) (8), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (8), [RaidFrameReady](../addons/RaidFrameReady.md) (7), [Communities](../addons/Communities.md) (4), [PopupText](../addons/PopupText.md) (4), [PreGame/Character](../addons/PreGame-Character.md) (4), [PublicEventVote](../addons/PublicEventVote.md) (4), [SocialPanel](../addons/SocialPanel.md) (4) …and 33 more.

<a id="fn-registerslashcommand"></a>
### RegisterSlashCommand

`Apollo.RegisterSlashCommand(strCommand, strFunction, tAddonHandler?)`

Registers a slash command with Apollo and sets up a function to handle the event fired when the command is used.

| Parameter | Type | Description |
|---|---|---|
| `strCommand` | String | The slash command that will get registered with Apollo. This string should contain everything that comes after the / in the command. |
| `strFunction` | String | The function that will handle the event that gets fired when the slash command is used. |
| `tAddonHandler` | Table | The instance of the addon that will handle the event fired by the slash command. This is usually the addon's "self". (default: `LUA_NOREF`) |

*Used by shipped addons:* 17 call sites in 15 addons: [Macros](../addons/Macros.md) (2), [Tutorial](../addons/Tutorial.md) (2), [Contracts](../addons/Contracts.md) (1), [Inventory](../addons/Inventory.md) (1), [Keybinding](../addons/Keybinding.md) (1), [LoreWindow](../addons/LoreWindow.md) (1), [Mail](../addons/Mail.md) (1), [MessageManager](../addons/MessageManager.md) (1), [PvPKillBoard](../addons/PvPKillBoard.md) (1), [RaidFrameReady](../addons/RaidFrameReady.md) (1), [ReportPlayer](../addons/ReportPlayer.md) (1), [Stuck](../addons/Stuck.md) (1) …and 3 more.

<a id="fn-registereventhandler"></a>
### RegisterEventHandler

`Apollo.RegisterEventHandler(strEventName, strFunctionName, tLuaEventHandler?)`

Matches an event that is fired with the Lua function that will handle the event.

| Parameter | Type | Description |
|---|---|---|
| `strEventName` | String | The name of the event to be handled. |
| `strFunctionName` | String | The name of the function that will be called when the event is fired. |
| `tLuaEventHandler` | Table | The addon's "self". (default: `LUA_NOREF`) |

*Used by shipped addons:* 2016 call sites in 158 addons: [Housing](../addons/Housing.md) (101), [ZoneMap](../addons/ZoneMap.md) (96), [MiniMap](../addons/MiniMap.md) (55), [Challenges](../addons/Challenges.md) (53), [MatchMaker](../addons/MatchMaker.md) (47), [FloatText](../addons/FloatText.md) (46), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (46), [WelcomeWindow](../addons/WelcomeWindow.md) (45), [Character](../addons/Character.md) (42), [CombatLog](../addons/CombatLog.md) (41), [Abilities](../addons/Abilities.md) (39), [ChatLog](../addons/ChatLog.md) (36) …and 146 more.

<a id="fn-registertimerhandler"></a>
### RegisterTimerHandler

`Apollo.RegisterTimerHandler(strTimerName, strFunction, tAddon?)`

Pairs a timer with a function that will be called whenever the timer's interval expires.

| Parameter | Type | Description |
|---|---|---|
| `strTimerName` | String | The name of the timer that the function will pair with the handler function. |
| `strFunction` | String | The function that will be called whenever the timer's interval expires. |
| `tAddon` | Table | The instance of the addon that will handle the event fired when the timer's interval expires. This is usually the addon's "self". (default: `LUA_NOREF`) |

*Remarks:* The default UI will replace RegisterTimerHandler calls with ApolloTimers in the near future, but this method of using timers will not be depricated.

*Used by shipped addons:* 102 call sites in 52 addons: [Housing](../addons/Housing.md) (9), [GroupFrame](../addons/GroupFrame.md) (7), [HUDAlerts](../addons/HUDAlerts.md) (6), [ZoneMap](../addons/ZoneMap.md) (5), [PopupText](../addons/PopupText.md) (4), [MiniMap](../addons/MiniMap.md) (3), [OptionsInterface](../addons/OptionsInterface.md) (3), [PathScientistContent](../addons/PathScientistContent.md) (3), [PreGame/Character](../addons/PreGame-Character.md) (3), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (3), [RaidFrameReady](../addons/RaidFrameReady.md) (3), [ClassResources](../addons/ClassResources.md) (2) …and 40 more.

<a id="fn-createtimer"></a>
### CreateTimer

`Apollo.CreateTimer(strTimerName, nInterval, bContinuous?)`

Creates a timer that can be run from Lua.

| Parameter | Type | Description |
|---|---|---|
| `strTimerName` | String | The name of the timer. |
| `nInterval` | Integer | How often the timer will fire. |
| `bContinuous` | Boolean | Whether the timer will constantly run or only fire once before needing to be restarted. (default: `true`) |

*Remarks:* Newly created timers are in the Running state and must be manually stopped. Timers created this way have no functionality without a timer handler that listens for when the timer fires. These timers are not destroyed when they fire. While Apollo's timer functionality still works, we are moving more…

*Used by shipped addons:* 111 call sites in 51 addons: [Housing](../addons/Housing.md) (9), [GroupFrame](../addons/GroupFrame.md) (8), [HUDAlerts](../addons/HUDAlerts.md) (8), [PopupText](../addons/PopupText.md) (6), [ZoneMap](../addons/ZoneMap.md) (6), [FloatText](../addons/FloatText.md) (3), [GuildRegistration](../addons/GuildRegistration.md) (3), [MiniMap](../addons/MiniMap.md) (3), [OptionsInterface](../addons/OptionsInterface.md) (3), [PathSoldierContent](../addons/PathSoldierContent.md) (3), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (3), [RaidFrameReady](../addons/RaidFrameReady.md) (3) …and 39 more.

<a id="fn-parseinput"></a>
### ParseInput

`Apollo.ParseInput(strInput) → String`

Parses the input for slash commands. If the first character is not a "/", it will not recognize the text as a slash command and will print it to the Say chat channel.

| Parameter | Type | Description |
|---|---|---|
| `strInput` | String | The string that the function will parse. |

**Returns** *String* — Returns the string for Console_CommandNotFound if the slash command that was passed in was invalid. Otherwise, this returns an empty string.

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-loadsprites"></a>
### LoadSprites

`Apollo.LoadSprites(strFile, strDoc)`

*Docs flags:* Incomplete

Loads a sprite set.

| Parameter | Type | Description |
|---|---|---|
| `strFile` | String or XmlDoc | The name of the form that contains the sprites, or the XmlDoc that contains them. |
| `strDoc` | String | The name of the spriteDoc. This variable is optional. |

*Developer note (from the docs):* Really need to figure out what exactly this does.

*Used by shipped addons:* 4 call sites in 3 addons: [FloatText](../addons/FloatText.md) (2), [Dialog](../addons/Dialog.md) (1), [NCCB](../addons/NCCB.md) (1).

<a id="fn-loadanimations"></a>
### LoadAnimations

`Apollo.LoadAnimations(strFileName) → Boolean`

*Docs flags:* NotImplemented, NotTested

Attempts to load a specific animation file.

| Parameter | Type | Description |
|---|---|---|
| `strFileName` | String | The file name of the animation that the function will try to load. |

**Returns** *Boolean* — Whether the animation was successfully loaded or not.

*Developer note (from the docs):* Does this still have a use?

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-loadglobalanchors"></a>
### LoadGlobalAnchors

`Apollo.LoadGlobalAnchors(strFile)`

*Docs flags:* NotTested

Loads the global anchors for the specified file.

| Parameter | Type | Description |
|---|---|---|
| `strFile` | String |  |

*Developer note (from the docs):* Unused, so unsure of how/when we'd need this.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-begindragdrop"></a>
### BeginDragDrop

`Apollo.BeginDragDrop(wndSource, strType, strSprite, nStartLocation)`

Starts a drag-drop operation on the item that the player clicked on.

| Parameter | Type | Description |
|---|---|---|
| `wndSource` | Window | The window where the operation began. |
| `strType` | String | The type of object that is being dragged in the operation. This can be either "DDBagItem" or "DDSpellbookItem". |
| `strSprite` | String | The file name of the sprite that replaces the cursor during the operation. |
| `nStartLocation` | Integer | The location where the drag-drop operation started. |

*Used by shipped addons:* 9 call sites in 8 addons: [NonCombatSpellbook](../addons/NonCombatSpellbook.md) (2), [GuildBank](../addons/GuildBank.md) (1), [HoustonSprEd](../addons/HoustonSprEd.md) (1), [Macros](../addons/Macros.md) (1), [MountCustomization](../addons/MountCustomization.md) (1), [SupplySatchel](../addons/SupplySatchel.md) (1), [VanityPets](../addons/VanityPets.md) (1), [WarpartyBank](../addons/WarpartyBank.md) (1).

<a id="fn-beginclickstick"></a>
### BeginClickStick

`Apollo.BeginClickStick(wndSource, strType, strSprite, nStartLocation)`

Causes the item or spell that the player clicked on to stick to the cursor until the player clicks again. It is treated like drag-drop functionality, only the player does not have to hold a button until the end of the operation.

| Parameter | Type | Description |
|---|---|---|
| `wndSource` | Window | The window where the click-stick operation began. |
| `strType` | String | The type of item that the click stick is affecting. This value can be either "DDBagItem" or "DDSpellbookItem". |
| `strSprite` | String | The file name of the sprite that replaces the cursor while the click-stick operation is active. |
| `nStartLocation` | Integer | The location where the operation began. |

*Used by shipped addons:* 1 call site in 1 addon: [Macros](../addons/Macros.md) (1).

<a id="fn-dpf"></a>
### DPF

`Apollo.DPF(strDebugMessage)`

Sends the string that is passed in to the client logs.

| Parameter | Type | Description |
|---|---|---|
| `strDebugMessage` | String | The message that the function passes on to the client logs. |

*Used by shipped addons:* 2 call sites in 1 addon: [GroupFrame](../addons/GroupFrame.md) (2).

<a id="fn-getgamefonts"></a>
### GetGameFonts

`Apollo.GetGameFonts() → Table[]`

Gets a list of all of the fonts that come with the game. Each font is made up of a typeface and a font size.

**Returns** *Table[]* — An array with information of all of the fonts that are packaged with the game.
  - `index` *Integer* — The index in the array, if the array was 0 based.
  - `name` *String* — The name of the font.
  - `face` *String* — The typeface used for the font.
  - `size` *Integer* — The font size.

*Used by shipped addons:* 1 call site in 1 addon: `CombatFloaterConfig.lua` (1).

<a id="fn-setconsolevariable"></a>
### SetConsoleVariable

`Apollo.SetConsoleVariable(strVariable, oValue)`

Sets a console variable to a given value.

| Parameter | Type | Description |
|---|---|---|
| `strVariable` | String | The name of the console variable that the function will update. |
| `oValue` | CColor, String, Integer, Float, or Boolean | The new value of the console variable. The type of variable used must match the type needed by the Console Variable. |

*Remarks:* If a variable that is passed in can easily be converted to another type, such as an integer to a boolean or vice versa, it will try to do so.

*Used by shipped addons:* 112 call sites in 8 addons: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (87), [ZoneMap](../addons/ZoneMap.md) (10), [OptionsInterface](../addons/OptionsInterface.md) (5), [ChatLog](../addons/ChatLog.md) (4), [QuestTracker](../addons/QuestTracker.md) (3), [ActionBarFrame](../addons/ActionBarFrame.md) (1), [CombatLog](../addons/CombatLog.md) (1), [Nameplates](../addons/Nameplates.md) (1).

<a id="fn-getconsolevariable"></a>
### GetConsoleVariable

`Apollo.GetConsoleVariable(strVarName) → Value`

Gets the value of the specified console variable.

| Parameter | Type | Description |
|---|---|---|
| `strVarName` | String | The name of the console variable whose value is requested. |

**Returns** *Value* — This value can be of any basic type (integer, float, boolean, string, nil), depending on which console variable is requested.

*Used by shipped addons:* 150 call sites in 18 addons: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (93), [FloatText](../addons/FloatText.md) (13), [ActionBarFrame](../addons/ActionBarFrame.md) (8), [ChatLog](../addons/ChatLog.md) (5), [OptionsInterface](../addons/OptionsInterface.md) (5), [CastBar](../addons/CastBar.md) (3), [QuestTracker](../addons/QuestTracker.md) (3), [TargetFrame](../addons/TargetFrame.md) (3), [CombatLog](../addons/CombatLog.md) (2), [Nameplates](../addons/Nameplates.md) (2), [PreGame/Character](../addons/PreGame-Character.md) (2), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (2) …and 6 more.

<a id="fn-noop"></a>
### NoOp

`Apollo.NoOp()`

*Docs flags:* Deprecated

Does absolutely nothing.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-assetfilesizestring"></a>
### AssetFileSizeString

`Apollo.AssetFileSizeString(strFilename) → String`

Gets the file size of the specified asset.

| Parameter | Type | Description |
|---|---|---|
| `strFilename` | String | The file name of the asset. |

**Returns** *String* — The asset's size, in bytes.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-assetfiletimestring"></a>
### AssetFileTimeString

`Apollo.AssetFileTimeString(strFilename) → String`

Gets the date and time that the asset was last updated.

| Parameter | Type | Description |
|---|---|---|
| `strFilename` | String | The asset's file name. |

**Returns** *String* — A string that contains the date and time when the specified asset was last updated.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getstring"></a>
### GetString

`Apollo.GetString(strCheck) → String`

Gets the localized string for the given string or id number.

| Parameter | Type | Description |
|---|---|---|
| `strCheck` | String or Integer | The string or id that will poll the string. |

**Returns** *String* — The localized string that corresponds

*Used by shipped addons:* 4874 call sites in 143 addons: [ToolTips](../addons/ToolTips.md) (234), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (232), [GroupFrame](../addons/GroupFrame.md) (188), [MatchMaker](../addons/MatchMaker.md) (183), [Housing](../addons/Housing.md) (167), [ChatLog](../addons/ChatLog.md) (164), [Character](../addons/Character.md) (150), [CombatLog](../addons/CombatLog.md) (141), [GuildAlerts](../addons/GuildAlerts.md) (135), [PreGame/Character](../addons/PreGame-Character.md) (122), [ZoneMap](../addons/ZoneMap.md) (113), [LoreWindow](../addons/LoreWindow.md) (107) …and 131 more.

<a id="fn-getscreensize"></a>
### GetScreenSize

`Apollo.GetScreenSize()`

*Docs flags:* Deprecated

Gets the size of the client window. This function has been replaced by Apollo.GetDisplaySize()

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-closeescapablewindows"></a>
### CloseEscapableWindows

`Apollo.CloseEscapableWindows() → Boolean`

Closes all of the windows that have the Escapable flag turned on.

**Returns** *Boolean* — Whether any windows were closed or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-findwindowbyname"></a>
### FindWindowByName

`Apollo.FindWindowByName(strWindowName) → Window`

Searches through all of the addons that are registered with Apollo for a window with the specified name.

| Parameter | Type | Description |
|---|---|---|
| `strWindowName` | String | The name of the window that the function searches for. |

**Returns** *Window* — The window that was found by the search.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setglobalanchor"></a>
### SetGlobalAnchor

`Apollo.SetGlobalAnchor(strName, fPoint?, nOffset?, bOverwrite?)`

Creates a named anchor that can be used for setting up windows for other addons.

| Parameter | Type | Description |
|---|---|---|
| `strName` | String | The name of the anchor. |
| `fPoint` | Float | The anchor point for this anchor. (default: `0.f`) |
| `nOffset` | Integer | The offset from the anchor point that the named anchor should be set to. (default: `0`) |
| `bOverwrite` | Boolean | Whether the function should overwrite any named anchors with the same name. (default: `true`) |

*Used by shipped addons:* 8 call sites in 2 addons: [ClassResources](../addons/ClassResources.md) (6), [CastBar](../addons/CastBar.md) (2).

<a id="fn-isshiftkeydown"></a>
### IsShiftKeyDown

`Apollo.IsShiftKeyDown() → Boolean`

Gets the state of the Shift key.

**Returns** *Boolean* — Whether the Shift key is down or not.

*Used by shipped addons:* 11 call sites in 10 addons: [GalacticArchive](../addons/GalacticArchive.md) (2), [ChatLog](../addons/ChatLog.md) (1), [ContractTracker](../addons/ContractTracker.md) (1), [GuildBank](../addons/GuildBank.md) (1), [QuestLog](../addons/QuestLog.md) (1), [QuestTracker](../addons/QuestTracker.md) (1), [SuggestedMenu](../addons/SuggestedMenu.md) (1), [Util](../addons/Util.md) (1), [Vendor](../addons/Vendor.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-iscontrolkeydown"></a>
### IsControlKeyDown

`Apollo.IsControlKeyDown() → Boolean`

Gets the state of the Control key.

**Returns** *Boolean* — Whether the Control key is down or not.

*Used by shipped addons:* 2 call sites in 2 addons: [Util](../addons/Util.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="fn-isaltkeydown"></a>
### IsAltKeyDown

`Apollo.IsAltKeyDown() → Boolean`

Gets the state of the Alt key.

**Returns** *Boolean* — Whether the Alt key is down or not.

*Used by shipped addons:* 2 call sites in 2 addons: [Util](../addons/Util.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="fn-getassetfolder"></a>
### GetAssetFolder

`Apollo.GetAssetFolder() → String`

Gets the name of the folder that contains all of the default UI's assets.

**Returns** *String* — The default UI's asset folder.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcursor"></a>
### SetCursor

`Apollo.SetCursor(acCursor)`

Changes the cursor to another ApolloCursor.

| Parameter | Type | Description |
|---|---|---|
| `acCursor` | ApolloCursor | The cursor that will be shown after the function is called. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettickcount"></a>
### GetTickCount

`Apollo.GetTickCount() → Integer`

Gets the number of milliseconds since the system was started.

**Returns** *Integer* — The number of milliseconds that have elapsed since the system was started (up to 49.7 days)

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-registeraddon"></a>
### RegisterAddon

`Apollo.RegisterAddon(tAddon?, bHasConfigureFunction?, arDependencies?)`

Registers an addon to be loaded by Apollo. Addons that are not registered do not work.

| Parameter | Type | Description |
|---|---|---|
| `tAddon` | Table | The instance of the addon that is registering with Apollo. This is represented by "self". (default: `OnLoad`) |
| `bHasConfigureFunction` | Boolean | Whether addon has a Configure button in the Esc menu. If this value is true, then the addon needs an OnConfigure() function to handle the button signal event. (default: `OnSave`) |
| `arDependencies` | String[] | An array of addon names that must be loaded before this addon can be successfully loaded. (default: `OnRestore`) |

*Used by shipped addons:* 199 call sites in 159 addons: [Housing](../addons/Housing.md) (7), [WelcomeWindow](../addons/WelcomeWindow.md) (7), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5), [Tradeskills](../addons/Tradeskills.md) (4), [Challenges](../addons/Challenges.md) (3), [GuildRegistration](../addons/GuildRegistration.md) (3), [Inventory](../addons/Inventory.md) (3), [MatchMaker](../addons/MatchMaker.md) (3), [Warparty](../addons/Warparty.md) (3), [ArenaTeam](../addons/ArenaTeam.md) (2), [FloatText](../addons/FloatText.md) (2), [GroupFrame](../addons/GroupFrame.md) (2) …and 147 more.

<a id="fn-suspendaddon"></a>
### SuspendAddon

`Apollo.SuspendAddon(strAddonName)`

Turns off an addon that is throwing errors until the UI is reloaded.

| Parameter | Type | Description |
|---|---|---|
| `strAddonName` | String | The name of the addon that the function will try to suspend. |

*Remarks:* If the addon that the function tries to suspend has no errors, it will not be suspended.

*Used by shipped addons:* 2 call sites in 1 addon: [ErrorDialog](../addons/ErrorDialog.md) (2).

<a id="fn-linkaddon"></a>
### LinkAddon

`Apollo.LinkAddon(tTarget, tSource)`

Associates a module with a parent module in Apollo. This allows Apollo to manage the addon's memory better.

| Parameter | Type | Description |
|---|---|---|
| `tTarget` | Table | The "self" of the module that the function will link to. |
| `tSource` | Table | The "self" of the module that is calling the function. |

*Used by shipped addons:* 3 call sites in 2 addons: [Mail](../addons/Mail.md) (2), [SuggestedMenu](../addons/SuggestedMenu.md) (1).

<a id="fn-getaddon"></a>
### GetAddon

`Apollo.GetAddon(strAddonName) → oAllTheThings`

Gets all of the functions and variables from the instance of the specified addon that is currently running.

| Parameter | Type | Description |
|---|---|---|
| `strAddonName` | String | The name of the addon that the function will try to find. |

**Returns** *oAllTheThings* — All of the addon level variables contained in the addon, as well as a metatable with all of the addon's functions.

*Used by shipped addons:* 2 call sites in 1 addon: [PathFrame](../addons/PathFrame.md) (2).

<a id="fn-getobjectsize"></a>
### GetObjectSize

`Apollo.GetObjectSize(oVariable) → Integer`

Gets the memory size of an object.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The function will return the size of this variable. Any variable type can be passed in. |

**Returns** *Integer* — The size of the variable, in bytes.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-loadform"></a>
### LoadForm

`Apollo.LoadForm(strFile, strFormName, wndParent?, tLuaEventHandler?) → Window`

Loads a window from the specified form

| Parameter | Type | Description |
|---|---|---|
| `strFile` | String or XmlDoc | The path to the XML document that contains the window, or the pre-loaded XML form. |
| `strFormName` | String | The name of the window form that the function will try to load. |
| `wndParent` | Window | The newly loaded window will be a child of this window. (default: `null`) |
| `tLuaEventHandler` | Table | The Lua object that owns the window. This value is usually "self", meaning the window that called the function. (default: `LUA_NOREF`) |

**Returns** *Window* — The window object that was loaded.

*Used by shipped addons:* 1091 call sites in 154 addons: [ToolTips](../addons/ToolTips.md) (70), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (41), [Housing](../addons/Housing.md) (38), [MatchMaker](../addons/MatchMaker.md) (36), [WelcomeWindow](../addons/WelcomeWindow.md) (32), [Runecrafting](../addons/Runecrafting.md) (31), [Tradeskills](../addons/Tradeskills.md) (24), [Challenges](../addons/Challenges.md) (23), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (19), [QuestTracker](../addons/QuestTracker.md) (19), [Achievements](../addons/Achievements.md) (17), [PrimalMatrix](../addons/PrimalMatrix.md) (17) …and 142 more.

<a id="fn-getmousetargetwindow"></a>
### GetMouseTargetWindow

`Apollo.GetMouseTargetWindow() → Window`

Gets the window that the mouse is currently hovering over.

**Returns** *Window* — The top-most window that the mouse is hovering over.

*Used by shipped addons:* 1 call site in 1 addon: [Keybinding](../addons/Keybinding.md) (1).

<a id="fn-getmouse"></a>
### GetMouse

`Apollo.GetMouse() → Table`

Gets the mouse's position in screen coordinates.

**Returns** *Table* — The mouse's current coordinates in screen space.
  - `x` *Integer* 
  - `y` — Integer

*Used by shipped addons:* 14 call sites in 11 addons: [Challenges](../addons/Challenges.md) (2), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2), [QuestTracker](../addons/QuestTracker.md) (2), [ContextMenuItem](../addons/ContextMenuItem.md) (1), [Costumes](../addons/Costumes.md) (1), [Inventory](../addons/Inventory.md) (1), [ObjectiveTracker](../addons/ObjectiveTracker.md) (1), [PathTracker](../addons/PathTracker.md) (1), [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="fn-getdisplaysize"></a>
### GetDisplaySize

`Apollo.GetDisplaySize() → Table`

Gets the size of the client, as well as the size of the viewable portion of the client window.

**Returns** *Table* — The width and height of the window and the viewable portion of the window, as well as the scale that everything is drawn to.
  - `nWidth` *Integer* — The window's width.
  - `nHeight` *Integer* — The window's height.
  - `nRawWidth` *Integer* — The width of the portion of the window where the game is actually shown.
  - `nRawHeight` *Integer* — The height of the portion of the window where the game is actually shown.
  - `fScale` *Float* — Objects in the game are scaled by this amount before being drawn.

*Remarks:* In fullscreen mode, the width/height and raw width/height do not match up exactly, but the difference is relatively insignificant. In windowed mode, this is much more pronounced.

*Used by shipped addons:* 16 call sites in 11 addons: [ActionBarShortcut](../addons/ActionBarShortcut.md) (4), [OptionsInterface](../addons/OptionsInterface.md) (3), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Dialog](../addons/Dialog.md) (1), [ErrorDialog](../addons/ErrorDialog.md) (1), [Mail](../addons/Mail.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md) (1), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="fn-disableaddon"></a>
### DisableAddon

`Apollo.DisableAddon(strAddonName)`

Disables the specified addon if it has any errors. Disabled addons do not load after the UI is reloaded.

| Parameter | Type | Description |
|---|---|---|
| `strAddonName` | String | The name of the addon that should be disabled. |

*Used by shipped addons:* 1 call site in 1 addon: [ErrorDialog](../addons/ErrorDialog.md) (1).

<a id="fn-unlinkaddon"></a>
### UnlinkAddon

`Apollo.UnlinkAddon(tTarget, tSource)`

Frees up the memory used by a linked addon.

| Parameter | Type | Description |
|---|---|---|
| `tTarget` | Table | The addon that the module was linked to. |
| `tSource` | Table | The instance of the module that is being unlinked. This is usually the module's "self". |

*Used by shipped addons:* 3 call sites in 2 addons: [Mail](../addons/Mail.md) (2), [SuggestedMenu](../addons/SuggestedMenu.md) (1).

<a id="fn-gettextwidth"></a>
### GetTextWidth

`Apollo.GetTextWidth(strFontName, strInput) → Integer`

Gets the number of pixels it takes to draw a specific piece of text with a specific font.

| Parameter | Type | Description |
|---|---|---|
| `strFontName` | String | The name of the font that to use in the width check. |
| `strInput` | String | The text that the function is checking. |

**Returns** *Integer* — The width, in pixels, that it takes to draw the text with the given font.

*Used by shipped addons:* 22 call sites in 11 addons: [Nameplates](../addons/Nameplates.md) (4), [PopupText](../addons/PopupText.md) (4), [ToolTips](../addons/ToolTips.md) (3), [HUDAlerts](../addons/HUDAlerts.md) (2), [Leaderboards](../addons/Leaderboards.md) (2), [Tradeskills](../addons/Tradeskills.md) (2), [Contracts](../addons/Contracts.md) (1), [FloatText](../addons/FloatText.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1), [PvPKillBoard](../addons/PvPKillBoard.md) (1), [RaidFrameReady](../addons/RaidFrameReady.md) (1).

<a id="fn-iscapslockon"></a>
### IsCapsLockOn

`Apollo.IsCapsLockOn() → Boolean`

Gets the state of the Caps Lock button.

**Returns** *Boolean* — Whether Caps Lock is on or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getaddoninfo"></a>
### GetAddonInfo

`Apollo.GetAddonInfo(strAddonName) → Table`

Gets a lot of performance information and a list of errors for the specified addon.

| Parameter | Type | Description |
|---|---|---|
| `strAddonName` | String | The name of the addon. |

**Returns** *Table* — A table that contains a large amount of information on the addon.
  - `strFolder` *String* — The name of the folder where the addon is found.
  - `strName` *String* — The addon's name.
  - `strConfigureButtonText` *String* — The text that is shown on the addon's configure button.
  - `bCarbine` *Boolean* — Whether the addon is an official Carbine addon or not.
  - `strAuthor` *String* — The name of the addon's author.
  - `bLoadOnStart` *Boolean* — Whether the addon is automatically loaded when the player logs in or the UI is reloaded.
  - `nMemoryUsage` *Integer* — How much memory the addon takes up.
  - `nTotalCalls` *Integer* — The number of API function calls the addon has made since it was started.
  - `fTotalTime` *Float* — The total amount of processing time the addon has used since it was started, in milliseconds.
  - `fLongestCall` *Float* — The longest it took to complete any one function call in the addon since the addon started.
  - `fCallTimePerSecond` *Float* — The amount of processing time the addon is currently taking every second.
  - `fCallTimePerFrame` *Float* — The amount of processing time the addon is currently taking every frame.
  - `bRunning` *Boolean* — Whether the addon is currently running or not.
  - `eStatus` *OptionsScreen.CodeEnumAddonStatus* — The addon's current status.
  - `fLastModified` *Float* — The number of seconds since the addon was last modified.
  - `bIgnoreVersion` *Boolean* — Whether the addon should ignore API version mismatches for loading purposes.
  - `nAPIVersion` *Integer* — The API version that the addon uses.
  - `bHasConfigure` *Boolean* — Whether the addon has a configure menu that was set up when the addon was registered.
  - `arErrors` *String[]* — An array of error messages that were caused by the addon.
  - `strLastModified` *String* — The date and time that the addon was last modified.
  - `strLastModifiedSort` *String* — The string used when sorting the addons by the date they were last modified. The string lists the year, month, day, and time.
  - `arReplacedAddons` *String[]* — The name of each addon that this addon replaces.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-alertappwindow"></a>
### AlertAppWindow

`Apollo.AlertAppWindow()`

Flashes the client's icon on the Windows taskbar if the game does not have focus.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setmaxresolutionwidth"></a>
### SetMaxResolutionWidth

`Apollo.SetMaxResolutionWidth(nWidth)`

Sets the maximum resolution width for the client.

| Parameter | Type | Description |
|---|---|---|
| `nWidth` | Integer | The maximum resolution width that the client can be set to. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmaxresolutionwidth"></a>
### GetMaxResolutionWidth

`Apollo.GetMaxResolutionWidth() → Integer`

Returns the maximum width that the client can be set to.

**Returns** *Integer* — The maximum resolution width.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setminresolutionwidth"></a>
### SetMinResolutionWidth

`Apollo.SetMinResolutionWidth(nWidth)`

Sets the minimum resolution width that the client can be set to.

| Parameter | Type | Description |
|---|---|---|
| `nWidth` | Integer | The minimum width that the client can be set to. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getminresolutionwidth"></a>
### GetMinResolutionWidth

`Apollo.GetMinResolutionWidth() → Integer`

The minimum resolution width that the client can be set to.

**Returns** *Integer* — The minimum resolution width.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-removeeventhandler"></a>
### RemoveEventHandler

`Apollo.RemoveEventHandler(strEventName, tModule)`

Removes an event handler from Apollo. This is primarily done for memory management purposes.

| Parameter | Type | Description |
|---|---|---|
| `strEventName` | String | The event that the module will stop handling. |
| `tModule` | Table | The instance of the module that will stop handling the event. This is usually the module's "self". |

*Used by shipped addons:* 46 call sites in 14 addons: [MatchTracker](../addons/MatchTracker.md) (17), [WelcomeWindow](../addons/WelcomeWindow.md) (8), [NCCB](../addons/NCCB.md) (5), [Crafting](../addons/Crafting.md) (3), [Challenges](../addons/Challenges.md) (2), [Costumes](../addons/Costumes.md) (2), [PathSoldierContent](../addons/PathSoldierContent.md) (2), [ContractTracker](../addons/ContractTracker.md) (1), [MessageManager](../addons/MessageManager.md) (1), [Nameplates](../addons/Nameplates.md) (1), [PathTracker](../addons/PathTracker.md) (1), [PubliceventTracker](../addons/PubliceventTracker.md) (1) …and 2 more.

<a id="fn-resetconsolevariable"></a>
### ResetConsoleVariable

`Apollo.ResetConsoleVariable(strConsoleVariableName)`

Returns a console variable to its default value.

| Parameter | Type | Description |
|---|---|---|
| `strConsoleVariableName` | String | The name of the console variable that will be reset to its default. |

*Used by shipped addons:* 6 call sites in 1 addon: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (6).

<a id="fn-setnavtextanchor"></a>
### SetNavTextAnchor

`Apollo.SetNavTextAnchor(nXAnchor, bGrowRight, nYAnchor, bGrowDown)`

Changes how and where a tooltip is drawn.

| Parameter | Type | Description |
|---|---|---|
| `nXAnchor` | Integer | The tooltip anchor point's x coordinate. |
| `bGrowRight` | Boolean | If this is true, then the tooltip will be drawn to the right of the anchor point. If it is false, it will be drawn to the left. |
| `nYAnchor` | Integer | The tooltip anchor point's y coordinate. |
| `bGrowDown` | Boolean | If this is true, then the tooltip will be drawn below the anchor point. If it is false, it will be drawn above it. |

*Used by shipped addons:* 2 call sites in 1 addon: [ToolTips](../addons/ToolTips.md) (2).

<a id="fn-getmetakeysdown"></a>
### GetMetaKeysDown

`Apollo.GetMetaKeysDown() → Integer`

Gets a bit flag that tells which meta keys are currently pressed.

**Returns** *Integer* — A bit flag of the Meta Keys that are currently pressed down. The value lines up with the GameLib.CodeEnumInputModifier enum.

*Used by shipped addons:* 1 call site in 1 addon: [Keybinding](../addons/Keybinding.md) (1).

<a id="fn-addaddonerrortext"></a>
### AddAddonErrorText

`Apollo.AddAddonErrorText(oAddon, strAddToError)`

*Docs flags:* NotStandard

Adds a message to an addon's info.

| Parameter | Type | Description |
|---|---|---|
| `oAddon` | String or Table | The addon that threw the error. This can either be an instance of the addon itself or the addon's name. |
| `strAddToError` | String | The text that should be added to the addon's error list. |

*Developer note (from the docs):* We should take either a string or table and not give the users the choice.

*Used by shipped addons:* 6 call sites in 6 addons: [ContractTracker](../addons/ContractTracker.md) (1), [MasterCraftsman](../addons/MasterCraftsman.md) (1), [PreGame/Credits](../addons/PreGame-Credits.md) (1), [PubliceventTracker](../addons/PubliceventTracker.md) (1), [QuestTracker](../addons/QuestTracker.md) (1), `Houston/LuaTemplate.lua` (1).

<a id="fn-doesspriteexist"></a>
### DoesSpriteExist

`Apollo.DoesSpriteExist(strSpriteName) → Boolean`

Checks if a sprite with the given name exists in the Carbine sprite set.

| Parameter | Type | Description |
|---|---|---|
| `strSpriteName` | String | The name of the sprite that the function looks for. |

**Returns** *Boolean* — Whether a sprite with the specified name was found or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isspriteloaded"></a>
### IsSpriteLoaded

`Apollo.IsSpriteLoaded(strSpriteName) → Boolean`

Checks whether a specific sprite is loaded or not

| Parameter | Type | Description |
|---|---|---|
| `strSpriteName` | String | The name of the sprite that the function is looking for. |

**Returns** *Boolean* — Whether the sprite is loaded or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-registerwindowsubclass"></a>
### RegisterWindowSubclass

`Apollo.RegisterWindowSubclass(strSubclassName, tAddon, tEvents) → Boolean`

Registers a Window Subclass with Apollo.

| Parameter | Type | Description |
|---|---|---|
| `strSubclassName` | String | The name of the Subclass. |
| `tAddon` | Table | The instance of the module that is being registered. This is usually the module's "self". |
| `tEvents` | Table[] | An array of Event/Function Handler pairs that the Subclass wants to register with. Fields: `strEvent` String; `strFunction` String |

**Returns** *Boolean* — Whether the subclass was sucessfully registered with Apollo or not.

*Remarks:* Window Subclasses are a way to duplicate window functionality in multiple addons.

*Used by shipped addons:* 2 call sites in 2 addons: [SuggestedMenu](../addons/SuggestedMenu.md) (1), [Util](../addons/Util.md) (1).

<a id="fn-iswindowsubclassregistered"></a>
### IsWindowSubclassRegistered

`Apollo.IsWindowSubclassRegistered(strSubclassName) → Boolean`

*Docs flags:* Incomplete

Determines whether the specified Window Subclass has been registered with Apollo.

| Parameter | Type | Description |
|---|---|---|
| `strSubclassName` | String | The name of the Window Subclass that the function will look for. |

**Returns** *Boolean* — Whether the Subclass is registered or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getapiversion"></a>
### GetAPIVersion

`Apollo.GetAPIVersion() → Integer`

Gets the current API version used by the game.

**Returns** *Integer* — Apollo's current API version.

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1).

<a id="fn-getpackage"></a>
### GetPackage

`Apollo.GetPackage(strPackageName) → Table`

*Docs flags:* Incomplete

Returns information on a package that was registered with Apollo.

| Parameter | Type | Description |
|---|---|---|
| `strPackageName` | String | The name of the package. |

**Returns** *Table* — Information about the package.
  - `strName` *String* — The name of the package.
  - `bAddon` *Boolean* — This value will return true if it is called within the lua file that registers the package. If it is called in an addon that simply uses the package, this returns false.
  - `nVersion` *Integer* — The package's version.
  - `strLoadError` *String* — Any load errors that may have occurred when attempting to get the package.
  - `tAddonInfo` *Table* — A table that only exists if bAddon is true.
  - `tPackage` *Table* — All of the addon level variables and functions from the package in a convenient table.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getstrata"></a>
### GetStrata

`Apollo.GetStrata() → String[]`

Gets an array of all of the window strata that are in use.

**Returns** *String[]* — The names of each strata that a window can be drawn in.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getwindowsinstratum"></a>
### GetWindowsInStratum

`Apollo.GetWindowsInStratum(strStratum) → Window[]`

Gets all of the windows in a specific stratum.

| Parameter | Type | Description |
|---|---|---|
| `strStratum` | String | The function returns the windows found in the stratum whose name matches this string. |

**Returns** *Window[]* — An array of windows found in the given stratum.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-registerpackage"></a>
### RegisterPackage

`Apollo.RegisterPackage(tPackage, strModule, nVersion, arDependencies)`

Registers a package with Apollo so it can be used by other addons.

| Parameter | Type | Description |
|---|---|---|
| `tPackage` | Table | The instance of the package that is registering with Apollo. This is usually represented by "self". |
| `strModule` | String | The name of the package. |
| `nVersion` | Integer | The packages version. |
| `arDependencies` | String[] | An array of addon or package names that must be loaded before this addon loads. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-formatnumber"></a>
### FormatNumber

`Apollo.FormatNumber(oNumber, nDecimals, bCommas) → String`

Formats a number to include region-specific notations, such as commas/periods in integers with 4+ digits, and truncates the value to a specific number of decimal places.

| Parameter | Type | Description |
|---|---|---|
| `oNumber` | Integer | The number that needs to be formatted. This can be either an integer or float. |
| `nDecimals` | Integer | The number of decimal places to display |
| `bCommas` | Boolean | Determines whether or not commas should be shown in numbers with 4 or more digits |

**Returns** *String* — The formatted number with all relevant punctuation

*Used by shipped addons:* 243 call sites in 23 addons: [Character](../addons/Character.md) (132), [GuildContentPerks](../addons/GuildContentPerks.md) (19), [PrimalMatrix](../addons/PrimalMatrix.md) (17), [XPBar](../addons/XPBar.md) (12), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (7), [PubliceventTracker](../addons/PubliceventTracker.md) (6), [Reputation](../addons/Reputation.md) (6), [DungeonMedals](../addons/DungeonMedals.md) (5), [Sabotage](../addons/Sabotage.md) (5), [Warplots](../addons/Warplots.md) (5), [PublicEventStats](../addons/PublicEventStats.md) (4), [Tradeskills](../addons/Tradeskills.md) (4) …and 11 more.

<a id="fn-stringtolower"></a>
### StringToLower

`Apollo.StringToLower(strInput) → String`

Changes all of the characters in a string to lower case.

| Parameter | Type | Description |
|---|---|---|
| `strInput` | String | The string that will be changed to lower case. |

**Returns** *String* — The updated string.

*Developer note (from the docs):* Need to find out what makes this different from string.lower()

*Used by shipped addons:* 38 call sites in 10 addons: [ChatLog](../addons/ChatLog.md) (18), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (4), [Housing](../addons/Housing.md) (2), [InterfaceMenuList](../addons/InterfaceMenuList.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (2), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (2), [Reputation](../addons/Reputation.md) (2), [SuggestedMenu](../addons/SuggestedMenu.md) (2), [Tutorial](../addons/Tutorial.md) (2).

<a id="fn-setmovemetakey"></a>
### SetMoveMetaKey

`Apollo.SetMoveMetaKey(eMetaKey)`

Changes the meta key used for sprinting.

| Parameter | Type | Description |
|---|---|---|
| `eMetaKey` | GameLib.CodeEnumInputModifier | The meta key that the sprint action should be bound to. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmovemetakey"></a>
### GetMoveMetaKey

`Apollo.GetMoveMetaKey() → GameLib.CodeEnumInputModifier`

Gets the meta key that is bound to the Sprint action.

**Returns** *GameLib.CodeEnumInputModifier* — The meta key that is bound to the Sprint action.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-loadtemplates"></a>
### LoadTemplates

`Apollo.LoadTemplates()`

*Docs flags:* Incomplete

*Developer note (from the docs):* Not quite sure what's going on with this one...

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-stringlength"></a>
### StringLength

`Apollo.StringLength()`

*Docs flags:* Incomplete

*Used by shipped addons:* 159 call sites in 63 addons: [GuildRegistration](../addons/GuildRegistration.md) (8), [GuildBank](../addons/GuildBank.md) (7), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (7), [Tradeskills](../addons/Tradeskills.md) (7), [InterfaceMenuList](../addons/InterfaceMenuList.md) (6), [QuestLog](../addons/QuestLog.md) (6), [Warparty](../addons/Warparty.md) (6), [GalacticArchive](../addons/GalacticArchive.md) (5), [ArenaTeam](../addons/ArenaTeam.md) (4), [MarketplaceAuction](../addons/MarketplaceAuction.md) (4), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (4), [PreGame/Character](../addons/PreGame-Character.md) (4) …and 51 more.

<a id="fn-getaddonpods"></a>
### GetAddonPods

`Apollo.GetAddonPods()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-textmessage"></a>
### TextMessage

- `iType` *Integer* 
- `strMessage` *String* 

[Full entry →](../events/T.md#ev-textmessage)

<a id="ev-systemkeydown"></a>
### SystemKeyDown

Fires whenever the player presses a key.

- `nKey` *Integer* The ASCII code for the key that was pressed.

[Full entry →](../events/S.md#ev-systemkeydown)

<a id="ev-dragdropsysbegin"></a>
### DragDropSysBegin

Fires when the player starts a drag-drop operation by holding the mouse button down while the cursor is over a BagWindow or ActionBarButton.

- `wndSource` *Window* The window that the object originated from.
- `strType` *String* The type of object that will be affected by the drag-drop operation. This should either be "DDBagItem" for items and "DDSpellbookItem" for spells.
- `nStartLocation` *Integer* The location where the object was grabbed.

[Full entry →](../events/D.md#ev-dragdropsysbegin)

<a id="ev-dragdropsysend"></a>
### DragDropSysEnd

Fires whenever the player lets go of the mouse button during a drag-drop operation.

- `strType` *String* The type of object that was dragged by the operation.
- `nEndLocation` *Integer* The location where the object was dropped.

[Full entry →](../events/D.md#ev-dragdropsysend)

<a id="ev-luaerror"></a>
### LuaError

Fires whenever an error is thrown in an addon's code.

- `tAddonInfo` *Table* Information on the addon that threw the error.
- `strError` *String* The error messages for the Lua error.
- `bCanIgnore` *Boolean* Whether the player can ignore the error or not.

[Full entry →](../events/L.md#ev-luaerror)

<a id="ev-moduleloaded"></a>
### ModuleLoaded

Fires when every addon has finished loading.


[Full entry →](../events/M.md#ev-moduleloaded)

<a id="ev-modulerestore"></a>
### ModuleRestore


[Full entry →](../events/M.md#ev-modulerestore)

<a id="ev-savemodules"></a>
### SaveModules

Fires immediately before any addon calls its OnSave() function.


[Full entry →](../events/S.md#ev-savemodules)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Apollo or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetAddonPods`](#fn-getaddonpods)

## Enumerations

- **Apollo.DragDropQueryResult** — The set of results that the player can get when attempting to drag and drop something using the mouse.: `PassOn`, `Ignore`, `Accept`, `Invalid`
- **Apollo.DragDropCancelReason** — An enum that describes why a player's attempt to drag and drop something with their mouse was canceled.: `EscapeKey`, `DroppedOnNothing`, `ClickedOnNothing`, `ClickedOnWorld`, `WindowMove`
- **Apollo.AddonLoadStatus** — An enum that describes the load state of an addon. This is primarily used alongside the depricated GetAsyncLoad functionality.: `Loading`, `Loaded`, `LoadingError`
