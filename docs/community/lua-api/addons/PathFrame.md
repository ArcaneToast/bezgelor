# PathFrame

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

HUD button for the active path ability, with a picker to swap which path ability sits in the path slot.

*Files:* `PathFrame.lua`, `PathFrame.xml`, `toc.xml` · 309 lines of Lua

## Server-driven state it needs

- AbilityBook.GetAbilitiesList(Spell.CodeEnumSpellTag.Path); AbilityBookChange, UpdatePathXp

## Notable logic

- The path ability lives in action set index 10; swapping calls ActionSetLib.RequestActionSetChanges with the whole set and checks CodeEnumLimitedActionSetResult

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AbilityBookChange](../events/A.md#ev-abilitybookchange) | traced (direct) | ServerActionSetClearCache, ServerAbilityPoints, ServerSpellUpdate |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [OptionsUpdated_HUDPreferences](../events/O.md#ev-optionsupdated-hudpreferences) | addon (Lua generic event) |  |
| [PlayerCreated](../events/P.md#ev-playercreated) | inferred from naming | ServerPlayerCreate |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |
| [UpdatePathXp](../events/U.md#ev-updatepathxp) | traced (direct) | ServerPathUpdateXP |

## Events it fires (Event_FireGenericEvent)

[PathAbilityUpdated](../events/P.md#ev-pathabilityupdated), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AbilityBook](../libraries/AbilityBook.md) | [GetAbilitiesList](../libraries/AbilityBook.md#fn-getabilitieslist) | 2 |  |
| [ActionSetLib](../libraries/ActionSetLib.md) | [GetCurrentActionSet](../libraries/ActionSetLib.md#fn-getcurrentactionset) | 2 |  |
| [ActionSetLib](../libraries/ActionSetLib.md) | [RequestActionSetChanges](../libraries/ActionSetLib.md#fn-requestactionsetchanges) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetAddon](../libraries/Apollo.md#fn-getaddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 5 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 11 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |

## Window events used in its forms

`GenerateTooltip` (2), `ButtonSignal` (2), `ButtonCheck` (1), `ButtonUncheck` (1)
