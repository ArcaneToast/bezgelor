# SprintMeter

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Sprint stamina and dash charge meter near the player.

*Files:* `SprintMeter.lua`, `SprintMeter.xml`, `toc.xml` · 261 lines of Lua

## Server-driven state it needs

- SprintEnergyUpdated(nCurr, nMax), DashEnergyUpdated(nCurr, nMax), SprintStateUpdated(bEnabled), PlayerMovementSpeedUpdate(eMoveSpeed)

## Notable logic

- Each bar is hidden once full (and while dead), after a brief 'just filled' flash, unless the HUD is in move mode

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [DashEnergyUpdated](../events/D.md#ev-dashenergyupdated) | traced (indirect) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PlayerMovementSpeedUpdate](../events/P.md#ev-playermovementspeedupdate) | client-internal |  |
| [SprintEnergyUpdated](../events/S.md#ev-sprintenergyupdated) | traced (indirect) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [SprintStateUpdated](../events/S.md#ev-sprintstateupdated) | traced (direct) | ServerSpellFinish, ServerSpellCastResult, ServerSpellConfirmCast |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |
| [WindowManagementUpdate](../events/W.md#ev-windowmanagementupdate) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 9 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 10 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 6 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetHealth](../libraries/Unit.md#m-gethealth) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetMaxResource](../libraries/Unit.md#m-getmaxresource) | 4 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerMovementSpeed](../libraries/Unit.md#m-getplayermovementspeed) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetResource](../libraries/Unit.md#m-getresource) | 4 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 16 |  |
| [Window](../libraries/Window.md) | [IsStyleOn](../libraries/Window.md#m-isstyleon) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 5 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 3 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 12 |  |
| [Window](../libraries/Window.md) | [SetStyle](../libraries/Window.md#m-setstyle) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 10 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
