# PathEpisode

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `pe`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 2 | 9 | 0 | 0 | 11 | 6 |

## Functions

[is](#fn-is) · [GetPathType](#fn-getpathtype)

## Methods

[GetName](#m-getname) · [GetSummary](#m-getsummary) · [GetWorldZone](#m-getworldzone) · [IsComplete](#m-iscomplete) · [GetNumCompleted](#m-getnumcompleted) · [GetMissions](#m-getmissions) · [GetRewards](#m-getrewards) · [__eq](#m-eq) · [__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-is"></a>
### is

`PathEpisode.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PlayerPath](../addons/PlayerPath.md) (1).

<a id="fn-getpathtype"></a>
### GetPathType

`PathEpisode.GetPathType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getname"></a>
### GetName

`PathEpisode:GetName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsummary"></a>
### GetSummary

`PathEpisode:GetSummary()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getworldzone"></a>
### GetWorldZone

`PathEpisode:GetWorldZone()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-iscomplete"></a>
### IsComplete

`PathEpisode:IsComplete()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getnumcompleted"></a>
### GetNumCompleted

`PathEpisode:GetNumCompleted()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmissions"></a>
### GetMissions

`PathEpisode:GetMissions()`

*Docs flags:* Incomplete

*Used by shipped addons:* 10 call sites in 6 addons: [PathTracker](../addons/PathTracker.md) (3), [PlayerPath](../addons/PlayerPath.md) (2), [ZoneMap](../addons/ZoneMap.md) (2), [Challenges](../addons/Challenges.md) (1), [MiniMap](../addons/MiniMap.md) (1), [PathSoldierContent](../addons/PathSoldierContent.md) (1).

<a id="m-getrewards"></a>
### GetRewards

`PathEpisode:GetRewards()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`PathEpisode:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`PathEpisode:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for PathEpisode or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetPathType`](#fn-getpathtype)

## Constants

`ScientistCreatureType_Magic`, `PlayerPathType_Soldier`, `PlayerPathType_Settler`, `PlayerPathType_Scientist`, `PlayerPathType_Explorer`, `PathMissionState_NoMission`, `PathMissionState_Unlocked`, `PathMissionState_Started`, `PathMissionState_Complete`, `PathMissionType_Soldier_Holdout`, `PathMissionType_Soldier_Assassinate`, `PathMissionType_Soldier_Demolition`, `PathMissionType_Soldier_Rescue`, `PathMissionType_Soldier_SWAT`, `PathMissionType_Soldier_Script`, `PathMissionType_Settler_Hub`, `PathMissionType_Settler_Script`, `PathMissionType_Settler_Infrastructure`, `PathMissionType_Settler_Mayor`, `PathMissionType_Settler_Sheriff`, `PathMissionType_Settler_Scout`, `PathMissionType_Scientist_Scan`, `PathMissionType_Scientist_ScanChecklist`, `PathMissionType_Scientist_FieldStudy`, `PathMissionType_Scientist_Script`, `PathMissionType_Scientist_Experimentation`, `PathMissionType_Scientist_SpecimenSurvey`, `PathMissionType_Scientist_DatacubeDiscovery`, `PathMissionType_Explorer_Area`, `PathMissionType_Explorer_Script`, `PathMissionType_Explorer_Door`, `PathMissionType_Explorer_ScavengerHunt`, `PathMissionType_Explorer_Vista`, `PathMissionType_Explorer_ExploreZone`, `PathMissionType_Explorer_ActivateChecklist`, `PathMissionType_Explorer_PowerMap`, `PlayerPathSoldierResult_FailUnknown`, `PlayerPathSoldierResult_FailTimeOut`, `PlayerPathSoldierResult_FailDefenceDeath`, `PlayerPathSoldierResult_FailNoParticipants`, `PlayerPathSoldierResult_FailLeaveArea`, `PlayerPathSoldierResult_FailDeath`, `PlayerPathSoldierResult_FailLostResources`, `PlayerPathSoldierResult_FailParticipation`, `PlayerPathSoldierResult_ScriptCancel`, `PlayerPathSoldierResult_Success`, `PathSoldierEventType_Holdout`, `PathSoldierEventType_Defend`, `PathSoldierEventType_Timed`, `PathSoldierEventType_TimedDefend`, `PathSoldierEventType_TowerDefense`, `PathSoldierEventType_WhackAMole`, `PathSoldierEventType_WhackAMoleTimed`, `PathSoldierEventType_StopTheThieves`, `PathSoldierEventType_StopTheThievesTimed`, `PlayerPathSoldierEventMode_Inactive`, `PlayerPathSoldierEventMode_Setup`, `PlayerPathSoldierEventMode_InitialDelay`, `PlayerPathSoldierEventMode_Active`, `SoldierActivateMode_Count`, `SoldierActivateMode_Checklist`, `SoldierActivateMode_DelayedChecklist`, `SettlerAvenue_Economy`, `SettlerAvenue_QualityOfLife`, `SettlerAvenue_Security`, `TowerDefenseImprovementType_Trap`, `TowerDefenseImprovementType_Wall`, `TowerDefenseImprovementType_Turret`, `TowerDefenseImprovementType_Support`, `TowerDefenseImprovementType_Recruit`, `ExplorerScavengerClueType_ActivateCreature`, `ExplorerScavengerClueType_CreatureDrop`, `ExplorerScavengerClueType_Dig`, `ScientistExperimentationResult_Incorrect`, `ScientistExperimentationResult_CorrectPattern`, `ScientistExperimentationResult_Correct`, `ScientistCreatureType_Flora`, `ScientistCreatureType_Fauna`, `ScientistCreatureType_Tech`, `ScientistCreatureType_Mineral`, `ScientistCreatureType_Elemental`, `ScientistCreatureType_History`
