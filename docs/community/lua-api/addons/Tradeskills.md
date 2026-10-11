# Tradeskills

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Tradeskill container window with three tabs: Schematics list (TradeskillSchematics), tech-tree achievements (TradeskillTree) and Talents (TradeskillTalents).

*Files:* `TradeskillContainer.lua`, `TradeskillContainer.xml`, `TradeskillSchematics.lua`, `TradeskillSchematics.xml`, `TradeskillTalents.lua`, `TradeskillTalents.xml`, `TradeskillTree.lua`, `TradeskillTree.xml`, `toc.xml` · 1826 lines of Lua

## Server-driven state it needs

- CraftingLib.GetKnownTradeskills / GetTradeskillInfo (eTier, bIsActive, bIsHobby, bIsHarvesting, nXp, nXpForNextTier, nTalentPoints, bIsCoordinateCrafting)
- GetSchematicList(eTradeskill, nil, nTier, bFilterLocked) / GetSchematicInfo (bIsKnown, bIsOneUse, bIsAutoCraft, arMaterials, tSubRecipes, achSource)
- AchievementsLib.GetTradeskillAchievementCategoryTree / GetTradeskillAchievementLayout; GetTradeskillTalents; GetTradeskillTalentRespecCost
- Events: CraftingSchematicLearned, TradeSkills_Learned, TradeskillLearnedFromTHOR, ProfessionAchievementUpdated, UpdateInventory, PlayerCurrencyChanged

## Notable logic

- Opened by AlwaysShowTradeskills/ToggleTradeskills/TradeSkills_Learned/TradeskillLearnedFromTHOR; refuses to open while the player is casting.
- Schematic list excludes harvesting tradeskills and Runecrafting; hobby tradeskills use tier 0; active ones list tiers from current eTier down.
- Craft button fires GenericEvent_CraftFromPL and hides the window; for bIsAutoCraft schematics a Simple Craft button (only visible at a crafting station, 1s station-check timer) calls CraftingLib.CraftItem(id) directly with no CompleteCraft.
- Talents tab excludes Farmer and Runecrafting; talents in a tier are disabled if nTalentPoints < nPointsRequired or one talent in the tier is already bActive.
- PickTradeskillTalent(idTradeskill, nLevel, idTalent) -> ClientTradeskillPickTalent; ResetTradeskillTalents(id) -> ClientTradeskillResetTalents (traced); both just start a 1s timer and redraw from client state, no reply event is awaited.
- Reset confirm is disabled client-side if respec cost (any money type) exceeds the player's currency of that type.
- Harvesting tradeskills show only tier XP (nXp / nXpForNextTier) in the talents tab.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AlwaysHideTradeskills](../events/A.md#ev-alwayshidetradeskills) | addon (Lua generic event) |  |
| [AlwaysShowTradeskills](../events/A.md#ev-alwaysshowtradeskills) | addon (Lua generic event) |  |
| [CraftingSchematicLearned](../events/C.md#ev-craftingschematiclearned) | client-internal |  |
| [FloatTextPanel_ToggleTechTreeWindow](../events/F.md#ev-floattextpanel-toggletechtreewindow) | addon (Lua generic event) |  |
| [GenericEvent_InitializeAchievementTree](../events/G.md#ev-genericevent-initializeachievementtree) | addon (Lua generic event) |  |
| [GenericEvent_InitializeSchematicsTree](../events/G.md#ev-genericevent-initializeschematicstree) | addon (Lua generic event) |  |
| [GenericEvent_InitializeTradeskillTalents](../events/G.md#ev-genericevent-initializetradeskilltalents) | addon (Lua generic event) |  |
| [GenericEvent_OpenToSearchSchematic](../events/G.md#ev-genericevent-opentosearchschematic) | addon (Lua generic event) |  |
| [GenericEvent_OpenToSpecificSchematic](../events/G.md#ev-genericevent-opentospecificschematic) | unknown |  |
| [GenericEvent_OpenToSpecificTechTree](../events/G.md#ev-genericevent-opentospecifictechtree) | addon (Lua generic event) |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [ProfessionAchievementUpdated](../events/P.md#ev-professionachievementupdated) | traced (direct) | ServerAchievementUpdate |
| [ToggleTradeskills](../events/T.md#ev-toggletradeskills) | client-internal |  |
| [TradeSkills_Learned](../events/T.md#ev-tradeskills-learned) | client-internal |  |
| [TradeskillLearnedFromTHOR](../events/T.md#ev-tradeskilllearnedfromthor) | addon (Lua generic event) |  |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |
| [WorkOrderLocate](../events/W.md#ev-workorderlocate) | traced (indirect) | ServerQuestStateChange, ServerQuestObjectiveUpdate |

## Events it fires (Event_FireGenericEvent)

[AlwaysHideTradeskills](../events/A.md#ev-alwayshidetradeskills), [GenericEvent_ClearCraftSummary](../events/G.md#ev-genericevent-clearcraftsummary), [GenericEvent_ContextMenuItem](../events/G.md#ev-genericevent-contextmenuitem), [GenericEvent_CraftFromPL](../events/G.md#ev-genericevent-craftfrompl), [GenericEvent_CraftSummaryMsg](../events/G.md#ev-genericevent-craftsummarymsg), [GenericEvent_InitializeAchievementTree](../events/G.md#ev-genericevent-initializeachievementtree), [GenericEvent_InitializeSchematicsTree](../events/G.md#ev-genericevent-initializeschematicstree), [GenericEvent_InitializeTradeskillTalents](../events/G.md#ev-genericevent-initializetradeskilltalents), [GenericEvent_OpenToSearchSchematic](../events/G.md#ev-genericevent-opentosearchschematic), [GenericEvent_OpenToSpecificTechTree](../events/G.md#ev-genericevent-opentospecifictechtree), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Achievement](../libraries/Achievement.md) | [GetCategoryId](../libraries/Achievement.md#m-getcategoryid) | 2 |  |
| [Achievement](../libraries/Achievement.md) | [GetChecklistItems](../libraries/Achievement.md#m-getchecklistitems) | 4 |  |
| [Achievement](../libraries/Achievement.md) | [GetProgressText](../libraries/Achievement.md#m-getprogresstext) | 1 |  |
| [Achievement](../libraries/Achievement.md) | [GetTradeskillLayout](../libraries/Achievement.md#m-gettradeskilllayout) | 2 |  |
| [Achievement](../libraries/Achievement.md) | [GetTradeskillRewards](../libraries/Achievement.md#m-gettradeskillrewards) | 2 |  |
| [Achievement](../libraries/Achievement.md) | [IsChecklist](../libraries/Achievement.md#m-ischecklist) | 3 |  |
| [AchievementsLib](../libraries/AchievementsLib.md) | [GetTradeskillAchievementCategoryTree](../libraries/AchievementsLib.md#fn-gettradeskillachievementcategorytree) | 3 |  |
| [AchievementsLib](../libraries/AchievementsLib.md) | [GetTradeskillAchievementLayout](../libraries/AchievementsLib.md#fn-gettradeskillachievementlayout) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 37 |  |
| [Apollo](../libraries/Apollo.md) | [GetTextWidth](../libraries/Apollo.md#fn-gettextwidth) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 24 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 21 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 7 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 6 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 6 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 14 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 22 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 1 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [CraftItem](../libraries/CraftingLib.md#fn-craftitem) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetAvailablePowerCores](../libraries/CraftingLib.md#fn-getavailablepowercores) | 3 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetCurrentCraft](../libraries/CraftingLib.md#fn-getcurrentcraft) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetKnownTradeskills](../libraries/CraftingLib.md#fn-getknowntradeskills) | 4 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetSchematicInfo](../libraries/CraftingLib.md#fn-getschematicinfo) | 9 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetSchematicList](../libraries/CraftingLib.md#fn-getschematiclist) | 2 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetTradeskillInfo](../libraries/CraftingLib.md#fn-gettradeskillinfo) | 5 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetTradeskillTalentRespecCost](../libraries/CraftingLib.md#fn-gettradeskilltalentrespeccost) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetTradeskillTalents](../libraries/CraftingLib.md#fn-gettradeskilltalents) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [IsAtCraftingStation](../libraries/CraftingLib.md#fn-isatcraftingstation) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [PickTradeskillTalent](../libraries/CraftingLib.md#fn-picktradeskilltalent) | 1 | ClientTradeskillPickTalent |
| [CraftingLib](../libraries/CraftingLib.md) | [ResetTradeskillTalents](../libraries/CraftingLib.md#fn-resettradeskilltalents) | 1 | ClientTradeskillResetTalents |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 6 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 21 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 17 |  |
| [Item](../libraries/Item.md) | [GetBackpackCount](../libraries/Item.md#fn-getbackpackcount) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 3 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 3 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 2 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 4 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 4 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 3 |  |
| [Unit](../libraries/Unit.md) | [IsCasting](../libraries/Unit.md#m-iscasting) | 6 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 10 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 4 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 11 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 11 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 308 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 9 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 17 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 14 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 38 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 9 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 8 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 13 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 4 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 6 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 13 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 3 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 17 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 25 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 12 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 38 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 5 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 6 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 4 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 58 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 4 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 4 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [StartTooltip](../libraries/XmlDoc.md#m-starttooltip) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 2 |  |

## Window events used in its forms

`ButtonSignal` (19), `ButtonCheck` (9), `ButtonUncheck` (6), `WindowClosed` (2), `EditBoxChanged` (1), `MouseButtonUp` (1), `MouseButtonDown` (1), `MouseEnter` (1), `MouseExit` (1)
