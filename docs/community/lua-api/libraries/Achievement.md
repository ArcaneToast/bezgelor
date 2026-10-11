# Achievement

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `ach`

Achievements are tasks that can be completed to gain various rewards. These include the standard Achievements that you find in the AchievementLog, as well as the elements of the Tradeskill Tech Tree.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 30 | 0 | 0 | 52 | 3 |

## Functions

[is](#fn-is)

## Methods

[GetId](#m-getid) · [GetName](#m-getname) · [GetDescription](#m-getdescription) · [GetProgressText](#m-getprogresstext) · [GetCategory](#m-getcategory) · [GetCategoryFullName](#m-getcategoryfullname) · [GetCategoryId](#m-getcategoryid) · [GetGroup](#m-getgroup) · [GetSubGroup](#m-getsubgroup) · [GetTradeskillLayout](#m-gettradeskilllayout) · [IsComplete](#m-iscomplete) · [GetDateCompleted](#m-getdatecompleted) · [GetPoints](#m-getpoints) · [GetParentTier](#m-getparenttier) · [GetChildTier](#m-getchildtier) · [GetWorldZoneId](#m-getworldzoneid) · [GetNumCompleted](#m-getnumcompleted) · [GetNumNeeded](#m-getnumneeded) · [IsChecklist](#m-ischecklist) · [GetChecklistItems](#m-getchecklistitems) · [GetRewards](#m-getrewards) · [GetTradeskillRewards](#m-gettradeskillrewards) · [GetTradeskillSchematicsRequired](#m-gettradeskillschematicsrequired) · [IsGuildAchievement](#m-isguildachievement) · [GetSubGroupId](#m-getsubgroupid) · [__eq](#m-eq) · [__gc](#m-gc) · [IsCurrencyShown](#m-iscurrencyshown) · [GetCurrencySystem](#m-getcurrencysystem) · [GetParentCategoryId](#m-getparentcategoryid)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with Achievement by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AchievementGranted](../events/A.md#ev-achievementgranted) | Fires when an achievement is completed. | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [AchievementUpdated](../events/A.md#ev-achievementupdated) | Fires when an progress is made towards an achievement's objective. | traced (direct) | ServerAchievementUpdate |
| [AlertAchievement](../events/A.md#ev-alertachievement) | *(not in the client docs)* | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [FloatTextPanel_ToggleAchievementWindow](../events/F.md#ev-floattextpanel-toggleachievementwindow) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_InitializeAchievementTree](../events/G.md#ev-genericevent-initializeachievementtree) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PL_ToggleAchievementWindow](../events/P.md#ev-pl-toggleachievementwindow) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ProfessionAchievementUpdated](../events/P.md#ev-professionachievementupdated) | Fires whenever the player crafts an item that advances a node in the Tradeskill tech tree. | traced (direct) | ServerAchievementUpdate |
| [RealmFirstAchievementAnnounce](../events/R.md#ev-realmfirstachievementannounce) | Fires whenever a player or guild is the first on the realm to earn an achievement. This only applies to select achievements, such as hittin… | traced (direct) | ServerRealmFirstAchievement |
| [ToggleAchievementWindow](../events/T.md#ev-toggleachievementwindow) | Fires whenever the player presses the keybinding tied to the achievements window or the Event_ToggleAchievementWindow() function is called… | client-internal |  |
| [TradeskillAchievementComplete](../events/T.md#ev-tradeskillachievementcomplete) | Fires whenever the player finishes an entry on a tradeskill's tech tree. | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [TradeskillAchievementUpdate](../events/T.md#ev-tradeskillachievementupdate) | Fires whenever progress is made on an entry in the player's tech tree. | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |

## Function reference

<a id="fn-is"></a>
### is

`Achievement.is(oVariable) → Boolean`

Determines whether the given variable is an Achievement

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Any | The variable that is being checked. |

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getid"></a>
### GetId

`Achievement:GetId() → Integer`

Returns the achievement's ID number.

**Returns** *Integer* — The ID number of the Achievement

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getname"></a>
### GetName

`Achievement:GetName() → String`

Returns the name of the achievement

**Returns** *String* — The name of the achievement calling this function

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdescription"></a>
### GetDescription

`Achievement:GetDescription() → String`

Returns the description text for the achievement when it is completed. This function is not to be confused with Achievement:GetProgressText(), which returns the description text for the achievement before it is complete

**Returns** *String* — The text for the completed achievement

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getprogresstext"></a>
### GetProgressText

`Achievement:GetProgressText() → String`

Returns the description text that the achievement shows when it is not complete. This function is not to be confused with Achievement:GetDescription(), which returns the text for the achievement when it is complete

**Returns** *String* — The text for the incomplete achievement

*Used by shipped addons:* 2 call sites in 2 addons: [Achievements](../addons/Achievements.md) (1), [Tradeskills](../addons/Tradeskills.md) (1).

<a id="m-getcategory"></a>
### GetCategory

`Achievement:GetCategory() → String`

Returns the name of the category that the achievement belongs to.

**Returns** *String* — The name of the achievement's parent category

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcategoryfullname"></a>
### GetCategoryFullName

`Achievement:GetCategoryFullName() → String`

Returns the long version of the name of the category that the achievement belongs to

**Returns** *String*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcategoryid"></a>
### GetCategoryId

`Achievement:GetCategoryId() → Integer`

*Docs flags:* Incomplete

Returns the id number for the category that the achievement belongs to

**Returns** *Integer* — The Id number for the Achievement's category

*Used by shipped addons:* 5 call sites in 2 addons: [Achievements](../addons/Achievements.md) (3), [Tradeskills](../addons/Tradeskills.md) (2).

<a id="m-getgroup"></a>
### GetGroup

`Achievement:GetGroup() → String`

Gets the name of the tradeskill that the achievement belongs to, if any.

**Returns** *String*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsubgroup"></a>
### GetSubGroup

`Achievement:GetSubGroup() → String`

Returns the name of the subgroup that the achievement belongs to.

**Returns** *String*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettradeskilllayout"></a>
### GetTradeskillLayout

`Achievement:GetTradeskillLayout() → Table`

Returns the position information for the achievement and its parents.

**Returns** *Table*
  - `nX` *Integer* — The X coordinate of the Achievement node
  - `nY` *Integer* — The Y coordinate of the Achievement node
  - `arParents` *Table[]* — The position of the parent

*Used by shipped addons:* 3 call sites in 2 addons: [Tradeskills](../addons/Tradeskills.md) (2), [FloatText](../addons/FloatText.md) (1).

<a id="m-iscomplete"></a>
### IsComplete

`Achievement:IsComplete() → Boolean`

Determines whether or not the Achievement has been completed.

**Returns** *Boolean*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdatecompleted"></a>
### GetDateCompleted

`Achievement:GetDateCompleted() → String`

Returns a string with the date that the achievement was completed. The formatting for the date varies based on which language is being used on the client

**Returns** *String* — The date that the achievement was completed. This date is localized for different regions.

*Used by shipped addons:* 2 call sites in 1 addon: [Achievements](../addons/Achievements.md) (2).

<a id="m-getpoints"></a>
### GetPoints

`Achievement:GetPoints() → Integer`

Returns the number of achievement points granted when the achievement is completed

**Returns** *Integer*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getparenttier"></a>
### GetParentTier

`Achievement:GetParentTier() → Achievement`

Returns the parent achievement of a multi-tier achievement.

**Returns** *Achievement*

*Used by shipped addons:* 11 call sites in 1 addon: [Achievements](../addons/Achievements.md) (11).

<a id="m-getchildtier"></a>
### GetChildTier

`Achievement:GetChildTier() → Achievement`

Returns the previous step of a multi-stage achievement.

**Returns** *Achievement*

*Remarks:* Multi-stage achievements are ones that have multiple tiers of progression. A good example of this is the PvP Achievement "Cracked Your First Skull".

*Used by shipped addons:* 6 call sites in 1 addon: [Achievements](../addons/Achievements.md) (6).

<a id="m-getworldzoneid"></a>
### GetWorldZoneId

`Achievement:GetWorldZoneId() → Integer`

Returns the zone id where this achievement can be completed.

**Returns** *Integer*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getnumcompleted"></a>
### GetNumCompleted

`Achievement:GetNumCompleted() → Integer`

Returns the character's progress on this achievement.

**Returns** *Integer*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getnumneeded"></a>
### GetNumNeeded

`Achievement:GetNumNeeded() → Integer`

Returns the amount of progress that is required to complete this achievement

**Returns** *Integer*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-ischecklist"></a>
### IsChecklist

`Achievement:IsChecklist() → Boolean`

Determines if the Achievement requires multiple different steps to complete it

**Returns** *Boolean* — Whether the achievmemnt is a checklist or not.

*Used by shipped addons:* 7 call sites in 2 addons: [Achievements](../addons/Achievements.md) (4), [Tradeskills](../addons/Tradeskills.md) (3).

<a id="m-getchecklistitems"></a>
### GetChecklistItems

`Achievement:GetChecklistItems() → Table[]`

Returns a list of things required to complete this achievement

**Returns** *Table[]*
  - `strChecklistEntry` *String* — The name of this checklist item. This can be a description of a step of the achievement, the name of an item that must be crafted, or the name of a schematic that must be learned.
  - `bIsComplete` *Boolean* — Whether or not this step of the achievement is complete
  - `idSchematic` *Integer* — The id number of the schematic that must be learned or is the source of the item required for this part of the achievement.

*Used by shipped addons:* 7 call sites in 2 addons: [Tradeskills](../addons/Tradeskills.md) (4), [Achievements](../addons/Achievements.md) (3).

<a id="m-getrewards"></a>
### GetRewards

`Achievement:GetRewards() → CharacterTitle`

Returns any title that is granted when the achievement is completed.

**Returns** *CharacterTitle*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettradeskillrewards"></a>
### GetTradeskillRewards

`Achievement:GetTradeskillRewards() → Table`

Returns a description of various rewards that a tradeskill achievement grants

**Returns** *Table*
  - `idFaction` *Integer* — The id for the faction that the achievement gives rep with
  - `nFactionAmount` *Integer* — The amount of reputation granted by the tradeskill
  - `nTalentPoints` *Integer* — The number of tradeskill talent points granted by the Achievement
  - `arSchematics` *Table[]* — A list of tradeskill schematics that are unlocked by this Achievement
  - `arBonuses` *Table[]* — A list of Tradeskill bonuses granted by this Achievement

*Used by shipped addons:* 2 call sites in 1 addon: [Tradeskills](../addons/Tradeskills.md) (2).

<a id="m-gettradeskillschematicsrequired"></a>
### GetTradeskillSchematicsRequired

`Achievement:GetTradeskillSchematicsRequired() → Integer[]`

Returns a list of schematic ids that the character must know before unlocking this Achievement.

**Returns** *Integer[]* — An array of schematic ids the character must know before the achievement is unlocked.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isguildachievement"></a>
### IsGuildAchievement

`Achievement:IsGuildAchievement() → Boolean`

Determines if an Achievement is a Guild Achievement

**Returns** *Boolean*

*Used by shipped addons:* 3 call sites in 1 addon: [Achievements](../addons/Achievements.md) (3).

<a id="m-getsubgroupid"></a>
### GetSubGroupId

`Achievement:GetSubGroupId() → Integer`

Returns the id number of the subgroup that the achievement belongs to.

**Returns** *Integer*

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`Achievement:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`Achievement:__gc()`

*Docs flags:* Deprecated

Manually calls the Achievement's garbage collector.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-iscurrencyshown"></a>
### IsCurrencyShown

`Achievement:IsCurrencyShown() → Boolean`

Determines whether the achievent requires currency to be completed.

**Returns** *Boolean* — If the achievement requires currency, this will return true.

*Used by shipped addons:* 2 call sites in 1 addon: [Achievements](../addons/Achievements.md) (2).

<a id="m-getcurrencysystem"></a>
### GetCurrencySystem

`Achievement:GetCurrencySystem() → Money.CodeEnumCurrencyType`

Gets the type of currency required to progress the spefied Achievement.

**Returns** *Money.CodeEnumCurrencyType* — The type of money the player

*Used by shipped addons:* 2 call sites in 1 addon: [Achievements](../addons/Achievements.md) (2).

<a id="m-getparentcategoryid"></a>
### GetParentCategoryId

`Achievement:GetParentCategoryId()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.
