# PathSoldierContent

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Soldier holdout HUD (waves, timers, deaths) and whack-a-mole burrow events.

*Files:* `PathSoldierMissions.lua`, `PathSoldierMissions.xml`, `toc.xml` · 451 lines of Lua

## Server-driven state it needs

- LoadSoldierMission(seEvent), SoldierHoldoutStatus, SoldierHoldoutNextWave, SoldierHoldoutDeath, SoldierHoldoutEnd
- PlayerPathSoldierNewWhackAMoleBurrows(nDelayUntilPop, tUnits)

## Notable logic

- Holdout events are also in LuaEvent.tbl (SoldierHoldoutStart, SoldierHoldoutNextWave, SoldierHoldoutEnd)

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [LoadSoldierMission](../events/L.md#ev-loadsoldiermission) | addon (Lua generic event) |  |
| [PlayerPathSoldierNewWhackAMoleBurrows](../events/P.md#ev-playerpathsoldiernewwhackamoleburrows) | traced (direct) | ServerPathSoliderWhackAMoleBurrows |
| [SoldierHoldoutDeath](../events/S.md#ev-soldierholdoutdeath) | traced (direct) | ServerPathSoldierHoldoutDeath |
| [SoldierHoldoutEnd](../events/S.md#ev-soldierholdoutend) | traced (direct) | ServerPathSoldierHoldoutEnd |
| [SoldierHoldoutNextWave](../events/S.md#ev-soldierholdoutnextwave) | traced (direct) | ServerPathSoldierHoldOutNextWave |
| [SoldierHoldoutStatus](../events/S.md#ev-soldierholdoutstatus) | traced (direct) | ServerPathSoldierHoldoutStatus |
| [UnitDestroyed](../events/U.md#ev-unitdestroyed) | traced (direct) | ServerLootGrant, ServerChangeWorld, ServerEntityDestroy |

## Events it fires (Event_FireGenericEvent)

[Datachron_SoldierMissionsClosed](../events/D.md#ev-datachron-soldiermissionsclosed)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 12 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [PathEpisode](../libraries/PathEpisode.md) | [GetMissions](../libraries/PathEpisode.md#m-getmissions) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetMissionState](../libraries/PathMission.md#m-getmissionstate) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetSoldierHoldout](../libraries/PathMission.md#m-getsoldierholdout) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetCurrentEpisode](../libraries/PlayerPathLib.md#fn-getcurrentepisode) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 5 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 5 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetAuxiliaryHealth](../libraries/SoldierEvent.md#m-getauxiliaryhealth) | 2 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetDefendHealth](../libraries/SoldierEvent.md#m-getdefendhealth) | 1 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetDefendUnits](../libraries/SoldierEvent.md#m-getdefendunits) | 2 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetEscapingUnits](../libraries/SoldierEvent.md#m-getescapingunits) | 1 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetMaxAuxiliaryHealth](../libraries/SoldierEvent.md#m-getmaxauxiliaryhealth) | 2 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetMaxDefendHealth](../libraries/SoldierEvent.md#m-getmaxdefendhealth) | 1 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetMaxTime](../libraries/SoldierEvent.md#m-getmaxtime) | 9 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetWaveCount](../libraries/SoldierEvent.md#m-getwavecount) | 4 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetWavesReleased](../libraries/SoldierEvent.md#m-getwavesreleased) | 2 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [IsBoss](../libraries/SoldierEvent.md#m-isboss) | 7 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetHealth](../libraries/Unit.md#m-gethealth) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetLevel](../libraries/Unit.md#m-getlevel) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMaxHealth](../libraries/Unit.md#m-getmaxhealth) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 81 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 5 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 4 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 20 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 30 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`MouseButtonDown` (1), `QueryDragDrop` (1), `DragDrop` (1)
