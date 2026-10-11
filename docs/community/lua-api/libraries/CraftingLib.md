# CraftingLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

This library is the primary way that the UI interacts with various tradeskills and schematics. This includes tradeskills that the player has chosen, as well as ones that they are automatically granted such as cooking and runecrafting.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 54 | 0 | 0 | 7 | 133 | 10 |

## Functions

[GetSchematicList](#fn-getschematiclist) · [CraftItem](#fn-craftitem) · [GetKnownTradeskills](#fn-getknowntradeskills) · [GetTradeskillInfo](#fn-gettradeskillinfo) · [GetSchematicInfo](#fn-getschematicinfo) · [GetModSchematicInfo](#fn-getmodschematicinfo) · [ValidateSocketItem](#fn-validatesocketitem) · [LearnTradeskill](#fn-learntradeskill) · [ForgetTradeskill](#fn-forgettradeskill) · [GetValidSocketItems](#fn-getvalidsocketitems) · [GetPreviewInfo](#fn-getpreviewinfo) · [GetCurrentCraft](#fn-getcurrentcraft) · [AddAdditive](#fn-addadditive) · [CompleteCraft](#fn-completecraft) · [ShowTradeskillTutorial](#fn-showtradeskilltutorial) · [GetAchievementCategoryForTier](#fn-getachievementcategoryfortier) · [GetTierForAchievementCategory](#fn-gettierforachievementcategory) · [GetSchematicCraftableCount](#fn-getschematiccraftablecount) · [IsAtCraftingStation](#fn-isatcraftingstation) · [GetTradeskillTalents](#fn-gettradeskilltalents) · [PickTradeskillTalent](#fn-picktradeskilltalent) · [ResetTradeskillTalents](#fn-resettradeskilltalents) · [GetTradeskillTierXp](#fn-gettradeskilltierxp) · [GetTradeskillTalentRespecCost](#fn-gettradeskilltalentrespeccost) · [GetAvailableAdditives](#fn-getavailableadditives) · [GetAvailableCatalysts](#fn-getavailablecatalysts) · [GetRelearnCooldown](#fn-getrelearncooldown) · [GetRelearnCost](#fn-getrelearncost) · [AddRuneSlot](#fn-addruneslot) · [GetItemsWithRuneSlots](#fn-getitemswithruneslots) · [GetAvailableProperties](#fn-getavailableproperties) · [GetAvailableMicrochips](#fn-getavailablemicrochips) · [GetAvailablePowerCores](#fn-getavailablepowercores) · [GetPropertyChipType](#fn-getpropertychiptype) · [ClearRuneSlot](#fn-clearruneslot) · [GetCurrentOverchargeInfo](#fn-getcurrentoverchargeinfo) · [GetEngravingInfo](#fn-getengravinginfo) · [RerollRuneSlot](#fn-rerollruneslot) · [CompleteRerollRuneType](#fn-completererollrunetype) · [GetValidRuneItems](#fn-getvalidruneitems) · [GetItemsWithRuneSlots](#fn-getitemswithruneslots) · [UnlockRuneSlot](#fn-unlockruneslot) · [InstallRuneIntoSlot](#fn-installruneintoslot) · [IsAtEngravingStation](#fn-isatengravingstation) · [kfCoordinateBonusLoyaltyRadius](#fn-kfcoordinatebonusloyaltyradius) · [GetRunecraftingSchematicFilters](#fn-getrunecraftingschematicfilters) · [GetRuneSetSchematicFilters](#fn-getrunesetschematicfilters) · [GetRunecraftingSchematicList](#fn-getrunecraftingschematiclist) · [GetRuneSetSchematicList](#fn-getrunesetschematiclist) · [GetRunecraftingLevels](#fn-getrunecraftinglevels) · [GetRunecraftingPropertyIds](#fn-getrunecraftingpropertyids) · [GetRuneSets](#fn-getrunesets) · [GetUniversalSchematicsOwned](#fn-getuniversalschematicsowned) · [IsAtMasterCraftsman](#fn-isatmastercraftsman)

## Related global events

The client documents most events in a single global namespace. These are associated with CraftingLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AlwaysHideTradeskills](../events/A.md#ev-alwayshidetradeskills) | *(not in the client docs)* | addon (Lua generic event) |  |
| [AlwaysShowTradeskills](../events/A.md#ev-alwaysshowtradeskills) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ChannelUpdate_Crafting](../events/C.md#ev-channelupdate-crafting) |  | traced (indirect) | ServerItemAdd, ServerItemStackCountUpdate |
| [CloseCraftingWindow](../events/C.md#ev-closecraftingwindow) | Fired when the UI explicity calls the Event_CloseCraftingWindow() function. | client-internal |  |
| [CloseTradeskillTrainerWindow](../events/C.md#ev-closetradeskilltrainerwindow) | Fired if the player interacts with another unit while interacting with a tradeskill trainer. It's also fired when the Event_CloseTradeskill… | client (NPC interaction) | NPC interaction TradeskillTrainer close |
| [CombatLogCrafting](../events/C.md#ev-combatlogcrafting) | Fires when the player finishes crafting an item using a non-simple craft schematic. | inferred from naming | (inferred) ServerCombatLog |
| [CraftingBotched](../events/C.md#ev-craftingbotched) |  | unknown |  |
| [CraftingDiscoveryHotCold](../events/C.md#ev-craftingdiscoveryhotcold) | Fires whenever the player completes a coordinate crafting session inside a discovery area. | traced (direct) | ServerCraftingFinish |
| [CraftingExtractItem](../events/C.md#ev-craftingextractitem) |  | unknown |  |
| [CraftingInterrupted](../events/C.md#ev-craftinginterrupted) | Fires whenever a crafting attempt is interrupted by the player moving or other external source. | traced (direct) | ServerSpellInterrupted1, ServerSpellInterrupted2 |
| [CraftingModItem](../events/C.md#ev-craftingmoditem) | Fires when the player is holding ALT and clicks on an item. This fires when the mouse button is raised. | client-internal |  |
| [CraftingSchematicComplete](../events/C.md#ev-craftingschematiccomplete) | Fires when the player finishes crafting an item. | traced (indirect) | ServerCraftingFinish |
| [CraftingSchematicInfoReceived](../events/C.md#ev-craftingschematicinforeceived) |  | unknown |  |
| [CraftingSchematicLearned](../events/C.md#ev-craftingschematiclearned) | Fires when the player learns a new crafting schematic. | client-internal |  |
| [CraftingSchematicList](../events/C.md#ev-craftingschematiclist) |  | unknown |  |
| [CraftingStationClose](../events/C.md#ev-craftingstationclose) | Fired when the player stops interacting with or moves too far away from a crafting station. | client (NPC interaction) | NPC interaction CraftingStation close |
| [CraftingUpdateCurrent](../events/C.md#ev-craftingupdatecurrent) | Fires whenever the current crafting schematic is updated. This includes starting/resuming a schematic, adding additives and catalysts, addi… | unknown |  |
| [GenericError](../events/G.md#ev-genericerror) | Fires whenever the player causes a generic error that is flashed on the screen. | traced (direct) | ServerGenericError, Msg_0x110, ServerHousingResult … |
| [GenericEvent_BotchCraft](../events/G.md#ev-genericevent-botchcraft) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ClearCraftSummary](../events/G.md#ev-genericevent-clearcraftsummary) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_CraftFromPL](../events/G.md#ev-genericevent-craftfrompl) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_CraftSummaryMsg](../events/G.md#ev-genericevent-craftsummarymsg) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_CraftingResume_CloseCraftingWindows](../events/G.md#ev-genericevent-craftingresume-closecraftingwindows) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_CraftingResume_CloseEngraving](../events/G.md#ev-genericevent-craftingresume-closeengraving) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_CraftingResume_OpenEngraving](../events/G.md#ev-genericevent-craftingresume-openengraving) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_CraftingSummaryIsFinished](../events/G.md#ev-genericevent-craftingsummaryisfinished) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_CraftingSummary_Closed](../events/G.md#ev-genericevent-craftingsummary-closed) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_InitializeSchematicsTree](../events/G.md#ev-genericevent-initializeschematicstree) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_InitializeTradeskillTalents](../events/G.md#ev-genericevent-initializetradeskilltalents) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_InterfaceMenu_OpenEngraving](../events/G.md#ev-genericevent-interfacemenu-openengraving) | *(not in the client docs)* | unknown |  |
| [GenericEvent_InterfaceMenu_ToggleEngraving](../events/G.md#ev-genericevent-interfacemenu-toggleengraving) | *(not in the client docs)* | unknown |  |
| [GenericEvent_OpenToSearchSchematic](../events/G.md#ev-genericevent-opentosearchschematic) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_OpenToSpecificSchematic](../events/G.md#ev-genericevent-opentospecificschematic) | *(not in the client docs)* | unknown |  |
| [GenericEvent_RightClick_OpenEngraving](../events/G.md#ev-genericevent-rightclick-openengraving) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_StartCircuitCraft](../events/G.md#ev-genericevent-startcircuitcraft) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_StartCraftCastBar](../events/G.md#ev-genericevent-startcraftcastbar) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_StartCraftingGrid](../events/G.md#ev-genericevent-startcraftinggrid) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_StopCircuitCraft](../events/G.md#ev-genericevent-stopcircuitcraft) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_StopCraftingGrid](../events/G.md#ev-genericevent-stopcraftinggrid) | *(not in the client docs)* | addon (Lua generic event) |  |
| [InvokeCraftingWindow](../events/I.md#ev-invokecraftingwindow) | Fires whenever the player interacts with a crafting station. | client-internal |  |
| [InvokeTradeskillTrainerWindow](../events/I.md#ev-invoketradeskilltrainerwindow) | Fires whenever the player interacts with a tradeskill trainer. | client (NPC interaction) | NPC interaction TradeskillTrainer open |
| [LootStackItemSentToTradeskillBag](../events/L.md#ev-lootstackitemsenttotradeskillbag) | *(not in the client docs)* | addon (Lua generic event) |  |
| [MasterCraftsmanClose](../events/M.md#ev-mastercraftsmanclose) |  | client (NPC interaction) | NPC interaction MasterCraftsman close |
| [MasterCraftsmanOpen](../events/M.md#ev-mastercraftsmanopen) |  | client (NPC interaction) | NPC interaction MasterCraftsman open |
| [ServiceTokenClosed_RuneCrafting](../events/S.md#ev-servicetokenclosed-runecrafting) | *(not in the client docs)* | unknown |  |
| [ToggleTradeskillInventoryFromBag](../events/T.md#ev-toggletradeskillinventoryfrombag) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ToggleTradeskills](../events/T.md#ev-toggletradeskills) | Fires whenever the player presses the key bound to Tradeskills. This only fires for the player that pressed the key. | client-internal |  |
| [TradeSkills_Crafting](../events/T.md#ev-tradeskills-crafting) |  | unknown |  |
| [TradeskillAchievementComplete](../events/T.md#ev-tradeskillachievementcomplete) | Fires whenever the player finishes an entry on a tradeskill's tech tree. | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [TradeskillAchievementUpdate](../events/T.md#ev-tradeskillachievementupdate) | Fires whenever progress is made on an entry in the player's tech tree. | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [TradeskillEngravingStationClose](../events/T.md#ev-tradeskillengravingstationclose) | Fires whenever the player interacts with another NPC or moves away from the Engraving Station while they are interacting with it. | client (NPC interaction) | NPC interaction EngravingStation close |
| [TradeskillEngravingStationOpen](../events/T.md#ev-tradeskillengravingstationopen) | Fires whenever the player interacts with an Engraving Station NPC. | client (NPC interaction) | NPC interaction EngravingStation open |
| [TradeskillLearnedFromTHOR](../events/T.md#ev-tradeskilllearnedfromthor) | *(not in the client docs)* | addon (Lua generic event) |  |

## Function reference

<a id="fn-getschematiclist"></a>
### GetSchematicList

`CraftingLib.GetSchematicList(eTradeskillId, nItemCategory, eTier, bShowUnknown) → Table[]`

*Docs flags:* NotStandard

Gets a list of schematics that meet the requirements that are passed into this function.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskillId` | CraftingLib.CodeEnumTradeskill | The function will return the schematics that the player knows for this tradeskill. |
| `nItemCategory` | Integer | The function will only return schematics that create items that fall under this category. |
| `eTier` | CraftingLib.CodeEnumTradeskillTier | The function will return schematics that belong to this tradeskill tier. |
| `bShowUnknown` | Boolean | Whether the function should return schematics that the player has not unlocked or not. |

**Returns** *Table[]* — An array that contains info on each of the schematics that meet the requirements passed into the function.
  - `nSchematicId` *Integer* — The schematic's id number.
  - `strName` *String* — The name of the schematic.
  - `eItemType` *Item.CodeEnumItemType* — The type of the item that is created by the schematic.
  - `eTier` *CraftingLib.CodeEnumTradeskillTier* — The tradeskill tier that the schematic belongs to.
  - `bIsKnown` *Boolean* — Whether the player has learned the schematic or not.
  - `bIsOneUse` *Boolean* — Whether the schematic can only be used once or not.
  - `strItemTypeName` *String* — The item's type, in string form.
  - `tSubRecipes` *Table[]* — An array that contains info on this schematic's sub-schematics.

*Developer note (from the docs):* We could really use an enum for item categories.

*Used by shipped addons:* 2 call sites in 1 addon: [Tradeskills](../addons/Tradeskills.md) (2).

<a id="fn-craftitem"></a>
### CraftItem

`CraftingLib.CraftItem(idSchematic)`

Begins a crafting attempt for the specified schematic.

| Parameter | Type | Description |
|---|---|---|
| `idSchematic` | Integer | The schematic that the player is trying to craft. |

*Client binary trace:* fires [CraftingInterrupted](../events/C.md#ev-craftinginterrupted).

*Used by shipped addons:* 5 call sites in 5 addons: [Crafting](../addons/Crafting.md) (1), [CraftingGrid](../addons/CraftingGrid.md) (1), [MasterCraftsman](../addons/MasterCraftsman.md) (1), [Runecrafting](../addons/Runecrafting.md) (1), [Tradeskills](../addons/Tradeskills.md) (1).

<a id="fn-getknowntradeskills"></a>
### GetKnownTradeskills

`CraftingLib.GetKnownTradeskills() → Table[]`

Gets the id numbers and names of the tradeskills known by the character.

**Returns** *Table[]* — The names and id numbers of tradeskills that are active for the character.
  - `eId` *CraftingLib.CodeEnumTradeskill* — The tradeskill's id.
  - `strName` *String* — The name of the tradeskill.

*Used by shipped addons:* 6 call sites in 3 addons: [Tradeskills](../addons/Tradeskills.md) (4), [MiniMap](../addons/MiniMap.md) (1), [TradeskillTrainer](../addons/TradeskillTrainer.md) (1).

<a id="fn-gettradeskillinfo"></a>
### GetTradeskillInfo

`CraftingLib.GetTradeskillInfo(eTradeskillId) → Table`

*Docs flags:* NotStandard

Returns a table with info about the chosen tradeskill

| Parameter | Type | Description |
|---|---|---|
| `eTradeskillId` | CraftingLib.CodeEnumTradeskill | The id for the tradeskill that the function will return info on. |

**Returns** *Table* — Detailed information on the tradeskill, including its description, XP requirements, requirements to relearn, and talents.
  - `strName` *String* — The tradeskill's name.
  - `strDescription` *String* — A description of the tradeskill.
  - `nXpMax` *Integer* — The maximum amount of XP the player can earn for this tradeskill.
  - `nTierMax` *Integer* — The number of tiers the tradeskill has.
  - `bIsHobby` *Boolean* — Whether the tradeskill is a hobby or not. The only hobby currently in game is Cooking.
  - `bIsAutoLearn` *Boolean* — Whether the tradeskill is automatically learned by the player at a certain level or not.
  - `bIsHarvesting` *Boolean* — Whether the tradeskill is a harvesting tradeskill or not.
  - `bIsCircuitBoardCrafting` *Boolean* — Whether the tradeskill's schematics use Circuit Board Crafting or not.
  - `bIsCoordinateCrafting` *Boolean* — Whether the tradeskill's schematics use Coordinate Crafting or not.
  - `tXpTiers` *Integer[]* — An array that contains the amount of XP required to reach each tier of the tradeskill.
  - `tAxisNames` *String[]* — The names of the directions in the coordinate crafting grid for this tradeskill.
  - `bIsActive` *Boolean* — Whether the player currently knows the tradeskill or not.
  - `nXP` *Integer* — The amount of XP the player has earned for this tradeskill.
  - `eTier` *CraftingLib.CodeEnumTradeskillTier* — The tier that the player has reached in the tradeskill.
  - `nXpForTier` *Integer* — The amount of XP the player has earned while in the current tier.
  - `nXpForNextTier` *Integer* — The amount of XP the player needs to reach their next tradeskill tier.
  - `nTalentPoints` *Integer* — The number of talent points the player has unlocked.
  - `monRelearnCost` *Money* — The amount and type of currency needed to relearn this tradeskill
  - `nRelearnCooldownDays` *Integer* — The number of days until the player can relearn this tradeskill.
  - `tTalentTiers` *Table[]* — Information on each tier of talents for this tradeskill.

*Developer note (from the docs):* tTalentTiers needs some format work.

*Used by shipped addons:* 17 call sites in 6 addons: [TradeskillTrainer](../addons/TradeskillTrainer.md) (6), [Tradeskills](../addons/Tradeskills.md) (5), [CraftingGrid](../addons/CraftingGrid.md) (2), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md) (2), [CraftingResume](../addons/CraftingResume.md) (1), [MiniMap](../addons/MiniMap.md) (1).

<a id="fn-getschematicinfo"></a>
### GetSchematicInfo

`CraftingLib.GetSchematicInfo(idSchematic) → Table`

Gets information on a specific schematic.

| Parameter | Type | Description |
|---|---|---|
| `idSchematic` | Integer | The id number of the schematic that the function will look at. |

**Returns** *Table* — A table containing detailed information on the specified schematic, including information on any sub-schematics the schematic may have.
  - `nSchematicId` *Integer* — The schematic's id number.
  - `eTradeskillId` *CraftingLib.CodeEnumTradeskill* — The id number of the tradeskill that uses the schematic.
  - `eTier` *CraftingLib.CodeEnumTradeskillTier* — The tradeskill tier that the schematic belongs to.
  - `strName` *String* — The name of the item created by the schematic.
  - `fVectorX` *Float* — The x distance from the center of the coordinate crafting map that this schematic can be found. This is only useful for sub-schematics.
  - `fVectorY` *Float* — The y distance from the center of the coordinate crafting map that this schematic can be found. This is only useful for sub-schematics.
  - `fRadius` *Float* — The radius of the schematic on the coordinate crafting grid. This is only useful for sub-schematics.
  - `nParentSchematicId` *Integer* — The id number for this schematic's parent schematic. This is only useful for sub-schematics.
  - `itemOutput` *Item* — The item that is made if this schematic is successfully crafted.
  - `achSource` *Achievement* — The achievement (read Tech Tree node) that unlocks this schematic.
  - `achTier` *Achievement* — If the schematic is automatically learned, this variable contains the achievement for the tradeskill tier that the schematic belongs to.
  - `nCraftXp` *Integer* — The amount of tradeskill XP the player gains when they successfully craft this schematic.
  - `nFailXp` *Integer* — The amount of XP the player gains if their crafting attempt fails.
  - `nLearnXp` *Integer* 
  - `bIsKnown` *Boolean* — Whether the player already knows the schematic or not.
  - `bIsOneUse` *Boolean* — Whether the schematic is a one-time use schematic or not.
  - `bIsAutoCraft` *Boolean* — Whether the schematic can be automatically crafted without doing coordinate / circuit board crafting.
  - `bIsAutoLearn` *Boolean* — Whether the player automatically learns the schematic upon reaching the appropriate tradeskill tier or not.
  - `nCraftAtOnceMax` *Integer* — The number of times the player can craft the schematic in one attempt. This variable is depricated.
  - `arMaterials` *Table[]* — Information on the materials needed to craft this schematic.
  - `nCreateCount` *Integer* — The number of items created when the player crafts the schematic.
  - `nMaxAdditives` *Integer* — The number of additives that can be applied to the schematic per crafting attempt.
  - `tSubRecipes` *Table[]* — An array that contains info on each of the sub-schematics associated with this schematic.
  - `arStats` *Table[]* — An array that contains infor on each stat associated with this circuit board schematic.
  - `monMaxCraftingCost` *Money* — If the schematic has a crafting cost then this will be the maximum crafting cost.

*Used by shipped addons:* 30 call sites in 7 addons: [Tradeskills](../addons/Tradeskills.md) (9), [CraftingGrid](../addons/CraftingGrid.md) (6), [Crafting](../addons/Crafting.md) (5), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md) (5), [CraftingResume](../addons/CraftingResume.md) (2), [Runecrafting](../addons/Runecrafting.md) (2), [MasterCraftsman](../addons/MasterCraftsman.md) (1).

<a id="fn-getmodschematicinfo"></a>
### GetModSchematicInfo

`CraftingLib.GetModSchematicInfo(itemCrafting) → Table`

*Docs flags:* Deprecated

Gets information on the item's schematic and microchip sockets.

| Parameter | Type | Description |
|---|---|---|
| `itemCrafting` | Item | The item that the player is trying to craft. |

**Returns** *Table*
  - `nSchematicId` *Integer* — The schematic's id number.
  - `eTradeskillId` *CraftingLib.CodeEnumTradeskill* — The id number of the tradeskill that can make this schematic.
  - `strName` *String* — The name of the item made by this schematic.
  - `tSockets` *Table[]* — Information on each of the sockets in the schematic.
  - `itemOutput` *Item* — The item that will be created by this schematic.

*Developer note (from the docs):* Pretty sure this is depricated...

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-validatesocketitem"></a>
### ValidateSocketItem

`CraftingLib.ValidateSocketItem(idSchematic, nSocketIdx, idInventory)`

*Docs flags:* Deprecated, Incomplete, NotStandard

| Parameter | Type | Description |
|---|---|---|
| `idSchematic` | Integer | The id for the schematic that the socket belongs to. |
| `nSocketIdx` | Integer | The index of the socket that the function will validate. |
| `idInventory` | Integer | The id number for the inventory slot that this item is in. |

*Developer note (from the docs):* Probably depricated. We aren't using it anywhere. I also don't think this is returning anything.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-learntradeskill"></a>
### LearnTradeskill

`CraftingLib.LearnTradeskill(eTradeskillId, eDroppedTradeskillId)`

Grants the character the chosen tradeskill. If the character is already at the maximum number of tradeskills allowed, this function also drops a chosen tradeskill.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskillId` | CraftingLib.CodeEnumTradeskill | The id of the Tradeskill that the player will learn. |
| `eDroppedTradeskillId` | CraftingLib.CodeEnumTradeskill | The id of the tradeskill that the player wants to drop in order to learn the new one. |

*Client binary trace:* sends `ClientTradeskillLearn` (0x857).

*Used by shipped addons:* 2 call sites in 1 addon: [TradeskillTrainer](../addons/TradeskillTrainer.md) (2).

<a id="fn-forgettradeskill"></a>
### ForgetTradeskill

`CraftingLib.ForgetTradeskill()`

*Docs flags:* Deprecated, NotImplemented

This function has no code and does nothing.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getvalidsocketitems"></a>
### GetValidSocketItems

`CraftingLib.GetValidSocketItems(idSchematic, nSocketIdx) → Table`

*Docs flags:* Deprecated

Gets a list of microchips that are valid for a specific socket in a schematic.

| Parameter | Type | Description |
|---|---|---|
| `idSchematic` | Integer | The function will use the schematic with this id, in combination with the socket index, to get the list of valid items that can be added to the socket. |
| `nSocketIdx` | Integer | The function will get a list of items that can be added to this socket. |

**Returns** *Table* — A table that contains an array with every microchip in it.
  - `arSkill` *Item[]* — An array that contains all the microchips available.

*Developer note (from the docs):* This very well may be depricated and replaced by CraftingLib.GetAvailableMicrochips

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpreviewinfo"></a>
### GetPreviewInfo

`CraftingLib.GetPreviewInfo(nSchematicId, tCrafting) → Item`

Gets information to draw a preview of the item that will be created by the specified schematic.

| Parameter | Type | Description |
|---|---|---|
| `nSchematicId` | Integer | The id number for the schematic that we want to preview. |
| `tCrafting` | Table | The parameters representing the player's chooses while crafting. Fields: `nApSpSplitDelta` Integer; `itemPowerCore` Item; `arStats` Table |

**Returns** *Item* — The expected resulting item based on the provided parameters. If nSchematicId is also the current crafting schematic then the this result be more complete.

*Used by shipped addons:* 2 call sites in 1 addon: [Crafting](../addons/Crafting.md) (2).

<a id="fn-getcurrentcraft"></a>
### GetCurrentCraft

`CraftingLib.GetCurrentCraft() → Table`

If the player has an unfinished crafting attempt, this function will return information on that craft.

**Returns** *Table* — A table that contains information on the player's last crafting attempt. The variables in the table will differ based on what type of schematic the player was attempting to craft.
  - `nSchematicId` *Itneger* — The id number for the schematic that the player was trying to craft.
  - `nSchematicCount` *Integer* — The number of items created ty the schematic.
  - `fVectorX` *Float* — The X coordinate of the target marker for Coordinate Crafting. This variable is only used if the schematic that is referenced uses Coordinate Crafting.
  - `fVectorY` *Float* — The Y coordinate of the target marker in Coordinate Crafting. This variable is only used if the schematic that is referenced uses Coordinate Crafting.
  - `nSubSchematicId` *Integer* — The id number of a sub schematic that the player has landed the target marker on. This variable is only used if the schematic that is referenced uses Coordinate Crafting.
  - `nAdditiveCount` *Integer* — The number of additives that the player has used on the schematic so far. This variable is only used if the schematic that is referenced uses Coordinate Crafting.
  - `itemGlobalCatalyst` *Item* — The global catalyst that the player used on the schematic. This variable is only used if the schematic that is referenced uses Coordinate Crafting.
  - `arStats` *Table[]* — An array of tables representing the results of the player's crafting chooses and server forced chooses.
  - `tSettings` *Table* — A table representing the settings for circuitboard crafting.
  - `tResult` *Table* — A table representing the current calculate results.

*Used by shipped addons:* 29 call sites in 7 addons: [Crafting](../addons/Crafting.md) (10), [CraftingGrid](../addons/CraftingGrid.md) (9), [MasterCraftsman](../addons/MasterCraftsman.md) (4), [CraftingResume](../addons/CraftingResume.md) (3), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md) (1), [TradeskillTrainer](../addons/TradeskillTrainer.md) (1), [Tradeskills](../addons/Tradeskills.md) (1).

<a id="fn-addadditive"></a>
### AddAdditive

`CraftingLib.AddAdditive(itemAdditive)`

Attempts to add an additive to the current crafting attempt.

| Parameter | Type | Description |
|---|---|---|
| `itemAdditive` | Item | The additive that should be used for the current crafting session. |

*Used by shipped addons:* 1 call site in 1 addon: [CraftingGrid](../addons/CraftingGrid.md) (1).

<a id="fn-completecraft"></a>
### CompleteCraft

`CraftingLib.CompleteCraft(tCrafting) → Bool`

Tells the client to complete the current schematic. If this is called on a non-equipment based crafting schematic, no parameters are needed.

| Parameter | Type | Description |
|---|---|---|
| `tCrafting` | Table | The parameters representing the player's chooses while crafting. Fields: `nApSpSplitDelta` Integer; `itemPowerCore` Item; `arStats` Table |

**Returns** *Bool* — Returns true if the request was sent to the server.

*Developer note (from the docs):* Thresholds should be allowed to be 1 based in Lua.

*Client binary trace:* sends `ClientVehicleDisembark` (0x1AF) (2 calls deep), `ClientCraftingComplexCraft` (0x84F) (2 calls deep), `ClientCraftingSimpleCraft` (0x850) (2 calls deep); deeper shared call paths (3–4 calls, often conditional or unrelated side effects) also reach `ClientEmote` (0x37E), `ClientP2PTradingCancelTrade` (0x18F).

*Used by shipped addons:* 2 call sites in 2 addons: [Crafting](../addons/Crafting.md) (1), [CraftingGrid](../addons/CraftingGrid.md) (1).

<a id="fn-showtradeskilltutorial"></a>
### ShowTradeskillTutorial

`CraftingLib.ShowTradeskillTutorial()`

Starts up the tutorial for tradeskills if tutorials are not disabled and the tutorial is not flagged as "seen".

*Used by shipped addons:* 1 call site in 1 addon: [Crafting](../addons/Crafting.md) (1).

<a id="fn-getachievementcategoryfortier"></a>
### GetAchievementCategoryForTier

`CraftingLib.GetAchievementCategoryForTier(eTradeskill, eTier) → Integer`

Gets the achievement category id for the tradeskill tier's associated achievement.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskill` | CraftingLib.CodeEnumTradeskill | The tradeskill that the function will use to find the achievement category. |
| `eTier` | CraftingLib.CodeEnumTradeskillTier | The tier that the function will return the achievement category id for. |

**Returns** *Integer* — The id number for the achievement category that the tradeskill tier belongs to.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettierforachievementcategory"></a>
### GetTierForAchievementCategory

`CraftingLib.GetTierForAchievementCategory(idCategory) → CraftingLib.CodeEnumTradeskillTier`

Gets the tradeskill tier that matches the achievement category that is passed in.

| Parameter | Type | Description |
|---|---|---|
| `idCategory` | Integer | The id for the achievement category that the function will match to a tradeskill tier. |

**Returns** *CraftingLib.CodeEnumTradeskillTier* — The tier that corresponds with the achievement category that was passed in.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getschematiccraftablecount"></a>
### GetSchematicCraftableCount

`CraftingLib.GetSchematicCraftableCount(idSchematic) → Integer`

*Docs flags:* Deprecated

Gets the number of times a specified schematic can be crafted based on the items in the player's inventory, supply satchel, and bank.

| Parameter | Type | Description |
|---|---|---|
| `idSchematic` | Integer | The id number of the schematic. |

**Returns** *Integer* — The number of times the schematic can be created based on the items in the player's inventory, supply satchel, and bank.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isatcraftingstation"></a>
### IsAtCraftingStation

`CraftingLib.IsAtCraftingStation() → Boolean`

Checks if the player is within range of a crafting station.

**Returns** *Boolean* — Determines whether the player is within range of a crafting station or not.

*Used by shipped addons:* 5 call sites in 4 addons: [CraftingGrid](../addons/CraftingGrid.md) (2), [Crafting](../addons/Crafting.md) (1), [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md) (1), [Tradeskills](../addons/Tradeskills.md) (1).

<a id="fn-gettradeskilltalents"></a>
### GetTradeskillTalents

`CraftingLib.GetTradeskillTalents(eTradeskillId, bDebugPrint) → Table[]`

Gets a list of all the talents for a particular tradeskill.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskillId` | CraftingLib.CodeEnumTradeskill | The function will get the talents for the tradeskill with this ID. |
| `bDebugPrint` | Boolean | If this is set to true, then the player will see debug information in their chat log. |

**Returns** *Table[]* — Information on each of the talent tiers for the tradeskill that was passed in to this function.
  - `nPointsRequired` *Integer* — The number of points required to reach this talent tier.
  - `tTalents` *Table[]* — Information on each talent in this tier.

*Used by shipped addons:* 1 call site in 1 addon: [Tradeskills](../addons/Tradeskills.md) (1).

<a id="fn-picktradeskilltalent"></a>
### PickTradeskillTalent

`CraftingLib.PickTradeskillTalent(eTradeskillId, nTalentTier, idTalent)`

Attempts to activate the specified talent.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskillId` | CraftingLib.CodeEnumTradeskill | The id of the tradeskill that the talent belongs to. |
| `nTalentTier` | Integer | The talent tier that the talent belongs to. |
| `idTalent` | Integer | The id number for the talent that was chosen. |

*Client binary trace:* sends `ClientTradeskillPickTalent` (0x84E).

*Used by shipped addons:* 1 call site in 1 addon: [Tradeskills](../addons/Tradeskills.md) (1).

<a id="fn-resettradeskilltalents"></a>
### ResetTradeskillTalents

`CraftingLib.ResetTradeskillTalents(eTradeskillId)`

Attempts to reset the talents that are set for the specified tradeskill.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskillId` | CraftingLib.CodeEnumTradeskill | The function will attempt to reset the talents of the tradeskill with this id. |

*Client binary trace:* sends `ClientTradeskillResetTalents` (0x858).

*Used by shipped addons:* 1 call site in 1 addon: [Tradeskills](../addons/Tradeskills.md) (1).

<a id="fn-gettradeskilltierxp"></a>
### GetTradeskillTierXp

`CraftingLib.GetTradeskillTierXp(eTradeskillId, eTradeskillTier) → Integer`

Gets the amount of XP required to reach a specific tradeskill tier.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskillId` | CraftingLib.CodeEnumTradeskill | The id number of the Tradeskill that this function query. |
| `eTradeskillTier` | CraftingLib.CodeEnumTradeskillTier | The function will return the XP amount required to reach this tier. |

**Returns** *Integer* — The amount of XP required to reach the tradeskill / tier combination that was passed into the function.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettradeskilltalentrespeccost"></a>
### GetTradeskillTalentRespecCost

`CraftingLib.GetTradeskillTalentRespecCost(eTradeskillId) → Money`

Gets the amount and type of currency needed to reset the tradeskill's talents.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskillId` | CraftingLib.CodeEnumTradeskill | The function will check the talent respec cost for this tradeskill. |

**Returns** *Money* — The type and amount of currency needed to reset the tradeskill's talents.

*Used by shipped addons:* 1 call site in 1 addon: [Tradeskills](../addons/Tradeskills.md) (1).

<a id="fn-getavailableadditives"></a>
### GetAvailableAdditives

`CraftingLib.GetAvailableAdditives(eTradeskill, idSchematic) → Item[]`

Gets a list of the additives that are available for the specified schematic.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskill` | CraftingLib.CodeEnumTradeskill | The tradeskill that the schematic belongs to. |
| `idSchematic` | Integer | The function will get the additives that can be used with the schematic with this id. |

**Returns** *Item[]* — An array of the different additives that can be used with the schematic.

*Used by shipped addons:* 1 call site in 1 addon: [CraftingGrid](../addons/CraftingGrid.md) (1).

<a id="fn-getavailablecatalysts"></a>
### GetAvailableCatalysts

`CraftingLib.GetAvailableCatalysts(eTradeskill, idSchematic) → Table[]`

Gets a list of the catalysts that are in the player's inventory and can be used with the specified schematic.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskill` | CraftingLib.CodeEnumTradeskill | The tradeskill that the schematic belongs to. |
| `idSchematic` | Integer | The function will get a list of the catalysts that can be used with the schematic with this id. |

**Returns** *Table[]* — An array that contains both the catalyst items that can be used with the schematic and the number that the player has in their inventory.
  - `nCount` *Integer* — The number of this catalyst that is in the player's inventory.
  - `itemCatalyst` *Item* — The catalyst that is in the player's inventory.

*Used by shipped addons:* 1 call site in 1 addon: [CraftingGrid](../addons/CraftingGrid.md) (1).

<a id="fn-getrelearncooldown"></a>
### GetRelearnCooldown

`CraftingLib.GetRelearnCooldown() → Integer`

Gets the amount of time (in milliseconds) before the player can swap their tradeskills.

**Returns** *Integer* — The amount of time (in milliseconds) before the player can swap their tradeskills again.

*Developer note (from the docs):* May be depricated.

*Used by shipped addons:* 1 call site in 1 addon: [TradeskillTrainer](../addons/TradeskillTrainer.md) (1).

<a id="fn-getrelearncost"></a>
### GetRelearnCost

`CraftingLib.GetRelearnCost(eTradeskillId) → Money`

The amount of currency the player will have to spend to swap one of their tradeskills with another.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskillId` | CraftingLib.CodeEnumTradeskill | The id of the tradeskill that the player wants to learn. |

**Returns** *Money* — The price to swap tradeskills.

*Used by shipped addons:* 1 call site in 1 addon: [TradeskillTrainer](../addons/TradeskillTrainer.md) (1).

<a id="fn-addruneslot"></a>
### AddRuneSlot

`CraftingLib.AddRuneSlot(nNewSlotCount)`

*Docs flags:* Deprecated

Attempts to add a rune slot to an item.

| Parameter | Type | Description |
|---|---|---|
| `nNewSlotCount` | Integer | The number of rune slots on the item after adding a new one. |

*Developer note (from the docs):* Need to figure out what event is fired if this is successful.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getitemswithruneslots"></a>
### GetItemsWithRuneSlots

`CraftingLib.GetItemsWithRuneSlots(bIncludeEquipped, bIncludeBags) → Item[]`

Gets a list of each item with rune slots that the player owns.

| Parameter | Type | Description |
|---|---|---|
| `bIncludeEquipped` | Boolean | Whether items that the player has equipped should be included in the list or not. |
| `bIncludeBags` | Boolean | Whether items that are in the player's bags should be included in the list or not. |

**Returns** *Item[]* — An array of items that have rune slots and are in the specified locations.

*Remarks:* If neither variable that is passed in is set to true, the list of items will be empty.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getavailableproperties"></a>
### GetAvailableProperties

`CraftingLib.GetAvailableProperties() → Table[]`

Gets details of of all craftable properties. During a crafting session then this will include the properties that the player has learned.

**Returns** *Table[]* — An array of tables representing each group of properties.
  - `eCraftingGroup` *CraftingLib.CodeEnumItemCraftingGroupFlag* — The group identifing this set of properties. The Fusion group will contain all properties.
  - `arProperties` *Unit.CodeEnumProperties[]* — The set of properties within this crafting group.

*Used by shipped addons:* 2 call sites in 1 addon: [Crafting](../addons/Crafting.md) (2).

<a id="fn-getavailablemicrochips"></a>
### GetAvailableMicrochips

`CraftingLib.GetAvailableMicrochips(idSchematic, eUnitProperty, nOffset, nCount, nPowerCoreId) → Item[]`

*Docs flags:* Deprecated

Gets a list of the microchips that can be used with the specified schematic.

| Parameter | Type | Description |
|---|---|---|
| `idSchematic` | Integer | The schematic that the function will poll for the microchips that can be used. |
| `eUnitProperty` | Unit.CodeEnumProperties | The microchips that are returned all share this property. |
| `nOffset` | Integer | The starting index of the returned table. |
| `nCount` | Integer | The number of entries in the table that is returned by the function. This value defaults to 1 if none is passed in. |
| `nPowerCoreId` | Integer | The item id of the power core that is slotted for the recipe. This will affect the microchips that are returned. If no value is passed in, it defaults to 0. |

**Returns** *Item[]* — A table that contains a list of microchips that are available for the schematic.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getavailablepowercores"></a>
### GetAvailablePowerCores

`CraftingLib.GetAvailablePowerCores(idSchematic) → Item[]`

Gets a list of power cores that can be used with the specified schematic.

| Parameter | Type | Description |
|---|---|---|
| `idSchematic` | Integer | The function will return a list of power cores that are compatable with the schematic with this id. |

**Returns** *Item[]* — A table that contains the item information for power cores that can be used for the specified schematic.

*Used by shipped addons:* 5 call sites in 2 addons: [Tradeskills](../addons/Tradeskills.md) (3), [Crafting](../addons/Crafting.md) (2).

<a id="fn-getpropertychiptype"></a>
### GetPropertyChipType

`CraftingLib.GetPropertyChipType()`

*Docs flags:* Deprecated

*Developer note (from the docs):* This doesn't appear to be called anywhere in our addons. Probably depricated.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-clearruneslot"></a>
### ClearRuneSlot

`CraftingLib.ClearRuneSlot(nSlotIdx)`

*Docs flags:* Deprecated

Attempts to remove the rune in the specified rune slot.

| Parameter | Type | Description |
|---|---|---|
| `nSlotIdx` | Integer | The index of the rune slot that the function will attempt to clear. |

*Developer note (from the docs):* Need to figure out what event is fired as a response.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentoverchargeinfo"></a>
### GetCurrentOverchargeInfo

`CraftingLib.GetCurrentOverchargeInfo(arMicrochipIds, arThresholds) → Table`

*Docs flags:* Deprecated

Gets information on the current overcharge and various overcharge limits of the current Circuit Board schematic.

| Parameter | Type | Description |
|---|---|---|
| `arMicrochipIds` | Integer[] | An array that contains the item ids of each microchip set in the schematic. |
| `arThresholds` | Integer[] | An array that contains the thresholds used for each microchip slot. |

**Returns** *Table* — A table that contains information on all things overcharge related to the current schematic.
  - `arMultipliers` *Float[]* — The property multipliers used for each microchip where the player matched the color of the chip with the slot.
  - `fOverchargeCompleteSuccess` *Float* — The maximum amount of overcharge where the chance of success is 100%.
  - `fOverchargeCompleteFailure` *Float* — The amount of overcharge where the chance to fail will reach 100%.
  - `fCraftingOvercharge` *Float* — The current amount of overcharge for the schematic.
  - `fOverchargeAllowable` *Float* — The maximum amount of overcharge that is allowed for the schematic.
  - `fCraftingFailChance` *Float* — The chance that the crafting attempt will fail with the current amount of overcharge.
  - `fFailureAtAllowable` *Float* — The failure chance when the maximum amount of overcharge is set for the schematic.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getengravinginfo"></a>
### GetEngravingInfo

`CraftingLib.GetEngravingInfo(itemSource) → Table`

*Docs flags:* Incomplete

Gets information about adding, clearing, rerolling, and unlocking Rune Slots in an item.

| Parameter | Type | Description |
|---|---|---|
| `itemSource` | Item | The item that the function will query for information on its Rune Slots. |

**Returns** *Table* — A table that contains information on the requirements to modify an item's Rune Slots.
  - `tAddInfo` *Table* — Information on adding Rune Slots to the item.
  - `tClearInfo` *Table* — Information on clearing a Rune from a Rune Slot.
  - `tRerollInfo` *Table* — Information on rerolling a Rune Slot on the item.

*Used by shipped addons:* 3 call sites in 1 addon: [Runecrafting](../addons/Runecrafting.md) (3).

<a id="fn-rerollruneslot"></a>
### RerollRuneSlot

`CraftingLib.RerollRuneSlot(itemSource, nSlotIdx)`

*Docs flags:* Deprecated

Attempts to change a rune slot to a different type.

| Parameter | Type | Description |
|---|---|---|
| `itemSource` | Item | The item that contains the rune slot that the function will attempt to reroll. |
| `nSlotIdx` | Integer | The index of the rune slot that the function will attempt to reroll. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-completererollrunetype"></a>
### CompleteRerollRuneType

`CraftingLib.CompleteRerollRuneType()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getvalidruneitems"></a>
### GetValidRuneItems

`CraftingLib.GetValidRuneItems(itemSelected, nSlot) → Item[]`

Gets a list of all of the valid runes for a specific rune slot. This list filters based on slot type and removes duplicate runes.

| Parameter | Type | Description |
|---|---|---|
| `itemSelected` | Item | The function will return the valid runes for this item. |
| `nSlot` | Integer | The function will return all of the valid runes for the rune slot at this index. |

**Returns** *Item[]* — An array of runes that can be set to the specified rune slot.

*Used by shipped addons:* 1 call site in 1 addon: [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-getitemswithruneslots"></a>
### GetItemsWithRuneSlots

`CraftingLib.GetItemsWithRuneSlots()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-unlockruneslot"></a>
### UnlockRuneSlot

`CraftingLib.UnlockRuneSlot(itemSource, nSlotIdx)`

*Docs flags:* Deprecated

Attempts to unlock a rune slot on an item.

| Parameter | Type | Description |
|---|---|---|
| `itemSource` | Item | The function will attempt to unlock a rune slot that belongs to this item. |
| `nSlotIdx` | Integer | The index of the rune slot that the function will attempt to unlock. |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-installruneintoslot"></a>
### InstallRuneIntoSlot

`CraftingLib.InstallRuneIntoSlot(itemSource, tInstalledRunes)`

Attempts to update the runes that should be installed on an item.

| Parameter | Type | Description |
|---|---|---|
| `itemSource` | Item | The item that the rune will be installed in. |
| `tInstalledRunes` | Integer[] | An array of item ids for runes that should be installed on the item after the operation is complete. |

*Client binary trace:* sends `ClientCraftingRuneInstall` (0x85B); fires [GenericError](../events/G.md#ev-genericerror).

*Used by shipped addons:* 1 call site in 1 addon: [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-isatengravingstation"></a>
### IsAtEngravingStation

`CraftingLib.IsAtEngravingStation()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-kfcoordinatebonusloyaltyradius"></a>
### kfCoordinateBonusLoyaltyRadius

`CraftingLib.kfCoordinateBonusLoyaltyRadius()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrunecraftingschematicfilters"></a>
### GetRunecraftingSchematicFilters

`CraftingLib.GetRunecraftingSchematicFilters()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Runecrafting](../addons/Runecrafting.md) (2).

<a id="fn-getrunesetschematicfilters"></a>
### GetRuneSetSchematicFilters

`CraftingLib.GetRuneSetSchematicFilters()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-getrunecraftingschematiclist"></a>
### GetRunecraftingSchematicList

`CraftingLib.GetRunecraftingSchematicList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-getrunesetschematiclist"></a>
### GetRuneSetSchematicList

`CraftingLib.GetRuneSetSchematicList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-getrunecraftinglevels"></a>
### GetRunecraftingLevels

`CraftingLib.GetRunecraftingLevels()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-getrunecraftingpropertyids"></a>
### GetRunecraftingPropertyIds

`CraftingLib.GetRunecraftingPropertyIds()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrunesets"></a>
### GetRuneSets

`CraftingLib.GetRuneSets()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-getuniversalschematicsowned"></a>
### GetUniversalSchematicsOwned

`CraftingLib.GetUniversalSchematicsOwned()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [Inventory](../addons/Inventory.md) (1), [MasterCraftsman](../addons/MasterCraftsman.md) (1).

<a id="fn-isatmastercraftsman"></a>
### IsAtMasterCraftsman

`CraftingLib.IsAtMasterCraftsman()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Crafting](../addons/Crafting.md) (1).

## Enumerations

- **CraftingLib.CodeEnumTradeskill** — A list of the different tradeskills available to the player. Augmentor, Farmer, and Fishing are not currently used.: `Weaponsmith`, `Cooking`, `Armorer`, `Mining`, `Outfitter`, `Survivalist`, `Augmentor`, `Architect`, `Relic_Hunter`, `Fishing`, `Farmer`, `Tailor`, `Runecrafting`
- **CraftingLib.CodeEnumTradeskillTier** — These values represent the various tradeskill tiers.: `Novice`, `Apprentice`, `Journeyman`, `Expert`, `Artisan`, `Zero`, `Master`, `GrandMaster`
- **CraftingLib.CodeEnumCraftingDiscoveryHotCold** — A set of enums representing how close a player was to discovering a schematic while performing non-equipment based tradeskills.: `Cold`, `Warm`, `Hot`, `Success`
- **CraftingLib.CodeEnumTradeskillResult** — A list of possible outcomes for several tradeskill actions.: `Success`, `InsufficentFund`, `InvalidItem`, `InvalidSlot`, `MissingEngravingStation`, `Unlocked`, `UnknownError`, `GlyphExists`, `MissingGlyph`, `DuplicateGlyph`, `AttemptFailed`, `GlyphSlotLimit`, `RuneExists`, `MissingRune`, `DuplicateRune`, `RuneSlotLimit`
- **CraftingLib.CodeEnumCraftingDirection** — A list of directions used when performing non-equipment based tradeskills.: `None`, `N`, `NE`, `E`, `SE`, `S`, `SW`, `W`, `NW`
- **CraftingLib.CodeEnumItemCraftingGroupFlag**: `Air`, `Water`, `Earth`, `Fire`, `Logic`, `Life`, `Fusion`
- **CraftingLib.CodeEnumItemStatType**: `None`, `UnitProperty`, `Random`, `Set`, `UnlockedGroup`, `UNUSED03`

## Constants

`kfCoordinateBonusSignatureRadius`, `kfCoordinateBonusLoyaltyRadius`
