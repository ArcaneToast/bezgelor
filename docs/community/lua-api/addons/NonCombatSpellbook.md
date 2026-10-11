# NonCombatSpellbook

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Spellbook for non-combat abilities: Misc-tag spells (recalls, mounts and similar) and game commands (sprint, dash, interact, path action, scanbot) that can be dragged to bars.

*Files:* `NonCombatSpellbook.lua`, `NonCombatSpellbook.xml`, `toc.xml` · 316 lines of Lua

## Server-driven state it needs

- AbilityBook.GetAbilitiesList(Spell.CodeEnumSpellTag.Misc); AbilityBookChange

## Notable logic

- Game commands come from GameLib.GetGameCommand(CodeEnumGameCommandType); ToggleScannerBot is shown only to Scientists

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AbilityBookChange](../events/A.md#ev-abilitybookchange) | traced (direct) | ServerActionSetClearCache, ServerAbilityPoints, ServerSpellUpdate |
| [GenericEvent_OpenNonCombatSpellbook](../events/G.md#ev-genericevent-opennoncombatspellbook) | unknown |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [ToggleNonCombatAbilitiesWindow](../events/T.md#ev-togglenoncombatabilitieswindow) | client-internal |  |
| [ToggleNonCombatSpellbook](../events/T.md#ev-togglenoncombatspellbook) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AbilityBook](../libraries/AbilityBook.md) | [GetAbilitiesList](../libraries/AbilityBook.md#fn-getabilitieslist) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [BeginDragDrop](../libraries/Apollo.md#fn-begindragdrop) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGameCommand](../libraries/GameLib.md#fn-getgamecommand) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetSpell](../libraries/GameLib.md#fn-getspell) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 4 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerPathType](../libraries/Unit.md#m-getplayerpathtype) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 12 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 9 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 4 |  |
| [Window](../libraries/Window.md) | [GetSprite](../libraries/Window.md#m-getsprite) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 5 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 4 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 2 |  |

## Window events used in its forms

`ButtonCheck` (2), `QueryBeginDragDrop` (2), `ButtonSignal` (1), `WindowClosed` (1), `GenerateTooltip` (1)
