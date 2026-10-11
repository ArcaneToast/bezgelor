# ToolTips

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Builds all item, spell, buff, housing-buff and signature tooltips, plus world unit tooltips.

*Files:* `ToolTips.lua`, `ToolTipsForms.xml`, `toc.xml` · 2861 lines of Lua

## Server-driven state it needs

- Item and spell detail data from the client's item and spell objects (tooltip info tables), MouseOverUnitChanged, PlayerRealmName(unit, strRealm)

## Notable logic

- Assigns the globals Tooltip.GetItemTooltipForm, GetSpellTooltipForm, GetBuffTooltipForm, GetHousingBuffTooltipForm and GetSignatureTooltipForm that every other addon calls
- World tooltips respect the hud.unitTooltipDisplay console variable (always, in combat, out of combat, off)

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [MatchEntered](../events/M.md#ev-matchentered) | traced (direct) | ServerMatchingMatchEntered |
| [MouseOverUnitChanged](../events/M.md#ev-mouseoverunitchanged) | client-internal |  |
| [PlayerChanged](../events/P.md#ev-playerchanged) | traced (direct) | ServerPlayerChanged |
| [PlayerRealmName](../events/P.md#ev-playerrealmname) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AbilityBook](../libraries/AbilityBook.md) | [GetAbilityInfo](../libraries/AbilityBook.md#fn-getabilityinfo) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetDisplaySize](../libraries/Apollo.md#fn-getdisplaysize) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 234 |  |
| [Apollo](../libraries/Apollo.md) | [GetTextWidth](../libraries/Apollo.md#fn-gettextwidth) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 70 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [SetNavTextAnchor](../libraries/Apollo.md#fn-setnavtextanchor) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 3 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 9 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [BuffWindow](../libraries/BuffWindow.md) | [GetBuffTooltip](../libraries/BuffWindow.md#m-getbufftooltip) | 1 |  |
| [Challenges](../libraries/Challenges.md) | [IsActivated](../libraries/Challenges.md#m-isactivated) | 1 |  |
| [Challenges](../libraries/Challenges.md) | [IsInCooldown](../libraries/Challenges.md#m-isincooldown) | 1 |  |
| [ChallengesLib](../libraries/ChallengesLib.md) | [GetActiveChallengeList](../libraries/ChallengesLib.md#fn-getactivechallengelist) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGameMode](../libraries/GameLib.md#fn-getgamemode) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 7 |  |
| [GameLib](../libraries/GameLib.md) | [GetWorldTooltipContainer](../libraries/GameLib.md#fn-getworldtooltipcontainer) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsPvpFlagged](../libraries/GameLib.md#fn-ispvpflagged) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetWorldTooltipContainer](../libraries/GameLib.md#fn-setworldtooltipcontainer) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 118 |  |
| [Item](../libraries/Item.md) | [CanEquip](../libraries/Item.md#fn-canequip) | 2 |  |
| [Item](../libraries/Item.md) | [GetDetailedInfo](../libraries/Item.md#fn-getdetailedinfo) | 2 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemTypeName](../libraries/Item.md#fn-getitemtypename) | 2 |  |
| [Item](../libraries/Item.md) | [GetPropertyName](../libraries/Item.md#fn-getpropertyname) | 4 |  |
| [Item](../libraries/Item.md) | [GetRuneSlots](../libraries/Item.md#m-getruneslots) | 2 |  |
| [Item](../libraries/Item.md) | [IsAlwaysTradeable](../libraries/Item.md#m-isalwaystradeable) | 2 |  |
| [Item](../libraries/Item.md) | [IsEquippable](../libraries/Item.md#fn-isequippable) | 2 |  |
| [Item](../libraries/Item.md) | [IsSalvagedLootSoulbound](../libraries/Item.md#m-issalvagedlootsoulbound) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 35 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetDoc](../libraries/MLWindow.md#m-setdoc) | 7 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 56 |  |
| [Money](../libraries/Money.md) | [AppendToTooltip](../libraries/Money.md#m-appendtotooltip) | 4 |  |
| [Money](../libraries/Money.md) | [Multiply](../libraries/Money.md#m-multiply) | 4 |  |
| [PathMission](../libraries/PathMission.md) | [GetMissionState](../libraries/PathMission.md#m-getmissionstate) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetAbilityCharges](../libraries/Spell.md#m-getabilitycharges) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetCastInfoString](../libraries/Spell.md#m-getcastinfostring) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetCastMethod](../libraries/Spell.md#m-getcastmethod) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetCastTime](../libraries/Spell.md#m-getcasttime) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetCastTimeOverride](../libraries/Spell.md#m-getcasttimeoverride) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetCasterInnateCosts](../libraries/Spell.md#m-getcasterinnatecosts) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetCasterInnateRequirements](../libraries/Spell.md#m-getcasterinnaterequirements) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetChannelData](../libraries/Spell.md#m-getchanneldata) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetClass](../libraries/Spell.md#m-getclass) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetCooldownTime](../libraries/Spell.md#m-getcooldowntime) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetCostInfoString](../libraries/Spell.md#m-getcostinfostring) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetLasBonusEachTierDesc](../libraries/Spell.md#m-getlasbonuseachtierdesc) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetLasTierDesc](../libraries/Spell.md#m-getlastierdesc) | 2 |  |
| [Spell](../libraries/Spell.md) | [GetMaximumRange](../libraries/Spell.md#m-getmaximumrange) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetMinimumRange](../libraries/Spell.md#m-getminimumrange) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetSpellServiceTokenCost](../libraries/Spell.md#m-getspellservicetokencost) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetThresholdTime](../libraries/Spell.md#m-getthresholdtime) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetTier](../libraries/Spell.md#m-gettier) | 1 |  |
| [Spell](../libraries/Spell.md) | [IsFreeformTarget](../libraries/Spell.md#m-isfreeformtarget) | 1 |  |
| [Spell](../libraries/Spell.md) | [IsMovingInterrupted](../libraries/Spell.md#m-ismovinginterrupted) | 1 |  |
| [Spell](../libraries/Spell.md) | [IsSelfSpell](../libraries/Spell.md#m-isselfspell) | 1 |  |
| [Spell](../libraries/Spell.md) | [ShouldHideCooldownInTooltip](../libraries/Spell.md#m-shouldhidecooldownintooltip) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [CanUpgradeWarplotStructure](../libraries/Unit.md#m-canupgradewarplotstructure) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetAffiliationName](../libraries/Unit.md#m-getaffiliationname) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetBasicStats](../libraries/Unit.md#m-getbasicstats) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetClassId](../libraries/Unit.md#m-getclassid) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCreatureRisk](../libraries/Unit.md#m-getcreaturerisk) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCurrentWarplotTier](../libraries/Unit.md#m-getcurrentwarplottier) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCurrentWarplotUpgradeCost](../libraries/Unit.md#m-getcurrentwarplotupgradecost) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetDispositionTo](../libraries/Unit.md#m-getdispositionto) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetFaction](../libraries/Unit.md#m-getfaction) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetGroupValue](../libraries/Unit.md#m-getgroupvalue) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetGuildName](../libraries/Unit.md#m-getguildname) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetHarvestRequiredTradeskillName](../libraries/Unit.md#m-getharvestrequiredtradeskillname) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetHarvestRequiredTradeskillTier](../libraries/Unit.md#m-getharvestrequiredtradeskilltier) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetInstancePortalCompletionTime](../libraries/Unit.md#m-getinstanceportalcompletiontime) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetInstancePortalLevelRange](../libraries/Unit.md#m-getinstanceportallevelrange) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetInstancePortalRemainingTime](../libraries/Unit.md#m-getinstanceportalremainingtime) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetLevel](../libraries/Unit.md#m-getlevel) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetLoot](../libraries/Unit.md#m-getloot) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerPathType](../libraries/Unit.md#m-getplayerpathtype) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetPrereqInfo](../libraries/Unit.md#m-getprereqinfo) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetRaceId](../libraries/Unit.md#m-getraceid) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetRank](../libraries/Unit.md#m-getrank) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetRewardInfo](../libraries/Unit.md#m-getrewardinfo) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetSettlerImprovementInfo](../libraries/Unit.md#m-getsettlerimprovementinfo) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetSettlerRewardName](../libraries/Unit.md#m-getsettlerrewardname) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetVitalTable](../libraries/Unit.md#fn-getvitaltable) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsFriend](../libraries/Unit.md#m-isfriend) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsFriendlyWarplotStructure](../libraries/Unit.md#m-isfriendlywarplotstructure) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 4 |  |
| [Unit](../libraries/Unit.md) | [IsInYourGroup](../libraries/Unit.md#m-isinyourgroup) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInstanceLockbox](../libraries/Unit.md#m-isinstancelockbox) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsMentoring](../libraries/Unit.md#m-ismentoring) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsPvpFlagged](../libraries/Unit.md#m-ispvpflagged) | 3 |  |
| [Unit](../libraries/Unit.md) | [IsRival](../libraries/Unit.md#m-isrival) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsSettlerImprovement](../libraries/Unit.md#m-issettlerimprovement) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsSettlerReward](../libraries/Unit.md#m-issettlerreward) | 1 |  |
| [Unit](../libraries/Unit.md) | [ShouldShowNamePlate](../libraries/Unit.md#m-shouldshownameplate) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 8 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 135 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 35 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 5 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 36 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 9 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 3 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 6 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 8 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 11 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 13 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [LoadTooltipForm](../libraries/Window.md#m-loadtooltipform) | 7 |  |
| [Window](../libraries/Window.md) | [LoadTooltipFormSecondary](../libraries/Window.md#m-loadtooltipformsecondary) | 1 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 41 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 13 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 64 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 8 |  |
| [Window](../libraries/Window.md) | [SetTextRaw](../libraries/Window.md#m-settextraw) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipDocSecondary](../libraries/Window.md#m-settooltipdocsecondary) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipForm](../libraries/Window.md#m-settooltipform) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltipFormSecondary](../libraries/Window.md#m-settooltipformsecondary) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 65 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 7 |  |

## Window events used in its forms

`ButtonSignal` (6), `GenerateTooltip` (1)
