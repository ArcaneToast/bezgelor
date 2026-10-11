# Spell

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `spl`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 5 | 47 | 0 | 10 | 39 | 6 |

## Functions

[is](#fn-is) · [ShowFloater](#fn-showfloater) · [GetBuffTooltip](#fn-getbufftooltip) · [GetTooltips](#fn-gettooltips) · [SetUnit](#fn-setunit)

## Methods

[GetAOETargetInfo](#m-getaoetargetinfo) · [GetCastMethod](#m-getcastmethod) · [GetCastTime](#m-getcasttime) · [GetCasterInnateRequirements](#m-getcasterinnaterequirements) · [GetCasterInnateCosts](#m-getcasterinnatecosts) · [GetChannelData](#m-getchanneldata) · [GetClass](#m-getclass) · [GetCombatMode](#m-getcombatmode) · [GetCooldownTime](#m-getcooldowntime) · [GetFlavor](#m-getflavor) · [GetIcon](#m-geticon) · [GetMaximumRange](#m-getmaximumrange) · [GetMinimumRange](#m-getminimumrange) · [GetName](#m-getname) · [GetClassPower](#m-getclasspower) · [GetPrerequisites](#m-getprerequisites) · [GetPrice](#m-getprice) · [GetReagents](#m-getreagents) · [GetRequiredWorldZone](#m-getrequiredworldzone) · [GetSchool](#m-getschool) · [GetTargetAngle](#m-gettargetangle) · [GetTargetInnateRequirements](#m-gettargetinnaterequirements) · [GetTier](#m-gettier) · [IsNew](#m-isnew) · [SetNewFlag](#m-setnewflag) · [GetTradeskillRequirements](#m-gettradeskillrequirements) · [GetId](#m-getid) · [GetAbilityCharges](#m-getabilitycharges) · [GetThresholdTime](#m-getthresholdtime) · [GetRequiredLevel](#m-getrequiredlevel) · [IsSelfSpell](#m-isselfspell) · [IsFreeformTarget](#m-isfreeformtarget) · [IsMovingInterrupted](#m-ismovinginterrupted) · [IsBeneficial](#m-isbeneficial) · [GetBaseSpellId](#m-getbasespellid) · [GetCastTimeOverride](#m-getcasttimeoverride) · [GetCastInfoString](#m-getcastinfostring) · [GetProxyChannelData](#m-getproxychanneldata) · [GetCooldownRemaining](#m-getcooldownremaining) · [GetLasTierDesc](#m-getlastierdesc) · [GetLasBonusEachTierDesc](#m-getlasbonuseachtierdesc) · [GetGCDTime](#m-getgcdtime) · [__eq](#m-eq) · [__gc](#m-gc) · [GetCostInfoString](#m-getcostinfostring) · [ShouldHideCooldownInTooltip](#m-shouldhidecooldownintooltip) · [GetSpellServiceTokenCost](#m-getspellservicetokencost)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with Spell by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [GenericFloater](../events/G.md#ev-genericfloater) | *(not in the client docs)* | traced (direct) | ServerGenericFloaterLocalised, ServerGenericFloaterString, ServerGenericFloaterComplex |

## Function reference

<a id="fn-is"></a>
### is

`Spell.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showfloater"></a>
### ShowFloater

`Spell.ShowFloater()`

*Docs flags:* Incomplete

*Client binary trace:* fires [GenericFloater](../events/G.md#ev-genericfloater).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbufftooltip"></a>
### GetBuffTooltip

`Spell.GetBuffTooltip()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettooltips"></a>
### GetTooltips

`Spell.GetTooltips()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setunit"></a>
### SetUnit

`Spell.SetUnit()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getaoetargetinfo"></a>
### GetAOETargetInfo

`Spell:GetAOETargetInfo() → Table`

*Docs flags:* Incomplete

Does a lua_newtable of eSelectionType if not aoe, otherwise many (10+) fields relating to the aoe data.

**Returns** *Table*
  - `eSelectionType` *Integer* 
  - `idTarget` *Integer* 
  - `fMinimumRange` *Float* 
  - `fMaximumRange` *Float* 
  - `fAngle` *Float* 
  - `nTargetCount` *Integer* 
  - `bCanAffectDead` *Boolean* 
  - `bClusterOnly` *Boolean* 
  - `bGroupOnly` *Boolean* 
  - `bMustBeInCombat` *Boolean* 

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcastmethod"></a>
### GetCastMethod

`Spell:GetCastMethod()`

*Docs flags:* Incomplete

Does a lua_pushinteger of pSpell's castMethod.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getcasttime"></a>
### GetCastTime

`Spell:GetCastTime()`

*Docs flags:* Incomplete

Does a lua_pushnumber of pSpell's castTime * 0.001f, else 0.0f if null.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getcasterinnaterequirements"></a>
### GetCasterInnateRequirements

`Spell:GetCasterInnateRequirements()`

*Docs flags:* Incomplete

Does a lua_newtable with an index, eVital, nValue, and eEval.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getcasterinnatecosts"></a>
### GetCasterInnateCosts

`Spell:GetCasterInnateCosts()`

*Docs flags:* Incomplete

Does a lua_newtable with an index, eType, and nValue.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getchanneldata"></a>
### GetChannelData

`Spell:GetChannelData()`

*Docs flags:* Incomplete

Does a lua_newtable with fMaxTime, fInitialDelay, and fPulseTime.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getclass"></a>
### GetClass

`Spell:GetClass()`

*Docs flags:* Incomplete

Does a lua_pushinteger of pSpell's SpellClass.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getcombatmode"></a>
### GetCombatMode

`Spell:GetCombatMode()`

*Docs flags:* Deprecated, Incomplete

Does a lua_pushinteger of pSpell's combatModeId.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcooldowntime"></a>
### GetCooldownTime

`Spell:GetCooldownTime()`

*Docs flags:* Incomplete

Does a lua_pushnumber of pSpell's spellCoolDown * 0.001f.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getflavor"></a>
### GetFlavor

`Spell:GetFlavor()`

*Docs flags:* Incomplete

Does a lua_pushstring of pSpell's localized ActionBarTooltip, or nil if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-geticon"></a>
### GetIcon

`Spell:GetIcon()`

*Docs flags:* Incomplete

Does a lua_pushstring of pSpell's iconPath, or nil if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmaximumrange"></a>
### GetMaximumRange

`Spell:GetMaximumRange()`

*Docs flags:* Incomplete

Does a lua_pushinteger of pSpell's targetMaximumRange, or 0.0f if null.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getminimumrange"></a>
### GetMinimumRange

`Spell:GetMinimumRange()`

*Docs flags:* Incomplete

Does a lua_pushinteger of pSpell's targetMinimumRange, or 0.0f if null.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getname"></a>
### GetName

`Spell:GetName()`

*Docs flags:* Incomplete

Does a lua_pushwstring of pSpell's localized IdName, or nil if null.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getclasspower"></a>
### GetClassPower

`Spell:GetClassPower()`

*Docs flags:* Deprecated, Incomplete

Does a lua_pushinteger of pSpell's power, 0 if pSpell's spellClass <= 0.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getprerequisites"></a>
### GetPrerequisites

`Spell:GetPrerequisites() → Table`

*Docs flags:* Incomplete

Does a lua_newtable of many (10+) fields relating to pSpell's preqrequisites.

**Returns** *Table*
  - `bTargetAvoided` *Boolean* 
  - `bTargetBlocked` *Boolean* 
  - `bTargetGlancing` *Boolean* 
  - `bTargetFierce` *Boolean* 
  - `bNOTUSED` *Boolean* 
  - `bCasterAvoided` *Boolean* 
  - `bCasterBlocked` *Boolean* 
  - `bCasterGlancing` *Boolean* 
  - `bCasterFierce` *Boolean* 
  - `bNOTUSED1` *Boolean* 
  - `bCasterSpellSuccess` *Boolean* 
  - `bLastCasterSpellSuccess` *Boolean* 

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getprice"></a>
### GetPrice

`Spell:GetPrice()`

*Docs flags:* Incomplete

Does a LuaGameTypes_Money::New of pSpell's price.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getreagents"></a>
### GetReagents

`Spell:GetReagents()`

*Docs flags:* Incomplete

Does a lua_newtable with an index, nRequired, eType, and item relating to pSpell's reagents.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrequiredworldzone"></a>
### GetRequiredWorldZone

`Spell:GetRequiredWorldZone()`

*Docs flags:* Incomplete

Does a lua_pushwstring of a localized pWorldZone's nameId if pSpell requires a specific world zone.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getschool"></a>
### GetSchool

`Spell:GetSchool()`

*Docs flags:* Incomplete

Does a lua_pushinteger of pSpell's school.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettargetangle"></a>
### GetTargetAngle

`Spell:GetTargetAngle()`

*Docs flags:* Incomplete

Does a lua_pushnumber of pSpell's targetAngle.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettargetinnaterequirements"></a>
### GetTargetInnateRequirements

`Spell:GetTargetInnateRequirements()`

*Docs flags:* Incomplete

Does a lua_newtable with an index, eVital, nValue, and eEval of target inate requirements.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettier"></a>
### GetTier

`Spell:GetTier()`

*Docs flags:* Incomplete

Does a lua_pushinteger of pSpell's tierIndex.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-isnew"></a>
### IsNew

`Spell:IsNew()`

*Docs flags:* Incomplete

Does a lua_pushboolean of pSpell's IsNewItem.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setnewflag"></a>
### SetNewFlag

`Spell:SetNewFlag(bNew?)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `bNew` | Boolean |  (default: `false`) |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettradeskillrequirements"></a>
### GetTradeskillRequirements

`Spell:GetTradeskillRequirements()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="m-getid"></a>
### GetId

`Spell:GetId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getabilitycharges"></a>
### GetAbilityCharges

`Spell:GetAbilityCharges()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getthresholdtime"></a>
### GetThresholdTime

`Spell:GetThresholdTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getrequiredlevel"></a>
### GetRequiredLevel

`Spell:GetRequiredLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isselfspell"></a>
### IsSelfSpell

`Spell:IsSelfSpell()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-isfreeformtarget"></a>
### IsFreeformTarget

`Spell:IsFreeformTarget()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-ismovinginterrupted"></a>
### IsMovingInterrupted

`Spell:IsMovingInterrupted()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-isbeneficial"></a>
### IsBeneficial

`Spell:IsBeneficial()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [CombatLog](../addons/CombatLog.md) (2).

<a id="m-getbasespellid"></a>
### GetBaseSpellId

`Spell:GetBaseSpellId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 1 addon: [RecallFrame](../addons/RecallFrame.md) (6).

<a id="m-getcasttimeoverride"></a>
### GetCastTimeOverride

`Spell:GetCastTimeOverride()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getcastinfostring"></a>
### GetCastInfoString

`Spell:GetCastInfoString()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getproxychanneldata"></a>
### GetProxyChannelData

`Spell:GetProxyChannelData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcooldownremaining"></a>
### GetCooldownRemaining

`Spell:GetCooldownRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [RecallFrame](../addons/RecallFrame.md) (2), [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md) (1).

<a id="m-getlastierdesc"></a>
### GetLasTierDesc

`Spell:GetLasTierDesc()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 2 addons: [PrimalMatrix](../addons/PrimalMatrix.md) (2), [ToolTips](../addons/ToolTips.md) (2).

<a id="m-getlasbonuseachtierdesc"></a>
### GetLasBonusEachTierDesc

`Spell:GetLasBonusEachTierDesc()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getgcdtime"></a>
### GetGCDTime

`Spell:GetGCDTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`Spell:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`Spell:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcostinfostring"></a>
### GetCostInfoString

`Spell:GetCostInfoString()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-shouldhidecooldownintooltip"></a>
### ShouldHideCooldownInTooltip

`Spell:ShouldHideCooldownInTooltip()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getspellservicetokencost"></a>
### GetSpellServiceTokenCost

`Spell:GetSpellServiceTokenCost()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [RecallFrame](../addons/RecallFrame.md) (1), [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md) (1), [ToolTips](../addons/ToolTips.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Spell or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetBuffTooltip`](#fn-getbufftooltip), [`GetTooltips`](#fn-gettooltips), [`SetUnit`](#fn-setunit)

## Enumerations

- **Spell.CodeEnumReagentType**: `Item`, `ItemFamily`, `ItemCategory`
- **Spell.CodeEnumCastMethod**: `Normal`, `Channeled`, `ChanneledField`, `ClientSideInteraction`, `PressHold`, `RapidTap`, `ChargeRelease`, `Multiphase`, `Transactional`, `UNUSED04`, `Aura`
- **Spell.CodeEnumSchool**: `Spell`, `Melee`, `Ranged`, `Unarmed`
- **Spell.CodeEnumComparison**: `Equals`, `Greater`, `GreaterThanEqualTo`, `Less`, `LessThanEqualTo`, `Percent_Equals`, `Percent_Greater`, `Percent_GreaterThanEqualTo`, `Percent_Less`, `Percent_LessThanEqualTo`
- **Spell.CodeEnumAOESelectionType**: `None`, `Closest`, `Furthest`, `Random`, `LowestAbsoluteHealth`, `MissingMostHealth`
- **Spell.CombatMessageType**: `General`, `Experience`, `QuestUpdate`, `LocationChange`, `Combat_Damage_Done`, `Combat_Damage_Done_Critical`, `Combat_Damage_Taken`, `Combat_Damage_Taken_Critical`, `Combat_Healing_Done`, `Combat_Healing_Done_Critical`, `Combat_Healing_Taken`, `Combat_Healing_Taken_Critical`, `Combat_Block_Taken`, `Combat_Block_Done`, `Combat_Parry_Taken`, `Combat_Parry_Done`, `Combat_Dodge_Taken`, `Combat_Dodge_Done`, `Combat_NoEffect_Taken`, `Combat_NoEffect_Done`, `Combat_Shallow_Taken`, `Combat_Shallow_Done`, `Combat_Falling_Damage_Done`, `Combat_Death`, `Error`, `SpellFailure`, `UNUSED00`, `UNUSED01`, `Faction`, `LootBase`, `LootAverage`, `LootGood`, `LootExcellent`, `LootSuperb`, `LootLegendary`, `LootQuestActivation`, `Achievement`, `Experience_KillCreature`, `Experience_ClusterBonus`, `Experience_Quest`, `Absorption_Taken`, `Absorption_Done`, `Transference_Taken`, `Transference_Done`, `SpellFailure_Long`, `SpellFailure_Medium`, `SpellFailure_Short`, `SpellFailure_Target_Head`, `SpellFailure_Target_Feet`, `Special_Done`, `Special_Taken`, `UNUSED02`, `PlayerPath`, `KillPerformanceReward`, `MultiKillReward`, `KillingSpreeReward`, `LootInferior`, `TelegraphEvadeReward`, `TelegraphInterruptReward`, `RestedReward`, `UNUSED04`, `UNUSED03`, `LootArtifact`
- **Spell.CodeEnumSpellClass**: `BuffDispellable`, `BuffNonDispellable`, `DebuffDispellable`, `DebuffNonDispellable`, `BuffNonDispelRightClickOk`
- **Spell.CodeEnumCastResult**: `Ok`, `UnableToCreateSpell`, `MovingToCast`, `PendingSpellCast`, `SpellBad`, `SpellCancelled`, `SpellMaxChannel`, `SpellRemoved`, `SpellCountered`, `SpellCastingInterrupts`, `SpellInterrupted`, `SpellCombatModeActiveCount`, `SpellAlreadyCasting`, `SpellGlobalCooldown`, `SpellCooldown`, `SpellGroupCooldown`, `SpellPreRequisites`, `ActionBarSetDisallows`, `DamageInterrupts`, `InvalidInventoryIndex`, `ItemUnknown`, `ItemBad`, `ItemNoSpellId`, `ItemUnEquipped`, `ItemCharges`, `ItemTooHighLevel`, `ItemQuestRequirementsNotMet`, `ItemObjectiveComplete`, `CasterUnknown`, `CasterMustHaveTarget`, `CasterCannotBePrimaryTarget`, `CasterNotIncontrolOfSelf`, `CasterMovement`, `CasterMaxCast`, `CCStun`, `CCSleep`, `CCRoot`, `CCDisarm`, `CCSilence`, `CCPolymorph`, `CCFear`, `CCHold`, `CasterVitalCostHealth`, `CasterVitalCostXp`, `CasterVitalCostMoney`, `CasterVitalCostCurrency1`, `CasterVitalCostCurrency2`, `CasterVitalCostCurrency3`, `CasterVitalCostResource0`, `CasterVitalCostResource1`, `CasterVitalCostResource2`, `CasterVitalCostResource3`, `CasterVitalCostResource4`, `CasterVitalCostResource5`, `CasterVitalCostResource6`, `Caster_CannotBeDead`, `Caster_MustBeDead`, `Caster_CannotBe_Moving`, `Caster_MustBe_Moving`, `Caster_CannotBe_Stealth`, `Caster_MustBe_Stealth`, `Caster_CannotBe_Piloting`, `Caster_MustBe_Piloting`, `Caster_CannotBe_Embarked`, `Caster_MustBe_Embarked`, `Caster_CannotBe_Taxi`, `Caster_MustBe_Taxi`, `Caster_CannotBe_Stun`, `Caster_MustBe_Stun`, `Caster_CannotBe_Sleep`, `Caster_MustBe_Sleep`, `Caster_CannotBe_Root`, `Caster_MustBe_Root`, `Caster_CannotBe_Disarm`, `Caster_MustBe_Disarm`, `Caster_CannotBe_Silence`, `Caster_MustBe_Silence`, `Caster_CannotBe_Pacify`, `Caster_MustBe_Pacify`, `Caster_CannotBe_Fear`, `Caster_MustBe_Fear`, `Caster_CannotBe_Confuse`, `Caster_MustBe_Confuse`, `TargetGroup`, `TargetUnknown`, `NoTarget`, `Target_ImmuneToSpellType`, `Target_ImmuneToSpell`, `Target_ImmuneToSpellGroupList`, `Target_ImmuneToSpellGroup`, `Target_Invulnerable`, `TargetMaxTarget`, `TargetVital`, `TargetFaction`, `TargetIsNotUseable`, `TargetOrientation`, `TargetCannotBePlayer`, `TargetCannotBeNpc`, `TargetRangeMin`, `TargetRangeMax`, `Target_CannotBeDead`, `Target_MustBeDead`, `Target_CannotBe_Moving`, `Target_MustBe_Moving`, `Target_CannotBe_Stealth`, `Target_MustBe_Stealth`, `Target_CannotBe_Piloting`, `Target_MustBe_Piloting`, `Target_CannotBe_Embarked`, `Target_MustBe_Embarked`, `Target_CannotBe_Taxi`, `Target_MustBe_Taxi`, `Target_CannotBe_Stun`, `Target_MustBe_Stun`, `Target_CannotBe_Sleep`, `Target_MustBe_Sleep`, `Target_CannotBe_Root`, `Target_MustBe_Root`, `Target_CannotBe_Disarm`, `Target_MustBe_Disarm`, `Target_CannotBe_Silence`, `Target_MustBe_Silence`, `Target_CannotBe_Pacify`, `Target_MustBe_Pacify`, `Target_CannotBe_Fear`, `Target_MustBe_Fear`, `Target_CannotBe_Confuse`, `Target_MustBe_Confuse`, `Target_CannotBe_Swimming`, `Target_MustBe_Swimming`, `InWrongWorldZone`, `DuelOver`, `UNUSED142`, `UNUSED143`, `MissingResult`, `IsP2PTrading`, `ClientSideInteractionFail`, `StackingRefreshExistingSpell`, `StackingTargetHasMorePowerfulSpells`, `StackingCasterHasMorePowerfulSpells`, `StackingError`, `Prereq_CasterCast`, `CCKnockdown`, `CCVulnerability`, `Target_MustBe_Knockdown`, `Target_MustBe_Vulnerability`, `Caster_MustBe_Vulnerability`, `Caster_MustBe_Knockdown`, `Caster_CannotBe_Knockdown`, `Caster_CannotBe_Vulnerability`, `Target_CannotBe_Vulnerability`, `Target_CannotBe_Knockdown`, `MissingReagent_Item`, `MissingReagent_ItemFamily`, `MissingReagent_ItemCategory`, `MissingReagent_ItemType`, `Caster_Needs_LoS`, `CasterVitalCostMana`, `TargetImmuneToSpellEffect`, `WeaponSlot`, `Caster_MustBe_Jumping`, `Caster_CannotBe_Jumping`, `Target_CannotBe_Jumping`, `Target_MustBe_Jumping`, `InvalidPosition`, `CasterVitalCost`, `CasterVitalCostShieldCapacity`, `CasterVitalCostResource7`, `FailSpecialRestrictions`, `NoValidActivateSpell`, `SchematicAlreadyKnown`, `TradeskillTier`, `SpellNoCharges`, `TargetRangeVertical`, `StackingDuplicateDurationalSpell`, `SpellMaxPhaseReached`, `CCVulnerabilityWithAct`, `CCDisorient`, `CCDisable`, `CCTaunt`, `CCDeTaunt`, `CCBlind`, `CCKnockback`, `CCPushback`, `CCPull`, `CCPositionSwitch`, `CCTether`, `CCSnare`, `Caster_MustBe_Polymorph`, `Target_MustBe_Polymorph`, `Caster_CannotBe_Polymorph`, `Target_CannotBe_Polymorph`, `Caster_MustBe_Hold`, `Target_MustBe_Hold`, `Caster_CannotBe_Hold`, `Target_CannotBe_Hold`, `Caster_MustBe_Disorient`, `Target_MustBe_Disorient`, `Caster_CannotBe_Disorient`, `Target_CannotBe_Disorient`, `Caster_MustBe_Disable`, `Target_MustBe_Disable`, `Caster_CannotBe_Disable`, `Target_CannotBe_Disable`, `Caster_MustBe_Taunt`, `Target_MustBe_Taunt`, `Caster_CannotBe_Taunt`, `Target_CannotBe_Taunt`, `Caster_MustBe_DeTaunt`, `Target_MustBe_DeTaunt`, `Caster_CannotBe_DeTaunt`, `Target_CannotBe_DeTaunt`, `Caster_MustBe_Blind`, `Target_MustBe_Blind`, `Caster_CannotBe_Blind`, `Target_CannotBe_Blind`, `Caster_MustBe_Knockback`, `Target_MustBe_Knockback`, `Caster_CannotBe_Knockback`, `Target_CannotBe_Knockback`, `Caster_MustBe_Pushback`, `Target_MustBe_Pushback`, `Caster_CannotBe_Pushback`, `Target_CannotBe_Pushback`, `Caster_MustBe_Pull`, `Target_MustBe_Pull`, `Caster_CannotBe_Pull`, `Target_CannotBe_Pull`, `Caster_MustBe_PositionSwitch`, `Target_MustBe_PositionSwitch`, `Caster_CannotBe_PositionSwitch`, `Target_CannotBe_PositionSwitch`, `Caster_MustBe_Tether`, `Target_MustBe_Tether`, `Caster_CannotBe_Tether`, `Target_CannotBe_Tether`, `Caster_MustBe_Snare`, `Target_MustBe_Snare`, `Caster_CannotBe_Snare`, `Target_CannotBe_Snare`, `CasterVitalCostInterruptArmor`, `CCNoAbilities`, `Blacklisted`, `TargetCannotBePickup`, `CasterVitalCostAbsorption`, `Target_MustBe_CastersPet`, `Target_MustBe_CastersMaster`, `CCInterrupt`, `Caster_MustBe_Interrupt`, `Target_MustBe_Interrupt`, `Caster_CannotBe_Interrupt`, `Target_CannotBe_Interrupt`, `CSICooldown`, `CCDaze`, `Caster_MustBe_Daze`, `Target_MustBe_Daze`, `Caster_CannotBe_Daze`, `Target_CannotBe_Daze`, `CCSubdue`, `Caster_MustBe_Subdue`, `Target_MustBe_Subdue`, `Caster_CannotBe_Subdue`, `Target_CannotBe_Subdue`, `Target_CannotBe_Evading`, `Target_StructuredPlugBenefitRestricted`, `CasterVitalCostPublicResource0`, `CasterVitalCostPublicResource1`, `CasterVitalCostPublicResource2`, `InactiveInnateAbilitySpell`, `Caster_CannotBe_Swimming`, `Caster_MustBe_Swimming`, `Prereq_TargetCast`, `Prereq_CasterPersistence`, `Prereq_TargetPersistence`, `Prereq_Trap`, `IllegalSpellCast`, `TargetNotInSameGroup`, `BossToken_Permission`, `BossToken_NotReady`, `CCGrounded`, `Caster_MustBe_Grounded`, `Target_MustBe_Grounded`, `Caster_CannotBe_Grounded`, `Target_CannotBe_Grounded`, `SpellUnknown`, `ItemAchievementComplete`, `Caster_CannotBeInCombat`, `Caster_MustBeInCombat`, `Target_CannotBeInCombat`, `Target_MustBeInCombat`, `CCDisableCinematic`, `Caster_MustBe_DisableCinematic`, `Target_MustBe_DisableCinematic`, `Caster_CannotBe_DisableCinematic`, `Target_CannotBe_DisableCinematic`, `CCAbilityRestriction`, `Caster_MustBe_AbilityRestriction`, `Target_MustBe_AbilityRestriction`, `Caster_CannotBe_AbilityRestriction`, `Target_CannotBe_AbilityRestriction`, `Target_VehicleBenefitRestricted`, `TargetCannotBePet`, `Target_HostileInvulnerability`, `Target_InvulnerableToOther`, `Target_BeneficialInvulnerability`, `Caster_MustBe_Falling`, `Caster_CannotBe_Falling`, `Target_CannotBe_Falling`, `Target_MustBe_Falling`, `Caster_MustBe_Sprinting`, `Caster_CannotBe_Sprinting`, `Target_CannotBe_Sprinting`, `Target_MustBe_Sprinting`, `Queued`, `ItemWrongRace`, `ItemWrongClass`, `ItemAlreadyUnlocked`, `PlayerSpellPending`, `Target_MustBe_PvpFlagged`, `Caster_MustBe_PvpFlagged`, `Target_OutsideTelegraph`, `ShieldsOverloaded`, `CasterVitalCostResource8`, `CasterVitalCostResource9`, `CasterVitalCostResource10`, `RapidTransport_Invalid`, `CasterVitalCostFocus`, `ServiceTokens_InsufficentFunds`
- **Spell.CodeEnumSpellEffectType**: `UnitPropertyModifier`, `VitalModifier`, `SpellCounter`, `ForcedMove`, `CCStateSet`, `Transference`, `SummonVehicle`, `Activate`, `Damage`, `FactionSet`, `Heal`, `Harvest`, `DistanceDependentDamage`, `Script`, `Proc`, `UnitStateSet`, `Resurrect`, `Fluff`, `Scale`, `ProxyLinearAE`, `SummonCreature`, `HousingTeleport`, `ActionBarSet`, `ForcedAction`, `ProxyChannel`, `Proxy`, `CCStateBreak`, `ForceFacing`, `Absorption`, `SapVital`, `Disguise`, `SpellImmunity`, `DistributedDamage`, `ChangePhase`, `NpcExecutionDelay`, `SummonMount`, `ReputationModify`, `GiveSchematic`, `ModifySchematic`, `TradeSkillProfession`, `QuestAdvanceObjective`, `GiveItemToPlayer`, `GiveLootTableToPlayer`, `NpcLootTableModify`, `ThreatModification`, `ThreatTransfer`, `WarplotTeleport`, `CraftItem`, `ItemBreakdown`, `SpellForceRemoveChanneled`, `ModifyInterruptArmor`, `SpellDispel`, `TradeSkillProfessionXp`, `ModifySpell`, `ModifySpellEffect`, `AddSpell`, `AddSpellEffect`, `SuppressSpellEffect`, `VacuumLoot`, `ShieldOverload`, `Teleport`, `TitleGrant`, `TitleRevoke`, `VendorPriceModifier`, `RechargeItemBatteries`, `FacilityModification`, `PetAIStanceSet`, `ModifySpellCooldown`, `FinishingMove`, `ChangeIcon`, `ItemVisualSwap`, `AggroImmune`, `SpellEffectImmunity`, `SpellForceRemove`, `RavelSignal`, `ChangeDisplayName`, `Stealth`, `RemoveStealth`, `PathActionExplorerDig`, `HazardEnable`, `HazardModify`, `HazardSuspend`, `NpcForceFacing`, `AchievementAdvance`, `PathXpModify`, `ProxyChannelVariableTime`, `FullScreenEffect`, `ProxyRandomExclusive`, `DespawnUnit`, `SummonPet`, `MimicDisplayName`, `MimicDisguise`, `GrantXP`, `DatacubeUpdate`, `DatacubeVolumeUpdate`, `SettlerCampfire`, `SummonTrap`, `SetBusy`, `CooldownReset`, `RestedXpDecorBonus`, `LearnDyeColor`, `PetCastSpell`, `DisguiseOutfit`, `RewardBuffModifier`, `HousingEscape`, `NPCForceAIMovement`, `HealShields`, `PathMissionIncrement`, `GrantLevelScaledXP`, `DelayDeath`, `GrantLevelScaledPrestige`, `UnlockPetFlair`, `WarplotPlugUpgrade`, `SetMatchingEligibility`, `UnlockActionBar`, `UNUSED040`, `ModifyCreatureFlags`, `UNUSED061`, `UNUSED063`, `ApplyLASChanges`, `GiveAbilityPointsToPlayer`, `ModifyAbilityCharges`, `UNUSED091`, `UNUSED104`, `UnlockMount`, `UnlockInlaidAugment`, `GiveAugmentPowerToPlayer`, `TemporarilyUnflagPvp`, `SupportStuck`, `MiniMapIcon`, `Disembark`, `ChangePlane`, `ModifyRestedXP`, `UNUSED011`, `UNUSED039`, `UNUSED050`, `UNUSED054`, `UNUSED070`, `UNUSED072`, `UNUSED074`, `UNUSED102`, `UNUSED103`, `UNUSED114`, `UNUSED115`, `HousingPlantSeed`, `UnlockVanityPet`, `SummonVanityPet`, `DamageShields`, `RewardPropertyModifier`, `RapidTransport`, `DisallowPvP`
- **Spell.CodeEnumSpellTag**: `Assault`, `Support`, `Path`, `Misc`, `Mount`, `DoesNotUseSpecIndex`, `Utility`, `NotAutoActivated`, `Conditional`, `VanityPet`, `MTX`
