# XPBar

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Experience bar and HUD stats: XP and rested XP, elder points and gems after the level cap, path XP, currencies, bag slots, PvP flag and premium tier.

*Files:* `XPBar.lua`, `XPBar.xml`, `toc.xml` · 724 lines of Lua

## Server-driven state it needs

- UI_XPChanged, ElderPointsGained, UpdatePathXp, PlayerLevelChange, PlayerCurrencyChanged, PremiumTierChanged
- GetXp, GetXpToCurrentLevel, GetXpToNextLevel, GetRestXp, GetRestXpKillCreaturePool, GetElderPoints, GetPeriodicElderPoints; GameLib.ElderPointsDailyMax and ElderPointsPerGem
- PlayerPathLib.GetPathXP and GetPathXPAtLevel; GameLib.GetOmnibitsBonusInfo, HasXPBonus

## Notable logic

- Also shows mentoring state (Group_MentorRelationship)

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [ElderPointsGained](../events/E.md#ev-elderpointsgained) | traced (direct) | Msg_0x1A4 |
| [Group_MentorRelationship](../events/G.md#ev-group-mentorrelationship) | client-internal |  |
| [KeyBindingKeyChanged](../events/K.md#ev-keybindingkeychanged) | client-internal |  |
| [OptionsUpdated_HUDPreferences](../events/O.md#ev-optionsupdated-hudpreferences) | addon (Lua generic event) |  |
| [PersonaUpdateCharacterStats](../events/P.md#ev-personaupdatecharacterstats) | client-internal |  |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [ShowResurrectDialog](../events/S.md#ev-showresurrectdialog) | traced (indirect) | ServerResurrectionShow |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UI_XPChanged](../events/U.md#ev-ui-xpchanged) | traced (indirect) | ServerExperienceGained, ServerPlayerCreate |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |
| [UnitNameChanged](../events/U.md#ev-unitnamechanged) | traced (direct) | Msg_0x8CC, Msg_0x939 |
| [UnitPvpFlagsChanged](../events/U.md#ev-unitpvpflagschanged) | traced (direct) | ServerPvpCooldownClear, ServerPvpCooldownUpdate, ServerUnitPvpStateChange |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |
| [UpdatePathXp](../events/U.md#ev-updatepathxp) | traced (direct) | ServerPathUpdateXP |
| [UpdateRewardProperties](../events/U.md#ev-updaterewardproperties) | client-internal |  |

## Events it fires (Event_FireGenericEvent)

[InterfaceMenu_ToggleInventory](../events/I.md#ev-interfacemenu-toggleinventory), [OptionsUpdated_HUDTriggerTutorial](../events/O.md#ev-optionsupdated-hudtriggertutorial), [PlayerPathShow](../events/P.md#ev-playerpathshow), [ToggleCharacterWindow](../events/T.md#ev-togglecharacterwindow), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAlternativeCurrency](../libraries/AccountItemLib.md#fn-getalternativecurrency) | 2 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTier](../libraries/AccountItemLib.md#fn-getpremiumtier) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumTierMax](../libraries/AccountItemLib.md#fn-getpremiumtiermax) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 12 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 65 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 21 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 3 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [CashWindow](../libraries/CashWindow.md) | [GetDisplayWidth](../libraries/CashWindow.md#m-getdisplaywidth) | 1 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [DoAnyItemsBeginQuest](../libraries/GameLib.md#fn-doanyitemsbeginquest) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetOmnibitsBonusInfo](../libraries/GameLib.md#fn-getomnibitsbonusinfo) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 5 |  |
| [GameLib](../libraries/GameLib.md) | [GetPvpFlagInfo](../libraries/GameLib.md#fn-getpvpflaginfo) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTotalInventorySlots](../libraries/GameLib.md#fn-gettotalinventoryslots) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [HasXPBonus](../libraries/GameLib.md#fn-hasxpbonus) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 5 |  |
| [Global](../libraries/Global.md) | [GetElderPoints](../libraries/Global.md#fn-getelderpoints) | 1 |  |
| [Global](../libraries/Global.md) | [GetPeriodicElderPoints](../libraries/Global.md#fn-getperiodicelderpoints) | 2 |  |
| [Global](../libraries/Global.md) | [GetRestXp](../libraries/Global.md#fn-getrestxp) | 4 |  |
| [Global](../libraries/Global.md) | [GetRestXpKillCreaturePool](../libraries/Global.md#fn-getrestxpkillcreaturepool) | 4 |  |
| [Global](../libraries/Global.md) | [GetXp](../libraries/Global.md#fn-getxp) | 3 |  |
| [Global](../libraries/Global.md) | [GetXpToCurrentLevel](../libraries/Global.md#fn-getxptocurrentlevel) | 2 |  |
| [Global](../libraries/Global.md) | [GetXpToNextLevel](../libraries/Global.md#fn-getxptonextlevel) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 19 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 3 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathLevel](../libraries/PlayerPathLib.md#fn-getpathlevel) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathXP](../libraries/PlayerPathLib.md#fn-getpathxp) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathXPAtLevel](../libraries/PlayerPathLib.md#fn-getpathxpatlevel) | 4 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 8 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 8 |  |
| [Unit](../libraries/Unit.md) | [GetBasicStats](../libraries/Unit.md#m-getbasicstats) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetInventoryItems](../libraries/Unit.md#m-getinventoryitems) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetLevel](../libraries/Unit.md#m-getlevel) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerPathType](../libraries/Unit.md#m-getplayerpathtype) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsRallied](../libraries/Unit.md#m-israllied) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 45 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 5 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 8 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 15 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (3), `GenerateTooltip` (3), `ButtonCheck` (2), `MouseEnter` (1), `MouseButtonUp` (1), `ButtonUncheck` (1)
