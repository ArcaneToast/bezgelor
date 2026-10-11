# Challenges

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `clg`

Challenges are timed goals that the player will unlock as they kill NPCs and explore Nexus. Most challenges are repeatable and offer rewards, such as crafting materials, decor, and equipment.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 33 | 0 | 0 | 86 | 5 |

## Functions

[is](#fn-is)

## Methods

[GetId](#m-getid) · [GetType](#m-gettype) · [GetCurrentCount](#m-getcurrentcount) · [GetTotalCount](#m-gettotalcount) · [GetCurrentTier](#m-getcurrenttier) · [GetCompletionCount](#m-getcompletioncount) · [GetCompletionTotal](#m-getcompletiontotal) · [GetLastRewardTier](#m-getlastrewardtier) · [IsTimeTiered](#m-istimetiered) · [IsActivated](#m-isactivated) · [IsInCooldown](#m-isincooldown) · [ShouldCollectReward](#m-shouldcollectreward) · [IsFullyComplete](#m-isfullycomplete) · [GetName](#m-getname) · [GetDescription](#m-getdescription) · [GetZoneInfo](#m-getzoneinfo) · [GetZoneRestrictionInfo](#m-getzonerestrictioninfo) · [GetTimeStr](#m-gettimestr) · [GetAllTierCounts](#m-getalltiercounts) · [NeedsHintArrow](#m-needshintarrow) · [GetMapStartLocation](#m-getmapstartlocation) · [GetMapStartRegions](#m-getmapstartregions) · [GetMapLocation](#m-getmaplocation) · [GetMapRegions](#m-getmapregions) · [GetDisplayTier](#m-getdisplaytier) · [GetStartLocationRestrictionId](#m-getstartlocationrestrictionid) · [ShouldDisplayPercentProgress](#m-shoulddisplaypercentprogress) · [__eq](#m-eq) · [__gc](#m-gc) · [GetTimer](#m-gettimer) · [GetDuration](#m-getduration) · [GetRewardTrack](#m-getrewardtrack) · [GetDistance](#m-getdistance)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with Challenges by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ChallengeAbandon](../events/C.md#ev-challengeabandon) | Fires whenever the player abandons a challenge, clears their challenge data, or reqests that the challenge is abandoned via the ChallengesL… | client-internal |  |
| [ChallengeAbandonConfirmed](../events/C.md#ev-challengeabandonconfirmed) | *(not in the client docs)* | unknown |  |
| [ChallengeActivate](../events/C.md#ev-challengeactivate) | Fires whenever a challenge is activated | client-internal |  |
| [ChallengeAreaRestriction](../events/C.md#ev-challengearearestriction) | Fires when the player attempts to start/retry a challenge while they are outside of the challenge's starting area. | client-internal |  |
| [ChallengeCompleted](../events/C.md#ev-challengecompleted) | Fires whenever the player completes a challenge. | client-internal |  |
| [ChallengeCompletedSound](../events/C.md#ev-challengecompletedsound) | Fires whenever we should play the sound for a completed challenge. | client-internal |  |
| [ChallengeCooldownActive](../events/C.md#ev-challengecooldownactive) | Fires when the player attempts to start a challenge that is on cooldown. | client-internal |  |
| [ChallengeFailArea](../events/C.md#ev-challengefailarea) | Fires when a challenge fails because the player left the area. | client-internal |  |
| [ChallengeFailGeneric](../events/C.md#ev-challengefailgeneric) | Fires if a player fails a challenge for reasons other than time or leaving the area. | client-internal |  |
| [ChallengeFailSound](../events/C.md#ev-challengefailsound) | Fires when the "Fail" sound should be played for a challenge. | client-internal |  |
| [ChallengeFailTime](../events/C.md#ev-challengefailtime) | Fires when the player fails a challenge due to time running out before any tiers were reached. | client-internal |  |
| [ChallengeFlashStartLocation](../events/C.md#ev-challengeflashstartlocation) | Fires whenever the player leaves the challenge area and the challenge has a valid start location. It tells the UI that it should attempt to… | client-internal |  |
| [ChallengeLeftArea](../events/C.md#ev-challengeleftarea) | Fires whenever the player leaves the challenge area. | client-internal |  |
| [ChallengeLogStartBtn](../events/C.md#ev-challengelogstartbtn) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ChallengeLog_UpdateShareChallengePreference](../events/C.md#ev-challengelog-updatesharechallengepreference) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ChallengeRewardListReady](../events/C.md#ev-challengerewardlistready) | Fires when we have the information we need to populate the challenge's rewards. | unknown |  |
| [ChallengeRewardReady](../events/C.md#ev-challengerewardready) | Fires when the challenge's reward has been determined. | unknown |  |
| [ChallengeShareTimedOut](../events/C.md#ev-challengesharetimedout) | Fires when the player runs out of time to accept a shared challenge. | traced (direct) | ServerChallengeShareTimeout |
| [ChallengeShared](../events/C.md#ev-challengeshared) | Fired when a challenge is shared with the player. | traced (direct) | ServerChallengeShared |
| [ChallengeTierAchieved](../events/C.md#ev-challengetierachieved) | Fires whenever the player completes a challenge tier. | client-internal |  |
| [ChallengeTimeUpdated](../events/C.md#ev-challengetimeupdated) |  | unknown |  |
| [ChallengeTypeAlreadyActive](../events/C.md#ev-challengetypealreadyactive) | Fires whenever the player activates a challenge when they already have an active challenge of the same type. | client-internal |  |
| [ChallengeUnlocked](../events/C.md#ev-challengeunlocked) | Fires whenever a new challenge is unlocked. | client-internal |  |
| [ChallengeUpdated](../events/C.md#ev-challengeupdated) | Fires whenever progress is made on a challenge, when the player leaves and re-enters a challenge area, and whenever the player selects a ch… | traced (direct) | ServerChallengeUpdate |
| [ChallengesShow_NoHide](../events/C.md#ev-challengesshow-nohide) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PL_ToggleChallengesWindow](../events/P.md#ev-pl-togglechallengeswindow) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ToggleChallengeOptions](../events/T.md#ev-togglechallengeoptions) | *(not in the client docs)* | unknown |  |
| [ToggleChallengesWindow](../events/T.md#ev-togglechallengeswindow) |  | client-internal |  |
| [ToggleShowChallenges](../events/T.md#ev-toggleshowchallenges) | *(not in the client docs)* | unknown |  |

## Function reference

<a id="fn-is"></a>
### is

`Challenges.is(oVariable) → Boolean`

Determines if the variable is a Challenge or not.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The variable that the function will check. |

**Returns** *Boolean* — Whether the variable is a Challenge or not.

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

## Method reference

<a id="m-getid"></a>
### GetId

`Challenges:GetId() → Integer`

Returns the id number of the challenge

**Returns** *Integer* — The Challenge's id number.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettype"></a>
### GetType

`Challenges:GetType() → Integer`

Gets a challenge's type.

**Returns** *Integer* — The challenge's type. This corresponds with the ChallengeLib.ChallengeType set of int constants.

*Remarks:* Only one challenge of each type can be active at a given time.

*Developer note (from the docs):* ChallengeLib.ChallengeType needs to be turned into an enum.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcurrentcount"></a>
### GetCurrentCount

`Challenges:GetCurrentCount() → Integer`

Gets the player's progress towards this Challenge.

**Returns** *Integer* — The amount of progress the player has made towards the current challenge.

*Used by shipped addons:* 3 call sites in 2 addons: [Challenges](../addons/Challenges.md) (2), [RewardIcons](../addons/RewardIcons.md) (1).

<a id="m-gettotalcount"></a>
### GetTotalCount

`Challenges:GetTotalCount() → Integer`

Gets the total amount of progress the player has to earn to complete the current tier of the challenge.

**Returns** *Integer* — The amount of progress needed to complete the current challenge tier. This value is 100 for percentage based progress, or a smaller number for challenges that require a fixed amount of progress.

*Used by shipped addons:* 3 call sites in 2 addons: [Challenges](../addons/Challenges.md) (2), [RewardIcons](../addons/RewardIcons.md) (1).

<a id="m-getcurrenttier"></a>
### GetCurrentTier

`Challenges:GetCurrentTier() → Integer`

Gets the tier of this Challenge that the player is working towards.

**Returns** *Integer* — The challege tier that the player is working towards.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcompletioncount"></a>
### GetCompletionCount

`Challenges:GetCompletionCount() → Integer`

Gets the number of times the player has completed the challenge.

**Returns** *Integer* — The number of times the player has completed the challenge.

*Used by shipped addons:* 4 call sites in 1 addon: [Challenges](../addons/Challenges.md) (4).

<a id="m-getcompletiontotal"></a>
### GetCompletionTotal

`Challenges:GetCompletionTotal() → Integer`

Gets the number of times this Challenge can be completed.

**Returns** *Integer* — The number of times the player can complete the challenge. If this value is -1, then the challenge can be completed an infinate number of times.

*Used by shipped addons:* 2 call sites in 1 addon: [Challenges](../addons/Challenges.md) (2).

<a id="m-getlastrewardtier"></a>
### GetLastRewardTier

`Challenges:GetLastRewardTier() → Integer`

Returns the last tier of the Challenge that the player completed during the current attempt.

**Returns** *Integer* — The last tier that was completed of the challenge during the current attempt.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-istimetiered"></a>
### IsTimeTiered

`Challenges:IsTimeTiered() → Boolean`

*Docs flags:* Incomplete

Determines whether the reward tiers are based on the player's completion time or not.

**Returns** *Boolean* — Whether the reward tiers are based on the player's completion time or not.

*Used by shipped addons:* 3 call sites in 1 addon: [Challenges](../addons/Challenges.md) (3).

<a id="m-isactivated"></a>
### IsActivated

`Challenges:IsActivated() → Boolean`

Finds out whether the challenge is currently running or not.

**Returns** *Boolean* — Whether the challenge is currently running or not.

*Used by shipped addons:* 22 call sites in 5 addons: [Challenges](../addons/Challenges.md) (18), [HUDAlerts](../addons/HUDAlerts.md) (1), [RewardIcons](../addons/RewardIcons.md) (1), [ToolTips](../addons/ToolTips.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-isincooldown"></a>
### IsInCooldown

`Challenges:IsInCooldown() → Boolean`

Determines whether the challenge is currently on cooldown.

**Returns** *Boolean* — Whether the challenge is on cooldown or not.

*Used by shipped addons:* 11 call sites in 3 addons: [Challenges](../addons/Challenges.md) (9), [RewardIcons](../addons/RewardIcons.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-shouldcollectreward"></a>
### ShouldCollectReward

`Challenges:ShouldCollectReward() → Boolean`

*Docs flags:* Deprecated

Determines if the player has not collected their reward for the challenge.

**Returns** *Boolean* — Whether the player has an uncollected reward or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isfullycomplete"></a>
### IsFullyComplete

`Challenges:IsFullyComplete() → Boolean`

Determines if the challenge has been completed the maximum number of times or not.

**Returns** *Boolean* — Whether the challenge has been completed the maximum number of times or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getname"></a>
### GetName

`Challenges:GetName() → String`

Gets the challenge's name.

**Returns** *String* — The name of the challenge.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdescription"></a>
### GetDescription

`Challenges:GetDescription() → String`

Gets the text that describes the challenge.

**Returns** *String* — The Challenge's description.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getzoneinfo"></a>
### GetZoneInfo

`Challenges:GetZoneInfo() → Table`

Gets information on the zone where the challenge is found.

**Returns** *Table* — A table with information on where the challenge is located.
  - `idZone` *Integer* — The id number of the zone where the challenge can be found.
  - `strZoneName` *String* — The name of the zone where the challenge is located.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getzonerestrictioninfo"></a>
### GetZoneRestrictionInfo

`Challenges:GetZoneRestrictionInfo() → Table`

Gets information on the area that the challenge is restricted to.

**Returns** *Table* — A table with information on the area that the challenge is restricted to.
  - `idSubZone` *Integer* — The id number of the subzone that the challenge is restricted to.
  - `strLocationName` *String* — The name of the area that the challenge is restricted to.
  - `strSubZoneName` *String* — The name of the subzone that the challenge is restricted to.

*Used by shipped addons:* 7 call sites in 1 addon: [Challenges](../addons/Challenges.md) (7).

<a id="m-gettimestr"></a>
### GetTimeStr

`Challenges:GetTimeStr() → String`

*Docs flags:* Deprecated

Gets the challenge's current timer and returns it in string form.

**Returns** *String* — The amount of time left on the timer, in "minute:second" format.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getalltiercounts"></a>
### GetAllTierCounts

`Challenges:GetAllTierCounts() → Table[]`

Returns the goal number for each tier of the Challenge

**Returns** *Table[]* — An array that contains the amount of progress that the player must reach for each of the Challenge's tiers.
  - `nGoalCount` *Integer* — The amount of progression required for the challenge. If the challenge is percentage based, this value is 100. Otherwise, it is an exact number of objectives that the player must reach.

*Used by shipped addons:* 8 call sites in 1 addon: [Challenges](../addons/Challenges.md) (8).

<a id="m-needshintarrow"></a>
### NeedsHintArrow

`Challenges:NeedsHintArrow() → Boolean`

Determines whether the challenge has a set starting area or zone restrictions.

**Returns** *Boolean* — Whether the challenge needs to have a hint arrow or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmapstartlocation"></a>
### GetMapStartLocation

`Challenges:GetMapStartLocation() → Table`

Gets the coordinates where the Challenge can be started

**Returns** *Table* — The coordinates where the challenge can be started.
  - `x` *Float* — The X coordinate
  - `y` *Float* — The Y coordinate
  - `z` *Float* — The Z coordinate

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmapstartregions"></a>
### GetMapStartRegions

`Challenges:GetMapStartRegions() → Vector2[]`

Returns the coordinates for the hexes where the Challenge takes place

**Returns** *Vector2[]* — An array of hex coordinates where the objectives for the challenge can be found.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmaplocation"></a>
### GetMapLocation

`Challenges:GetMapLocation() → Table`

The location that the hint arrow points the player towards for the challenge.

**Returns** *Table* — The X, Y, and Z coordinates that the hint arrow leads the player to.
  - `x` *Float* — The X coordinate
  - `y` *Float* — The Y coordinate
  - `z` *Float* — The Z coordinate

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmapregions"></a>
### GetMapRegions

`Challenges:GetMapRegions() → Table`

Gets the point that the helper arrow leads to and a list of all of the hexes that the challenge uses.

**Returns** *Table* — A list that contains map info on the challenge.
  - `tHexes` *Vector2[]* — A list of x/y coordinates for the hexes where the Challenge takes place
  - `tIndicator` *Vector3* — The x/y/z coordinates where the Challenge can be started

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdisplaytier"></a>
### GetDisplayTier

`Challenges:GetDisplayTier() → Integer`

Returns the current tier for the Challenge that the UI should display as active.

**Returns** *Integer* — The tier that the UI should display as active.

*Used by shipped addons:* 2 call sites in 1 addon: [Challenges](../addons/Challenges.md) (2).

<a id="m-getstartlocationrestrictionid"></a>
### GetStartLocationRestrictionId

`Challenges:GetStartLocationRestrictionId() → Integer`

*Docs flags:* Incomplete

Returns the location id that the player must be in to start the challenge. This value can be used with GameLib.IsInLocation() to determine if the player is in the correct location to start a challenge.

**Returns** *Integer* — The id number of the challenge's start location.

*Used by shipped addons:* 1 call site in 1 addon: [Challenges](../addons/Challenges.md) (1).

<a id="m-shoulddisplaypercentprogress"></a>
### ShouldDisplayPercentProgress

`Challenges:ShouldDisplayPercentProgress() → Boolean`

Determines whether the challenge displays its progress as a percent or as an exact number.

**Returns** *Boolean* — Whether the player's progress should be shown as a percent or not.

*Used by shipped addons:* 1 call site in 1 addon: [RewardIcons](../addons/RewardIcons.md) (1).

<a id="m-eq"></a>
### __eq

`Challenges:__eq()`

*Docs flags:* Deprecated

*Developer note (from the docs):* Unsure if this is used or not. Could not find any functionality for it.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`Challenges:__gc()`

*Docs flags:* Deprecated

Challenge's garbage collection function. This will delete the Challenge from memory.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettimer"></a>
### GetTimer

`Challenges:GetTimer()`

*Docs flags:* Incomplete

*Used by shipped addons:* 15 call sites in 1 addon: [Challenges](../addons/Challenges.md) (15).

<a id="m-getduration"></a>
### GetDuration

`Challenges:GetDuration()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Challenges](../addons/Challenges.md) (2).

<a id="m-getrewardtrack"></a>
### GetRewardTrack

`Challenges:GetRewardTrack()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Challenges](../addons/Challenges.md) (1).

<a id="m-getdistance"></a>
### GetDistance

`Challenges:GetDistance()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.
