# ClassResources

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Class resource HUD (Esper psi points, Spellslinger spell power, Medic actuators, Stalker suit power, Warrior kinetic energy, Engineer volatility) plus Engineer pet and stance controls.

*Files:* `ClassResources.lua`, `ClassResources.xml`, `toc.xml` · 1000 lines of Lua

## Server-driven state it needs

- Polls unit:GetResource(n) and GetMaxResource(n) on timers: index 1 for Esper, Medic, Warrior and Engineer, 3 for Stalker, 4 for Spellslinger; Medic also reads GetFocus
- GameLib.IsCurrentInnateAbilityActive, IsSpellSurgeActive and IsOverdriveActive
- PetSpawned and PetStanceChanged for Engineer bots

## Notable logic

- The resource indices are hard-coded per class, so the server must fill the matching unit resource slot for the bar to work
- Fades out when out of combat (UnitEnteredCombat)

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ActionBarLoaded](../events/A.md#ev-actionbarloaded) | addon (Lua generic event) |  |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [NextFrame](../events/N.md#ev-nextframe) | client-internal |  |
| [PetSpawned](../events/P.md#ev-petspawned) | traced (direct) | ServerPetSpawned |
| [PetStanceChanged](../events/P.md#ev-petstancechanged) | traced (direct) | ServerPetStanceChanged |
| [ShowActionBarShortcut](../events/S.md#ev-showactionbarshortcut) | traced (direct) | Msg_0x16B, ServerShowActionBar, ServerChangeWorld |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |

## Events it fires (Event_FireGenericEvent)

[Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [SetGlobalAnchor](../libraries/Apollo.md#fn-setglobalanchor) | 6 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 11 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 6 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 13 |  |
| [GameLib](../libraries/GameLib.md) | [IsCurrentInnateAbilityActive](../libraries/GameLib.md#fn-iscurrentinnateabilityactive) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [IsOverdriveActive](../libraries/GameLib.md#fn-isoverdriveactive) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsSpellSurgeActive](../libraries/GameLib.md#fn-isspellsurgeactive) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [IsActionBarSetVisible](../libraries/Global.md#fn-isactionbarsetvisible) | 1 |  |
| [Global](../libraries/Global.md) | [Pet_GetStance](../libraries/Global.md#fn-pet-getstance) | 8 |  |
| [Global](../libraries/Global.md) | [Pet_SetStance](../libraries/Global.md#fn-pet-setstance) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 5 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFullSprite](../libraries/ProgressBar.md#m-setfullsprite) | 12 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetGlowSprite](../libraries/ProgressBar.md#m-setglowsprite) | 4 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 9 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 14 |  |
| [Unit](../libraries/Unit.md) | [GetBuffs](../libraries/Unit.md#m-getbuffs) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetClassId](../libraries/Unit.md#m-getclassid) | 6 |  |
| [Unit](../libraries/Unit.md) | [GetFocus](../libraries/Unit.md#m-getfocus) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetMaxFocus](../libraries/Unit.md#m-getmaxfocus) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetMaxResource](../libraries/Unit.md#m-getmaxresource) | 5 |  |
| [Unit](../libraries/Unit.md) | [GetResource](../libraries/Unit.md#m-getresource) | 6 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 7 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 104 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 14 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 6 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 5 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 5 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 15 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 28 |  |
| [Window](../libraries/Window.md) | [SetStyleEx](../libraries/Window.md#m-setstyleex) | 7 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 13 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 9 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 4 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 66 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 6 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 2 |  |

## Window events used in its forms

`MouseEnter` (6), `MouseExit` (6), `ButtonSignal` (5), `GenerateTooltip` (3), `ButtonCheck` (1), `ButtonUncheck` (1)
