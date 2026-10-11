# AchievementsLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

Contains a list of functions that are helpful for building and orgainzing the Achievements UI or anything that requires achievement information.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 13 | 0 | 0 | 0 | 17 | 3 |

## Functions

[GetAchievementZones](#fn-getachievementzones) · [GetAchievements](#fn-getachievements) · [GetAchievementsForCategory](#fn-getachievementsforcategory) · [GetTradeskillAchievements](#fn-gettradeskillachievements) · [GetAchievementCategoryTree](#fn-getachievementcategorytree) · [GetTradeskillAchievementCategoryTree](#fn-gettradeskillachievementcategorytree) · [GetTradeskillAchievementLayout](#fn-gettradeskillachievementlayout) · [GetAchievementPoints](#fn-getachievementpoints) · [GetRecentCompletedAchievements](#fn-getrecentcompletedachievements) · [GetGuildAchievementPoints](#fn-getguildachievementpoints) · [GetCategoryForMatchingGame](#fn-getcategoryformatchinggame) · [GetCategoriesForZone](#fn-getcategoriesforzone) · [GetCategoryParent](#fn-getcategoryparent)

## Related global events

The client documents most events in a single global namespace. These are associated with AchievementsLib by name or because one of its functions fires them in the client binary.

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

<a id="fn-getachievementzones"></a>
### GetAchievementZones

`AchievementsLib.GetAchievementZones() → Table[]`

Returns a list of all of the zones used in any achievement.

**Returns** *Table[]*
  - `nId` *Integer* — The zone's id number.
  - `strName` *String* — The name of the zone.

*Remarks:* There's really no way to map an achievement to the zone with this function at the moment. It still returns valid information, but it might not be very useful.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getachievements"></a>
### GetAchievements

`AchievementsLib.GetAchievements(bIsGuild) → Achievement[]`

Gets a list of all achievements or guild achievements.

| Parameter | Type | Description |
|---|---|---|
| `bIsGuild` | Boolean | Determines whether the function should return guild achievements or not. |

**Returns** *Achievement[]* — An array with every achievement of the specified type.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getachievementsforcategory"></a>
### GetAchievementsForCategory

`AchievementsLib.GetAchievementsForCategory(idCategory, bRecurse, bGetGuild) → Achievement[]`

Gets a list of all the achievements for the given category.

| Parameter | Type | Description |
|---|---|---|
| `idCategory` | Integer | The category of achievements that should be returned. |
| `bRecurse` | Boolean | Whether or not the function should recurse through the category's subcategories when searching. |
| `bGetGuild` | Boolean | Whether the function should return guild achievements or not. |

**Returns** *Achievement[]* — An array that contains all of the achievements for the given category (and subcategories if bRecurse was set to true)

*Remarks:* The function will only return achievements at the category level if bRecurse is not set to true.

*Used by shipped addons:* 3 call sites in 2 addons: [Achievements](../addons/Achievements.md) (2), [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-gettradeskillachievements"></a>
### GetTradeskillAchievements

`AchievementsLib.GetTradeskillAchievements(eTradeskill) → Achievement[]`

Gets all of the achievements for a specific tradeskill.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskill` | CraftingLib.CodeEnumTradeskill | The function will return the achievements for this tradeskill. |

**Returns** *Achievement[]* — An array that contains all of the achievements for the specified tradeskill

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getachievementcategorytree"></a>
### GetAchievementCategoryTree

`AchievementsLib.GetAchievementCategoryTree(bGetGuildAchievements) → Table[]`

Gets a tree structure for the different types of achievements for the UI. The heirarchy goes Categories > Groups > Subgroups.

| Parameter | Type | Description |
|---|---|---|
| `bGetGuildAchievements` | Boolean | Whether the function should return Guild Achievements or not. |

**Returns** *Table[]* — A table with information on the categories, groups, and subgroups of achievements.
  - `nCategoryId` *Integer* — The id number for the category.
  - `strCategoryName` *String* — The category's name.
  - `tGroups` *Table[]* — A table with the groups found within this category.

*Used by shipped addons:* 2 call sites in 1 addon: [Achievements](../addons/Achievements.md) (2).

<a id="fn-gettradeskillachievementcategorytree"></a>
### GetTradeskillAchievementCategoryTree

`AchievementsLib.GetTradeskillAchievementCategoryTree(eTradeskill) → Table[]`

*Docs flags:* Incomplete

Gets a list of all of the categories and subcategories for a tradeskill's tech tree.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskill` | CraftingLib.CodeEnumTradeskill | The function will return the tech tree for this tradeskill. |

**Returns** *Table[]* — A table containing the name of the tradeskill and its subcategories.
  - `nGroupId` *Integer* — The id number for the tradeskill.
  - `strGroupName` *String* — The tradeskill's name.
  - `tSubGroups` *Table[]* — An array of the different ranks for the tradeskill.

*Remarks:* The Group returned in this function is always the tradeskill itself, with its subgroups being the different ranks of that tradeskill.

*Used by shipped addons:* 3 call sites in 1 addon: [Tradeskills](../addons/Tradeskills.md) (3).

<a id="fn-gettradeskillachievementlayout"></a>
### GetTradeskillAchievementLayout

`AchievementsLib.GetTradeskillAchievementLayout(nSubcategoryId) → Achievement[]`

Gets a list of all of the achievements for a specific tradeskill rank.

| Parameter | Type | Description |
|---|---|---|
| `nSubcategoryId` | Integer | The id number for the tradeskill's rank. |

**Returns** *Achievement[]* — An array of the achievements for the specified tradeskill rank.

*Remarks:* Once this list is populated, call Achievement:GetTradeskillLayout() to get the achievement's position in the tech tree.

*Used by shipped addons:* 2 call sites in 1 addon: [Tradeskills](../addons/Tradeskills.md) (2).

<a id="fn-getachievementpoints"></a>
### GetAchievementPoints

`AchievementsLib.GetAchievementPoints() → Integer`

Returns the number of achievement points that the player has earned from completed achievements.

**Returns** *Integer* — The number of points the player has earned.

*Used by shipped addons:* 3 call sites in 1 addon: [Achievements](../addons/Achievements.md) (3).

<a id="fn-getrecentcompletedachievements"></a>
### GetRecentCompletedAchievements

`AchievementsLib.GetRecentCompletedAchievements(nMaxCount, bGetGuild) → Achievement[]`

Gets the latest achievements that the player has earned.

| Parameter | Type | Description |
|---|---|---|
| `nMaxCount` | Integer | The maximum number of values you want the achievement to return. |
| `bGetGuild` | Boolean | Whether the function should return guild achievements or not. |

**Returns** *Achievement[]* — An array of the most recent achievements the player has earned, in order of most recent to least.

*Used by shipped addons:* 1 call site in 1 addon: [Achievements](../addons/Achievements.md) (1).

<a id="fn-getguildachievementpoints"></a>
### GetGuildAchievementPoints

`AchievementsLib.GetGuildAchievementPoints() → Integer`

Returns the number of Guild Achivement Points the player's current guild has earned.

**Returns** *Integer* — The number of Guild Achievement Points that the guild has earned.

*Used by shipped addons:* 1 call site in 1 addon: [Achievements](../addons/Achievements.md) (1).

<a id="fn-getcategoryformatchinggame"></a>
### GetCategoryForMatchingGame

`AchievementsLib.GetCategoryForMatchingGame()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-getcategoriesforzone"></a>
### GetCategoriesForZone

`AchievementsLib.GetCategoriesForZone()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcategoryparent"></a>
### GetCategoryParent

`AchievementsLib.GetCategoryParent()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Achievements](../addons/Achievements.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for AchievementsLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetCategoryParent`](#fn-getcategoryparent)
