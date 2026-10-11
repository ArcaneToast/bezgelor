# CombatFloater

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 8 | 0 | 1 | 6 | 34 | 2 |

## Functions

[ShowTextFloater](#fn-showtextfloater) · [HideTextFloater](#fn-hidetextfloater) · [ShowParticleEffect](#fn-showparticleeffect) · [AddDigitSpriteSet](#fn-adddigitspriteset) · [AddTextBGSprite](#fn-addtextbgsprite) · [TestTextFloater](#fn-testtextfloater) · [SetMaxFloaterCount](#fn-setmaxfloatercount) · [SetMaxFloaterPerUnitCount](#fn-setmaxfloaterperunitcount)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [DamageOrHealingDone](../events/D.md#ev-damageorhealingdone) | Fires whenever damage or healing is done to a unit within the player's area of interest. | traced (direct) | ServerPlayerHealthUpdate |

## Function reference

<a id="fn-showtextfloater"></a>
### ShowTextFloater

`CombatFloater.ShowTextFloater(unitSource, nValue?, strValue, tOptions)`

*Docs flags:* Incomplete

Displays a text floater coming from the specified unit.

| Parameter | Type | Description |
|---|---|---|
| `unitSource` | Unit | The unit that the floater will be tied to. |
| `nValue` | Integer | The value that should be shown on the floater. (default: `null`) |
| `strValue` | String | The text that should be shown on the floater. |
| `tOptions` | Table | A table that contains a laundry list of ways the text floater can be manipulated. Fields: `nColor` Integer; `arFrames` Table; `nDuration` Integer; `fDuration` Float; `nFadeInDuration` Integer; `fFadeInDuration` Float; `nFadeOutDuration` Integer; `fFadeOutDuration` Float; `nEndHoldDuration` Integer; `fEndHoldDuration` Float; `strFontFace` String; `fSpinAroundRadius` Float; `fVibrate` Float; `eCollisionMode` CombatFloater.CodeEnumFloaterCollisionMode; `fExpandCollisionBoxWidth` Float; `fExpandCollisionBoxHeight` Float; `eLocation` CombatFloater.CodeEnumFloaterLocation; `fOffsetDirection` Float; `fOffset` Float; `iUseDigitSpriteSet` Integer |

*Developer note (from the docs):* There's quite a few things in here that I'm kinda iffy about and would like to get clarification on.

*Used by shipped addons:* 20 call sites in 2 addons: [FloatText](../addons/FloatText.md) (19), [MessageManager](../addons/MessageManager.md) (1).

<a id="fn-hidetextfloater"></a>
### HideTextFloater

`CombatFloater.HideTextFloater()`

Hides the CombatFloater from the screen.

*Used by shipped addons:* 1 call site in 1 addon: [MessageManager](../addons/MessageManager.md) (1).

<a id="fn-showparticleeffect"></a>
### ShowParticleEffect

`CombatFloater.ShowParticleEffect(unitSource, tSettings)`

Displays a particle effect.

| Parameter | Type | Description |
|---|---|---|
| `unitSource` | Unit | The unit that the floater is attached to. |
| `tSettings` | Table | A table that contains the various options that should be set for the particle effect. Fields: `eEffect` CombatFloater.CodeEnumFloaterEffect; `nDuration` Integer; `fDuration` Float; `eLocation` CombatFloater.CodeEnumFloaterLocation |

*Developer note (from the docs):* Either this does not work or I'm doing it wrong. I'm leaning towards doing it wrong.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-adddigitspriteset"></a>
### AddDigitSpriteSet

`CombatFloater.AddDigitSpriteSet(strSpriteSetName) → Integer`

Registers a sprite set that contains digits with the combat floater system.

| Parameter | Type | Description |
|---|---|---|
| `strSpriteSetName` | String | The path and file name of the sprite set that was registered with the system. |

**Returns** *Integer* — The index that is assigned to the sprite set that was added to the system.

*Used by shipped addons:* 6 call sites in 1 addon: [FloatText](../addons/FloatText.md) (6).

<a id="fn-addtextbgsprite"></a>
### AddTextBGSprite

`CombatFloater.AddTextBGSprite(strSpriteName) → Integer`

Registers a background sprite with the float text system.

| Parameter | Type | Description |
|---|---|---|
| `strSpriteName` | String | The path and file name of the sprite that should be registered with the system. |

**Returns** *Integer* — The index that was assigned to the sprite after it was registered.

*Used by shipped addons:* 5 call sites in 1 addon: [FloatText](../addons/FloatText.md) (5).

<a id="fn-testtextfloater"></a>
### TestTextFloater

`CombatFloater.TestTextFloater(eDamageType, nHealthChange, nShieldAbsorbAmount, bCritical)`

Passes the information given to the function back to the game in the form of a DamageOrHealingDone event.

| Parameter | Type | Description |
|---|---|---|
| `eDamageType` | GameLib.CodeEnumDamageType | The type of damage that should be sent with the DamageOrHealingDone event. |
| `nHealthChange` | Integer | The amount that the player's health changed by (according to the test floater). |
| `nShieldAbsorbAmount` | Integer | The amount of damage that the unit's shield absorbed (according to the floater) |
| `bCritical` | Boolean | Whether the test floater should show a critical hit or not. |

*Remarks:* This function is primarily used to test out new floaters.

*Client binary trace:* fires [DamageOrHealingDone](../events/D.md#ev-damageorhealingdone).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setmaxfloatercount"></a>
### SetMaxFloaterCount

`CombatFloater.SetMaxFloaterCount(nMaxFloaterCount)`

Sets the maximum number of floaters that can be on the screen at any one time.

| Parameter | Type | Description |
|---|---|---|
| `nMaxFloaterCount` | Integer | The new maximum number of floaters. |

*Used by shipped addons:* 1 call site in 1 addon: [FloatText](../addons/FloatText.md) (1).

<a id="fn-setmaxfloaterperunitcount"></a>
### SetMaxFloaterPerUnitCount

`CombatFloater.SetMaxFloaterPerUnitCount(nNewMaxFloaterCount)`

Sets the maximum number of floating text messages that will be shown for any single unit at the same time.

| Parameter | Type | Description |
|---|---|---|
| `nNewMaxFloaterCount` | Integer | The new maximum number of floaters per unit. |

*Used by shipped addons:* 1 call site in 1 addon: [FloatText](../addons/FloatText.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-damageorhealingdone"></a>
### DamageOrHealingDone

Fires whenever damage or healing is done to a unit within the player's area of interest.

- `unitCaster` *Unit* The unit that used the ability that caused the damage or healing.
- `unitTarget` *Unit* The unit that received the damage or healing.
- `eDamageType` *GameLib.CodeEnumDamageType* The type of damage that was done to the target.
- `nHealthChange` *Integer* The amount that the target's health was changed by.
- `nShieldAbsorbAmount` *Integer* The amount of damage that was absorbed by the unit's shields.
- `nAbsorbedAmount` *Integer* The amount of damage that was absorbed by the unit's absorption shield.
- `bIsCritical` *Boolean* Whether the damage or healing effect was a critical hit.
- `strSpellName` *String* The name of the ability that caused the damage or healing.

[Full entry →](../events/D.md#ev-damageorhealingdone)

## Enumerations

- **CombatFloater.CodeEnumFloaterLocation** — The location on a unit that the floating text would spawn from.: `Top`, `Head`, `Chest`, `Back`, `Bottom`
- **CombatFloater.CodeEnumFloaterCollisionMode** — The collision modes that floating combat text can be set to.: `IgnoreCollision`, `Horizontal`, `Vertical`
- **CombatFloater.CodeEnumFloaterEffect** — A list of particle effects that can be added to floating combat text: `Flames`, `BluishWhite`, `Sparks`, `Spiral`, `Cloud`, `Splotches`, `SlashBlood`, `Impact`, `SplatBlood`, `Helix`, `ShadowFire`, `Cold`, `Stars`
- **CombatFloater.CodeEnumExpReason** — The possible sources that a player can gain experience from.: `Invalid`, `Load`, `Cheat`, `KillCreature`, `Quest`, `ClusterBonus`, `Spell`, `Exploration`, `QuestEpisodeCompletion`, `PathMission`, `PathEpisode`, `KillPerformance`, `MultiKill`, `KillingSpree`, `TelegraphInterrupt`, `TelegraphEvade`, `Momentum`, `Rested`, `PublicEvent`, `DailyQuest`, `PeriodicQuest`
- **CombatFloater.CodeEnumCombatMomentum** — The different types of Combat Momentum bonuses that a player can earn.: `Impulse`, `KillingPerformance`, `KillChain`, `Evade`, `Interrupt`, `CCBreak`
- **CombatFloater.CodeEnumCCStateApplyRulesResult** — The possible results when something attempts to apply a Crowd Control state to a unit.: `Ok`, `InvalidCCState`, `NoTargetSpecified`, `Target_Immune`, `Target_InfiniteInterruptArmor`, `Stacking_DoesNotStack`, `Stacking_ShorterDuration`, `Target_InterruptArmorReduced`, `Target_InterruptArmorBlocked`, `DiminishingReturns_TriggerCap`
