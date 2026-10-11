# ChallengesLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

A library that allows the UI to interact with the challenge system.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 19 | 0 | 7 | 1 | 31 | 5 |

## Functions

[GetActiveChallengeList](#fn-getactivechallengelist) · [ActivateChallenge](#fn-activatechallenge) · [ShowAbandonChallenge](#fn-showabandonchallenge) · [AbandonChallenge](#fn-abandonchallenge) · [ProcessRewards](#fn-processrewards) · [GetTimeRemaining](#fn-gettimeremaining) · [GetRewardList](#fn-getrewardlist) · [AcceptRewards](#fn-acceptrewards) · [GenerateRewardList](#fn-generaterewardlist) · [ShowHintArrow](#fn-showhintarrow) · [GetLootBonusMultiplier](#fn-getlootbonusmultiplier) · [GetTierName](#fn-gettiername) · [AcceptSharedChallenge](#fn-acceptsharedchallenge) · [RejectSharedChallenge](#fn-rejectsharedchallenge) · [AtChallengeStartLocation](#fn-atchallengestartlocation) · [ChallengeTier](#fn-challengetier) · [GetRewardTrackPoints](#fn-getrewardtrackpoints) · [GetRewardTrackInfo](#fn-getrewardtrackinfo) · [GetRewardTrackByZone](#fn-getrewardtrackbyzone)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ChallengeActivate](../events/C.md#ev-challengeactivate) | Fires whenever a challenge is activated | client-internal |  |
| [ChallengeUnlocked](../events/C.md#ev-challengeunlocked) | Fires whenever a new challenge is unlocked. | client-internal |  |
| [ChallengeCompleted](../events/C.md#ev-challengecompleted) | Fires whenever the player completes a challenge. | client-internal |  |
| [ChallengeAbandon](../events/C.md#ev-challengeabandon) | Fires whenever the player abandons a challenge, clears their challenge data, or reqests that the challenge is abandoned via the ChallengesL… | client-internal |  |
| [ChallengeTypeAlreadyActive](../events/C.md#ev-challengetypealreadyactive) | Fires whenever the player activates a challenge when they already have an active challenge of the same type. | client-internal |  |
| [ChallengeLeftArea](../events/C.md#ev-challengeleftarea) | Fires whenever the player leaves the challenge area. | client-internal |  |
| [ChallengeFlashStartLocation](../events/C.md#ev-challengeflashstartlocation) | Fires whenever the player leaves the challenge area and the challenge has a valid start location. It tells the UI that it should attempt to… | client-internal |  |

## Related global events

The client documents most events in a single global namespace. These are associated with ChallengesLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ChallengeAbandonConfirmed](../events/C.md#ev-challengeabandonconfirmed) | *(not in the client docs)* | unknown |  |
| [ChallengeAreaRestriction](../events/C.md#ev-challengearearestriction) | Fires when the player attempts to start/retry a challenge while they are outside of the challenge's starting area. | client-internal |  |
| [ChallengeCompletedSound](../events/C.md#ev-challengecompletedsound) | Fires whenever we should play the sound for a completed challenge. | client-internal |  |
| [ChallengeCooldownActive](../events/C.md#ev-challengecooldownactive) | Fires when the player attempts to start a challenge that is on cooldown. | client-internal |  |
| [ChallengeFailArea](../events/C.md#ev-challengefailarea) | Fires when a challenge fails because the player left the area. | client-internal |  |
| [ChallengeFailGeneric](../events/C.md#ev-challengefailgeneric) | Fires if a player fails a challenge for reasons other than time or leaving the area. | client-internal |  |
| [ChallengeFailSound](../events/C.md#ev-challengefailsound) | Fires when the "Fail" sound should be played for a challenge. | client-internal |  |
| [ChallengeFailTime](../events/C.md#ev-challengefailtime) | Fires when the player fails a challenge due to time running out before any tiers were reached. | client-internal |  |
| [ChallengeLogStartBtn](../events/C.md#ev-challengelogstartbtn) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ChallengeLog_UpdateShareChallengePreference](../events/C.md#ev-challengelog-updatesharechallengepreference) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ChallengeRewardListReady](../events/C.md#ev-challengerewardlistready) | Fires when we have the information we need to populate the challenge's rewards. | unknown |  |
| [ChallengeRewardReady](../events/C.md#ev-challengerewardready) | Fires when the challenge's reward has been determined. | unknown |  |
| [ChallengeShareTimedOut](../events/C.md#ev-challengesharetimedout) | Fires when the player runs out of time to accept a shared challenge. | traced (direct) | ServerChallengeShareTimeout |
| [ChallengeShared](../events/C.md#ev-challengeshared) | Fired when a challenge is shared with the player. | traced (direct) | ServerChallengeShared |
| [ChallengeTierAchieved](../events/C.md#ev-challengetierachieved) | Fires whenever the player completes a challenge tier. | client-internal |  |
| [ChallengeTimeUpdated](../events/C.md#ev-challengetimeupdated) |  | unknown |  |
| [ChallengeUpdated](../events/C.md#ev-challengeupdated) | Fires whenever progress is made on a challenge, when the player leaves and re-enters a challenge area, and whenever the player selects a ch… | traced (direct) | ServerChallengeUpdate |
| [ChallengesShow_NoHide](../events/C.md#ev-challengesshow-nohide) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericError](../events/G.md#ev-genericerror) | Fires whenever the player causes a generic error that is flashed on the screen. | traced (direct) | ServerGenericError, Msg_0x110, ServerHousingResult … |
| [PL_ToggleChallengesWindow](../events/P.md#ev-pl-togglechallengeswindow) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ToggleChallengeOptions](../events/T.md#ev-togglechallengeoptions) | *(not in the client docs)* | unknown |  |
| [ToggleChallengesWindow](../events/T.md#ev-togglechallengeswindow) |  | client-internal |  |
| [ToggleShowChallenges](../events/T.md#ev-toggleshowchallenges) | *(not in the client docs)* | unknown |  |

## Function reference

<a id="fn-getactivechallengelist"></a>
### GetActiveChallengeList

`ChallengesLib.GetActiveChallengeList() → Table`

*Docs flags:* NotStandard

Gets a list of all of the challenges that the player has unlocked.

**Returns** *Table* — A map of all of the player's unlocked challenges, indexed by Id.

*Developer note (from the docs):* This is either poorly named or not providing the advertised functionality.

*Used by shipped addons:* 11 call sites in 5 addons: [Challenges](../addons/Challenges.md) (7), [HUDAlerts](../addons/HUDAlerts.md) (1), [RewardIcons](../addons/RewardIcons.md) (1), [ToolTips](../addons/ToolTips.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-activatechallenge"></a>
### ActivateChallenge

`ChallengesLib.ActivateChallenge(idChallenge)`

Activates the challenge with the specified id.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge that the player wants to activate. |

*Client binary trace:* sends `ClientChallengeChoice` (0x0C5); fires [GenericError](../events/G.md#ev-genericerror).

*Used by shipped addons:* 3 call sites in 1 addon: [Challenges](../addons/Challenges.md) (3).

<a id="fn-showabandonchallenge"></a>
### ShowAbandonChallenge

`ChallengesLib.ShowAbandonChallenge(idChallenge)`

*Docs flags:* NotStandard

Fires the ChallengeAbandoned event with a confirmation message.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge that the player is trying to abandon. |

*Developer note (from the docs):* The event that is fired seems odd considering that it does not actually abandon the challenge.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-abandonchallenge"></a>
### AbandonChallenge

`ChallengesLib.AbandonChallenge(idChallenge)`

Abandons the challenge with the specified id.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge that will be abandoned. |

*Client binary trace:* sends `ClientChallengeChoice` (0x0C5).

*Used by shipped addons:* 3 call sites in 1 addon: [Challenges](../addons/Challenges.md) (3).

<a id="fn-processrewards"></a>
### ProcessRewards

`ChallengesLib.ProcessRewards(idChallenge, nRewardIdx)`

*Docs flags:* Deprecated

Tells the server to choose the reward that the player will receive from the challenge.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The server will attempt to choose the reward for the challenge with this id number. |
| `nRewardIdx` | Integer | The reward number that the player selected to receive the bonus multiplier. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettimeremaining"></a>
### GetTimeRemaining

`ChallengesLib.GetTimeRemaining(idChallenge, eTimerFlags) → String`

*Docs flags:* Incomplete

Gets the amount of time left for a specific timer used by the specified challenge.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The function will get the remaining time for the challenge with this id number. |
| `eTimerFlags` | Integer | The type of timer that the function is searching for. The different types of timers are found in the ChallengesLib.ChallengeTimerFlags set of contstants. |

**Returns** *String* — The amount of time left for the challenge's timer, in string form.

*Used by shipped addons:* 1 call site in 1 addon: [Challenges](../addons/Challenges.md) (1).

<a id="fn-getrewardlist"></a>
### GetRewardList

`ChallengesLib.GetRewardList(idChallenge) → Table[]`

*Docs flags:* Deprecated

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The function will return the reward list for this challenge. |

**Returns** *Table[]* — A mostly-array that contains information on the different rewards that the quest can grant. It is not a true array since strChallengeName is an index in the top level table, and not in any of the sub tables in the array.
  - `strChallengeName` *String* — The name of the challenge. This variable is an index of the array and not part of the individual tables in the array.
  - `nChallengeTier` *Integer* — The challenge tier that the player has to achieve to select this reward.
  - `idReward` *Integer* — The reward's id number.
  - `nAmount` *Integer* — The number of the item that the player gets if the reward is chosen.
  - `itemReward` *Item* — The item that the player receives if this reward is selected.
  - `monReward` *Money* — The money that the player receives if this reward is selected.
  - `splReward` *Spell* — The spell that is cast on the player if this reward is selected.
  - `splAdvSpell` *Spell* — The spell that is granted if this reward is selected. This type of spell is only granted during adventures.
  - `nXP` *Integer* — The amount of XP that the player earns if this reward is selected. This type of reward should only appear in adventures.
  - `nRepId` *Integer* — The id number for the faction that the player gains reputation with if this reward is selected. This reward type should only appear in adventures.
  - `nRepAmount` *Integer* — The amount of reputation that the player gains if this reward is selected. This reward type should only appear in adventures.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-acceptrewards"></a>
### AcceptRewards

`ChallengesLib.AcceptRewards(idChallenge)`

*Docs flags:* Deprecated

Attempts to collect a reward from a challenge.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The function will attempt to grant the player the reward from the challenge with this id. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-generaterewardlist"></a>
### GenerateRewardList

`ChallengesLib.GenerateRewardList(idChallenge)`

*Docs flags:* Deprecated

Requests the challenge reward list for the specified quest from the server.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The function will request the challenge reward list for the challenge with this id number. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showhintarrow"></a>
### ShowHintArrow

`ChallengesLib.ShowHintArrow(idChallenge)`

Shows the hint arrow that points to the area where the specified challenge takes place.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number of the challenge that should show its hint arrow. |

*Used by shipped addons:* 5 call sites in 1 addon: [Challenges](../addons/Challenges.md) (5).

<a id="fn-getlootbonusmultiplier"></a>
### GetLootBonusMultiplier

`ChallengesLib.GetLootBonusMultiplier(nTier) → Integer`

*Docs flags:* Deprecated

Gets the bonus multiplier that a player can attach to a specific reward for a particular challenge tier.

| Parameter | Type | Description |
|---|---|---|
| `nTier` | Integer | The function will return the multiplier for this reward tier. |

**Returns** *Integer* — The multiplier that is granted to whatever reward the player selects in the challenge reward list.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettiername"></a>
### GetTierName

`ChallengesLib.GetTierName(nTier) → String`

Gets the name for the specified challenge tier.

| Parameter | Type | Description |
|---|---|---|
| `nTier` | Integer | The function will get the name of this tier. |

**Returns** *String* — The name of the challenge tier. If the tier number that was passed in was invalid, this will be an empty string.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-acceptsharedchallenge"></a>
### AcceptSharedChallenge

`ChallengesLib.AcceptSharedChallenge(idChallenge)`

*Docs flags:* Deprecated

Accepts a challenge that another player has shared with the player.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number for the challenge that was shared with the player. |

*Remarks:* Challenge sharing is not currently implemented, so this is currently depricated.

*Client binary trace:* sends `ClientChallengeChoice` (0x0C5).

*Used by shipped addons:* 1 call site in 1 addon: [Challenges](../addons/Challenges.md) (1).

<a id="fn-rejectsharedchallenge"></a>
### RejectSharedChallenge

`ChallengesLib.RejectSharedChallenge(idChallenge)`

Declines a shared challenge.

| Parameter | Type | Description |
|---|---|---|
| `idChallenge` | Integer | The id number for the challenge that the function will reject. |

*Client binary trace:* sends `ClientChallengeChoice` (0x0C5).

*Used by shipped addons:* 1 call site in 1 addon: [Challenges](../addons/Challenges.md) (1).

<a id="fn-atchallengestartlocation"></a>
### AtChallengeStartLocation

`ChallengesLib.AtChallengeStartLocation()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-challengetier"></a>
### ChallengeTier

`ChallengesLib.ChallengeTier()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrewardtrackpoints"></a>
### GetRewardTrackPoints

`ChallengesLib.GetRewardTrackPoints()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Challenges](../addons/Challenges.md) (3).

<a id="fn-getrewardtrackinfo"></a>
### GetRewardTrackInfo

`ChallengesLib.GetRewardTrackInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Challenges](../addons/Challenges.md) (2).

<a id="fn-getrewardtrackbyzone"></a>
### GetRewardTrackByZone

`ChallengesLib.GetRewardTrackByZone()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Challenges](../addons/Challenges.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-challengeactivate"></a>
### ChallengeActivate

Fires whenever a challenge is activated

- `clgActivated` *Challenge* The challenge that was activated.

[Full entry →](../events/C.md#ev-challengeactivate)

<a id="ev-challengeunlocked"></a>
### ChallengeUnlocked

Fires whenever a new challenge is unlocked.

- `clgUnlocked` *Challenge* The challenge that was unlocked.

[Full entry →](../events/C.md#ev-challengeunlocked)

<a id="ev-challengecompleted"></a>
### ChallengeCompleted

Fires whenever the player completes a challenge.

- `idChallenge` *Integer* The id number of the challenge.
- `strHeaderText` *String* The channel's name.
- `strDescription` *String* The challenge's description text.
- `nDuration` *Integer* The amount of time (in milliseconds) that the Challenge Complete window will appear on the screen.

[Full entry →](../events/C.md#ev-challengecompleted)

<a id="ev-challengeabandon"></a>
### ChallengeAbandon

Fires whenever the player abandons a challenge, clears their challenge data, or reqests that the challenge is abandoned via the ChallengesLib.ShowAbandonChallenge() function

- `idChallenge` *Integer* The id number of the challenge that was abandoned.
- `strDescription` *String* The challenge's fail message.

[Full entry →](../events/C.md#ev-challengeabandon)

<a id="ev-challengetypealreadyactive"></a>
### ChallengeTypeAlreadyActive

Fires whenever the player activates a challenge when they already have an active challenge of the same type.

- `idActivating` *Integer* The id of the challenge that was activated.
- `idAbandoned` *Integer* The id of the challenge that was abandoned.

[Full entry →](../events/C.md#ev-challengetypealreadyactive)

<a id="ev-challengeleftarea"></a>
### ChallengeLeftArea

Fires whenever the player leaves the challenge area.

- `idChallenge` *Integer* The id number for the challenge that fired the event.
- `strHeader` *String* The header that should be shown on the challenge tracker after this event is fired.
- `strDescription` *String* The message that should be shown to the player after the event is fired.
- `bShow` *Boolean* 

[Full entry →](../events/C.md#ev-challengeleftarea)

<a id="ev-challengeflashstartlocation"></a>
### ChallengeFlashStartLocation

Fires whenever the player leaves the challenge area and the challenge has a valid start location. It tells the UI that it should attempt to lead the player back to the start location.

- `idChallenge` *Integer* The id number for the challenge that fired the event.
- `strDescription` *String* The message that should be communicated to the player when the UI receives this message.
- `fDuration` *Float* How long the start location should flash, in seconds.
- `tLocation` *Table* The coordinates that the player should be directed towards.

[Full entry →](../events/C.md#ev-challengeflashstartlocation)

## Enumerations

- **ChallengesLib.ChallengeTier**: `Bronze`, `Silver`, `Gold`

## Constants

`ChallengeType_Combat`, `ChallengeType_Ability`, `ChallengeType_General`, `ChallengeType_UNUSED01`, `ChallengeType_Item`, `ChallengeType_ChecklistActivate`, `ChallengeTimerFlags_UNUSED`, `ChallengeTimerFlags_Active`, `ChallengeTimerFlags_Cooldown`, `ChallengeTimerFlags_LeftArea`
