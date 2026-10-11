# ProgressBar

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 18 | 0 | 0 | 449 | 48 |

## Methods

[SetFloor](#m-setfloor) · [SetMax](#m-setmax) · [SetProgress](#m-setprogress) · [SetEmptySprite](#m-setemptysprite) · [SetFullSprite](#m-setfullsprite) · [SetFillSprite](#m-setfillsprite) · [SetGlowSprite](#m-setglowsprite) · [EnableGlow](#m-enableglow) · [SetTickSprites](#m-setticksprites) · [SetTickLocations](#m-setticklocations) · [SetBarColor](#m-setbarcolor) · [SetRadialMin](#m-setradialmin) · [SetRadialMax](#m-setradialmax) · [GetFloor](#m-getfloor) · [GetMax](#m-getmax) · [GetProgress](#m-getprogress) · [GetClipPoints](#m-getclippoints) · [SetClipPoints](#m-setclippoints)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Method reference

<a id="m-setfloor"></a>
### SetFloor

`ProgressBar:SetFloor(fFloor)`

*Docs flags:* Incomplete

Sets the caller's floor to fFloor.

| Parameter | Type | Description |
|---|---|---|
| `fFloor` | Float |  |

*Used by shipped addons:* 10 call sites in 9 addons: [Crafting](../addons/Crafting.md) (2), [AdventureWhitevale](../addons/AdventureWhitevale.md) (1), [CSI](../addons/CSI.md) (1), [CrowdControlGameplay](../addons/CrowdControlGameplay.md) (1), [GroupFrame](../addons/GroupFrame.md) (1), [Nameplates](../addons/Nameplates.md) (1), [PreGame/Character](../addons/PreGame-Character.md) (1), [PubliceventTracker](../addons/PubliceventTracker.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-setmax"></a>
### SetMax

`ProgressBar:SetMax(fMax)`

*Docs flags:* Incomplete

Sets the caller's max to fMax.

| Parameter | Type | Description |
|---|---|---|
| `fMax` | Float |  |

*Used by shipped addons:* 141 call sites in 47 addons: [TargetFrame](../addons/TargetFrame.md) (11), [ClassResources](../addons/ClassResources.md) (9), [Nameplates](../addons/Nameplates.md) (9), [XPBar](../addons/XPBar.md) (8), [GroupFrame](../addons/GroupFrame.md) (7), [PathTracker](../addons/PathTracker.md) (7), [RaidFrameBase](../addons/RaidFrameBase.md) (7), [CastBar](../addons/CastBar.md) (5), [PathSoldierContent](../addons/PathSoldierContent.md) (5), [Tradeskills](../addons/Tradeskills.md) (4), [AbilityAMPs](../addons/AbilityAMPs.md) (3), [Challenges](../addons/Challenges.md) (3) …and 35 more.

<a id="m-setprogress"></a>
### SetProgress

`ProgressBar:SetProgress(fProgress, fRate?)`

*Docs flags:* Incomplete

Sets the caller's progress to fProgress and the rate to fRate.

| Parameter | Type | Description |
|---|---|---|
| `fProgress` | Float |  |
| `fRate` | Float |  (default: `0.0`) |

*Used by shipped addons:* 202 call sites in 48 addons: [ClassResources](../addons/ClassResources.md) (14), [TargetFrame](../addons/TargetFrame.md) (14), [Contracts](../addons/Contracts.md) (12), [PathTracker](../addons/PathTracker.md) (12), [RaidFrameBase](../addons/RaidFrameBase.md) (12), [Nameplates](../addons/Nameplates.md) (9), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (8), [XPBar](../addons/XPBar.md) (8), [GroupFrame](../addons/GroupFrame.md) (7), [CastBar](../addons/CastBar.md) (6), [PathSoldierContent](../addons/PathSoldierContent.md) (5), [PreGame/Character](../addons/PreGame-Character.md) (5) …and 36 more.

<a id="m-setemptysprite"></a>
### SetEmptySprite

`ProgressBar:SetEmptySprite(strText?)`

*Docs flags:* Incomplete

Sets the caller's empty sprite to sText.

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  (default: `""`) |

*Used by shipped addons:* 2 call sites in 1 addon: [Challenges](../addons/Challenges.md) (2).

<a id="m-setfullsprite"></a>
### SetFullSprite

`ProgressBar:SetFullSprite(strText?)`

*Docs flags:* Incomplete

Sets the caller's full sprite to sText.

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  (default: `""`) |

*Used by shipped addons:* 35 call sites in 10 addons: [ClassResources](../addons/ClassResources.md) (12), [TargetFrame](../addons/TargetFrame.md) (8), [RaidFrameBase](../addons/RaidFrameBase.md) (3), [Sabotage](../addons/Sabotage.md) (3), [Challenges](../addons/Challenges.md) (2), [PathExplorerContent](../addons/PathExplorerContent.md) (2), [Warplots](../addons/Warplots.md) (2), [CastBar](../addons/CastBar.md) (1), [GuildContentPerks](../addons/GuildContentPerks.md) (1), [Nameplates](../addons/Nameplates.md) (1).

<a id="m-setfillsprite"></a>
### SetFillSprite

`ProgressBar:SetFillSprite(strText?)`

*Docs flags:* Incomplete

Sets the caller's fill sprite to sText.

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  (default: `""`) |

*Used by shipped addons:* 4 call sites in 3 addons: [Hazards](../addons/Hazards.md) (2), [CastBar](../addons/CastBar.md) (1), [Challenges](../addons/Challenges.md) (1).

<a id="m-setglowsprite"></a>
### SetGlowSprite

`ProgressBar:SetGlowSprite(strText?)`

*Docs flags:* Incomplete

Sets the caller's glow sprite to sText.

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  (default: `""`) |

*Used by shipped addons:* 11 call sites in 4 addons: [ClassResources](../addons/ClassResources.md) (4), [CSI](../addons/CSI.md) (3), [CastBar](../addons/CastBar.md) (2), [Hazards](../addons/Hazards.md) (2).

<a id="m-enableglow"></a>
### EnableGlow

`ProgressBar:EnableGlow(bEdgeGlow)`

*Docs flags:* Incomplete

Enables the caller's glow if bEdgeGlow is true.

| Parameter | Type | Description |
|---|---|---|
| `bEdgeGlow` | Boolean |  |

*Used by shipped addons:* 25 call sites in 17 addons: [PathTracker](../addons/PathTracker.md) (6), [Achievements](../addons/Achievements.md) (2), [PubliceventTracker](../addons/PubliceventTracker.md) (2), [TargetFrame](../addons/TargetFrame.md) (2), [CastBar](../addons/CastBar.md) (1), [ContractTracker](../addons/ContractTracker.md) (1), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md) (1), [GalacticArchive](../addons/GalacticArchive.md) (1), [GroupFrame](../addons/GroupFrame.md) (1), [LoreWindow](../addons/LoreWindow.md) (1), [NCCB](../addons/NCCB.md) (1), [Nameplates](../addons/Nameplates.md) (1) …and 5 more.

<a id="m-setticksprites"></a>
### SetTickSprites

`ProgressBar:SetTickSprites(strOff?, strOn?)`

*Docs flags:* Incomplete

Sets the caller's m_sprTickOff Info to sOff and m_sprTickOn Info to sOn.

| Parameter | Type | Description |
|---|---|---|
| `strOff` | String |  (default: `""`) |
| `strOn` | String |  (default: `sOff`) |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setticklocations"></a>
### SetTickLocations

`ProgressBar:SetTickLocations(nTickCount, fTickLoc?)`

*Docs flags:* Incomplete

Sets the tick locations of the progress bar with iTickCount being the number of ticks and each parameter afterwards being an fTickLoc that indicates the location of a tick.

| Parameter | Type | Description |
|---|---|---|
| `nTickCount` | Integer - Every parameter after iTickCount will be an fTickLoc |  |
| `fTickLoc` | Float |  (default: `0.0`) |

*Used by shipped addons:* 5 call sites in 2 addons: [NCCB](../addons/NCCB.md) (4), [CastBar](../addons/CastBar.md) (1).

<a id="m-setbarcolor"></a>
### SetBarColor

`ProgressBar:SetBarColor(clr)`

*Docs flags:* Incomplete

Sets the caller's bar color to clr.

| Parameter | Type | Description |
|---|---|---|
| `clr` | CColor |  |

*Used by shipped addons:* 12 call sites in 4 addons: [Character](../addons/Character.md) (4), [NCCB](../addons/NCCB.md) (4), [DungeonMedals](../addons/DungeonMedals.md) (3), [Reputation](../addons/Reputation.md) (1).

<a id="m-setradialmin"></a>
### SetRadialMin

`ProgressBar:SetRadialMin()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setradialmax"></a>
### SetRadialMax

`ProgressBar:SetRadialMax()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getfloor"></a>
### GetFloor

`ProgressBar:GetFloor()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmax"></a>
### GetMax

`ProgressBar:GetMax()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getprogress"></a>
### GetProgress

`ProgressBar:GetProgress()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getclippoints"></a>
### GetClipPoints

`ProgressBar:GetClipPoints()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setclippoints"></a>
### SetClipPoints

`ProgressBar:SetClipPoints()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [TargetFrame](../addons/TargetFrame.md) (2).
