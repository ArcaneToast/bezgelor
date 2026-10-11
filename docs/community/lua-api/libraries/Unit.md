# Unit

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `unit`

*Flags:* Incomplete

Any character in game, including players, NPCs, Banks, summoned Pets and Mounts, Vendors, and Ability Vendors

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 17 | 271 | 15 | 19 | 726 | 62 |

## Functions

[is](#fn-is) · [GetVitalTable](#fn-getvitaltable) · [GetBaseFaction](#fn-getbasefaction) · [GetHealingAbsorptionMax](#fn-gethealingabsorptionmax) · [GetHealingAbsorptionValue](#fn-gethealingabsorptionvalue) · [GetHealthCeiling](#fn-gethealthceiling) · [GetHealthFloor](#fn-gethealthfloor) · [GetHeroism](#fn-getheroism) · [GetHope](#fn-gethope) · [GetInventorySlotsInUseCount](#fn-getinventoryslotsinusecount) · [GetMenace](#fn-getmenace) · [GetPremiumTier](#fn-getpremiumtier) · [GetResourceName](#fn-getresourcename) · [GetTenacity](#fn-gettenacity) · [GetToughness](#fn-gettoughness) · [IsHeroismUnlocked](#fn-isheroismunlocked) · [IsWorldLockbox](#fn-isworldlockbox)

## Methods

[GetId](#m-getid) · [IsValid](#m-isvalid) · [GetType](#m-gettype) · [GetRaceId](#m-getraceid) · [GetClassId](#m-getclassid) · [GetSpellMechanicId](#m-getspellmechanicid) · [GetHealth](#m-gethealth) · [GetMaxHealth](#m-getmaxhealth) · [GetMana](#m-getmana) · [GetMaxMana](#m-getmaxmana) · [GetShieldCapacity](#m-getshieldcapacity) · [GetShieldCapacityMax](#m-getshieldcapacitymax) · [GetResource](#m-getresource) · [GetSpellMechanicPercentage](#m-getspellmechanicpercentage) · [GetResourceIcon](#m-getresourceicon) · [GetResourceTooltip](#m-getresourcetooltip) · [GetMaxResource](#m-getmaxresource) · [GetMinResource](#m-getminresource) · [GetBasicStats](#m-getbasicstats) · [GetUnitProperty](#m-getunitproperty) · [GetUnitProperties](#m-getunitproperties) · [GetName](#m-getname) · [GetPosition](#m-getposition) · [GetAffiliationName](#m-getaffiliationname) · [HasTitle](#m-hastitle) · [GetTitle](#m-gettitle) · [GetLevel](#m-getlevel) · [GetLevelString](#m-getlevelstring) · [GetFaction](#m-getfaction) · [GetTarget](#m-gettarget) · [GetClusterUnits](#m-getclusterunits) · [GetClusterInformation](#m-getclusterinformation) · [GetArchetype](#m-getarchetype) · [GetEliteness](#m-geteliteness) · [GetRank](#m-getrank) · [GetActivationState](#m-getactivationstate) · [GetMiniMapMarker](#m-getminimapmarker) · [IsDead](#m-isdead) · [IsCasting](#m-iscasting) · [IsThePlayer](#m-istheplayer) · [IsACharacter](#m-isacharacter) · [IsElite](#m-iselite) · [IsInCCState](#m-isinccstate) · [GetCastName](#m-getcastname) · [GetCastDuration](#m-getcastduration) · [GetCastElapsed](#m-getcastelapsed) · [GetCastTotalPercent](#m-getcasttotalpercent) · [GetCastBarType](#m-getcastbartype) · [GetMouseOverType](#m-getmouseovertype) · [GetStandState](#m-getstandstate) · [GetNameplateColor](#m-getnameplatecolor) · [ShouldShowCastBar](#m-shouldshowcastbar) · [ShouldShowBreathBar](#m-shouldshowbreathbar) · [ShouldShowCraftingBar](#m-shouldshowcraftingbar) · [Resurrect](#m-resurrect) · [FloatLootText](#m-floatloottext) · [GetOverheadAnchor](#m-getoverheadanchor) · [GetVendorItems](#m-getvendoritems) · [GetBuybackItems](#m-getbuybackitems) · [GetRepairableItems](#m-getrepairableitems) · [GetConColor](#m-getconcolor) · [GetDifficulty](#m-getdifficulty) · [GetRewardInfo](#m-getrewardinfo) · [GetDispositionTo](#m-getdispositionto) · [InviteToGroup](#m-invitetogroup) · [GetTitleOrName](#m-gettitleorname) · [GetPlayerPathType](#m-getplayerpathtype) · [IsCurrentBindPoint](#m-iscurrentbindpoint) · [GetBindPointString](#m-getbindpointstring) · [GetEquippedItems](#m-getequippeditems) · [GetResourceConversions](#m-getresourceconversions) · [ConvertResource](#m-convertresource) · [GetAttachmentPosition](#m-getattachmentposition) · [GetFlightPaths](#m-getflightpaths) · [GetFlightPathToPoint](#m-getflightpathtopoint) · [PurchaseFlightPath](#m-purchaseflightpath) · [TakeShuttle](#m-takeshuttle) · [GetTransferDestination](#m-gettransferdestination) · [GetPrereqInfo](#m-getprereqinfo) · [GetGender](#m-getgender) · [GetManaRegenInCombat](#m-getmanaregenincombat) · [GetManaRegenNonCombat](#m-getmanaregennoncombat) · [GetAbsorptionValue](#m-getabsorptionvalue) · [GetAbsorptionMax](#m-getabsorptionmax) · [GetGroupValue](#m-getgroupvalue) · [GetClusterContributionValue](#m-getclustercontributionvalue) · [GetAchievementPoints](#m-getachievementpoints) · [HasTextBubble](#m-hastextbubble) · [AddTextBubble](#m-addtextbubble) · [IsOccluded](#m-isoccluded) · [GetCCStateTimeRemaining](#m-getccstatetimeremaining) · [GetBuffs](#m-getbuffs) · [GetInterruptArmorValue](#m-getinterruptarmorvalue) · [GetInterruptArmorMax](#m-getinterruptarmormax) · [ShouldShowNamePlate](#m-shouldshownameplate) · [GetVendorGroups](#m-getvendorgroups) · [GetRepTurninItems](#m-getrepturninitems) · [GetTrainerTradeskills](#m-gettrainertradeskills) · [GetCraftingStationTradeskills](#m-getcraftingstationtradeskills) · [GetLevelDifferential](#m-getleveldifferential) · [GetConValue](#m-getconvalue) · [GetInventoryItems](#m-getinventoryitems) · [LockInventorySlot](#m-lockinventoryslot) · [UnlockInventorySlot](#m-unlockinventoryslot) · [IsInventorySlotLocked](#m-isinventoryslotlocked) · [UnlockAllInventorySlots](#m-unlockallinventoryslots) · [GetSupplySatchelItems](#m-getsupplysatchelitems) · [ShowHintArrow](#m-showhintarrow) · [IsPublicEventHub](#m-ispubliceventhub) · [GetGuildName](#m-getguildname) · [GetGuildType](#m-getguildtype) · [IsInYourGroup](#m-isinyourgroup) · [IsPvpFlagged](#m-ispvpflagged) · [IsTagged](#m-istagged) · [IsTaggedByMe](#m-istaggedbyme) · [IsSoftKill](#m-issoftkill) · [GetUnitRaceId](#m-getunitraceid) · [GetAssaultPower](#m-getassaultpower) · [GetAssaultAndSupportPowerSoftcap](#m-getassaultandsupportpowersoftcap) · [GetStrikethroughChance](#m-getstrikethroughchance) · [GetCritChance](#m-getcritchance) · [GetCritSeverity](#m-getcritseverity) · [GetDeflectChance](#m-getdeflectchance) · [GetDeflectCritChance](#m-getdeflectcritchance) · [GetPhysicalMitigation](#m-getphysicalmitigation) · [GetTechMitigation](#m-gettechmitigation) · [GetMagicMitigation](#m-getmagicmitigation) · [GetAlternateTarget](#m-getalternatetarget) · [IsScaled](#m-isscaled) · [GetSupportPower](#m-getsupportpower) · [GetTargetOfTarget](#m-gettargetoftarget) · [GetInfo](#m-getinfo) · [GetPvPDefenseRating](#m-getpvpdefenserating) · [GetPvPOffenseRating](#m-getpvpoffenserating) · [GetPvPDefensePercent](#m-getpvpdefensepercent) · [GetPvPOffensePercent](#m-getpvpoffensepercent) · [SetAlternateTarget](#m-setalternatetarget) · [IsMyGhost](#m-ismyghost) · [GetCommodityItems](#m-getcommodityitems) · [GetAuctionableItems](#m-getauctionableitems) · [IsIgnored](#m-isignored) · [IsRival](#m-isrival) · [IsFriend](#m-isfriend) · [IsVisibleOnCurrentZoneMinimap](#m-isvisibleoncurrentzoneminimap) · [SetTargetMarker](#m-settargetmarker) · [GetTargetMarker](#m-gettargetmarker) · [ClearTargetMarker](#m-cleartargetmarker) · [IsMounted](#m-ismounted) · [GetMountMaxHealth](#m-getmountmaxhealth) · [GetMountHealth](#m-getmounthealth) · [GetHeading](#m-getheading) · [GetFacing](#m-getfacing) · [GetBaseLifesteal](#m-getbaselifesteal) · [GetCooldownReductionModifier](#m-getcooldownreductionmodifier) · [GetManaCostModifier](#m-getmanacostmodifier) · [GetIgnoreArmorBase](#m-getignorearmorbase) · [GetIgnoreShieldBase](#m-getignoreshieldbase) · [GetShieldRegenPct](#m-getshieldregenpct) · [GetShieldRebootTime](#m-getshieldreboottime) · [GetShieldTickTime](#m-getshieldticktime) · [GetCCDurationModifier](#m-getccdurationmodifier) · [IsVisibleInstancePortal](#m-isvisibleinstanceportal) · [GetInstancePortalLevelRange](#m-getinstanceportallevelrange) · [GetInstancePortalCompletionTime](#m-getinstanceportalcompletiontime) · [GetInstancePortalRemainingTime](#m-getinstanceportalremainingtime) · [IsShieldOverloaded](#m-isshieldoverloaded) · [IsMentoring](#m-ismentoring) · [IsRallied](#m-israllied) · [GetLoot](#m-getloot) · [CanBeHarvestedBy](#m-canbeharvestedby) · [GetHarvestRequiredTradeskillName](#m-getharvestrequiredtradeskillname) · [GetHarvestRequiredTradeskillTier](#m-getharvestrequiredtradeskilltier) · [IsSettlerImprovement](#m-issettlerimprovement) · [IsSettlerReward](#m-issettlerreward) · [GetSettlerRewardName](#m-getsettlerrewardname) · [GetSettlerImprovementInfo](#m-getsettlerimprovementinfo) · [IsFriendlyWarplotStructure](#m-isfriendlywarplotstructure) · [GetCurrentWarplotTier](#m-getcurrentwarplottier) · [CanUpgradeWarplotStructure](#m-canupgradewarplotstructure) · [GetCurrentWarplotUpgradeCost](#m-getcurrentwarplotupgradecost) · [IsAccountFriend](#m-isaccountfriend) · [GetUnitMount](#m-getunitmount) · [Inspect](#m-inspect) · [GetUnitOwner](#m-getunitowner) · [GetVehicle](#m-getvehicle) · [IsInCombat](#m-isincombat) · [GetRechargeableItems](#m-getrechargeableitems) · [IsInVehicle](#m-isinvehicle) · [ShouldDisplayMountHealth](#m-shoulddisplaymounthealth) · [__eq](#m-eq) · [GetPvPDamageO](#m-getpvpdamageo) · [GetPvPDamageI](#m-getpvpdamagei) · [GetPvPHealingO](#m-getpvphealingo) · [GetPvPHealingI](#m-getpvphealingi) · [GetPvPDefenseO](#m-getpvpdefenseo) · [GetPvPDefenseI](#m-getpvpdefensei) · [GetMiniMapMarkers](#m-getminimapmarkers) · [PrepareInfractionReport](#m-prepareinfractionreport) · [IsRare](#m-israre) · [GetCCStateTotalTime](#m-getccstatetotaltime) · [CanGrantXp](#m-cangrantxp) · [RequestRealmName](#m-requestrealmname) · [CreatureRisk](#m-creaturerisk) · [GetFocus](#m-getfocus) · [GetMaxFocus](#m-getmaxfocus) · [GetFocusRegenInCombat](#m-getfocusregenincombat) · [GetFocusRegenRatingPercent](#m-getfocusregenratingpercent) · [GetFocusRegenNonCombat](#m-getfocusregennoncombat) · [GetMultiHitChance](#m-getmultihitchance) · [GetMultiHitRating](#m-getmultihitrating) · [GetMultiHitRatingPercent](#m-getmultihitratingpercent) · [GetMultiHitAmount](#m-getmultihitamount) · [GetMultiHitAmountRating](#m-getmultihitamountrating) · [GetMultiHitAmountRatingPercent](#m-getmultihitamountratingpercent) · [GetCriticalMitigation](#m-getcriticalmitigation) · [GetCriticalMitigationRating](#m-getcriticalmitigationrating) · [GetCriticalMitigationRatingPercent](#m-getcriticalmitigationratingpercent) · [GetIntensity](#m-getintensity) · [GetIntensityRating](#m-getintensityrating) · [GetIntensityRatingPercent](#m-getintensityratingpercent) · [GetVigor](#m-getvigor) · [GetVigorRating](#m-getvigorrating) · [GetVigorRatingPercent](#m-getvigorratingpercent) · [GetGlanceAmount](#m-getglanceamount) · [GetGlanceAmountRating](#m-getglanceamountrating) · [GetGlanceAmountRatingPercent](#m-getglanceamountratingpercent) · [GetGlanceChance](#m-getglancechance) · [GetGlanceRating](#m-getglancerating) · [GetGlanceRatingPercent](#m-getglanceratingpercent) · [GetArmorPierce](#m-getarmorpierce) · [GetArmorPierceRating](#m-getarmorpiercerating) · [GetArmorPierceRatingPercent](#m-getarmorpierceratingpercent) · [GetDamageReflectAmount](#m-getdamagereflectamount) · [GetDamageReflectAmountRating](#m-getdamagereflectamountrating) · [GetDamageReflectAmountRatingPercent](#m-getdamagereflectamountratingpercent) · [GetDamageReflectChance](#m-getdamagereflectchance) · [GetDamageReflectRating](#m-getdamagereflectrating) · [GetDamageReflectRatingPercent](#m-getdamagereflectratingpercent) · [GetCCResilience](#m-getccresilience) · [GetAssaultRating](#m-getassaultrating) · [GetSupportRating](#m-getsupportrating) · [GetStrikethroughRating](#m-getstrikethroughrating) · [GetStrikethroughRatingPercent](#m-getstrikethroughratingpercent) · [GetCritRating](#m-getcritrating) · [GetCritRatingPercent](#m-getcritratingpercent) · [GetCritSeverityRating](#m-getcritseverityrating) · [GetCritSeverityRatingPercent](#m-getcritseverityratingpercent) · [GetDeflectRating](#m-getdeflectrating) · [GetDeflectRatingPercent](#m-getdeflectratingpercent) · [GetDeflectCritRating](#m-getdeflectcritrating) · [GetDeflectCritRatingPercent](#m-getdeflectcritratingpercent) · [GetPhysicalMitigationRating](#m-getphysicalmitigationrating) · [GetPhysicalMitigationRatingPercent](#m-getphysicalmitigationratingpercent) · [GetTechMitigationRating](#m-gettechmitigationrating) · [GetTechMitigationRatingPercent](#m-gettechmitigationratingpercent) · [GetMagicMitigationRating](#m-getmagicmitigationrating) · [GetMagicMitigationRatingPercent](#m-getmagicmitigationratingpercent) · [GetPvPDefenseRatingPercent](#m-getpvpdefenseratingpercent) · [GetPvPOffenseRatingPercent](#m-getpvpoffenseratingpercent) · [GetLifesteal](#m-getlifesteal) · [GetLifestealRating](#m-getlifestealrating) · [GetLifestealRatingPercent](#m-getlifestealratingpercent) · [GetFocusCostModifier](#m-getfocuscostmodifier) · [GetShieldMitigationPct](#m-getshieldmitigationpct) · [GetCCDurationRatingPercent](#m-getccdurationratingpercent) · [GetCreatureRisk](#m-getcreaturerisk) · [GetBankItems](#m-getbankitems) · [GetEffectiveItemLevel](#m-geteffectiveitemlevel) · [IsCertainDeath](#m-iscertaindeath) · [GetPlayerMovementSpeed](#m-getplayermovementspeed) · [IsInstanceLockbox](#m-isinstancelockbox)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this object

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [UnitCreated](../events/U.md#ev-unitcreated) | An event that is fired whenever a unit is spawned or a player enters the world | client-internal |  |
| [UnitDestroyed](../events/U.md#ev-unitdestroyed) | An event that gets fired whenever a unit is despawned or a player leaves the game world | traced (direct) | ServerLootGrant, ServerChangeWorld, ServerEntityDestroy |
| [UnitNameChanged](../events/U.md#ev-unitnamechanged) | An event that gets fired whenever the unit's name gets changed | traced (direct) | Msg_0x8CC, Msg_0x939 |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | An event that gets fired whenever a unit enters or leaves combat | inferred from naming | (inferred) ServerUnitEnteredCombat |
| [UnitActivationTypeChanged](../events/U.md#ev-unitactivationtypechanged) | An event that gets fired whenever the effect that happens when you interact with the object changes. | traced (indirect) | ServerEntityHealthUpdate |
| [UnitMiniMapMarkerChanged](../events/U.md#ev-unitminimapmarkerchanged) | An event that is fired whenever a player whose location shows on the map/minimap moves | traced (direct) | Msg_0x88A, Msg_0x8AC |
| [TargetUnitChanged](../events/T.md#ev-targetunitchanged) | An event that is fired whenever the player changes their target | client-internal |  |
| [InteractiveUnitChanged](../events/I.md#ev-interactiveunitchanged) | This event is fired when the player targets an interactive unit, such as vendors, quest givers, and quest objective NPCs/props. | client-internal |  |
| [Mount](../events/M.md#ev-mount) | An event that gets fired when the player mounts or dismounts | traced (direct) | ServerVehiclePassengerAdd, Server089B, ServerVehiclePassengerRemove |
| [LootedItem](../events/L.md#ev-looteditem) | This event is fired when the player loots an item that was dropped by an NPC | unknown |  |
| [LootedMoney](../events/L.md#ev-lootedmoney) | This event is fired when the player loots currency that was dropped by an NPC | unknown |  |
| [SpellCastFailed](../events/S.md#ev-spellcastfailed) | An event that fires whenever a spell is canceled by any means | traced (indirect) | ServerSpellReflect |
| [DamageOrHealingDone](../events/D.md#ev-damageorhealingdone) | Fires whenever damage or healing is done to a unit within the player's area of interest. | traced (direct) | ServerPlayerHealthUpdate |
| [AttackMissed](../events/A.md#ev-attackmissed) | An event that is fired when a unit dodges an attack from another unit | client-internal |  |
| [ExperienceGained](../events/E.md#ev-experiencegained) | An event fired when a unit gains experience | inferred from naming | (inferred) ServerExperienceGained |

## Related global events

The client documents most events in a single global namespace. These are associated with Unit by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AlternateTargetUnitChanged](../events/A.md#ev-alternatetargetunitchanged) | Fires when the player's focus target changes. | client-internal |  |
| [ChannelUpdate_Loot](../events/C.md#ev-channelupdate-loot) |  | traced (indirect) | ServerChannelUpdateLoot, ServerItemAdd, ServerItemStackCountUpdate … |
| [UnitTextBubbleCreate](../events/U.md#ev-unittextbubblecreate) | Fires whenever an unit should display a text bubble over their head. | traced (indirect) | ServerStoryTextUnit |

## Function reference

<a id="fn-is"></a>
### is

`Unit.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getvitaltable"></a>
### GetVitalTable

`Unit.GetVitalTable()`

*Docs flags:* Incomplete

A function that returns a list of several of the character's vital statistics. This table is indexed by the CodeEnumVital enum.

| Parameter | Type | Description |
|---|---|---|
| `None` | Table | A table containing a list of the character's vitals, sorted by index, using the values from CodeEnumVitals as indexes Fields: `None` Integer; `None` String; `None` Float |

*Used by shipped addons:* 4 call sites in 2 addons: [CombatLog](../addons/CombatLog.md) (2), [ToolTips](../addons/ToolTips.md) (2).

<a id="fn-getbasefaction"></a>
### GetBaseFaction

`Unit.GetBaseFaction()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gethealingabsorptionmax"></a>
### GetHealingAbsorptionMax

`Unit.GetHealingAbsorptionMax()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gethealingabsorptionvalue"></a>
### GetHealingAbsorptionValue

`Unit.GetHealingAbsorptionValue()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gethealthceiling"></a>
### GetHealthCeiling

`Unit.GetHealthCeiling()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gethealthfloor"></a>
### GetHealthFloor

`Unit.GetHealthFloor()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getheroism"></a>
### GetHeroism

`Unit.GetHeroism()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gethope"></a>
### GetHope

`Unit.GetHope()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getinventoryslotsinusecount"></a>
### GetInventorySlotsInUseCount

`Unit.GetInventorySlotsInUseCount()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmenace"></a>
### GetMenace

`Unit.GetMenace()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpremiumtier"></a>
### GetPremiumTier

`Unit.GetPremiumTier()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getresourcename"></a>
### GetResourceName

`Unit.GetResourceName()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettenacity"></a>
### GetTenacity

`Unit.GetTenacity()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettoughness"></a>
### GetToughness

`Unit.GetToughness()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isheroismunlocked"></a>
### IsHeroismUnlocked

`Unit.IsHeroismUnlocked()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isworldlockbox"></a>
### IsWorldLockbox

`Unit.IsWorldLockbox()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getid"></a>
### GetId

`Unit:GetId() → Integer`

*Docs flags:* Incomplete

Returns the unit's ID

**Returns** *Integer* — The unit's ID

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isvalid"></a>
### IsValid

`Unit:IsValid()`

*Docs flags:* Incomplete

Determines whether or not the unit is valid. Invalid units do not exist in the world.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettype"></a>
### GetType

`Unit:GetType() → String`

*Docs flags:* Incomplete

Returns the unit's type

**Returns** *String* — The unit's type

*Remarks:* There are several possible values that can be returned here, such as "NonPlayer", "Chest", "Destructible", "Vehicle", "Door", "Harvest", "Corpse", "Mount", "Collectible", "Taxi", "Simple", "Platform", "Mailbox", "Turret", "InstancePortal", "Plug", "Residence", "StructuredPlug", "PinataLoot", "BindP…

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getraceid"></a>
### GetRaceId

`Unit:GetRaceId() → Integer`

*Docs flags:* Incomplete

Returns a number representing the unit's race

**Returns** *Integer* — A number representing the unit's race. This value corresponds with the GameLib.CodeEnumRace enum

*Developer note (from the docs):* Why do we have a GetRaceID and GetUnitRaceId?

*Used by shipped addons:* 5 call sites in 5 addons: [Character](../addons/Character.md) (1), [CharacterCustomization](../addons/CharacterCustomization.md) (1), [ContextMenuItem](../addons/ContextMenuItem.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getclassid"></a>
### GetClassId

`Unit:GetClassId() → Integer`

*Docs flags:* Incomplete

Returns the unit's class ID

**Returns** *Integer* — The unit's class ID. This value corresponds with the GameLib.CodeEnumClass enum.

*Used by shipped addons:* 16 call sites in 9 addons: [ClassResources](../addons/ClassResources.md) (6), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [Character](../addons/Character.md) (1), [Costumes](../addons/Costumes.md) (1), [MasterLoot](../addons/MasterLoot.md) (1), [Runecrafting](../addons/Runecrafting.md) (1), [TargetFrame](../addons/TargetFrame.md) (1), [ToolTips](../addons/ToolTips.md) (1), [Who](../addons/Who.md) (1).

<a id="m-getspellmechanicid"></a>
### GetSpellMechanicId

`Unit:GetSpellMechanicId() → Integer`

*Docs flags:* Incomplete

Returns the unit's spell mechanic ID number

**Returns** *Integer* — The unit's spell mechanic ID number

*Developer note (from the docs):* Depricated?

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gethealth"></a>
### GetHealth

`Unit:GetHealth() → Integer`

*Docs flags:* Incomplete

Returns the unit's current HP

**Returns** *Integer* — The unit's current HP

*Used by shipped addons:* 21 call sites in 8 addons: [TargetFrame](../addons/TargetFrame.md) (9), [Nameplates](../addons/Nameplates.md) (4), [CastBar](../addons/CastBar.md) (2), [SprintMeter](../addons/SprintMeter.md) (2), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Integrations](../addons/Integrations.md) (1), [PathSoldierContent](../addons/PathSoldierContent.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="m-getmaxhealth"></a>
### GetMaxHealth

`Unit:GetMaxHealth() → Integer`

*Docs flags:* Incomplete

Returns the unit's maximum health

**Returns** *Integer* — The unit's maximum health

*Used by shipped addons:* 12 call sites in 7 addons: [TargetFrame](../addons/TargetFrame.md) (5), [Nameplates](../addons/Nameplates.md) (2), [CastBar](../addons/CastBar.md) (1), [Character](../addons/Character.md) (1), [Integrations](../addons/Integrations.md) (1), [PathSoldierContent](../addons/PathSoldierContent.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="m-getmana"></a>
### GetMana

`Unit:GetMana() → Float`

*Docs flags:* Deprecated, Incomplete

Returns the unit's current amount of mana

**Returns** *Float* — The unit's current amount of mana

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmaxmana"></a>
### GetMaxMana

`Unit:GetMaxMana() → Integer`

*Docs flags:* Deprecated, Incomplete

Returns the unit's maximum Focus

**Returns** *Integer* — The unit's maximum Focus

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getshieldcapacity"></a>
### GetShieldCapacity

`Unit:GetShieldCapacity() → Integer`

*Docs flags:* Incomplete

Returns the unit's current shield value

**Returns** *Integer* — The unit's current shield value

*Used by shipped addons:* 6 call sites in 4 addons: [TargetFrame](../addons/TargetFrame.md) (3), [CastBar](../addons/CastBar.md) (1), [Nameplates](../addons/Nameplates.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="m-getshieldcapacitymax"></a>
### GetShieldCapacityMax

`Unit:GetShieldCapacityMax() → Integer`

*Docs flags:* Incomplete

Returns the unit's maximum shield value

**Returns** *Integer* — The unit's maximum shield value

*Used by shipped addons:* 8 call sites in 5 addons: [TargetFrame](../addons/TargetFrame.md) (4), [CastBar](../addons/CastBar.md) (1), [Character](../addons/Character.md) (1), [Nameplates](../addons/Nameplates.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="m-getresource"></a>
### GetResource

`Unit:GetResource(nResource) → Integer`

*Docs flags:* Incomplete

Returns the amount of the specified resource that the unit has

| Parameter | Type | Description |
|---|---|---|
| `nResource` | Integer | The Resource number that the player is polling |

**Returns** *Integer* — The amount of the given resource that the unit has

*Remarks:* Resource0 = Endurance. Endurance is the resource used while sprinting. Resource1 = Kinetic Energy (Warriors), Volatility (Engineers), Psi Points (Esper), Power Cores (Medic), and is not used for stalkers Resource2 - 3 = Unused Resource4 = Suit Power (stalkers) Resource5-7 = Unused

*Used by shipped addons:* 10 call sites in 2 addons: [ClassResources](../addons/ClassResources.md) (6), [SprintMeter](../addons/SprintMeter.md) (4).

<a id="m-getspellmechanicpercentage"></a>
### GetSpellMechanicPercentage

`Unit:GetSpellMechanicPercentage(nResource) → Float`

*Docs flags:* Incomplete

Returns the percentage of the given resource the unit has.

| Parameter | Type | Description |
|---|---|---|
| `nResource` | Integer | The resource that is being polled |

**Returns** *Float* — The percentage of the given resource the unit has

*Remarks:* Resource0 = Endurance. Endurance is the resource used while sprinting. Resource1 = Kinetic Energy (Warriors), Volatility (Engineers), Psi Points (Esper), Power Cores (Medic), and is not used for stalkers Resource2 - 3 = Unused Resource4 = Suit Power (stalkers) Resource5-7 = Unused

*Developer note (from the docs):* Depricated?

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getresourceicon"></a>
### GetResourceIcon

`Unit:GetResourceIcon(nResource) → String`

*Docs flags:* Incomplete

Returns the name of a resource's icon

| Parameter | Type | Description |
|---|---|---|
| `nResource` | Integer | The Resource being polled. |

**Returns** *String* — The name of the given resource's icon.

*Remarks:* Resource0 = Endurance. Endurance is the resource used while sprinting. Resource1 = Kinetic Energy (Warriors), Volatility (Engineers), Psi Points (Esper), Power Cores (Medic), and is not used for stalkers Resource2 - 3 = Unused Resource4 = Suit Power (stalkers) Resource5-7 = Unused

*Developer note (from the docs):* Not currently used in UI

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getresourcetooltip"></a>
### GetResourceTooltip

`Unit:GetResourceTooltip(nResource) → String`

*Docs flags:* Incomplete

Returns the tooltip string for the given resource

| Parameter | Type | Description |
|---|---|---|
| `nResource` | Integer | The resource being polled for its tooltip |

**Returns** *String* — The tooltip string for the given resource

*Remarks:* Resource0 = Endurance. Endurance is the resource used while sprinting. Resource1 = Kinetic Energy (Warriors), Volatility (Engineers), Psi Points (Esper), Power Cores (Medic), and is not used for stalkers Resource2 - 3 = Unused Resource4 = Suit Power (stalkers) Resource5-7 = Unused

*Developer note (from the docs):* Not called by UI

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmaxresource"></a>
### GetMaxResource

`Unit:GetMaxResource(iResource) → Integer`

*Docs flags:* Incomplete

The maximum value for the specified resource

| Parameter | Type | Description |
|---|---|---|
| `iResource` | Integer | An integer representing the various resources. 0 = Endurance. Endurance is the resource used while sprinting. 1 = Kinetic Energy (Warriors), Volatility (Engineers), Psi Points (Esper), Power Cores (Medic), and is not used for stalkers 2 - 3 = Unused 4 = Suit Power (stalkers) 5-7 = Unused |

**Returns** *Integer* — The maximum value for the specified resource

*Used by shipped addons:* 9 call sites in 2 addons: [ClassResources](../addons/ClassResources.md) (5), [SprintMeter](../addons/SprintMeter.md) (4).

<a id="m-getminresource"></a>
### GetMinResource

`Unit:GetMinResource(iResource) → Integer`

*Docs flags:* Incomplete

Returns the minimum amount of the given resource that the unit can have

| Parameter | Type | Description |
|---|---|---|
| `iResource` | Integer | An integer representing the various resources. 0 = Endurance. Endurance is the resource used while sprinting. 1 = Kinetic Energy (Warriors), Volatility (Engineers), Psi Points (Esper), Power Cores (Medic), and is not used for stalkers 2 - 3 = Unused 4 = Suit Power (stalkers) 5-7 = Unused |

**Returns** *Integer* — The minimum amount of a given resource that the unit can have

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbasicstats"></a>
### GetBasicStats

`Unit:GetBasicStats() → Table`

*Docs flags:* Incomplete

Returns a table containing a unit's most basic information

**Returns** *Table*
  - `strName` *String* — The unit's name
  - `nLevel` *Integer* — The unit's true level. This value may be nil for some units
  - `nEffectiveLevel` *Integer* — The unit's effective level. Effective level is only used when being leveled down (mentoring) or leveled up (rallying). This value will be nil for units without a modified level.
  - `nHealth` *Integer* — The unit's current health. This value is nil for simple units.
  - `nMaxHealth` *Integer* — The unit's max health. This value is nil for simple units.
  - `bShouldShowDeathPenalty` *Boolean* — Whether or not the unit is affected by a death penalty timer
  - `nPercentageOfDeathPenaltyTimer` *Integer* — The percent of the death penalty timer that is remaining for the unit
  - `nDeathPenaltyMinutes` *Integer* — The minute value of the unit's remaining death penalty timer
  - `nDeathPenaltySeconds` *Integer* — The seconds value of the unit's remaining death penalty timer. This value only counts the seconds and only goes from 0-59
  - `nResource0` *Integer* — The unit's current amount of Resource0
  - `nResource0min` *Integer* — The minimum amount of Resource0 a unit can have
  - `nResource0max` *Integer* — The maximum amount of Resource0 a unit can have
  - `nResource1` *Integer* — The unit's current amount of Resource1
  - `nResource1min` *Integer* — The minimum amount of Resource1 a unit can have
  - `nResource1max` *Integer* — The maximum amount of Resource1 a unit can have
  - `nResource2` *Integer* — The unit's current amount of Resource2
  - `nResource2min` *Integer* — The minimum amount of Resource2 a unit can have
  - `nResource2max` *Integer* — The maximum amount of Resource2 a unit can have
  - `nResource3` *Integer* — The unit's current amount of Resource3
  - `nResource3min` *Integer* — The minimum amount of Resource3 a unit can have
  - `nResource3max` *Integer* — The maximum amount of Resource3 a unit can have
  - `nResource4` *Integer* — The unit's current amount of Resource4
  - `nResource4min` *Integer* — The minimum amount of Resource4 a unit can have
  - `nResource4max` *Integer* — The maximum amount of Resource4 a unit can have
  - `nResource5` *Integer* — The unit's current amount of Resource5
  - `nResource5min` *Integer* — The minimum amount of Resource5 a unit can have
  - `nResource5max` *Integer* — The maximum amount of Resource5 a unit can have
  - `nResource6` *Integer* — The unit's current amount of Resource6
  - `nResource6min` *Integer* — The minimum amount of Resource6 a unit can have
  - `nResource6max` *Integer* — The maximum amount of Resource6 a unit can have
  - `nResource7` *Integer* — The unit's current amount of Resource7
  - `nResource7min` *Integer* — The minimum amount of Resource7 a unit can have
  - `nResource7max` *Integer* — The maximum amount of Resource7 a unit can have

*Remarks:* Resource0 = Endurance. Endurance is the resource used while sprinting. Resource1 = Kinetic Energy (Warriors), Volatility (Engineers), Psi Points (Esper), Power Cores (Medic), and is not used for stalkers Resource2 - 3 = Unused Resource4 = Suit Power (stalkers) Resource5-7 = Unused

*Used by shipped addons:* 4 call sites in 4 addons: [Character](../addons/Character.md) (1), [MasterLoot](../addons/MasterLoot.md) (1), [ToolTips](../addons/ToolTips.md) (1), [XPBar](../addons/XPBar.md) (1).

<a id="m-getunitproperty"></a>
### GetUnitProperty

`Unit:GetUnitProperty(eProperty) → Table`

*Docs flags:* Incomplete

Returns information on the specified property for the unit

| Parameter | Type | Description |
|---|---|---|
| `eProperty` | Integer | This value corresponds with the Unit.CodeEnumProperties table |

**Returns** *Table*
  - `idProperty` *Integer* — The ID number of the property
  - `fValue` *Float* — The unit's current value for the property
  - `fBase` *Float* — The unit's base value for the property
  - `strDisplayName` *String* — The name of the property
  - `nTooltipDisplayOrder` *Integer* — Where this should be displayed on item tooltips. Lower values should be shown towards the top

*Used by shipped addons:* 96 call sites in 1 addon: [Character](../addons/Character.md) (96).

<a id="m-getunitproperties"></a>
### GetUnitProperties

`Unit:GetUnitProperties() → Table[]`

*Docs flags:* Incomplete

Returns a table with information on each of the unit's properties

**Returns** *Table[]*
  - `idProperty` *Integer* — The id number for the property
  - `fValue` *Float* — The value of the property for the unit
  - `fBase` *Float* — The unit's base value for the property
  - `strDisplayName` *String* — The name of the property
  - `nTooltipDisplayOrder` *Integer* — Where this property should be displayed in item tooltips, with lower numbers being towards the top of the tooltip

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getname"></a>
### GetName

`Unit:GetName() → String`

*Docs flags:* Incomplete

Returns the name of the unit

**Returns** *String* — The unit's name

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getposition"></a>
### GetPosition

`Unit:GetPosition() → Table`

*Docs flags:* Incomplete

Returns a table with the unit's position in x, y, and z coordinates

**Returns** *Table* — The unit's position in x, y, and z coordinates
  - `x` *Float* 
  - `y` *Float* 
  - `z` *False* 

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getaffiliationname"></a>
### GetAffiliationName

`Unit:GetAffiliationName() → String`

*Docs flags:* Incomplete

Returns the name of the faction that the character is affiliated with

**Returns** *String* — The name of the faction that the unit is affiliated with

*Used by shipped addons:* 3 call sites in 2 addons: [Nameplates](../addons/Nameplates.md) (2), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-hastitle"></a>
### HasTitle

`Unit:HasTitle() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is displaying a title

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettitle"></a>
### GetTitle

`Unit:GetTitle() → String`

*Docs flags:* Incomplete

Returns the title that the unit is displaying

**Returns** *String* — The title that the unit is displaying

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlevel"></a>
### GetLevel

`Unit:GetLevel() → Integer`

*Docs flags:* Incomplete

Returns the unit's level

**Returns** *Integer* — The unit's level

*Used by shipped addons:* 21 call sites in 9 addons: [MatchMaker](../addons/MatchMaker.md) (4), [Abilities](../addons/Abilities.md) (3), [TargetFrame](../addons/TargetFrame.md) (3), [ActionBarFrame](../addons/ActionBarFrame.md) (2), [Nameplates](../addons/Nameplates.md) (2), [ToolTips](../addons/ToolTips.md) (2), [Who](../addons/Who.md) (2), [XPBar](../addons/XPBar.md) (2), [PathSoldierContent](../addons/PathSoldierContent.md) (1).

<a id="m-getlevelstring"></a>
### GetLevelString

`Unit:GetLevelString() → String`

*Docs flags:* Incomplete

Returns a localized string that includes a label and the unit's effective level

**Returns** *String* — A string containing a label ("Level: " in English) and the unit's effective level

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getfaction"></a>
### GetFaction

`Unit:GetFaction() → Unit.CodeEnumFaction`

*Docs flags:* Incomplete

Gets the ID for the faction that the unit belongs to

**Returns** *Unit.CodeEnumFaction* — The ID for the faction that the unit belongs to

*Used by shipped addons:* 9 call sites in 5 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (4), [ReportPlayer](../addons/ReportPlayer.md) (2), [CharacterCustomization](../addons/CharacterCustomization.md) (1), [PreGame/Character](../addons/PreGame-Character.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-gettarget"></a>
### GetTarget

`Unit:GetTarget() → Unit`

*Docs flags:* Incomplete

Returns the unit's current target

**Returns** *Unit* — The unit's current target

*Used by shipped addons:* 9 call sites in 3 addons: [TargetFrame](../addons/TargetFrame.md) (6), [CastBar](../addons/CastBar.md) (2), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="m-getclusterunits"></a>
### GetClusterUnits

`Unit:GetClusterUnits() → Unit[]`

*Docs flags:* Incomplete

Returns a list of units in the unit's cluster

**Returns** *Unit[]* — An array of the units in the cluster

*Used by shipped addons:* 2 call sites in 2 addons: [Nameplates](../addons/Nameplates.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getclusterinformation"></a>
### GetClusterInformation

`Unit:GetClusterInformation() → Table`

*Docs flags:* Incomplete

Returns information on the cluster that the unit belongs to

**Returns** *Table*
  - `eDifficulty` *Integer* — The cluster's difficulty. This corresponds with the XXX enum
  - `nCount` *Integer* — The number of units in the cluster
  - `nIconCount` *Integer* — The number of enemies in the cluster
  - `tUnits` *Unit[]* — The units in the cluster

*Developer note (from the docs):* This function needs an enum for cluster difficulty

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getarchetype"></a>
### GetArchetype

`Unit:GetArchetype() → Table`

*Docs flags:* Incomplete

Returns an NPC's archetype

**Returns** *Table*
  - `idArchetype` *Integer* — An enum representing the NPC's archetype
  - `strIcon` *String* — The name of the icon that corresponds with a particular archetype

*Developer note (from the docs):* This needs TCreature2ArcheTypeId to be accessible by Lua

*Used by shipped addons:* 2 call sites in 1 addon: [TargetFrame](../addons/TargetFrame.md) (2).

<a id="m-geteliteness"></a>
### GetEliteness

`Unit:GetEliteness() → Integer`

*Docs flags:* Incomplete

Returns an enum representing the unit's eliteness level

**Returns** *Integer* — The unit's eliteness level. This number corresponds with CodeEnumEliteness

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrank"></a>
### GetRank

`Unit:GetRank() → Integer`

*Docs flags:* Incomplete

Returns an integer representing the unit's difficulty rank

**Returns** *Integer* — An integer representing the unit's difficulty rank. This value corresponds with the Unit.CodeEnumRank enum

*Used by shipped addons:* 5 call sites in 2 addons: [TargetFrame](../addons/TargetFrame.md) (3), [ToolTips](../addons/ToolTips.md) (2).

<a id="m-getactivationstate"></a>
### GetActivationState

`Unit:GetActivationState() → Table`

*Docs flags:* Incomplete

Passes a table with information on whether a unit can be interacted with, as well as who can interact with them.

**Returns** *Table* — This table is indexed by CUnit's s_ActivationInfo array
  - `bActive` *Boolean* 
  - `bCanInteract` *Boolean* — Whether or not the player can interact with the unit
  - `bUseableWhenDead` *Boolean* — Whether or not the unit can be interacted with when dead. This includes dead players that can be revived
  - `bUseableWhenHostile` *Boolean* — Pretty self explanitory, really
  - `bShowCallout` *Boolean* — Whether the HUDAlert should be shown for the unit's interaction
  - `bClickToMove` *Boolean* 
  - `bIsHighlightable` *Boolean* 
  - `bShowOverhead` *Boolean* 
  - `bUsePlayerPath` *Boolean* — The unit can only be interacted with by players with the appropriate path if this is set to true

*Developer note (from the docs):* Not all elements in the return table have descriptions at the moment

*Used by shipped addons:* 4 call sites in 3 addons: [Nameplates](../addons/Nameplates.md) (2), [MiniMap](../addons/MiniMap.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-getminimapmarker"></a>
### GetMiniMapMarker

`Unit:GetMiniMapMarker() → String`

*Docs flags:* Deprecated, Incomplete

Returns the name for the character's marker on the minimap

**Returns** *String* — A string representing the character's position on the minimap

*Developer note (from the docs):* Is this even being used correctly?

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isdead"></a>
### IsDead

`Unit:IsDead() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is dead or not

**Returns** *Boolean*

*Used by shipped addons:* 16 call sites in 7 addons: [Nameplates](../addons/Nameplates.md) (5), [TargetFrame](../addons/TargetFrame.md) (5), [QuestTracker](../addons/QuestTracker.md) (2), [AbilityAMPs](../addons/AbilityAMPs.md) (1), [Death](../addons/Death.md) (1), [PathExplorerContent](../addons/PathExplorerContent.md) (1), [PathSettlerContent](../addons/PathSettlerContent.md) (1).

<a id="m-iscasting"></a>
### IsCasting

`Unit:IsCasting() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is casting

**Returns** *Boolean*

*Used by shipped addons:* 10 call sites in 3 addons: [Tradeskills](../addons/Tradeskills.md) (6), [CraftingResume](../addons/CraftingResume.md) (3), [VanityPets](../addons/VanityPets.md) (1).

<a id="m-istheplayer"></a>
### IsThePlayer

`Unit:IsThePlayer() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the targeted unit is the player

**Returns** *Boolean*

*Used by shipped addons:* 7 call sites in 5 addons: [TargetFrame](../addons/TargetFrame.md) (3), [MiniMap](../addons/MiniMap.md) (1), [Nameplates](../addons/Nameplates.md) (1), [PrimalMatrix](../addons/PrimalMatrix.md) (1), [Who](../addons/Who.md) (1).

<a id="m-isacharacter"></a>
### IsACharacter

`Unit:IsACharacter()`

*Docs flags:* Incomplete

Determines whether the unit is a player or not.

*Used by shipped addons:* 7 call sites in 2 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (5), [TargetFrame](../addons/TargetFrame.md) (2).

<a id="m-iselite"></a>
### IsElite

`Unit:IsElite()`

*Docs flags:* Incomplete

Not currently returning anything

*Developer note (from the docs):* Does this have a use anymore?

*Used by shipped addons:* 2 call sites in 1 addon: [TargetFrame](../addons/TargetFrame.md) (2).

<a id="m-isinccstate"></a>
### IsInCCState

`Unit:IsInCCState() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is being affected by crowd control

**Returns** *Boolean*

*Used by shipped addons:* 3 call sites in 3 addons: [FloatText](../addons/FloatText.md) (1), [Nameplates](../addons/Nameplates.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getcastname"></a>
### GetCastName

`Unit:GetCastName() → String`

*Docs flags:* Incomplete

Returns the name of the spell that the unit is currently casting. Returns an empty string if the character is not casting.

**Returns** *String* — Returns the name of the spell that the unit is casting.

*Used by shipped addons:* 4 call sites in 3 addons: [TargetFrame](../addons/TargetFrame.md) (2), [CastBar](../addons/CastBar.md) (1), [Nameplates](../addons/Nameplates.md) (1).

<a id="m-getcastduration"></a>
### GetCastDuration

`Unit:GetCastDuration() → Integer`

*Docs flags:* Incomplete

Returns the cast time of the spell that the unit is currently attempting to cast. If no spell is being cast, this returns 0.

**Returns** *Integer* — The cast time of the spell that the unit is currently attempting to cast (in milliseconds)

*Used by shipped addons:* 4 call sites in 3 addons: [TargetFrame](../addons/TargetFrame.md) (2), [CastBar](../addons/CastBar.md) (1), [Nameplates](../addons/Nameplates.md) (1).

<a id="m-getcastelapsed"></a>
### GetCastElapsed

`Unit:GetCastElapsed() → Integer`

*Docs flags:* Incomplete

Returns the amount of time since the unit began to cast an ability. If the unit is not currently casting an ability, this returns 0.

**Returns** *Integer* — The amount of time since the the unit began to cast the ability (in milliseconds)

*Used by shipped addons:* 3 call sites in 3 addons: [CastBar](../addons/CastBar.md) (1), [Nameplates](../addons/Nameplates.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getcasttotalpercent"></a>
### GetCastTotalPercent

`Unit:GetCastTotalPercent() → Integer`

*Docs flags:* Incomplete

Returns the percentage of the cast time that has elapsed for the spell that the unit is casting

**Returns** *Integer* — The percentage of the cast time that is completed

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcastbartype"></a>
### GetCastBarType

`Unit:GetCastBarType() → Integer`

*Docs flags:* Incomplete

Returns the player's current cast bar type from the Unit.CodeEnumCastBarType table

**Returns** *Integer* — The type of cast bar that should be displayed when the unit uses an ability

*Used by shipped addons:* 3 call sites in 2 addons: [TargetFrame](../addons/TargetFrame.md) (2), [CastBar](../addons/CastBar.md) (1).

<a id="m-getmouseovertype"></a>
### GetMouseOverType

`Unit:GetMouseOverType() → String`

*Docs flags:* Incomplete

Returns a string describing the unit's target frame type

**Returns** *String* — Returns "Simple" for units that have no HP and cannot be attacked or "Normal" for the rest

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstandstate"></a>
### GetStandState

`Unit:GetStandState() → String`

*Docs flags:* Incomplete

Returns the unit's stand state

**Returns** *String* — The unit's stand state.

*Remarks:* The states this function can return are "Stand", "Sit", "LyingDown", "State0", "State1", "State2", "Looting", "Emote", "StillPose", "DeathPose", "Burrowed", "State3", "Chair", "Mannequin"

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getnameplatecolor"></a>
### GetNameplateColor

`Unit:GetNameplateColor() → ApolloColor`

*Docs flags:* Incomplete

Returns an ApolloColor for the unit's nameplate

**Returns** *ApolloColor* — The current color of the unit's nameplate

*Used by shipped addons:* not called by any shipped addon.

<a id="m-shouldshowcastbar"></a>
### ShouldShowCastBar

`Unit:ShouldShowCastBar() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit's cast bar should be shown.

**Returns** *Boolean* — Whether or not the unit's cast bar should be shown.

*Used by shipped addons:* 4 call sites in 3 addons: [TargetFrame](../addons/TargetFrame.md) (2), [CastBar](../addons/CastBar.md) (1), [Nameplates](../addons/Nameplates.md) (1).

<a id="m-shouldshowbreathbar"></a>
### ShouldShowBreathBar

`Unit:ShouldShowBreathBar() → Boolean`

*Docs flags:* Incomplete

Determines whether the player's breath bar should be shown. This function will return false if it is called for any unit other than the current player.

**Returns** *Boolean* — Whether or not the player's breath bar should be shown.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-shouldshowcraftingbar"></a>
### ShouldShowCraftingBar

`Unit:ShouldShowCraftingBar() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit's crafting progress bar should be shown. This function returns false if called for any unit other than the current player.

**Returns** *Boolean* — Whether or not the unit's crafting progress bar should be shown

*Used by shipped addons:* not called by any shipped addon.

<a id="m-resurrect"></a>
### Resurrect

`Unit:Resurrect(nRezTypeChoice, nRezData)`

*Docs flags:* Incomplete

Resurrect's the player based on the parameters passed

| Parameter | Type | Description |
|---|---|---|
| `nRezTypeChoice` | Integer | Where the player should be resurrected |
| `nRezData` | Integer |  |

*Developer note (from the docs):* Need enum for RezType. Currently hardcoded in Death.lua. Need explanation for RezData.

*Client binary trace:* sends `ClientResurrectAccept` (0x15A).

*Used by shipped addons:* 4 call sites in 1 addon: [Death](../addons/Death.md) (4).

<a id="m-floatloottext"></a>
### FloatLootText

`Unit:FloatLootText(itemLooted, nCount)`

*Docs flags:* Incomplete

Spawns a floating display for the items the character loots

| Parameter | Type | Description |
|---|---|---|
| `itemLooted` | Item | The item that was looted |
| `nCount` | Integer | The number of items in the stack that was looted |

*Client binary trace:* fires [ChannelUpdate_Loot](../events/C.md#ev-channelupdate-loot).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getoverheadanchor"></a>
### GetOverheadAnchor

`Unit:GetOverheadAnchor() → Table`

*Docs flags:* Incomplete

Returns a table with the x, y, and z positions for the unit's nameplate (in relation to the model)

**Returns** *Table* — A table containing the x, y, and z positions for the unit's nameplate
  - `x` *Integer* 
  - `y` *Integer* 
  - `z` *Integer* 

*Used by shipped addons:* 1 call site in 1 addon: [Dialog](../addons/Dialog.md) (1).

<a id="m-getvendoritems"></a>
### GetVendorItems

`Unit:GetVendorItems() → Table[]`

*Docs flags:* Incomplete

Returns an array containing information on each item the vendor sells

**Returns** *Table[]*
  - `idUnique` *Integer* — The unique ID for the item
  - `idItem` *Integer* — The static ID number for the item
  - `eType` *Integer* — The type of thing being purchased. This value corresponds with the CodeEnumLootItemType enum.
  - `nStackSize` *Integer* — The number of items that are purchased at once
  - `nStockCount` *Integer* — The number of the item that the vendor has in stock.
  - `bMeetsPrereq` *Boolean* — Whether or not the player meets the prerequisites to use the item
  - `idPrereq` *Integer* — An id representing the set of prerequisites needed to use the item
  - `idGroup` *Integer* — The ID number of the group that the item belongs to. This value lines up with one of the groups from the GetVendorGroups function
  - `bIsSpecial` *Boolean* — Whether or not there is a special price for the item at the moment
  - `bFutureStock` *Boolean* — Whether or not the unit will have more of the item in stock in the future.
  - `tPriceInfo` *Table* 
  - `itemData` *Item* — The item being purchased
  - `splData` *Spell* — A spell effect being purchased.
  - `strName` *String* — The name of the item

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="m-getbuybackitems"></a>
### GetBuybackItems

`Unit:GetBuybackItems() → Table[]`

*Docs flags:* Incomplete

Returns a list with info on the items that the players can buy back from a vendor

**Returns** *Table[]*
  - `idUnique` *Integer* — The unique ID of the item. This ID belongs to this one instance of the item.
  - `idItem` *Integer* — The ID number of the item. Every copy of this item has the same ID for this value.
  - `nStackSize` *Integer* — The number of instances of the item that can be bought back
  - `nStockCount` *Integer* — The number of an item that the vendor has on them
  - `bMeetsPrereq` *Boolean* — Whether or not the character can use the item
  - `tPriceInfo` *Table* 
  - `itemData` *Item* — The item that the player can buy back
  - `arGlyphIds` *Integer[]* — An array of ID numbers for the glyphs on the item (if there are any)
  - `itemGlyphData` *item* — The glyph slots on the item, if any
  - `itemModData` *Item* — Modifications to the item (if any)
  - `strIcon` *String* — The string containing the icon name
  - `strMaker` *String* — The name of the player that made the item

*Used by shipped addons:* 3 call sites in 1 addon: [Vendor](../addons/Vendor.md) (3).

<a id="m-getrepairableitems"></a>
### GetRepairableItems

`Unit:GetRepairableItems() → Table[]`

*Docs flags:* Incomplete

Returns a list with information on the items that the unit owns that can be repaired

**Returns** *Table[]*
  - `idLocation` *Integer* — The item's location in the character's inventory or equipment
  - `idItem` *Integer* — The item's id number
  - `nStackSize` *Integer* — The number of items in the stack
  - `nStockCount` *Integer* — The number of the item the vendor has in stock
  - `bMeetsPrereq` *Boolean* — Whether or not the unit meets the prerequisites to equip the item. For the sake of this function, this value will always be true.
  - `tPriceInfo` *Table* — The cost of repairing the item
  - `itemData` *Item* — The item needing repairs
  - `strIcon` *String* — The name of the item's icon
  - `strName` *String* — The item's name

*Used by shipped addons:* 4 call sites in 1 addon: [Vendor](../addons/Vendor.md) (4).

<a id="m-getconcolor"></a>
### GetConColor

`Unit:GetConColor() → CColor`

*Docs flags:* Incomplete

Returns a color that corresponds with the unit's difficulty in relation to the player's.

**Returns** *CColor* — The color value representing the level difference between the player and the unit.

*Developer note (from the docs):* This needs to be changed to ApolloColor

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdifficulty"></a>
### GetDifficulty

`Unit:GetDifficulty() → Integer`

*Docs flags:* Incomplete

Returns the difficulty of the cluster

**Returns** *Integer* — The cluster's difficulty.

*Developer note (from the docs):* This should be depricated. We get the same info (and more) in GetClusterInformation

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrewardinfo"></a>
### GetRewardInfo

`Unit:GetRewardInfo() → Table[]`

*Docs flags:* Incomplete

Returns a table containing information on all of the active quests, missions, challenges, and public events that this unit is the target of

**Returns** *Table[]* — An array containing information on each thing that the unit is the objective of. Each type has its own variables.
  - `None` *Table* — If the unit is part of a mission objective, this table will be one of the ones returned
  - `None` *Table* — If the unit is part of a challenge, then the table will use these values
  - `None` *Table* — If the unit is the target of a public event, the table will look like this
  - `None` *Table* — If the unit is the target of a path mission, the table will look like this

*Used by shipped addons:* 4 call sites in 3 addons: [Nameplates](../addons/Nameplates.md) (2), [RewardIcons](../addons/RewardIcons.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getdispositionto"></a>
### GetDispositionTo

`Unit:GetDispositionTo() → Integer`

*Docs flags:* Incomplete

Returns a unit's disposition to another unit

| Parameter | Type | Description |
|---|---|---|
| `None` | Unit | The unit that the calling unit is being compared to |

**Returns** *Integer* — A number representing the calling unit's disposition to another unit. This number correlates to CodeEnumDisposition.

*Used by shipped addons:* 11 call sites in 7 addons: [TargetFrame](../addons/TargetFrame.md) (4), [Nameplates](../addons/Nameplates.md) (2), [Character](../addons/Character.md) (1), [MiniMap](../addons/MiniMap.md) (1), [ToolTips](../addons/ToolTips.md) (1), [Who](../addons/Who.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-invitetogroup"></a>
### InviteToGroup

`Unit:InviteToGroup()`

*Docs flags:* Incomplete

Sends a group invitation request to the target player

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettitleorname"></a>
### GetTitleOrName

`Unit:GetTitleOrName() → String`

*Docs flags:* Incomplete

If the unit has a title set, this returns it. If it doesn't, this returns the name of the unit

**Returns** *String* — The title of the unit if it has one set. The name of the unit if it doesn't.

*Used by shipped addons:* 3 call sites in 2 addons: [Nameplates](../addons/Nameplates.md) (2), [Character](../addons/Character.md) (1).

<a id="m-getplayerpathtype"></a>
### GetPlayerPathType

`Unit:GetPlayerPathType() → Integer`

*Docs flags:* Incomplete

Returns the unit's path. If the unit is not a player, returns nil.

**Returns** *Integer* — A number representing the unit's path. This value corresponds with the PlayerPathLib.PlayerPathType int constants.

*Used by shipped addons:* 13 call sites in 11 addons: [PathExplorerContent](../addons/PathExplorerContent.md) (2), [PathSettlerContent](../addons/PathSettlerContent.md) (2), [Achievements](../addons/Achievements.md) (1), [Character](../addons/Character.md) (1), [Datachron](../addons/Datachron.md) (1), [MiniMap](../addons/MiniMap.md) (1), [NonCombatSpellbook](../addons/NonCombatSpellbook.md) (1), [PopupText](../addons/PopupText.md) (1), [ToolTips](../addons/ToolTips.md) (1), [Who](../addons/Who.md) (1), [XPBar](../addons/XPBar.md) (1).

<a id="m-iscurrentbindpoint"></a>
### IsCurrentBindPoint

`Unit:IsCurrentBindPoint() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the specified bind point is the user's current bind point.

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbindpointstring"></a>
### GetBindPointString

`Unit:GetBindPointString() → String`

*Docs flags:* Incomplete

Returns the name of the last place the character set their bind point.

**Returns** *String* — The name of the character's current bind point

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getequippeditems"></a>
### GetEquippedItems

`Unit:GetEquippedItems() → Item[]`

*Docs flags:* Incomplete

Returns an array containing all of the unit's equipped items.

**Returns** *Item[]* — An array of all of the items the unit has equipped

*Used by shipped addons:* 7 call sites in 5 addons: [Character](../addons/Character.md) (2), [Costumes](../addons/Costumes.md) (2), [ActionBarFrame](../addons/ActionBarFrame.md) (1), [CharacterCustomization](../addons/CharacterCustomization.md) (1), [HUDAlerts](../addons/HUDAlerts.md) (1).

<a id="m-getresourceconversions"></a>
### GetResourceConversions

`Unit:GetResourceConversions() → Table[]`

*Docs flags:* Incomplete

Returns a list of resource conversions that the unit is able to perform. If the unit is not able to perform resource conversions, this returns nil.

**Returns** *Table[]* — An array containing each of the conversions available through the NPC
  - `idConversion` *Integer* — The ID number for this conversion type
  - `itemSource` *Item* — The item the player needs to trade in this conversion. This value does not exist for conversions that do not require items
  - `idSource` *Integer* — The ID number for the object that can be converted into reputation. This value does not exist if the conversion requires items
  - `nSourceCount` *Integer* — The number of the object required for the conversion
  - `nAvailableCount` *Integer* — The number of the object required for the conversion that are in the player's inventory
  - `eType` *Integer* — The type of conversion. This value corresponds with the Unit.CodeEnumResourceConversionType enum
  - `itemTarget` *Item* — The item that is given to the player by the conversion. This variable only exists if the conversion gives items
  - `idTarget` *Integer* — The ID number of the faction who the player gains reputation with through this conversion. This value does not exist if the conversion does not grant reputation
  - `strName` *String* — The name of the faction that the player gains reputation with through the conversion. This variable does not exist if the conversion does not grant reputation
  - `nTargetCount` *Integer* — The amount of the reward that is granted to the player through this conversion

*Used by shipped addons:* 3 call sites in 2 addons: [ResourceConversion](../addons/ResourceConversion.md) (2), [PrimalMatrix](../addons/PrimalMatrix.md) (1).

<a id="m-convertresource"></a>
### ConvertResource

`Unit:ConvertResource(idConversion)`

*Docs flags:* Incomplete

Perform this unit's resource conversion operation if it has one

| Parameter | Type | Description |
|---|---|---|
| `idConversion` | Integer | The id number for the resource conversion. This value will generally come from unit:GetResourceConversions() |

*Client binary trace:* sends `Msg_0x0D7` (0x0D7).

*Used by shipped addons:* 1 call site in 1 addon: [ResourceConversion](../addons/ResourceConversion.md) (1).

<a id="m-getattachmentposition"></a>
### GetAttachmentPosition

`Unit:GetAttachmentPosition(nAttachmentIdx) → Table`

*Docs flags:* Incomplete

Gets the position of the selected attachment

| Parameter | Type | Description |
|---|---|---|
| `nAttachmentIdx` | Integer | The attachment you want to find the position for |

**Returns** *Table*
  - `bFound` *Boolean* — Whether any attachment was found on the unit
  - `tLocation` *Table* — The location of the attachment in x, y, z coordinates

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getflightpaths"></a>
### GetFlightPaths

`Unit:GetFlightPaths() → Table[]`

*Docs flags:* Incomplete

Returns a list of flight paths that are available from a Taxi NPC. Returns nil if the unit isn't a Taxi NPC

**Returns** *Table[]* — An array containing information for each of the Taxi's connections.
  - `idNode` *Integer* — The ID number for this flight path
  - `eType` *Integer* — The flight path's type. This corresponds with the CodeEnumFlightPathType enum
  - `strName` *String* — The name of the flight path
  - `tLocation` *Table* — The destination's x, y, and z coordinates

*Used by shipped addons:* 1 call site in 1 addon: [TaxiMap](../addons/TaxiMap.md) (1).

<a id="m-getflightpathtopoint"></a>
### GetFlightPathToPoint

`Unit:GetFlightPathToPoint() → Table`

*Docs flags:* Incomplete

Returns a table containing the price of the flight and each node that the path passes through

**Returns** *Table*
  - `tPriceInfo` *Table* — A table containing price information for the flight path
  - `tRoute` *Table* — An array of node IDs that are accessible from the taxi

*Used by shipped addons:* 2 call sites in 1 addon: [TaxiMap](../addons/TaxiMap.md) (2).

<a id="m-purchaseflightpath"></a>
### PurchaseFlightPath

`Unit:PurchaseFlightPath(idDestination)`

*Docs flags:* Incomplete

Purchases the flight path to the specified destination

| Parameter | Type | Description |
|---|---|---|
| `idDestination` | Integer | The ID number of the flight path's destination. |

*Used by shipped addons:* 1 call site in 1 addon: [TaxiMap](../addons/TaxiMap.md) (1).

<a id="m-takeshuttle"></a>
### TakeShuttle

`Unit:TakeShuttle()`

*Docs flags:* Incomplete

When called from a taxi NPC, this will summon the taxi for the player.

*Client binary trace:* sends `Msg_0x0FF` (0x0FF).

*Used by shipped addons:* 1 call site in 1 addon: [TaxiMap](../addons/TaxiMap.md) (1).

<a id="m-gettransferdestination"></a>
### GetTransferDestination

`Unit:GetTransferDestination() → String`

*Docs flags:* Incomplete

Returns the destination of a taxi route that transfers the player to another zone

**Returns** *String* — The name of the destination

*Used by shipped addons:* 1 call site in 1 addon: [TaxiMap](../addons/TaxiMap.md) (1).

<a id="m-getprereqinfo"></a>
### GetPrereqInfo

`Unit:GetPrereqInfo(idPrereq) → Table`

*Docs flags:* Incomplete

Validates that the player meets the prerequisites for an item and returns a table with the results

| Parameter | Type | Description |
|---|---|---|
| `idPrereq` | Integer | The ID number for the item whose prerequisites are being checked |

**Returns** *Table*
  - `bIsMet` *Boolean* — Whether or not the unit meets the prerequisites
  - `strText` *String* — A string containing the prerequisite for the item

*Used by shipped addons:* 6 call sites in 2 addons: [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (5), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getgender"></a>
### GetGender

`Unit:GetGender() → Integer`

*Docs flags:* Incomplete

Returns an integer representing the unit's gender.

**Returns** *Integer* — Returns an integer representing the unit's gender. This corresponds with the CodeEnumGender enum

*Used by shipped addons:* 6 call sites in 5 addons: [Costumes](../addons/Costumes.md) (2), [Character](../addons/Character.md) (1), [CharacterCustomization](../addons/CharacterCustomization.md) (1), [PreGame/Character](../addons/PreGame-Character.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="m-getmanaregenincombat"></a>
### GetManaRegenInCombat

`Unit:GetManaRegenInCombat() → Float`

*Docs flags:* Deprecated, Incomplete

Returns the amount of Focus the unit regens during combat

**Returns** *Float* — The amount of Focus the unit regens in combat

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmanaregennoncombat"></a>
### GetManaRegenNonCombat

`Unit:GetManaRegenNonCombat() → Float`

*Docs flags:* Deprecated, Incomplete

The amount of Focus the unit regens outside of combat

**Returns** *Float* — The amount of Focus the unit regens outside of combat

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getabsorptionvalue"></a>
### GetAbsorptionValue

`Unit:GetAbsorptionValue() → Integer`

*Docs flags:* Incomplete

Returns the character's current absorption value. If the unit loses whatever effect gave them absorption, this will return any unused absorption even though the max absorption value is 0.

**Returns** *Integer* — The character's current absorption value.

*Used by shipped addons:* 3 call sites in 3 addons: [Nameplates](../addons/Nameplates.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getabsorptionmax"></a>
### GetAbsorptionMax

`Unit:GetAbsorptionMax() → Integer`

*Docs flags:* Incomplete

Returns the current maximum absorption amount for the character. If the character has nothing giving them absorption, this returns 0. If the unit has no health bar, this returns nil.

**Returns** *Integer* — The character's maximum absorption amount

*Used by shipped addons:* 3 call sites in 3 addons: [Nameplates](../addons/Nameplates.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getgroupvalue"></a>
### GetGroupValue

`Unit:GetGroupValue() → Integer`

*Docs flags:* Incomplete

Returns the cluster's difficulty value

**Returns** *Integer*

*Developer note (from the docs):* How is this different from the cluster's difficulty? What does the return value correspond with?

*Used by shipped addons:* 2 call sites in 2 addons: [TargetFrame](../addons/TargetFrame.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getclustercontributionvalue"></a>
### GetClusterContributionValue

`Unit:GetClusterContributionValue()`

*Docs flags:* Incomplete

*Developer note (from the docs):* Unknown. Will have to speak with designers on this one

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getachievementpoints"></a>
### GetAchievementPoints

`Unit:GetAchievementPoints() → Integer`

*Docs flags:* Deprecated, Incomplete

Returns the character's achievement points.

**Returns** *Integer* — The number of achievement points the character has earned.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-hastextbubble"></a>
### HasTextBubble

`Unit:HasTextBubble() → Boolean`

*Docs flags:* Incomplete

A function that determines whether or not the unit has a text bubble over their head

**Returns** *Boolean* — Whether or not the unit has a text bubble over their head

*Used by shipped addons:* 1 call site in 1 addon: [PathExplorerContent](../addons/PathExplorerContent.md) (1).

<a id="m-addtextbubble"></a>
### AddTextBubble

`Unit:AddTextBubble()`

*Docs flags:* Incomplete

Adds a text bubble above the unit with the specified text

| Parameter | Type | Description |
|---|---|---|
| `None` | String | The text to put in the text bubble |

*Client binary trace:* fires [UnitTextBubbleCreate](../events/U.md#ev-unittextbubblecreate).

*Used by shipped addons:* 1 call site in 1 addon: [ChatLog](../addons/ChatLog.md) (1).

<a id="m-isoccluded"></a>
### IsOccluded

`Unit:IsOccluded() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is currently hidden behind an object or terrain

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getccstatetimeremaining"></a>
### GetCCStateTimeRemaining

`Unit:GetCCStateTimeRemaining() → Integer`

*Docs flags:* Incomplete

Returns the remaining time that the unit is under crowd control effects

**Returns** *Integer* — The remaining time the unit has to spend in a crowd control state (in milliseconds)

*Used by shipped addons:* 3 call sites in 2 addons: [TargetFrame](../addons/TargetFrame.md) (2), [Nameplates](../addons/Nameplates.md) (1).

<a id="m-getbuffs"></a>
### GetBuffs

`Unit:GetBuffs() → Table`

*Docs flags:* Incomplete

Returns a table containing all of the positive and negative buffs on the unit

**Returns** *Table* — A table containing information on all of the positive and negative buffs on the unit
  - `arHarmful` *Table[]* — An array containing info on all of the debuffs on the unit
  - `arBeneficial` *Table[]* — An array containing info on all of the beneficial buffs on the unit

*Used by shipped addons:* 1 call site in 1 addon: [ClassResources](../addons/ClassResources.md) (1).

<a id="m-getinterruptarmorvalue"></a>
### GetInterruptArmorValue

`Unit:GetInterruptArmorValue() → Integer`

*Docs flags:* Incomplete

The amount of interrupt armor currently on the unit

**Returns** *Integer* — The amount of interrupt armor currently on the unit

*Used by shipped addons:* 4 call sites in 2 addons: [CombatLog](../addons/CombatLog.md) (3), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getinterruptarmormax"></a>
### GetInterruptArmorMax

`Unit:GetInterruptArmorMax() → Integer`

*Docs flags:* Incomplete

Returns the maximum amount of interrupt armor the unit can have

**Returns** *Integer* — The maximum amount of interrupt armor for the unit

*Used by shipped addons:* 2 call sites in 1 addon: [TargetFrame](../addons/TargetFrame.md) (2).

<a id="m-shouldshownameplate"></a>
### ShouldShowNamePlate

`Unit:ShouldShowNamePlate() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit's nameplate should be shown.

**Returns** *Boolean* — Determines whether or not the unit's nameplate should be shown

*Used by shipped addons:* 4 call sites in 2 addons: [Nameplates](../addons/Nameplates.md) (3), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getvendorgroups"></a>
### GetVendorGroups

`Unit:GetVendorGroups() → Table[]`

*Docs flags:* Incomplete

Returns a table with item categories for a vendor. If this unit is not a vendor, this table is empty

**Returns** *Table[]*
  - `idGroup` *Integer* — The group's ID number
  - `strName` *String* — The group's name

*Used by shipped addons:* 1 call site in 1 addon: [Vendor](../addons/Vendor.md) (1).

<a id="m-getrepturninitems"></a>
### GetRepTurninItems

`Unit:GetRepTurninItems() → Table[]`

*Docs flags:* Incomplete

Returns information on what items the player is carrying that can count as reputation for the given unit's faction

**Returns** *Table[]* — An array containing information on each of the items that the player is holding that can be turned in for reputation
  - `idRep` *Integer* — The faction the player would gain reputation with
  - `nRepAmount` *Integer* — The amount of reputation the item is worth
  - `itemRequired` *Item* — The item that can be turned in for reputation

*Developer note (from the docs):* Not currently used in UI

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettrainertradeskills"></a>
### GetTrainerTradeskills

`Unit:GetTrainerTradeskills() → Table[]`

*Docs flags:* Incomplete

Returns a list of tradeskills available at the trainer. If the unit is not a tradeskill trainer, this returns nil.

**Returns** *Table[]* — The name and ID of each tradeskill available
  - `eTradeskillId` *Integer* — The ID number of the tradeskill. This number corresponds with the CraftingLib.CodeEnumTradeskill
  - `strName` *String* — The name of the tradeskill

*Used by shipped addons:* 1 call site in 1 addon: [TradeskillTrainer](../addons/TradeskillTrainer.md) (1).

<a id="m-getcraftingstationtradeskills"></a>
### GetCraftingStationTradeskills

`Unit:GetCraftingStationTradeskills() → Table[]`

*Docs flags:* Incomplete

Returns a list of tradeskills that can be used at this crafting station. Returns nil if the unit is not a crafting station

**Returns** *Table[]* — This array will contain info on every tradeskill that can be used at this station
  - `eTradeskillId` *Integer* — The ID number of the tradeskill. This value corresponds with the CraftingLib.CodeEnumTradeskill enum
  - `strName` *String* — The name of the tradeskill

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getleveldifferential"></a>
### GetLevelDifferential

`Unit:GetLevelDifferential(unitTarget) → Integer`

*Docs flags:* Incomplete

Returns an integer representing the unit's level differential with the specified unit

| Parameter | Type | Description |
|---|---|---|
| `unitTarget` | unit | The unit that the source unit is being compared to |

**Returns** *Integer* — An integer representing the level differential between the source unit and the target. This value corresponds with the CodeEnumLevelDifferential enum

*Used by shipped addons:* 2 call sites in 2 addons: [Nameplates](../addons/Nameplates.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getconvalue"></a>
### GetConValue

`Unit:GetConValue() → Integer`

*Docs flags:* Incomplete

Returns the integer representing the level difference between the player and the unit

**Returns** *Integer* — The integer representing the level difference between the player and the unit. This value corresponds with the CodeEnumLevelDifferentialAttribute enum

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getinventoryitems"></a>
### GetInventoryItems

`Unit:GetInventoryItems() → Table[]`

*Docs flags:* Incomplete

Returns a list of the player's inventory items. Calling this on anyone but the current player returns an empty table.

**Returns** *Table[]* — An array containing player's items and the corresponding bag slot that they are found in
  - `nBagSlot` *Integer* — The bag slot where the item is found
  - `itemInBag` *Item* — The item in the player's inventory

*Used by shipped addons:* 9 call sites in 6 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (2), [Inventory](../addons/Inventory.md) (2), [Vendor](../addons/Vendor.md) (2), [Costumes](../addons/Costumes.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [XPBar](../addons/XPBar.md) (1).

<a id="m-lockinventoryslot"></a>
### LockInventorySlot

`Unit:LockInventorySlot(nLocation)`

*Docs flags:* Incomplete

Locks the specified inventory slot for the current player

| Parameter | Type | Description |
|---|---|---|
| `nLocation` | Integer | The inventory slot that should be locked |

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="m-unlockinventoryslot"></a>
### UnlockInventorySlot

`Unit:UnlockInventorySlot(nInventoryLocation)`

*Docs flags:* Incomplete

Unlocks the specified inventory slot for the player.

| Parameter | Type | Description |
|---|---|---|
| `nInventoryLocation` | Integer | The inventory slot number that should be unlocked |

*Used by shipped addons:* 3 call sites in 1 addon: [Mail](../addons/Mail.md) (3).

<a id="m-isinventoryslotlocked"></a>
### IsInventorySlotLocked

`Unit:IsInventorySlotLocked(nLocation) → Boolean`

*Docs flags:* Incomplete

Determines whether or not the specified inventory slot is locked

| Parameter | Type | Description |
|---|---|---|
| `nLocation` | Integer | The inventory location of the item |

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-unlockallinventoryslots"></a>
### UnlockAllInventorySlots

`Unit:UnlockAllInventorySlots()`

*Docs flags:* Incomplete

Removes the locked state from all of the player's inventory slots.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsupplysatchelitems"></a>
### GetSupplySatchelItems

`Unit:GetSupplySatchelItems() → Table[]`

*Docs flags:* Incomplete

Returns a list of items and information on the contents of the player's Supply Satchel. Note, this returns an empty table if this is called on someone other than the player

**Returns** *Table[]*
  - `idLocation` *Integer* — The item's location in the Supply Satchel
  - `itemMaterial` *Item* — The item itself
  - `nCount` *Integer* — The amount of the item that the player owns

*Used by shipped addons:* 3 call sites in 2 addons: [SupplySatchel](../addons/SupplySatchel.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1).

<a id="m-showhintarrow"></a>
### ShowHintArrow

`Unit:ShowHintArrow()`

*Docs flags:* Incomplete

Places a guide arrow above the player's head that points them in the direction of the unit that called the function.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ispubliceventhub"></a>
### IsPublicEventHub

`Unit:IsPublicEventHub() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is a Settler Infrastructure

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getguildname"></a>
### GetGuildName

`Unit:GetGuildName() → String`

*Docs flags:* Incomplete

Returns the unit's guild's name. Note that this will specifically get the guild and not other guild types such as warparties, circles, or arena teams.

**Returns** *String* — The name of the player's guild

*Used by shipped addons:* 3 call sites in 2 addons: [Character](../addons/Character.md) (2), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getguildtype"></a>
### GetGuildType

`Unit:GetGuildType() → Integer`

*Docs flags:* Incomplete

Returns the unit's guild type

**Returns** *Integer*

*Developer note (from the docs):* What should this return? The type of the guild that's on their nameplate?

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-isinyourgroup"></a>
### IsInYourGroup

`Unit:IsInYourGroup() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the given unit is in the player's group

**Returns** *Boolean*

*Used by shipped addons:* 14 call sites in 9 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (3), [RaidFrameBase](../addons/RaidFrameBase.md) (3), [Nameplates](../addons/Nameplates.md) (2), [MatchMaker](../addons/MatchMaker.md) (1), [MiniMap](../addons/MiniMap.md) (1), [TargetFrame](../addons/TargetFrame.md) (1), [ToolTips](../addons/ToolTips.md) (1), [Who](../addons/Who.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-ispvpflagged"></a>
### IsPvpFlagged

`Unit:IsPvpFlagged() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is flagged for PvP

**Returns** *Boolean*

*Used by shipped addons:* 12 call sites in 4 addons: [TargetFrame](../addons/TargetFrame.md) (5), [ToolTips](../addons/ToolTips.md) (3), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2), [Nameplates](../addons/Nameplates.md) (2).

<a id="m-istagged"></a>
### IsTagged

`Unit:IsTagged() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit has been tagged

**Returns** *Boolean*

*Used by shipped addons:* 2 call sites in 2 addons: [Nameplates](../addons/Nameplates.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-istaggedbyme"></a>
### IsTaggedByMe

`Unit:IsTaggedByMe() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the current unit was tagged by the player

**Returns** *Boolean*

*Used by shipped addons:* 2 call sites in 2 addons: [Nameplates](../addons/Nameplates.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-issoftkill"></a>
### IsSoftKill

`Unit:IsSoftKill() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is eligible for open tagging.

**Returns** *Boolean*

*Used by shipped addons:* 2 call sites in 2 addons: [Nameplates](../addons/Nameplates.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getunitraceid"></a>
### GetUnitRaceId

`Unit:GetUnitRaceId() → Integer`

*Docs flags:* Incomplete

Returns the ID number for the unit's race

**Returns** *Integer* — The race's ID number. This value corresponds with the GameLib.CodeEnumRace enum

*Developer note (from the docs):* Why do we have a GetRaceID and GetUnitRaceId?

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getassaultpower"></a>
### GetAssaultPower

`Unit:GetAssaultPower() → Integer`

*Docs flags:* Incomplete

Returns the player's current Assault Power

**Returns** *Integer* — The player's Assault Power

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getassaultandsupportpowersoftcap"></a>
### GetAssaultAndSupportPowerSoftcap

`Unit:GetAssaultAndSupportPowerSoftcap() → Integer`

*Docs flags:* Incomplete

Returns the softcap for Assault and Support power

**Returns** *Integer* — The current softcap for both Assault and Support power

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstrikethroughchance"></a>
### GetStrikethroughChance

`Unit:GetStrikethroughChance() → Float`

*Docs flags:* Incomplete

Returns the unit's strikethrough chance

**Returns** *Float* — The percent chance the unit has to not have the target deflect the attack

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getcritchance"></a>
### GetCritChance

`Unit:GetCritChance() → Float`

*Docs flags:* Incomplete

Returns the chance that the unit's attacks will be a critical hit

**Returns** *Float* — The chance that the unit's attacks will be a critical hit

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getcritseverity"></a>
### GetCritSeverity

`Unit:GetCritSeverity() → Float`

*Docs flags:* Incomplete

Returns how much extra damage is done when one of the unit's abilities lands a critical hit

**Returns** *Float* — The amount of extra damage that is done when the unit lands a critical hit

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getdeflectchance"></a>
### GetDeflectChance

`Unit:GetDeflectChance() → Float`

*Docs flags:* Incomplete

Returns the unit's chance to deflect attacks

**Returns** *Float* — The unit's chance to deflect attacks

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getdeflectcritchance"></a>
### GetDeflectCritChance

`Unit:GetDeflectCritChance() → Float`

*Docs flags:* Incomplete

The unit's chance to deflect critical hits

**Returns** *Float* — The unit's chance to deflect critical hits

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getphysicalmitigation"></a>
### GetPhysicalMitigation

`Unit:GetPhysicalMitigation() → Float`

*Docs flags:* Incomplete

Returns the unit's physical mitigation percent

**Returns** *Float* — The percent of physical damage that is mitigated by the unit

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-gettechmitigation"></a>
### GetTechMitigation

`Unit:GetTechMitigation() → Float`

*Docs flags:* Incomplete

Returns the percent of tech damage that is mitigated by the unit

**Returns** *Float* — The percent of tech damage that is mitigated by the unit

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getmagicmitigation"></a>
### GetMagicMitigation

`Unit:GetMagicMitigation() → Float`

*Docs flags:* Incomplete

Returns the unit's magic resistance

**Returns** *Float* — The percentage of magic abilities that are mitigated by the unit

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getalternatetarget"></a>
### GetAlternateTarget

`Unit:GetAlternateTarget() → Unit`

*Docs flags:* Incomplete

Gets the unit's current focus target

**Returns** *Unit* — The unit currently set as the player's focus target

*Used by shipped addons:* 3 call sites in 2 addons: [TargetFrame](../addons/TargetFrame.md) (2), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="m-isscaled"></a>
### IsScaled

`Unit:IsScaled() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is scaled to the player's level

**Returns** *Boolean*

*Used by shipped addons:* 3 call sites in 2 addons: [TargetFrame](../addons/TargetFrame.md) (2), [Nameplates](../addons/Nameplates.md) (1).

<a id="m-getsupportpower"></a>
### GetSupportPower

`Unit:GetSupportPower() → Float`

*Docs flags:* Incomplete

Returns the unit's support power

**Returns** *Float* — The unit's support power

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-gettargetoftarget"></a>
### GetTargetOfTarget

`Unit:GetTargetOfTarget() → Unit`

*Docs flags:* Incomplete

Returns the target of the unit being targeted by the calling unit

**Returns** *Unit* — The target of the unit being targeted by the calling unit

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getinfo"></a>
### GetInfo

`Unit:GetInfo()`

*Docs flags:* Incomplete

*Developer note (from the docs):* This should be deleted in the code

*Used by shipped addons:* 51 call sites in 3 addons: [MatchMaker](../addons/MatchMaker.md) (45), [Leaderboards](../addons/Leaderboards.md) (3), [WelcomeWindow](../addons/WelcomeWindow.md) (3).

<a id="m-getpvpdefenserating"></a>
### GetPvPDefenseRating

`Unit:GetPvPDefenseRating() → Float`

*Docs flags:* Incomplete

Returns the unit's PvP Defense Rating

**Returns** *Float* — The unit's PvP Defense Rating

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpvpoffenserating"></a>
### GetPvPOffenseRating

`Unit:GetPvPOffenseRating() → Float`

*Docs flags:* Incomplete

Returns the unit's PvP Offense Rating

**Returns** *Float* — The unit's PvP Offense Rating

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpvpdefensepercent"></a>
### GetPvPDefensePercent

`Unit:GetPvPDefensePercent() → Float`

*Docs flags:* Incomplete

Returns the percent of damage that is mitigated during PvP

**Returns** *Float* — The percent of damage that is mitigated during PvP

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpvpoffensepercent"></a>
### GetPvPOffensePercent

`Unit:GetPvPOffensePercent() → Float`

*Docs flags:* Incomplete

Returns the percent of extra damage the player does in PvP

**Returns** *Float* — The percent of extra damage the unit does in PvP

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setalternatetarget"></a>
### SetAlternateTarget

`Unit:SetAlternateTarget(unitNewFocus)`

*Docs flags:* Incomplete

Changes the player's focus target to the specified unit. Clear the focus target by passing in nil.

| Parameter | Type | Description |
|---|---|---|
| `unitNewFocus` | Unit | The unit that is set as the new focus target. |

*Client binary trace:* fires [AlternateTargetUnitChanged](../events/A.md#ev-alternatetargetunitchanged).

*Used by shipped addons:* 3 call sites in 2 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-ismyghost"></a>
### IsMyGhost

`Unit:IsMyGhost() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the selected unit is the player's own ghost

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcommodityitems"></a>
### GetCommodityItems

`Unit:GetCommodityItems() → Item`

*Docs flags:* Incomplete

Returns list of the player's commodity items. This does not work for NPCs

**Returns** *Item* — An array of commodity items in the player's inventory

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getauctionableitems"></a>
### GetAuctionableItems

`Unit:GetAuctionableItems() → itemSellable[]`

*Docs flags:* Incomplete

Gets a list of all the items the player can throw up on the Auction House

**Returns** *itemSellable[]* — An array of items that the player is able to sell on the Auction House

*Used by shipped addons:* 1 call site in 1 addon: [MarketplaceAuction](../addons/MarketplaceAuction.md) (1).

<a id="m-isignored"></a>
### IsIgnored

`Unit:IsIgnored() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the selected player is ignored

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isrival"></a>
### IsRival

`Unit:IsRival() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is a rival

**Returns** *Boolean*

*Used by shipped addons:* 2 call sites in 2 addons: [RewardIcons](../addons/RewardIcons.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-isfriend"></a>
### IsFriend

`Unit:IsFriend() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is a friend. This does not include account level friends

**Returns** *Boolean*

*Used by shipped addons:* 2 call sites in 2 addons: [RewardIcons](../addons/RewardIcons.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-isvisibleoncurrentzoneminimap"></a>
### IsVisibleOnCurrentZoneMinimap

`Unit:IsVisibleOnCurrentZoneMinimap() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is currently in the same section of the map and in the same instance

**Returns** *Boolean*

*Used by shipped addons:* 2 call sites in 2 addons: [MiniMap](../addons/MiniMap.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-settargetmarker"></a>
### SetTargetMarker

`Unit:SetTargetMarker(nMarker)`

*Docs flags:* Incomplete

Places the specified target marker above the unit.

| Parameter | Type | Description |
|---|---|---|
| `nMarker` | Integer | The integer representing which target marker to assign to the unit |

*Client binary trace:* sends `ClientGroupMarkUnit` (0x432).

*Used by shipped addons:* 2 call sites in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2).

<a id="m-gettargetmarker"></a>
### GetTargetMarker

`Unit:GetTargetMarker() → Integer`

*Docs flags:* Incomplete

Returns a number representing the target marker on the unit

**Returns** *Integer* — A number representing the target marker on the unit

*Used by shipped addons:* 3 call sites in 2 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-cleartargetmarker"></a>
### ClearTargetMarker

`Unit:ClearTargetMarker() → Boolean`

*Docs flags:* Incomplete

Removes a target marker from the unit

**Returns** *Boolean* — Whether or not the function finished successfully

*Client binary trace:* sends `ClientGroupMarkUnit` (0x432).

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="m-ismounted"></a>
### IsMounted

`Unit:IsMounted() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is riding a mount

**Returns** *Boolean*

*Used by shipped addons:* 7 call sites in 3 addons: [CombatLog](../addons/CombatLog.md) (5), [PathTracker](../addons/PathTracker.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getmountmaxhealth"></a>
### GetMountMaxHealth

`Unit:GetMountMaxHealth() → Integer`

*Docs flags:* Incomplete

The maximum health of the mount that the unit is riding

**Returns** *Integer* — The maximum health of the mount that the unit is riding

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmounthealth"></a>
### GetMountHealth

`Unit:GetMountHealth() → Integer`

*Docs flags:* Incomplete

Returns the current health of the mount that the unit is riding

**Returns** *Integer* — The current health of the omount that the unit is riding

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getheading"></a>
### GetHeading

`Unit:GetHeading() → Float`

*Docs flags:* Incomplete

Returns the heading of the unit

**Returns** *Float* — The heading of the unit in degrees.

*Developer note (from the docs):* What is this? In degrees?

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getfacing"></a>
### GetFacing

`Unit:GetFacing() → Table`

*Docs flags:* Incomplete

Returns the direction the unit is facing, in x,y,z coordinates.

**Returns** *Table*
  - `x` *Float* 
  - `y` *Float* 
  - `z` *Float* 

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbaselifesteal"></a>
### GetBaseLifesteal

`Unit:GetBaseLifesteal() → Float`

*Docs flags:* Deprecated, Incomplete

Gets the unit's base life-steal amount

**Returns** *Float* — The base amount of life-steal the unit has

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcooldownreductionmodifier"></a>
### GetCooldownReductionModifier

`Unit:GetCooldownReductionModifier() → Integer`

*Docs flags:* Incomplete

The modifier that the unit's cooldowns are reduced by

**Returns** *Integer* — The unit's cooldowns are reduced by this amount

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getmanacostmodifier"></a>
### GetManaCostModifier

`Unit:GetManaCostModifier() → Float`

*Docs flags:* Deprecated, Incomplete

Returns the current modifier to the mana cost of the unit's abilities

**Returns** *Float* — The modifier to the mana cost of the unit's abilities

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getignorearmorbase"></a>
### GetIgnoreArmorBase

`Unit:GetIgnoreArmorBase() → Float`

*Docs flags:* Deprecated, Incomplete

Returns unit's armor penetration percent

**Returns** *Float* — The unit's armor penetration percent

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getignoreshieldbase"></a>
### GetIgnoreShieldBase

`Unit:GetIgnoreShieldBase() → Float`

*Docs flags:* Incomplete

Returns the unit's shield penetration percent

**Returns** *Float* — The unit's shield penetration percent

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getshieldregenpct"></a>
### GetShieldRegenPct

`Unit:GetShieldRegenPct() → Float`

*Docs flags:* Incomplete

Returns the percent of the unit's maximum shields that are regenerated each tic

**Returns** *Float* — The percent of the unit's maximum shields that are regenerated each tic

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getshieldreboottime"></a>
### GetShieldRebootTime

`Unit:GetShieldRebootTime() → Float`

*Docs flags:* Incomplete

Returns the amount of time the unit needs to go without taking damage before their shields start to regenerate

**Returns** *Float* — The amount of time between shield regen tics

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getshieldticktime"></a>
### GetShieldTickTime

`Unit:GetShieldTickTime() → Float`

*Docs flags:* Incomplete

Returns the intervals at which the unit's shields regenerate, in seconds

**Returns** *Float* — The intervals at which the unit's shields regenerate, in seconds.

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getccdurationmodifier"></a>
### GetCCDurationModifier

`Unit:GetCCDurationModifier() → Integer`

*Docs flags:* Incomplete

Returns any modifiers to Crowd Control duration on the player.

**Returns** *Integer* — The crowd control duration modifier on the player

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-isvisibleinstanceportal"></a>
### IsVisibleInstancePortal

`Unit:IsVisibleInstancePortal() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is an instance portal and if it is visible

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getinstanceportallevelrange"></a>
### GetInstancePortalLevelRange

`Unit:GetInstancePortalLevelRange() → Table`

*Docs flags:* Incomplete

Returns the level range for an instance inside an instance portal. Returns nil if the unit is not an instance portal.

**Returns** *Table*
  - `nMinLevel` *Integer* — The minimum level for the instance
  - `nMaxLevel` *Integer* — The maximum level for the instance. Players above this level will be scaled to this level inside the instance

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getinstanceportalcompletiontime"></a>
### GetInstancePortalCompletionTime

`Unit:GetInstancePortalCompletionTime() → Integer`

*Docs flags:* Incomplete

Returns the expected completion time of the instance inside an instance portal

**Returns** *Integer* — The expected completion time of the instance, in minutes

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getinstanceportalremainingtime"></a>
### GetInstancePortalRemainingTime

`Unit:GetInstancePortalRemainingTime() → Integer`

*Docs flags:* Incomplete

The group's remaining time to finish an instance.

**Returns** *Integer* — The group's remaining time to finish an instance, in seconds

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-isshieldoverloaded"></a>
### IsShieldOverloaded

`Unit:IsShieldOverloaded()`

*Docs flags:* Incomplete

Determines whether or not the unit's shields are overloaded

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ismentoring"></a>
### IsMentoring

`Unit:IsMentoring() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the selected unit is mentoring another player

**Returns** *Boolean*

*Used by shipped addons:* 4 call sites in 3 addons: [GroupFrame](../addons/GroupFrame.md) (2), [Character](../addons/Character.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-israllied"></a>
### IsRallied

`Unit:IsRallied() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit's level has been fixed due to rallying

**Returns** *Boolean*

*Used by shipped addons:* 1 call site in 1 addon: [XPBar](../addons/XPBar.md) (1).

<a id="m-getloot"></a>
### GetLoot

`Unit:GetLoot() → Table[]`

*Docs flags:* Incomplete

Returns a list of dropped loot that belongs to the player

**Returns** *Table[]* — There are multiple combinations of variables found in the table. Each combination is dependant on which type
  - `None` *Table* — This contains all of the variables for items that can be looted
  - `None` *Table* — This table contains all the variables for money loot drops
  - `None` *Table* — This table contains all the variables for virtual items that are looted
  - `None` *Table* — This table contains all the variables for spell effects that are dropped, such as from Scientist scans.

*Used by shipped addons:* 2 call sites in 2 addons: [HUDAlerts](../addons/HUDAlerts.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="m-canbeharvestedby"></a>
### CanBeHarvestedBy

`Unit:CanBeHarvestedBy(unitPlayer) → Boolean`

*Docs flags:* Incomplete

Returns whether or not the player can harvest the selected unit. Returns false if the unit is not a harvestable unit.

| Parameter | Type | Description |
|---|---|---|
| `unitPlayer` | Unit | The function checks against this unit's tradeskills to see if the calling unit is harvestable |

**Returns** *Boolean* — Whether or not the unit can be harvested by the unit that was passed in

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="m-getharvestrequiredtradeskillname"></a>
### GetHarvestRequiredTradeskillName

`Unit:GetHarvestRequiredTradeskillName() → String`

*Docs flags:* Incomplete

Returns the name of the tradeskill required to harvest a node. Note, some units are labeled as "Harvestable", but do not require a tradeskill and generally do not provide materials.

**Returns** *String* — The name of the tradeskill required to harvest the node.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getharvestrequiredtradeskilltier"></a>
### GetHarvestRequiredTradeskillTier

`Unit:GetHarvestRequiredTradeskillTier() → Integer`

*Docs flags:* Incomplete

Returns the tier of the tradeskill required to harvest a node. Note that there are some nodes that are labeled as "Harvest", but do not require a tradeskill. These nodes do not provide mats.

**Returns** *Integer* — The tradeskill tier required to harvest the node

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-issettlerimprovement"></a>
### IsSettlerImprovement

`Unit:IsSettlerImprovement() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the unit is a settler improvement

**Returns** *Boolean*

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-issettlerreward"></a>
### IsSettlerReward

`Unit:IsSettlerReward()`

*Docs flags:* Incomplete

Determines whether or not the unit is a settler improvement with a reward

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getsettlerrewardname"></a>
### GetSettlerRewardName

`Unit:GetSettlerRewardName()`

*Docs flags:* Incomplete

*Developer note (from the docs):* Unknown. It's used in tooltips, but I can't seem to find anything that is one.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getsettlerimprovementinfo"></a>
### GetSettlerImprovementInfo

`Unit:GetSettlerImprovementInfo() → Table`

*Docs flags:* Incomplete

Returns information on Settler Improvements. Returns an empty table if the unit is not a Settler Improvment

**Returns** *Table*
  - `arOwnerNames` *String[]* — A list of the people who help build and maintain this improvement
  - `bIsInfiniteDuration` *Boolean* — Whether or not the improvement lasts forever
  - `nRemainingTime` *Integer* — Returns the remaining duration on the improvement in seconds
  - `arTiers` *Table[]* — A list of the various tiers of the improvement

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-isfriendlywarplotstructure"></a>
### IsFriendlyWarplotStructure

`Unit:IsFriendlyWarplotStructure() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the selected unit is both a warplot plug and if it's friendly

**Returns** *Boolean* — Returns true if both the unit is a plug and if it is friendly

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getcurrentwarplottier"></a>
### GetCurrentWarplotTier

`Unit:GetCurrentWarplotTier() → Integer`

*Docs flags:* Incomplete

Returns the tier of a Warplot plug. If this is called for any unit other than a Warplot plug, this returns nil.

**Returns** *Integer* — The current tier of a Warplot plug

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-canupgradewarplotstructure"></a>
### CanUpgradeWarplotStructure

`Unit:CanUpgradeWarplotStructure() → Boolean`

*Docs flags:* Incomplete

Returns whether or not a character has permissions to upgrade a warplot structure during a match

**Returns** *Boolean* — Whether or not the player has permissions to upgrade structures

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getcurrentwarplotupgradecost"></a>
### GetCurrentWarplotUpgradeCost

`Unit:GetCurrentWarplotUpgradeCost() → Integer`

*Docs flags:* Incomplete

Returns the number of Nanopacks needed to upgrade the selected Warplot plug. This returns nil if called from any unit that is not a Warplot plug.

**Returns** *Integer* — The number of Nanopacks needed to upgrade the selected Warplot plug.

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-isaccountfriend"></a>
### IsAccountFriend

`Unit:IsAccountFriend() → Boolean`

*Docs flags:* Incomplete

Determines whether or not the specified unit is an Account Friend

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getunitmount"></a>
### GetUnitMount

`Unit:GetUnitMount() → Unit`

*Docs flags:* Incomplete

Returns the unit's mount

**Returns** *Unit* — The unit's current mount

*Used by shipped addons:* 1 call site in 1 addon: [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-inspect"></a>
### Inspect

`Unit:Inspect()`

*Docs flags:* Incomplete

Performs the Inspect action on the given unit. This will cause the Inspect event to be fired

*Client binary trace:* sends `ClientInspectPlayerRequest` (0x552).

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="m-getunitowner"></a>
### GetUnitOwner

`Unit:GetUnitOwner() → Unit`

*Docs flags:* Incomplete

Returns the owner of a pet.

**Returns** *Unit* — The unit who owns the pet

*Used by shipped addons:* 5 call sites in 3 addons: [TargetFrame](../addons/TargetFrame.md) (3), [FloatText](../addons/FloatText.md) (1), [Nameplates](../addons/Nameplates.md) (1).

<a id="m-getvehicle"></a>
### GetVehicle

`Unit:GetVehicle() → Unit`

Returns the vehicle the unit is currently riding

**Returns** *Unit* — The vehicle that the unit is riding

*Used by shipped addons:* 3 call sites in 1 addon: [TargetFrame](../addons/TargetFrame.md) (3).

<a id="m-isincombat"></a>
### IsInCombat

`Unit:IsInCombat()`

*Docs flags:* Incomplete

*Used by shipped addons:* 41 call sites in 14 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (10), [ClassResources](../addons/ClassResources.md) (7), [TargetFrame](../addons/TargetFrame.md) (4), [ToolTips](../addons/ToolTips.md) (4), [Abilities](../addons/Abilities.md) (2), [CastBar](../addons/CastBar.md) (2), [PathFrame](../addons/PathFrame.md) (2), [RecallFrame](../addons/RecallFrame.md) (2), [SprintMeter](../addons/SprintMeter.md) (2), [XPBar](../addons/XPBar.md) (2), [AbilityAMPs](../addons/AbilityAMPs.md) (1), [PlayerPath](../addons/PlayerPath.md) (1) …and 2 more.

<a id="m-getrechargeableitems"></a>
### GetRechargeableItems

`Unit:GetRechargeableItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isinvehicle"></a>
### IsInVehicle

`Unit:IsInVehicle()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 2 addons: [TargetFrame](../addons/TargetFrame.md) (4), [ActionBarFrame](../addons/ActionBarFrame.md) (3).

<a id="m-shoulddisplaymounthealth"></a>
### ShouldDisplayMountHealth

`Unit:ShouldDisplayMountHealth()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`Unit:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpvpdamageo"></a>
### GetPvPDamageO

`Unit:GetPvPDamageO()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getpvpdamagei"></a>
### GetPvPDamageI

`Unit:GetPvPDamageI()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Character](../addons/Character.md) (2).

<a id="m-getpvphealingo"></a>
### GetPvPHealingO

`Unit:GetPvPHealingO()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getpvphealingi"></a>
### GetPvPHealingI

`Unit:GetPvPHealingI()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Character](../addons/Character.md) (2).

<a id="m-getpvpdefenseo"></a>
### GetPvPDefenseO

`Unit:GetPvPDefenseO()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getpvpdefensei"></a>
### GetPvPDefenseI

`Unit:GetPvPDefenseI()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Character](../addons/Character.md) (2).

<a id="m-getminimapmarkers"></a>
### GetMiniMapMarkers

`Unit:GetMiniMapMarkers()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [MiniMap](../addons/MiniMap.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="m-prepareinfractionreport"></a>
### PrepareInfractionReport

`Unit:PrepareInfractionReport()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-israre"></a>
### IsRare

`Unit:IsRare()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [TargetFrame](../addons/TargetFrame.md) (2).

<a id="m-getccstatetotaltime"></a>
### GetCCStateTotalTime

`Unit:GetCCStateTotalTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-cangrantxp"></a>
### CanGrantXp

`Unit:CanGrantXp()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestrealmname"></a>
### RequestRealmName

`Unit:RequestRealmName()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientRealmInfoRequest` (0x59C).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-creaturerisk"></a>
### CreatureRisk

`Unit:CreatureRisk()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getfocus"></a>
### GetFocus

`Unit:GetFocus()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 2 addons: [ClassResources](../addons/ClassResources.md) (3), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="m-getmaxfocus"></a>
### GetMaxFocus

`Unit:GetMaxFocus()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 3 addons: [ClassResources](../addons/ClassResources.md) (3), [Character](../addons/Character.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="m-getfocusregenincombat"></a>
### GetFocusRegenInCombat

`Unit:GetFocusRegenInCombat()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getfocusregenratingpercent"></a>
### GetFocusRegenRatingPercent

`Unit:GetFocusRegenRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getfocusregennoncombat"></a>
### GetFocusRegenNonCombat

`Unit:GetFocusRegenNonCombat()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmultihitchance"></a>
### GetMultiHitChance

`Unit:GetMultiHitChance()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getmultihitrating"></a>
### GetMultiHitRating

`Unit:GetMultiHitRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmultihitratingpercent"></a>
### GetMultiHitRatingPercent

`Unit:GetMultiHitRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmultihitamount"></a>
### GetMultiHitAmount

`Unit:GetMultiHitAmount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getmultihitamountrating"></a>
### GetMultiHitAmountRating

`Unit:GetMultiHitAmountRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmultihitamountratingpercent"></a>
### GetMultiHitAmountRatingPercent

`Unit:GetMultiHitAmountRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcriticalmitigation"></a>
### GetCriticalMitigation

`Unit:GetCriticalMitigation()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getcriticalmitigationrating"></a>
### GetCriticalMitigationRating

`Unit:GetCriticalMitigationRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcriticalmitigationratingpercent"></a>
### GetCriticalMitigationRatingPercent

`Unit:GetCriticalMitigationRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getintensity"></a>
### GetIntensity

`Unit:GetIntensity()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getintensityrating"></a>
### GetIntensityRating

`Unit:GetIntensityRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getintensityratingpercent"></a>
### GetIntensityRatingPercent

`Unit:GetIntensityRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getvigor"></a>
### GetVigor

`Unit:GetVigor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getvigorrating"></a>
### GetVigorRating

`Unit:GetVigorRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getvigorratingpercent"></a>
### GetVigorRatingPercent

`Unit:GetVigorRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getglanceamount"></a>
### GetGlanceAmount

`Unit:GetGlanceAmount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getglanceamountrating"></a>
### GetGlanceAmountRating

`Unit:GetGlanceAmountRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getglanceamountratingpercent"></a>
### GetGlanceAmountRatingPercent

`Unit:GetGlanceAmountRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getglancechance"></a>
### GetGlanceChance

`Unit:GetGlanceChance()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getglancerating"></a>
### GetGlanceRating

`Unit:GetGlanceRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getglanceratingpercent"></a>
### GetGlanceRatingPercent

`Unit:GetGlanceRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getarmorpierce"></a>
### GetArmorPierce

`Unit:GetArmorPierce()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getarmorpiercerating"></a>
### GetArmorPierceRating

`Unit:GetArmorPierceRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getarmorpierceratingpercent"></a>
### GetArmorPierceRatingPercent

`Unit:GetArmorPierceRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdamagereflectamount"></a>
### GetDamageReflectAmount

`Unit:GetDamageReflectAmount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getdamagereflectamountrating"></a>
### GetDamageReflectAmountRating

`Unit:GetDamageReflectAmountRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdamagereflectamountratingpercent"></a>
### GetDamageReflectAmountRatingPercent

`Unit:GetDamageReflectAmountRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdamagereflectchance"></a>
### GetDamageReflectChance

`Unit:GetDamageReflectChance()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getdamagereflectrating"></a>
### GetDamageReflectRating

`Unit:GetDamageReflectRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdamagereflectratingpercent"></a>
### GetDamageReflectRatingPercent

`Unit:GetDamageReflectRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getccresilience"></a>
### GetCCResilience

`Unit:GetCCResilience()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getassaultrating"></a>
### GetAssaultRating

`Unit:GetAssaultRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsupportrating"></a>
### GetSupportRating

`Unit:GetSupportRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstrikethroughrating"></a>
### GetStrikethroughRating

`Unit:GetStrikethroughRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstrikethroughratingpercent"></a>
### GetStrikethroughRatingPercent

`Unit:GetStrikethroughRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcritrating"></a>
### GetCritRating

`Unit:GetCritRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcritratingpercent"></a>
### GetCritRatingPercent

`Unit:GetCritRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcritseverityrating"></a>
### GetCritSeverityRating

`Unit:GetCritSeverityRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcritseverityratingpercent"></a>
### GetCritSeverityRatingPercent

`Unit:GetCritSeverityRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdeflectrating"></a>
### GetDeflectRating

`Unit:GetDeflectRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdeflectratingpercent"></a>
### GetDeflectRatingPercent

`Unit:GetDeflectRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdeflectcritrating"></a>
### GetDeflectCritRating

`Unit:GetDeflectCritRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdeflectcritratingpercent"></a>
### GetDeflectCritRatingPercent

`Unit:GetDeflectCritRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getphysicalmitigationrating"></a>
### GetPhysicalMitigationRating

`Unit:GetPhysicalMitigationRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getphysicalmitigationratingpercent"></a>
### GetPhysicalMitigationRatingPercent

`Unit:GetPhysicalMitigationRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettechmitigationrating"></a>
### GetTechMitigationRating

`Unit:GetTechMitigationRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-gettechmitigationratingpercent"></a>
### GetTechMitigationRatingPercent

`Unit:GetTechMitigationRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmagicmitigationrating"></a>
### GetMagicMitigationRating

`Unit:GetMagicMitigationRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getmagicmitigationratingpercent"></a>
### GetMagicMitigationRatingPercent

`Unit:GetMagicMitigationRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpvpdefenseratingpercent"></a>
### GetPvPDefenseRatingPercent

`Unit:GetPvPDefenseRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpvpoffenseratingpercent"></a>
### GetPvPOffenseRatingPercent

`Unit:GetPvPOffenseRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlifesteal"></a>
### GetLifesteal

`Unit:GetLifesteal()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="m-getlifestealrating"></a>
### GetLifestealRating

`Unit:GetLifestealRating()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlifestealratingpercent"></a>
### GetLifestealRatingPercent

`Unit:GetLifestealRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getfocuscostmodifier"></a>
### GetFocusCostModifier

`Unit:GetFocusCostModifier()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getshieldmitigationpct"></a>
### GetShieldMitigationPct

`Unit:GetShieldMitigationPct()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="m-getccdurationratingpercent"></a>
### GetCCDurationRatingPercent

`Unit:GetCCDurationRatingPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcreaturerisk"></a>
### GetCreatureRisk

`Unit:GetCreatureRisk()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="m-getbankitems"></a>
### GetBankItems

`Unit:GetBankItems()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-geteffectiveitemlevel"></a>
### GetEffectiveItemLevel

`Unit:GetEffectiveItemLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [Character](../addons/Character.md) (1), [MatchMaker](../addons/MatchMaker.md) (1).

<a id="m-iscertaindeath"></a>
### IsCertainDeath

`Unit:IsCertainDeath()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [Nameplates](../addons/Nameplates.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="m-getplayermovementspeed"></a>
### GetPlayerMovementSpeed

`Unit:GetPlayerMovementSpeed()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [SprintMeter](../addons/SprintMeter.md) (2).

<a id="m-isinstancelockbox"></a>
### IsInstanceLockbox

`Unit:IsInstanceLockbox()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-unitcreated"></a>
### UnitCreated

An event that is fired whenever a unit is spawned or a player enters the world

- `unitSpawned` *Unit* The newly created unit

[Full entry →](../events/U.md#ev-unitcreated)

<a id="ev-unitdestroyed"></a>
### UnitDestroyed

An event that gets fired whenever a unit is despawned or a player leaves the game world

- `unitDestroyed` *Unit* The unit that has left this world

[Full entry →](../events/U.md#ev-unitdestroyed)

<a id="ev-unitnamechanged"></a>
### UnitNameChanged

An event that gets fired whenever the unit's name gets changed

- `unitChanged` *Unit* The unit whose name was changed
- `strNewName` *String* The unit's new name

[Full entry →](../events/U.md#ev-unitnamechanged)

<a id="ev-unitenteredcombat"></a>
### UnitEnteredCombat

An event that gets fired whenever a unit enters or leaves combat

- `unitInCombat` *Unit* The unit that just entered combat
- `bInCombat` *Boolean* A boolean stating whether or not the unit has entered or left combat

[Full entry →](../events/U.md#ev-unitenteredcombat)

<a id="ev-unitactivationtypechanged"></a>
### UnitActivationTypeChanged

An event that gets fired whenever the effect that happens when you interact with the object changes.

- `unitChanged` *Unit* The unit who has a new activation type

[Full entry →](../events/U.md#ev-unitactivationtypechanged)

<a id="ev-unitminimapmarkerchanged"></a>
### UnitMiniMapMarkerChanged

An event that is fired whenever a player whose location shows on the map/minimap moves

- `unitMoving` *Unit* The unit who has changed position

[Full entry →](../events/U.md#ev-unitminimapmarkerchanged)

<a id="ev-targetunitchanged"></a>
### TargetUnitChanged

An event that is fired whenever the player changes their target

- `unitTarget` *Unit* The unit's new target

[Full entry →](../events/T.md#ev-targetunitchanged)

<a id="ev-interactiveunitchanged"></a>
### InteractiveUnitChanged

This event is fired when the player targets an interactive unit, such as vendors, quest givers, and quest objective NPCs/props.

- `unitNewTarget` *Unit* The interactive unit that the player is now targeting
- `strContext` *String* A brief description of how the player can interact with the unit

[Full entry →](../events/I.md#ev-interactiveunitchanged)

<a id="ev-mount"></a>
### Mount

An event that gets fired when the player mounts or dismounts

- `bMounted` *Boolean* A boolean that states whether the player is mounting or dismounting

[Full entry →](../events/M.md#ev-mount)

<a id="ev-looteditem"></a>
### LootedItem

This event is fired when the player loots an item that was dropped by an NPC

- `itemLoot` *Item* The item that was looted
- `nCount` *Integer* The number of items in the stack that was looted

[Full entry →](../events/L.md#ev-looteditem)

<a id="ev-lootedmoney"></a>
### LootedMoney

This event is fired when the player loots currency that was dropped by an NPC

- `monLoot` *Money* The currency that the player looted

[Full entry →](../events/L.md#ev-lootedmoney)

<a id="ev-spellcastfailed"></a>
### SpellCastFailed

An event that fires whenever a spell is canceled by any means

- `eMessageType` *Integer* An enum representing how long it will be before the unit can cast again. This value is currently set to ECombatMessageType, which is not available to the Lua API at the moment.
- `eCastResult` *Integer* An enum representing why the cast failed. This value uses the ESpell4CastResult enum, which is not available to players at the moment.
- `unitTarget` *Unit* The target of the failed spell
- `unitSource` *Unit* The caster of the failed spell
- `strMessage` *String* A string describing why the spell failed
- `strSpellName` *string* The name of the spell that failed

[Full entry →](../events/S.md#ev-spellcastfailed)

<a id="ev-damageorhealingdone"></a>
### DamageOrHealingDone

An event that gets fired whenever a unit takes damage or gets healed.

- `unitCaster` *Unit* The unit who used the spell that caused the damage/healing
- `unitTarget` *Unit* The unit that received the damage/healing
- `eDamageType` *Integer* The type of damage done to the unit. This enum corresponds with GameLib.CodeEnumDamageType
- `nHealth` *Integer* The amount of damage or healing done to the target's health
- `nShields` *Integer* The amount of damage or healing done to the target's shields
- `nAbsorb` *Integer* The amount of damage or healing done to the target's absorption
- `bIsCritical` *Boolean* Whether or not the attack was a critical hit
- `splUsed` *Spell* The spell that did the damage / healing to the target

[Full entry →](../events/D.md#ev-damageorhealingdone)

<a id="ev-attackmissed"></a>
### AttackMissed

An event that is fired when a unit dodges an attack from another unit

- `unitCaster` *Unit* The unit that performed the attack
- `unitTarget` *Unit* The unit that was the target of the attack
- `eMissType` *Integer* An enum that describes why the attack missed. Uses the GameLib.CodeEnumMissType enum list

[Full entry →](../events/A.md#ev-attackmissed)

<a id="ev-experiencegained"></a>
### ExperienceGained

An event fired when a unit gains experience

- `eReason` *Integer* 
- `unitTarget` *Unit* The unit that gained the experience
- `strText` *String* A localized string containing the amount of XP gained and any relevant notes on why the unit gained the XP. Current modiefiers include "Bonus XP" for killing clusters of NPCs, "Explorer's XP" for discovering new areas for the first time, and Rested XP for XP gained while the user had the Rested bon…
- `nDelay` *Integer* The delay before the unit gains XP from the event. This is usually set for some time during an NPC's death animation.

[Full entry →](../events/E.md#ev-experiencegained)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Unit or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetBaseFaction`](#fn-getbasefaction), [`GetHealingAbsorptionMax`](#fn-gethealingabsorptionmax), [`GetHealingAbsorptionValue`](#fn-gethealingabsorptionvalue), [`GetHealthCeiling`](#fn-gethealthceiling), [`GetHealthFloor`](#fn-gethealthfloor), [`GetHeroism`](#fn-getheroism), [`GetHope`](#fn-gethope), [`GetInventorySlotsInUseCount`](#fn-getinventoryslotsinusecount), [`GetMenace`](#fn-getmenace), [`GetPremiumTier`](#fn-getpremiumtier), [`GetResourceName`](#fn-getresourcename), [`GetTenacity`](#fn-gettenacity), [`GetToughness`](#fn-gettoughness), [`IsHeroismUnlocked`](#fn-isheroismunlocked), [`IsWorldLockbox`](#fn-isworldlockbox)

## Enumerations

- **Unit.CodeEnumCCState** — An enum representing the various crowd control effects, including Taunt: `Stun`, `Sleep`, `Root`, `Disarm`, `Silence`, `Polymorph`, `Fear`, `Hold`, `Knockdown`, `Vulnerability`, `VulnerabilityWithAct`, `Disorient`, `Disable`, `Taunt`, `Detaunt`, `Blind`, `Knockback`, `Pushback`, `Pull`, `PositionSwitch`, `Tether`, `Snare`, `Interrupt`, `Daze`, `Subdue`, `Grounded`, `DisableCinematic`, `AbilityRestriction`
- **Unit.CodeEnumEliteness** — An enum representing the estimated group size needed to kill the NPC.: `Solo`, `Group`, `SmallRaid`, `LargeRaid`
- **Unit.CodeEnumRank** — An enum representing the difficulty of an NPC in relation to other NPCs of the same level: `Fodder`, `Minion`, `Standard`, `Champion`, `Superior`, `Elite`
- **Unit.CodeEnumCastBarType** — Represents the type of cast bar being shown: `None`, `Normal`, `Telegraph_Backlash`, `Telegraph_Evade`
- **Unit.CodeEnumProperties** — An enum representing various unit properties. These properties are generally seen on the Character and Inspect screens in the default UI: `Strength`, `Dexterity`, `Technology`, `Magic`, `Wisdom`, `BaseHealth`, `ManaPerFiveSeconds`, `HealthRegenMultiplier`, `ResourceMax_0`, `ResourceMax_1`, `ResourceMax_2`, `ResourceMax_3`, `ResourceMax_4`, `ResourceMax_5`, `ResourceMax_6`, `ResourceRegenMultiplier_0`, `ResourceRegenMultiplier_1`, `ResourceRegenMultiplier_2`, `ResourceRegenMultiplier_3`, `ResourceRegenMultiplier_4`, `ResourceRegenMultiplier_5`, `ResourceRegenMultiplier_6`, `ResistPhysical`, `ResistTech`, `ResistMagic`, `StalkerWoundMultiplier`, `KillingSpreeOutOfCombatGracePeriodMS`, `Rating_AvoidReduce`, `Rating_AvoidIncrease`, `MoveSpeedMultiplier`, `Rating_CritChanceIncrease`, `AssaultPower`, `SupportPower`, `ResourceMax_7`, `ResourceRegenMultiplier_7`, `Stamina`, `ShieldCapacityMax`, `Armor`, `Rating_CritChanceDecrease`, `InterruptArmor_Threshold`, `InterruptArmor_RechargeTime`, `InterruptArmor_RechargeCount`, `RatingCritSeverityIncrease`, `BaseAvoidChance`, `BaseCritChance`, `PvPPrestigeMultiplier`, `PvPXPMultiplier`, `BreathDecay`, `CCPower`, `CriticalHitSeverityMultiplier`, `Health_Total_Multiplier`, `JumpHeight`, `GravityMultiplier`, `XpMultiplier`, `ThreatMultiplier`, `AutoAttackDelayMultiplier`, `FallingDamageMultiplier`, `DamageDealtMultiplierMelee`, `DamageDealtMultiplierRanged`, `DamageDealtMultiplierSpell`, `DamageDealtMultiplierPhysical`, `DamageDealtMultiplierTech`, `DamageDealtMultiplierMagic`, `DamageTakenOffsetPhysical`, `DamageTakenOffsetTech`, `DamageTakenOffsetMagic`, `DamageTakenMultiplierPhysical`, `DamageTakenMultiplierTech`, `DamageTakenMultiplierMagic`, `HealingMultiplierOutgoing`, `HealingMultiplierIncoming`, `ExecutingEnergyRateMultiplier`, `CCDurationModifier`, `ResistPhysicalMitigationMultiplier`, `ResistTechMitigationMultiplier`, `ResistMagicMitigationMultiplier`, `KillSpreeCCVMulitplier`, `ManaFinalMultiplier`, `ReputationMultiplier`, `ShieldMitigationMin`, `ShieldMitigationMax`, `ShieldRegenPct`, `ShieldDamageTypes`, `SlowFallMultiplier`, `PathXpMultiplier`, `ScientistScanBotThoroughnessMultiplier`, `ScientistScanBotScanTimeMultiplier`, `ScientistScanBotRangeMultiplier`, `ScientistScanBotHealthMultiplier`, `ScientistScanBotSpeedMultiplier`, `SettlerImprovementTimeMultiplier`, `CreatureScientistScanMultiplier`, `ManaBase`, `InterruptArmor_AfterCCRechargeTime`, `InterruptArmor_AfterCCRechargeCount`, `PvPOffensiveRating`, `PvPDefensiveRating`, `DamageMitigationPctOffset`, `BaseAvoidReduceChance`, `BaseAvoidCritChance`, `StealthDetectionModifier`, `ManaRegenInCombat`, `ManaRegenOutOfCombat`, `SeeThroughStealth`, `FrictionMax`, `Deprecated1`, `Deprecated2`, `RenownGainMultiplier`, `MoneyDropMultiplier`, `SpellMechanicEnergyRegenOrDecayMultiplier`, `SpellMechanicEnergyDecayOverdriveMultiplier`, `ItemArmor`, `ItemAssaultPower`, `ItemSupportPower`, `IgnoreArmorBase`, `IgnoreShieldBase`, `MaxThreatVsCreature`, `ManaCostModifier`, `CooldownReductionModifier`, `BaseLifesteal`, `DamageMitigationPctOffsetPhysical`, `DamageMitigationPctOffsetTech`, `DamageMitigationPctOffsetMagic`, `PvPOffensePctOffset`, `PvPDefensePctOffset`, `ShieldTickTime`, `ShieldRebootTime`, `ScientistScanBotHealthRegenMultiplier`, `ScientistScanBotCooldownMultiplier`, `MountSpeedMultiplier`, `MoneyQuestMultiplier`, `XpQuestMultiplier`, `ReputationQuestMultiplier`, `PrestigeQuestMultiplier`, `NPCSpellExecutionFreqMultiplier`, `ResourceMax_8`, `ResourceRegenMultiplier_8`, `ResourceMax_9`, `ResourceRegenMultiplier_9`, `ResourceMax_10`, `ResourceRegenMultiplier_10`, `HealToShieldConversion`, `BaseGlanceAmount`, `BaseFocusPool`, `RatingFocusRecovery`, `RatingLifesteal`, `RatingMultiHitChance`, `AssaultRating`, `SupportRating`, `RatingCriticalMitigation`, `RatingIntensity`, `RatingVigor`, `RatingGlanceChance`, `RatingArmorPierce`, `RatingMultiHitAmount`, `RatingGlanceAmount`, `RatingDamageReflectAmount`, `RatingDamageReflectChance`, `RatingCCResilience`, `BaseFocusRecoveryInCombat`, `BaseFocusRecoveryOutofCombat`, `BaseMultiHitAmount`, `FocusCostModifier`, `BaseMultiHitChance`, `BaseDamageReflectAmount`, `BaseDamageReflectChance`, `BaseCriticalMitigation`, `BaseIntensity`, `BaseGlanceChance`, `FocusFinalMultiplier`, `BaseVigor`
- **Unit.CodeEnumResourceConversionType** — An enum representing the various types of resource conversion. Item2Item: One type of item for another type Item2Rep: One type of item for reputation with a faction Prereq2Rep: ???: `Item2Item`, `Item2Rep`, `Prereq2Rep`
- **Unit.CodeEnumFlightPathType** — An enum representing different types of flight paths Local: Traveling from one place to another within the same worldId Transfer: Traveling from one worldId to another: `Local`, `Transfer`
- **Unit.CodeEnumGender** — An enum representing a unit's gender. For the sake of this enum, Chua are male.: `Male`, `Female`, `Uni`
- **Unit.CodeEnumSpellMechanic** — An enum representing the spell mechanics of each class: `None`, `Focus`, `MedicCore`, `Empathy`, `SpellSurge`, `Kinetic`, `Volatility`, `Unused03`
- **Unit.CodeEnumLevelDifferentialAttribute** — An enum that contains the different colors used to show level difference between a unit and the player. These are listed in ascending order.: `Grey`, `Green`, `Cyan`, `Blue`, `White`, `Yellow`, `Orange`, `Red`, `Magenta`
- **Unit.CodeEnumFaction** — An enum representing the different player factions: `DominionPlayer`, `ExilesPlayer`
- **Unit.CodeEnumDisposition** — An NPC's disposition towards the player. Hostile: Attacks when their target is within agro range Neutral: Will only attack if they are attacked first Friendly: The unit cannot attack or be attacked b…: `Hostile`, `Neutral`, `Friendly`, `Unknown`
- **Unit.CodeEnumLootItemType** — An enum representing the different types of loot that can drop off an NPC. StaticItem: Your typical item loot. Cash: Make money money... Virtual Item: Virtual items used for specific quests / challen…: `StaticItem`, `Cash`, `VirtualItem`, `AdventureSpell`, `AccountItem`
- **Unit.CodeEnumCCStateStunVictimGameplay**: `Forward`, `Backward`, `Left`, `Right`
- **Unit.CodeEnumArchetype**: `EliteShields`, `Iconic`, `Townie`, `EliteNoShields`, `Guard`
- **Unit.CodeEnumRewardInfoType**: `Quest`, `Challenge`, `Explorer`, `Scientist`, `Soldier`, `Settler`, `PublicEvent`, `Rival`, `Friend`, `ScientistSpell`, `TSpell`, `Contract`
- **Unit.CodeEnumDiminishingReturnState**: `Linear`, `SoftCap`, `HardCap`
- **Unit.CodeEnumEUnitStatType**: `Resources0`, `Resources1`, `Resources2`, `Resources3`, `Resources4`, `Resources5`, `Resources6`, `Resources7`, `Resources8`, `Resources9`, `Resources10`
- **Unit.CreatureRisk**: `Minor`, `Average`, `Major`
