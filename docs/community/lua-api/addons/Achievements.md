# Achievements

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Read-only achievement browser embedded in the Progress Log (player and guild tabs, category tree, summary and recent list, tiered and checklist achievements).

*Files:* `Achievements.lua`, `Achievements.xml`, `toc.xml` · 1014 lines of Lua

## Server-driven state it needs

- AchievementsLib.GetAchievementCategoryTree(bGuild), GetAchievementsForCategory(cat, true, bGuild), GetRecentCompletedAchievements(10, bGuild), GetAchievementPoints / GetGuildAchievementPoints
- Per achievement: IsComplete, GetNumCompleted/GetNumNeeded, GetDateCompleted, GetChecklistItems (bIsComplete), Get(Parent|Child)Tier, GetRewards (strTitle), IsCurrencyShown/GetCurrencySystem, IsGuildAchievement
- Events: AchievementUpdated, AchievementGranted

## Notable logic

- Loaded into g_wndProgressLog ContentWnd_4 on PL_ToggleAchievementWindow. With an achievement argument it zooms to that achievement's category and switches player/guild mode as needed.
- AchievementUpdated redraws the summary screen, or only that entry (checklist / tier / simple), and refreshes the point total.
- AchievementGranted is registered to OnAchievementGranted, which is not defined in the file, so completion is shown only through AchievementUpdated in this addon (FloatTextPanel, MatchMaker and GuildPerks also listen).
- Only title rewards are displayed (tRewards.strTitle:GetTitle()). Tier chains are walked through GetParentTier with a safety cap of 99.
- Sends no client messages.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AchievementGranted](../events/A.md#ev-achievementgranted) | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [AchievementUpdated](../events/A.md#ev-achievementupdated) | traced (direct) | ServerAchievementUpdate |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [PL_TabChanged](../events/P.md#ev-pl-tabchanged) | addon (Lua generic event) |  |
| [PL_ToggleAchievementWindow](../events/P.md#ev-pl-toggleachievementwindow) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Achievement](../libraries/Achievement.md) | [GetCategoryId](../libraries/Achievement.md#m-getcategoryid) | 3 |  |
| [Achievement](../libraries/Achievement.md) | [GetChecklistItems](../libraries/Achievement.md#m-getchecklistitems) | 3 |  |
| [Achievement](../libraries/Achievement.md) | [GetChildTier](../libraries/Achievement.md#m-getchildtier) | 6 |  |
| [Achievement](../libraries/Achievement.md) | [GetCurrencySystem](../libraries/Achievement.md#m-getcurrencysystem) | 2 |  |
| [Achievement](../libraries/Achievement.md) | [GetDateCompleted](../libraries/Achievement.md#m-getdatecompleted) | 2 |  |
| [Achievement](../libraries/Achievement.md) | [GetParentTier](../libraries/Achievement.md#m-getparenttier) | 11 |  |
| [Achievement](../libraries/Achievement.md) | [GetProgressText](../libraries/Achievement.md#m-getprogresstext) | 1 |  |
| [Achievement](../libraries/Achievement.md) | [IsChecklist](../libraries/Achievement.md#m-ischecklist) | 4 |  |
| [Achievement](../libraries/Achievement.md) | [IsCurrencyShown](../libraries/Achievement.md#m-iscurrencyshown) | 2 |  |
| [Achievement](../libraries/Achievement.md) | [IsGuildAchievement](../libraries/Achievement.md#m-isguildachievement) | 3 |  |
| [AchievementsLib](../libraries/AchievementsLib.md) | [GetAchievementCategoryTree](../libraries/AchievementsLib.md#fn-getachievementcategorytree) | 2 |  |
| [AchievementsLib](../libraries/AchievementsLib.md) | [GetAchievementPoints](../libraries/AchievementsLib.md#fn-getachievementpoints) | 3 |  |
| [AchievementsLib](../libraries/AchievementsLib.md) | [GetAchievementsForCategory](../libraries/AchievementsLib.md#fn-getachievementsforcategory) | 2 |  |
| [AchievementsLib](../libraries/AchievementsLib.md) | [GetCategoryParent](../libraries/AchievementsLib.md#fn-getcategoryparent) | 1 |  |
| [AchievementsLib](../libraries/AchievementsLib.md) | [GetGuildAchievementPoints](../libraries/AchievementsLib.md#fn-getguildachievementpoints) | 1 |  |
| [AchievementsLib](../libraries/AchievementsLib.md) | [GetRecentCompletedAchievements](../libraries/AchievementsLib.md#fn-getrecentcompletedachievements) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 16 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 17 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 8 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 3 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 11 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 24 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [Print](../libraries/Global.md#fn-print) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 14 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellLuaData](../libraries/GridWindow.md#m-getcellluadata) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellImage](../libraries/GridWindow.md#m-setcellimage) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellLuaData](../libraries/GridWindow.md#m-setcellluadata) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerPathType](../libraries/Unit.md#m-getplayerpathtype) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 8 |  |
| [Window](../libraries/Window.md) | [ClearFocus](../libraries/Window.md#m-clearfocus) | 6 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 6 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 12 |  |
| [Window](../libraries/Window.md) | [EnsureChildVisible](../libraries/Window.md#m-ensurechildvisible) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 183 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 18 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 27 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 11 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 9 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 9 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 4 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 5 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 21 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 24 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 8 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 5 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 27 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (12), `ButtonUncheck` (7), `ButtonSignal` (2), `EditBoxChanged` (1), `GenerateTooltip` (1)
