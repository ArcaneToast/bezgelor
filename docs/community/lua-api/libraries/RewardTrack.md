# RewardTrack

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 17 | 0 | 1 | 32 | 5 |

## Functions

[is](#fn-is)

## Methods

[GetId](#m-getid) · [GetType](#m-gettype) · [GetName](#m-getname) · [GetSummary](#m-getsummary) · [GetImageAssetPath](#m-getimageassetpath) · [GetNumRewards](#m-getnumrewards) · [GetRewardCost](#m-getrewardcost) · [IsActive](#m-isactive) · [GetAllRewards](#m-getallrewards) · [GetRewardPointsEarned](#m-getrewardpointsearned) · [ClaimRewardPoint](#m-claimrewardpoint) · [IsUnlocked](#m-isunlocked) · [IsLinear](#m-islinear) · [GetParent](#m-getparent) · [GetChild](#m-getchild) · [GetChildren](#m-getchildren) · [GetButtonImageAssetPath](#m-getbuttonimageassetpath)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with RewardTrack by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [DailyLoginUpdate](../events/D.md#ev-dailyloginupdate) |  | traced (indirect) | ServerDailyLoginUpdate |
| [GenericError](../events/G.md#ev-genericerror) | Fires whenever the player causes a generic error that is flashed on the screen. | traced (direct) | ServerGenericError, Msg_0x110, ServerHousingResult … |
| [OpenDailyLogin](../events/O.md#ev-opendailylogin) | *(not in the client docs)* | addon (Lua generic event) |  |
| [RewardRotationsUpdated](../events/R.md#ev-rewardrotationsupdated) | *(not in the client docs)* | traced (direct) | ServerRewardRotations |
| [RewardTrackActive](../events/R.md#ev-rewardtrackactive) |  | traced (direct) | ServerRewardTrackUpdate |
| [RewardTrackUpdated](../events/R.md#ev-rewardtrackupdated) |  | traced (indirect) | ServerRewardTrackUpdate |
| [RewardTracksLoaded](../events/R.md#ev-rewardtracksloaded) |  | traced (direct) | ServerRewardTracksReload |

## Function reference

<a id="fn-is"></a>
### is

`RewardTrack.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getid"></a>
### GetId

`RewardTrack:GetId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettype"></a>
### GetType

`RewardTrack:GetType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getname"></a>
### GetName

`RewardTrack:GetName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsummary"></a>
### GetSummary

`RewardTrack:GetSummary()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getimageassetpath"></a>
### GetImageAssetPath

`RewardTrack:GetImageAssetPath()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2).

<a id="m-getnumrewards"></a>
### GetNumRewards

`RewardTrack:GetNumRewards()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [Challenges](../addons/Challenges.md) (1), [Contracts](../addons/Contracts.md) (1).

<a id="m-getrewardcost"></a>
### GetRewardCost

`RewardTrack:GetRewardCost()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isactive"></a>
### IsActive

`RewardTrack:IsActive()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getallrewards"></a>
### GetAllRewards

`RewardTrack:GetAllRewards()`

*Docs flags:* Incomplete

*Used by shipped addons:* 11 call sites in 5 addons: [Contracts](../addons/Contracts.md) (3), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [Challenges](../addons/Challenges.md) (2), [ZoneMap](../addons/ZoneMap.md) (2), [PrimalMatrix](../addons/PrimalMatrix.md) (1).

<a id="m-getrewardpointsearned"></a>
### GetRewardPointsEarned

`RewardTrack:GetRewardPointsEarned()`

*Docs flags:* Incomplete

*Used by shipped addons:* 12 call sites in 4 addons: [Contracts](../addons/Contracts.md) (4), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (4), [Challenges](../addons/Challenges.md) (3), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-claimrewardpoint"></a>
### ClaimRewardPoint

`RewardTrack:ClaimRewardPoint()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientRewardTrackClaimRewardPoint` (0x7CE); fires [GenericError](../events/G.md#ev-genericerror).

*Used by shipped addons:* 3 call sites in 3 addons: [Challenges](../addons/Challenges.md) (1), [Contracts](../addons/Contracts.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-isunlocked"></a>
### IsUnlocked

`RewardTrack:IsUnlocked()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-islinear"></a>
### IsLinear

`RewardTrack:IsLinear()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getparent"></a>
### GetParent

`RewardTrack:GetParent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getchild"></a>
### GetChild

`RewardTrack:GetChild()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2).

<a id="m-getchildren"></a>
### GetChildren

`RewardTrack:GetChildren()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbuttonimageassetpath"></a>
### GetButtonImageAssetPath

`RewardTrack:GetButtonImageAssetPath()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Enumerations

- **RewardTrack.RewardTrackRewardType**: `Item`, `AccountItem`
