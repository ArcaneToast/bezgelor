# GameLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 265 | 0 | 0 | 61 | 894 | 108 |

## Functions

[GetControlledUnit](#fn-getcontrolledunit) · [GetPlayerUnit](#fn-getplayerunit) · [GetTargetUnit](#fn-gettargetunit) · [SetTargetUnit](#fn-settargetunit) · [GetPlayerMountUnit](#fn-getplayermountunit) · [GetPlayerTaxiUnit](#fn-getplayertaxiunit) · [GetPlayerVehicleUnit](#fn-getplayervehicleunit) · [IsCharacterLoaded](#fn-ischaracterloaded) · [IsControlledUnit](#fn-iscontrolledunit) · [GetClassName](#fn-getclassname) · [CanVacuum](#fn-canvacuum) · [GetRealmName](#fn-getrealmname) · [GetGameTime](#fn-getgametime) · [GetLocalTime](#fn-getlocaltime) · [GetWorldTimeOfDay](#fn-getworldtimeofday) · [GetTickCount](#fn-gettickcount) · [GetPlayerCurrency](#fn-getplayercurrency) · [GetKeyBindings](#fn-getkeybindings) · [SetKeyBindings](#fn-setkeybindings) · [GetInputKeyNameText](#fn-getinputkeynametext) · [PauseGameActionInput](#fn-pausegameactioninput) · [GetInputActionCategories](#fn-getinputactioncategories) · [GetCurrInputKeySet](#fn-getcurrinputkeyset) · [SetCurrInputKeySet](#fn-setcurrinputkeyset) · [GetCharacterList](#fn-getcharacterlist) · [GetInputKeySet](#fn-getinputkeyset) · [GetCharInputKeySet](#fn-getcharinputkeyset) · [CanEditKeySet](#fn-caneditkeyset) · [UIStartCinematics](#fn-uistartcinematics) · [UIExitCinematics](#fn-uiexitcinematics) · [WhiteOutFadeIn](#fn-whiteoutfadein) · [WhiteOutFadeOut](#fn-whiteoutfadeout) · [DragDropDataToItemLocation](#fn-dragdropdatatoitemlocation) · [ItemLocationToDragDropData](#fn-itemlocationtodragdropdata) · [GetXpBonusData](#fn-getxpbonusdata) · [GetInteractiveUnit](#fn-getinteractiveunit) · [GetKeyBinding](#fn-getkeybinding) · [ToggleQuestUnitCallouts](#fn-togglequestunitcallouts) · [AreQuestUnitCalloutsVisible](#fn-arequestunitcalloutsvisible) · [IsInWorldZone](#fn-isinworldzone) · [GetCurrentZoneMap](#fn-getcurrentzonemap) · [GetBindPoint](#fn-getbindpoint) · [WorldLocToScreenPoint](#fn-worldloctoscreenpoint) · [IsZoneInZone](#fn-iszoneinzone) · [GetCurrentWorldId](#fn-getcurrentworldid) · [GetCurrentZoneId](#fn-getcurrentzoneid) · [GetTutorial](#fn-gettutorial) · [GetTutorialLayouts](#fn-gettutoriallayouts) · [GetWorldDifficulty](#fn-getworlddifficulty) · [Disembark](#fn-disembark) · [GetPlayerGenericVehicleUnit](#fn-getplayergenericvehicleunit) · [GetUnitById](#fn-getunitbyid) · [GetSpell](#fn-getspell) · [GetPlayerUnitByName](#fn-getplayerunitbyname) · [GetPlayerPets](#fn-getplayerpets) · [GetNumBankBagSlots](#fn-getnumbankbagslots) · [BuyBankBagSlot](#fn-buybankbagslot) · [CanRepairAll](#fn-canrepairall) · [GetRepairAllCost](#fn-getrepairallcost) · [GetKnownDyes](#fn-getknowndyes) · [GetDyeCost](#fn-getdyecost) · [DyeItems](#fn-dyeitems) · [GetPendingTutorials](#fn-getpendingtutorials) · [DisableTutorialType](#fn-disabletutorialtype) · [GetCostumeIndex](#fn-getcostumeindex) · [SetCostumeIndex](#fn-setcostumeindex) · [GetCostumeItemIcon](#fn-getcostumeitemicon) · [SetCostumeItem](#fn-setcostumeitem) · [IsCostumeSlotVisible](#fn-iscostumeslotvisible) · [SetCostumeSlotVisible](#fn-setcostumeslotvisible) · [GetReputationInfo](#fn-getreputationinfo) · [GetReputationLevels](#fn-getreputationlevels) · [GetAbilityPoints](#fn-getabilitypoints) · [GetAttributePoints](#fn-getattributepoints) · [SpendAttributePoints](#fn-spendattributepoints) · [ResetAttributePoints](#fn-resetattributepoints) · [GetLootRolls](#fn-getlootrolls) · [RollOnLoot](#fn-rollonloot) · [PassOnLoot](#fn-passonloot) · [GetMasterLoot](#fn-getmasterloot) · [AssignMasterLoot](#fn-assignmasterloot) · [GetErrorCategories](#fn-geterrorcategories) · [ReportBug](#fn-reportbug) · [GetCCStateStunTimeRemaining](#fn-getccstatestuntimeremaining) · [IsPvpFlagged](#fn-ispvpflagged) · [GetPvpFlagInfo](#fn-getpvpflaginfo) · [TogglePvpFlags](#fn-togglepvpflags) · [ShowUI](#fn-showui) · [GetNextBankBagCost](#fn-getnextbankbagcost) · [HasBindPoint](#fn-hasbindpoint) · [SetDefaultRecallCommand](#fn-setdefaultrecallcommand) · [GetDefaultRecallCommand](#fn-getdefaultrecallcommand) · [GetTutorialPopupContext](#fn-gettutorialpopupcontext) · [GetGameExitInfo](#fn-getgameexitinfo) · [IsTextValid](#fn-istextvalid) · [SetInstanceSettings](#fn-setinstancesettings) · [OnClosedInstanceSettings](#fn-onclosedinstancesettings) · [GetAccountRealmCharacter](#fn-getaccountrealmcharacter) · [IsKeyBindable](#fn-iskeybindable) · [GetGearScore](#fn-getgearscore) · [GetTargetMarkerIcon](#fn-gettargetmarkericon) · [ClearAllTargetMarkers](#fn-clearalltargetmarkers) · [GetAllTutorials](#fn-getalltutorials) · [GetTutorialsForCategory](#fn-gettutorialsforcategory) · [IsTutorialViewed](#fn-istutorialviewed) · [MarkTutorialViewed](#fn-marktutorialviewed) · [GetTutorialVisibilityFlags](#fn-gettutorialvisibilityflags) · [ResetTutorials](#fn-resettutorials) · [ToggleTutorialVisibilityFlags](#fn-toggletutorialvisibilityflags) · [IsTutorialNoPageAlert](#fn-istutorialnopagealert) · [InitiateDuel](#fn-initiateduel) · [AcceptDuel](#fn-acceptduel) · [DeclineDuel](#fn-declineduel) · [ForfeitDuel](#fn-forfeitduel) · [GetDuelOpponent](#fn-getduelopponent) · [IsIgnoringDuelRequests](#fn-isignoringduelrequests) · [SetIgnoreDuelRequests](#fn-setignoreduelrequests) · [CanDisembarkVehicle](#fn-candisembarkvehicle) · [GetPlayerLevel](#fn-getplayerlevel) · [GetClassInnateAbilitySpells](#fn-getclassinnateabilityspells) · [GetNumClassInnateAbilitySpells](#fn-getnumclassinnateabilityspells) · [GetCurrentClassInnateAbilitySpell](#fn-getcurrentclassinnateabilityspell) · [GetCurrentClassInnateAbilityIndex](#fn-getcurrentclassinnateabilityindex) · [SetCurrentClassInnateAbilityIndex](#fn-setcurrentclassinnateabilityindex) · [IsCurrentInnateAbilityActive](#fn-iscurrentinnateabilityactive) · [IsSpellSurgeActive](#fn-isspellsurgeactive) · [IsOverdriveActive](#fn-isoverdriveactive) · [GetGadgetAbility](#fn-getgadgetability) · [GetServerTime](#fn-getservertime) · [SetMouseLock](#fn-setmouselock) · [IsMouseLockOn](#fn-ismouselockon) · [GetFrameRate](#fn-getframerate) · [GetSpellThresholdTimePrcntDone](#fn-getspellthresholdtimeprcntdone) · [GetDyeUnlockLevel](#fn-getdyeunlocklevel) · [CanDye](#fn-candye) · [ShowGuildHolomark](#fn-showguildholomark) · [GetGuildHolomarkVisible](#fn-getguildholomarkvisible) · [SearchRelationshipStatusByCharacterName](#fn-searchrelationshipstatusbycharactername) · [IsInLocation](#fn-isinlocation) · [GetCurrentZonePvpRules](#fn-getcurrentzonepvprules) · [GetAllZoneCompletionMapZones](#fn-getallzonecompletionmapzones) · [IsTutorialCategoryVisible](#fn-istutorialcategoryvisible) · [PlayTutorialSound](#fn-playtutorialsound) · [StopTutorialSound](#fn-stoptutorialsound) · [HasTutorialSound](#fn-hastutorialsound) · [GetCostumeCount](#fn-getcostumecount) · [GetCostumeUnlockLevel](#fn-getcostumeunlocklevel) · [GetTotalAbilityPoints](#fn-gettotalabilitypoints) · [IsNeedRollAllowed](#fn-isneedrollallowed) · [SupportStuck](#fn-supportstuck) · [GetStuckCooldowns](#fn-getstuckcooldowns) · [GetDuelState](#fn-getduelstate) · [IsPvpServer](#fn-ispvpserver) · [GetTextTypeMaxLength](#fn-gettexttypemaxlength) · [GetAvailableTargetMarkers](#fn-getavailabletargetmarkers) · [GetUnitScreenPosition](#fn-getunitscreenposition) · [GetGameCommand](#fn-getgamecommand) · [GetLevelUpUnlockTypes](#fn-getlevelupunlocktypes) · [GetLevelUpUnlock](#fn-getlevelupunlock) · [GetPendingLevelUpUnlocks](#fn-getpendinglevelupunlocks) · [GetUnlocksForLevel](#fn-getunlocksforlevel) · [IsLevelUpUnlockViewed](#fn-islevelupunlockviewed) · [MarkLevelUpUnlockViewed](#fn-marklevelupunlockviewed) · [ResetLevelUpUnlocks](#fn-resetlevelupunlocks) · [GetLevelUpFanfareDuration](#fn-getlevelupfanfareduration) · [GetZoneCompletionTypes](#fn-getzonecompletiontypes) · [GetZoneCompletion](#fn-getzonecompletion) · [GetWorldCompletionPercent](#fn-getworldcompletionpercent) · [GetZoneExplorationPercent](#fn-getzoneexplorationpercent) · [SetWorldTooltipContainer](#fn-setworldtooltipcontainer) · [GetWorldTooltipContainer](#fn-getworldtooltipcontainer) · [MarkCityDirection](#fn-markcitydirection) · [ClearCityDirection](#fn-clearcitydirection) · [SetSharedChallengePreference](#fn-setsharedchallengepreference) · [GetGuildHolomarkDistance](#fn-getguildholomarkdistance) · [GetVersionInfo](#fn-getversioninfo) · [GetKeyBindingByEnum](#fn-getkeybindingbyenum) · [GetInputActionNameByEnum](#fn-getinputactionnamebyenum) · [Cheat_MakeMeLevel50](#fn-cheat-makemelevel50) · [GetCredits](#fn-getcredits) · [GetEmptyInventorySlots](#fn-getemptyinventoryslots) · [GetTotalInventorySlots](#fn-gettotalinventoryslots) · [DoAnyItemsBeginQuest](#fn-doanyitemsbeginquest) · [AreAnyItemsNew](#fn-areanyitemsnew) · [GetPendingRemovalWarningRemaining](#fn-getpendingremovalwarningremaining) · [LeavePendingRemovalInstance](#fn-leavependingremovalinstance) · [GetTeleportIlliumSpell](#fn-getteleportilliumspell) · [GetTeleportThaydSpell](#fn-getteleportthaydspell) · [GetCostumeItem](#fn-getcostumeitem) · [GetInstanceSettings](#fn-getinstancesettings) · [ResetSingleInstance](#fn-resetsingleinstance) · [SetShortcutMount](#fn-setshortcutmount) · [GetShortcutMount](#fn-getshortcutmount) · [SetShortcutPotion](#fn-setshortcutpotion) · [GetShortcutPotion](#fn-getshortcutpotion) · [GetPetDismissCommand](#fn-getpetdismisscommand) · [GetLatency](#fn-getlatency) · [GetPingTime](#fn-getpingtime) · [GetZoneMap](#fn-getzonemap) · [InvokePreOrder](#fn-invokepreorder) · [GetLevelCap](#fn-getlevelcap) · [GetUnlockedLevelCap](#fn-getunlockedlevelcap) · [PrepareInfractionReport](#fn-prepareinfractionreport) · [GetLastTargetedPlayerName](#fn-getlasttargetedplayername) · [CurrencyCap](#fn-currencycap) · [InRatedPvpMatch](#fn-inratedpvpmatch) · [GetBagItem](#fn-getbagitem) · [EquipBagItem](#fn-equipbagitem) · [CanEquipBagItem](#fn-canequipbagitem) · [SwapBagItems](#fn-swapbagitems) · [RefreshCustomTelegraphColors](#fn-refreshcustomtelegraphcolors) · [ToggleSettlerStructureCallouts](#fn-togglesettlerstructurecallouts) · [AreSettlerStructureCalloutsVisible](#fn-aresettlerstructurecalloutsvisible) · [ReplayLevelUp](#fn-replaylevelup) · [GetMountList](#fn-getmountlist) · [GetVanityPetList](#fn-getvanitypetlist) · [SummonVanityPet](#fn-summonvanitypet) · [GetGameMode](#fn-getgamemode) · [GetHealthyGamingStatus](#fn-gethealthygamingstatus) · [GetDisabledGameplaySystems](#fn-getdisabledgameplaysystems) · [CodeEnumSetNavPointFailed](#fn-codeenumsetnavpointfailed) · [GetPlayerDeathState](#fn-getplayerdeathstate) · [GetPlayerBuffWindowProperties](#fn-getplayerbuffwindowproperties) · [GetPlayerRewardProperties](#fn-getplayerrewardproperties) · [GetPlayerRewardProperty](#fn-getplayerrewardproperty) · [GetRewardPropertyName](#fn-getrewardpropertyname) · [GetUnknownDyes](#fn-getunknowndyes) · [IsTutorialZone](#fn-istutorialzone) · [GetTutorialAnchorInfo](#fn-gettutorialanchorinfo) · [IsNavPointSet](#fn-isnavpointset) · [CanSetNavPoint](#fn-cansetnavpoint) · [SetNavPoint](#fn-setnavpoint) · [ClearNavPoint](#fn-clearnavpoint) · [GetNavPoint](#fn-getnavpoint) · [GetNavPointChatLinkString](#fn-getnavpointchatlinkstring) · [ShowNavPointHintArrow](#fn-shownavpointhintarrow) · [InitiatePTRCharacterCopy](#fn-initiateptrcharactercopy) · [SetInteractHintArrowObject](#fn-setinteracthintarrowobject) · [GetInteractHintArrowObject](#fn-getinteracthintarrowobject) · [OpenStore](#fn-openstore) · [OpenFortunes](#fn-openfortunes) · [IsPrivilegeRestricted](#fn-isprivilegerestricted) · [GetTaxisForWorld](#fn-gettaxisforworld) · [GetRapidTransportDestinationsForWorld](#fn-getrapidtransportdestinationsforworld) · [GetRapidTransportCooldown](#fn-getrapidtransportcooldown) · [GetOmnibitsBonusInfo](#fn-getomnibitsbonusinfo) · [HasXPBonus](#fn-hasxpbonus) · [CanShowGuildHolomark](#fn-canshowguildholomark) · [ConfirmPartialUnlock](#fn-confirmpartialunlock) · [GetMoneyTradeLimit](#fn-getmoneytradelimit) · [GetNearestRapidTransportNodeForWorldLocation](#fn-getnearestrapidtransportnodeforworldlocation) · [GetNumInventoryBagSlots](#fn-getnuminventorybagslots) · [GetPlayerBaseFaction](#fn-getplayerbasefaction) · [GetPlayerCharacterName](#fn-getplayercharactername) · [GetPrimeLevelAchieved](#fn-getprimelevelachieved) · [GetPrimeLevelsAchieved](#fn-getprimelevelsachieved) · [GetRewardRotation](#fn-getrewardrotation) · [GetRewardRotations](#fn-getrewardrotations) · [GetUnlocksForType](#fn-getunlocksfortype) · [GetWorldHeroismMenaceLevel](#fn-getworldheroismmenacelevel) · [GetWorldMaxPrimeLevel](#fn-getworldmaxprimelevel) · [GetWorldPrimeLevel](#fn-getworldprimelevel) · [OpenAccountInventory](#fn-openaccountinventory) · [RequestRewardUpdate](#fn-requestrewardupdate) · [SalvageKeyCount](#fn-salvagekeycount)

## Related global events

The client documents most events in a single global namespace. These are associated with GameLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AccountCREDDRedeemed](../events/A.md#ev-accountcreddredeemed) |  | unknown |  |
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) |  | unknown |  |
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | Fires when a change is made to the current account's entitlements. | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement … |
| [AccountInventoryUpdate](../events/A.md#ev-accountinventoryupdate) | Fires when the Account Inventory for the current account has changed. | unknown |  |
| [AccountInventoryWindowShow](../events/A.md#ev-accountinventorywindowshow) |  | client-internal |  |
| [AccountItemUpdate](../events/A.md#ev-accountitemupdate) | *(not in the client docs)* | traced (direct) | ServerAccountItemInProgressUpdate, ServerAccountItems, ServerAccountItemAdd … |
| [AccountOperationResults](../events/A.md#ev-accountoperationresults) |  | traced (direct) | ServerAccountOperationResult |
| [AccountPendingItemTook](../events/A.md#ev-accountpendingitemtook) |  | unknown |  |
| [AccountPendingItemsClaimed](../events/A.md#ev-accountpendingitemsclaimed) |  | unknown |  |
| [AccountPendingItemsGifted](../events/A.md#ev-accountpendingitemsgifted) |  | unknown |  |
| [AccountPendingItemsReturned](../events/A.md#ev-accountpendingitemsreturned) |  | unknown |  |
| [AccountPendingItemsUpdate](../events/A.md#ev-accountpendingitemsupdate) | Fires when items are added or removed from the pending list for the player's account inventory. | traced (direct) | ServerPendingAccountItemAdd, ServerPendingAccountItemsAdd, ServerPendingAccountItemGroupRemove |
| [AccountPrivilegeRestrictionUpdate](../events/A.md#ev-accountprivilegerestrictionupdate) |  | traced (direct) | ServerAccountPrivilegeRestrictionUpdate |
| [AccountSupportTicketResult](../events/A.md#ev-accountsupportticketresult) | Informs the player if the ticket that they submitted successfully made it to the server or not. | traced (direct) | ServerSupportTicketResult |
| [BuybackItemsUpdated](../events/B.md#ev-buybackitemsupdated) | Fires when there is a change in the list of Buyback items at a vendor. | traced (direct) | ServerBuybackItemUpdated, ServerBuybackItems, ServerBuybackItemRemoved |
| [CREDDRedeemResult](../events/C.md#ev-creddredeemresult) |  | traced (direct) | ServerCreddRedeemResult |
| [ChannelUpdate_Loot](../events/C.md#ev-channelupdate-loot) |  | traced (indirect) | ServerChannelUpdateLoot, ServerItemAdd, ServerItemStackCountUpdate … |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) |  | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [ChatAccountTellFailed](../events/C.md#ev-chataccounttellfailed) | Fires whenever the player tries to send an account whisper to an invalid player. | client-internal |  |
| [CityDirectionClear](../events/C.md#ev-citydirectionclear) | Removes the specified direction marker from the map. | client-internal |  |
| [CloseAllOpenAccountWindows](../events/C.md#ev-closeallopenaccountwindows) | *(not in the client docs)* | addon (Lua generic event) |  |
| [CloseStore](../events/C.md#ev-closestore) | *(not in the client docs)* | addon (Lua generic event) |  |
| [CloseVendorWindow](../events/C.md#ev-closevendorwindow) | Fired when the player interacts with another unit while the Vendor UI is up, moves out of range of a vendor while the Vendor UI is open, or… | client (NPC interaction) | NPC interaction Vendor close |
| [CombatLogLoot](../events/C.md#ev-combatlogloot) | Fires whenever a player loots money or an item. This will fire for each visible "item" looted in the world and each item distributed to the… | inferred from naming | (inferred) ServerCombatLog |
| [ConfirmPartialUnlock](../events/C.md#ev-confirmpartialunlock) | *(not in the client docs)* | client-internal |  |
| [Dialog_ShowPvpFlagWarningChanged](../events/D.md#ev-dialog-showpvpflagwarningchanged) | *(not in the client docs)* | addon (Lua generic event) |  |
| [DuelAccepted](../events/D.md#ev-duelaccepted) | Fires whenever a player accepts a duel request. | traced (direct) | ServerDuelCountdown |
| [DuelCancelWarning](../events/D.md#ev-duelcancelwarning) | Fires whenever a player re-enters the dueling area while the "Left Area" warning is displayed. | traced (direct) | ServerDuelCancelWarning |
| [DuelLeftArea](../events/D.md#ev-duelleftarea) | Fires whenever the player leaves the dueling area. | traced (direct) | ServerDuelLeftArea |
| [DuelStateChanged](../events/D.md#ev-duelstatechanged) | Fires whenever the player's duel state changes. | traced (direct) | ServerDuelCountdown, ServerDuelStart, ServerDuelResult … |
| [EscapeKeyPressed_Gacha](../events/E.md#ev-escapekeypressed-gacha) |  | client-internal |  |
| [EventGeneric_ConfirmRemoveAccountFriend](../events/E.md#ev-eventgeneric-confirmremoveaccountfriend) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Event_EngageAccountWhisper](../events/E.md#ev-event-engageaccountwhisper) | *(not in the client docs)* | addon (Lua generic event) |  |
| [FriendshipAccountCharacterLevelUpdate](../events/F.md#ev-friendshipaccountcharacterlevelupdate) | Fires whenever an account friend's character gains a level. | traced (direct) | ServerFriendshipAccountCharacterLevelUpdate |
| [FriendshipAccountDataUpdate](../events/F.md#ev-friendshipaccountdataupdate) | Fires whenever an account friend's nickname, presence, public note, or online/offline status changes. | traced (direct) | ServerFriendshipAccountUpdate, ServerFriendshipAccountRemovedCharacter, ServerFriendshipAccountDisplayNameUpdate … |
| [FriendshipAccountFriendRemoved](../events/F.md#ev-friendshipaccountfriendremoved) | Fires whenever one person on either side of an account friendship removes the other as an account friend. | traced (direct) | ServerFriendshipAccountRemoved |
| [FriendshipAccountFriendsRecieved](../events/F.md#ev-friendshipaccountfriendsrecieved) | Fires whenever a player accepts an account friend invite that was sent to them, when another player accepts an account friend invite that t… | client-internal |  |
| [FriendshipAccountInviteRemoved](../events/F.md#ev-friendshipaccountinviteremoved) | Fires whenever the player declines an account friend invite from another player. | traced (direct) | ServerFriendshipAccountInviteRemove |
| [FriendshipAccountInvitesRecieved](../events/F.md#ev-friendshipaccountinvitesrecieved) | Fired whenever the player receives an account friend invite from another player or when the player logs in. | client-internal |  |
| [FriendshipAccountPersonalStatusUpdate](../events/F.md#ev-friendshipaccountpersonalstatusupdate) | Fires if an account friend logs on or off, updates their presence, or updates their public note. | traced (direct) | ServerFriendshipIgnoreStrangersState, ServerFriendshipAccountDisplayNameUpdate, ServerFriendshipAccountPersonalStatus … |
| [GenericError](../events/G.md#ev-genericerror) | Fires whenever the player causes a generic error that is flashed on the screen. | traced (direct) | ServerGenericError, Msg_0x110, ServerHousingResult … |
| [GenericEvent_LootChannelMessage](../events/G.md#ev-genericevent-lootchannelmessage) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_Raid_ToggleMasterLoot](../events/G.md#ev-genericevent-raid-togglemasterloot) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_Raid_UncheckMasterLoot](../events/G.md#ev-genericevent-raid-uncheckmasterloot) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerPvP](../events/G.md#ev-genericevent-reportplayerpvp) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ServiceTokenPrompt](../events/G.md#ev-genericevent-servicetokenprompt) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ToggleAccountInventory](../events/G.md#ev-genericevent-toggleaccountinventory) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericFloater](../events/G.md#ev-genericfloater) | *(not in the client docs)* | traced (direct) | ServerGenericFloaterLocalised, ServerGenericFloaterString, ServerGenericFloaterComplex |
| [Generic_MatchMaker_ToggleCombatRole](../events/G.md#ev-generic-matchmaker-togglecombatrole) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Group_LootRulesChanged](../events/G.md#ev-group-lootruleschanged) |  | traced (direct) | ServerGroupLootRulesChange |
| [GuildPvp](../events/G.md#ev-guildpvp) | Fires whenever an Arena Team's or Warparty's win/loss record or rating has updated. | traced (direct) | ServerGuildPvpStatsUpdate |
| [HideGachaUI](../events/H.md#ev-hidegachaui) |  | client-internal |  |
| [HideInstanceGameModeDialog](../events/H.md#ev-hideinstancegamemodedialog) | Fires whenever the the player moves away from an instance portal or teleporter after receiving a ShowInstanceGameModeDialog event. | traced (direct) | ServerHideInstanceGameModeDialog |
| [HidePremiumPage](../events/H.md#ev-hidepremiumpage) | *(not in the client docs)* | addon (Lua generic event) |  |
| [HousingButtonVendor](../events/H.md#ev-housingbuttonvendor) |  | unknown |  |
| [HousingVendorListRecieved](../events/H.md#ev-housingvendorlistrecieved) | *(not in the client docs)* | traced (direct) | ServerHousingVendorList |
| [InvokeVendorWindow](../events/I.md#ev-invokevendorwindow) | Fires whenever the player interacts with a vendor NPC. | traced (direct) | ServerVendorItemsUpdated |
| [ItemConfirmClearRestockOnEquip](../events/I.md#ev-itemconfirmclearrestockonequip) |  | client-internal |  |
| [ItemConfirmSoulboundOnEquip](../events/I.md#ev-itemconfirmsoulboundonequip) |  | client-internal |  |
| [LootAssigned](../events/L.md#ev-lootassigned) | Fires whenever a master looter assigns loot to a party or raid member. This event is seen by everyone in the party or raid. | client-internal |  |
| [LootBindcheck](../events/L.md#ev-lootbindcheck) | Fires whenever the player attempts to loot an item that is Bind on Pickup while in a group. | traced (indirect) | ServerLootBindOnPickup |
| [LootItemRequested](../events/L.md#ev-lootitemrequested) |  | unknown |  |
| [LootRoll](../events/L.md#ev-lootroll) | Fires whenever a playerrolls on an item in the Need vs. Greed looting system. This only fires after every member has selected need, greed,… | inferred from naming | (inferred) ServerLootRoll |
| [LootRollAllPassed](../events/L.md#ev-lootrollallpassed) | Fires when everyone in the group passes on an item under the Need vs. Greed system. | inferred from naming | (inferred) ServerLootRoll |
| [LootRollPassed](../events/L.md#ev-lootrollpassed) | Fires whenever a player passes on an item or does not select an option within the time limit under the Need vs. Greed system. | traced (indirect) | ServerLootRoll |
| [LootRollSelected](../events/L.md#ev-lootrollselected) | Fires whenever a player selects Need or Greed under the Need vs. Greed loot system. | traced (indirect) | ServerLootRoll |
| [LootRollUpdate](../events/L.md#ev-lootrollupdate) | Fires whenever a new item is added or removed from the list of items that the player can roll for. | inferred from naming | (inferred) ServerLootRoll |
| [LootRollWon](../events/L.md#ev-lootrollwon) | Fires whenever a player wins a piece of loot under the Need vs. Greed system. | inferred from naming | (inferred) ServerLootRoll |
| [LootStackItemSentToTradeskillBag](../events/L.md#ev-lootstackitemsenttotradeskillbag) | *(not in the client docs)* | addon (Lua generic event) |  |
| [LootTakenBy](../events/L.md#ev-loottakenby) |  | traced (indirect) | ServerLootGrant |
| [LootedItem](../events/L.md#ev-looteditem) | This event is fired when the player loots an item that was dropped by an NPC | unknown |  |
| [LootedMoney](../events/L.md#ev-lootedmoney) | This event is fired when the player loots currency that was dropped by an NPC | unknown |  |
| [MasterLootUpdate](../events/M.md#ev-masterlootupdate) | Fires whenever the items available to be assigned by the master looter change. This is fired for everyone in the party or raid. | unknown |  |
| [MatchEntered](../events/M.md#ev-matchentered) | Fired whenever the player enters a PvP Match. | traced (direct) | ServerMatchingMatchEntered |
| [MatchExited](../events/M.md#ev-matchexited) | Fires whenever the player leaves a PvP Match. | traced (direct) | ServerMatchingMatchExited |
| [MatchFinished](../events/M.md#ev-matchfinished) | Fires when the PvP Match ends. | traced (direct) | ServerMatchingMatchFinished |
| [MatchJoined](../events/M.md#ev-matchjoined) | Fires when the player initially joins a match. | traced (direct) | ServerMatchingMatchJoined |
| [MatchLeft](../events/M.md#ev-matchleft) | Fires whenever the player leaves the matching game. | traced (direct) | ServerMatchingMatchLeft, ServerMatchingQueueResultAnnounce, ServerMatchingQueueStatus |
| [MatchLookingForReplacements](../events/M.md#ev-matchlookingforreplacements) | Fires when an existing group starts looking for replacements. This event is the result of the MatchingGame:LookForReplacements() function s… | traced (direct) | ServerMatchingGroupIsQueued |
| [MatchStoppedLookingForReplacements](../events/M.md#ev-matchstoppedlookingforreplacements) | Fires whenever a group that is looking for replacements fills or in response to MatchingGame:StopLookingForReplacements() | traced (direct) | ServerMatchingLeftQueue |
| [MatchVoteKickBegin](../events/M.md#ev-matchvotekickbegin) | Fires in response to someone in the group starting a vote to kick another player from the group using the MatchingGame:InitiateVoteToKick()… | traced (direct) | ServerMatchingMatchVoteKickBegin |
| [MatchVoteKickEnd](../events/M.md#ev-matchvotekickend) | Fires when the server determines that a vote to kick a player has finished or was canceled. | traced (direct) | ServerMatchingMatchVoteKickCancelled, ServerMatchingMatchVoteKickFailed, ServerMatchingMatchVoteKickSucceeded |
| [MatchVoteSurrenderBegin](../events/M.md#ev-matchvotesurrenderbegin) | Fires whenever a call to MatchingGame:InitiateVoteToSurrender() is successfully called by someone on the player's team during a PvP match. | traced (direct) | ServerMatchingMatchVoteSurrenderBegin |
| [MatchVoteSurrenderEnd](../events/M.md#ev-matchvotesurrenderend) | Fires when the server determines that a vote to surrender a PvP match has finished or was canceled. | traced (direct) | ServerMatchingMatchVoteSurrenderFailed |
| [MatchingAverageWaitTimeUpdated](../events/M.md#ev-matchingaveragewaittimeupdated) | Fires whenever the server recognizes a change in the average wait time for the Match the player is queued for. | traced (direct) | ServerMatchingAverageWaitTimeUpdate |
| [MatchingCancelPendingGame](../events/M.md#ev-matchingcancelpendinggame) | Fires whenever a player fails to respond to a pending Match notification before it times out or a member of the group declines to join the… | traced (direct) | ServerMatchingMatchReadyCancel, ServerMatchingQueueResultAnnounce |
| [MatchingEligibilityChanged](../events/M.md#ev-matchingeligibilitychanged) | Fires whenever a group member's eligibility for the dungeon that the group is queued for changes. | inferred from naming | (inferred) ServerMatchingEligibilityChanged |
| [MatchingGamePendingUpdate](../events/M.md#ev-matchinggamependingupdate) | Fires whenever players that were sent the pending game notification accept or decline to join the match. | traced (direct) | ServerMatchingMatchInProgressReady, ServerMatchingMatchParticipantCountUpdate |
| [MatchingGameReady](../events/M.md#ev-matchinggameready) | Fires whenever the player is able to join a matching game. | traced (direct) | ServerMatchingMatchInProgressReady, ServerMatchingMatchReady |
| [MatchingGameRespondedToPending](../events/M.md#ev-matchinggamerespondedtopending) |  | unknown |  |
| [MatchingJoinQueue](../events/M.md#ev-matchingjoinqueue) | Fires whenever the player successfully joins a matching queue. | traced (direct) | ServerMatchingQueueJoin |
| [MatchingLeaveQueue](../events/M.md#ev-matchingleavequeue) | Fires whenever the player successfully leaves a matching queue, declines to join a pending match, or allows a pending match notification to… | traced (indirect) | ServerMatchingQueueResultAnnounce, ServerMatchingQueueStatus |
| [MatchingPenaltyUpdated](../events/M.md#ev-matchingpenaltyupdated) | *(not in the client docs)* | traced (direct) | Msg_0x436, ServerMatchingPenaltyUpdated |
| [MatchingPvpInactivityAlert](../events/M.md#ev-matchingpvpinactivityalert) | Fires at regular intervals if the player is AFK in a PvP match. This is triggered when the player has 2 minutes, 1 minute, 30 seconds, and… | traced (direct) | ServerMatchingPvpInactivityAlert |
| [MatchingRoleCheckCanceled](../events/M.md#ev-matchingrolecheckcanceled) |  | traced (direct) | ServerMatchingQueueResultAnnounce |
| [MatchingRoleCheckHidden](../events/M.md#ev-matchingrolecheckhidden) | Fires if the player is the one who joined the queue for a dungeon or adventure. If the player is part of a group that joined the queue toge… | unknown |  |
| [MatchingRoleCheckStarted](../events/M.md#ev-matchingrolecheckstarted) | Fires when a group queues for a dungeon or adventure or when they look for new members from the queue. | traced (direct) | ServerMatchingRoleCheckStarted |
| [NavPointCleared](../events/N.md#ev-navpointcleared) |  | client-internal |  |
| [NavPointSet](../events/N.md#ev-navpointset) |  | client-internal |  |
| [OpenStore](../events/O.md#ev-openstore) |  | client-internal |  |
| [OpenStoreFromBanner](../events/O.md#ev-openstorefrombanner) | *(not in the client docs)* | client-internal |  |
| [OpenStoreLinkCategory](../events/O.md#ev-openstorelinkcategory) |  | client-internal |  |
| [OpenStoreLinkSingle](../events/O.md#ev-openstorelinksingle) |  | client-internal |  |
| [OptionsInterface_ShowPvpFlagWarningChanged](../events/O.md#ev-optionsinterface-showpvpflagwarningchanged) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PendingLootInteract](../events/P.md#ev-pendinglootinteract) |  | client-internal |  |
| [PlayerPath_EpisodeRewardsLootedLog](../events/P.md#ev-playerpath-episoderewardslootedlog) | *(not in the client docs)* | addon (Lua generic event) |  |
| [PremiumSystemUpdate](../events/P.md#ev-premiumsystemupdate) | *(not in the client docs)* | unknown |  |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | *(not in the client docs)* | client-internal |  |
| [PvP_CTF_FlagCollected](../events/P.md#ev-pvp-ctf-flagcollected) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagDropped](../events/P.md#ev-pvp-ctf-flagdropped) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagRecovered](../events/P.md#ev-pvp-ctf-flagrecovered) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagSocketed](../events/P.md#ev-pvp-ctf-flagsocketed) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagSpawned](../events/P.md#ev-pvp-ctf-flagspawned) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagStolen](../events/P.md#ev-pvp-ctf-flagstolen) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_FlagStolenDroppedCollected](../events/P.md#ev-pvp-ctf-flagstolendroppedcollected) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_CTF_NeutralDespawned](../events/P.md#ev-pvp-ctf-neutraldespawned) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_HTL_CaptureModifier](../events/P.md#ev-pvp-htl-capturemodifier) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_HTL_PrepPhase](../events/P.md#ev-pvp-htl-prepphase) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_HTL_Respawn](../events/P.md#ev-pvp-htl-respawn) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvP_HTL_TimeToBeat](../events/P.md#ev-pvp-htl-timetobeat) | *(not in the client docs)* | server (ServerQuestLuaEvent by id) | (inferred) ServerQuestLuaEvent |
| [PvpKillNotification](../events/P.md#ev-pvpkillnotification) | Fires when a player is killed in PvP. | traced (direct) | ServerMatchingPvpKillNotification |
| [PvpRatingUpdated](../events/P.md#ev-pvpratingupdated) | Fires whenever a player's or PvP team's rating changes. | traced (direct) | ServerPvpRatingUpdate, ServerMatchingPvpRatingUpdated |
| [QuestCalloutToggle](../events/Q.md#ev-questcallouttoggle) | Fires in response to the GameLib.ToggleQuestUnitCallouts() function. This event tells the UI that the gear / path interact icons on objects… | client-internal |  |
| [RequestShowPvpFlagWarningState](../events/R.md#ev-requestshowpvpflagwarningstate) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ServiceTokenCastResult](../events/S.md#ev-servicetokencastresult) |  | unknown |  |
| [ServiceTokenClosed_CharacterCustomization](../events/S.md#ev-servicetokenclosed-charactercustomization) | *(not in the client docs)* | unknown |  |
| [ServiceTokenClosed_Community](../events/S.md#ev-servicetokenclosed-community) | *(not in the client docs)* | unknown |  |
| [ServiceTokenClosed_Costumes](../events/S.md#ev-servicetokenclosed-costumes) | *(not in the client docs)* | unknown |  |
| [ServiceTokenClosed_PlayerPath](../events/S.md#ev-servicetokenclosed-playerpath) | *(not in the client docs)* | unknown |  |
| [ServiceTokenClosed_RenameCommunity](../events/S.md#ev-servicetokenclosed-renamecommunity) | *(not in the client docs)* | unknown |  |
| [ServiceTokenClosed_RuneCrafting](../events/S.md#ev-servicetokenclosed-runecrafting) | *(not in the client docs)* | unknown |  |
| [SetNavPointFailed](../events/S.md#ev-setnavpointfailed) |  | client-internal |  |
| [ShowGachaUI](../events/S.md#ev-showgachaui) |  | client-internal |  |
| [ShowInstanceGameModeDialog](../events/S.md#ev-showinstancegamemodedialog) | Fires whenever a player should be shown the instance difficulty window. This is primarily used when a player attempts to enter an adventure… | traced (indirect) | ServerShowInstanceGameModeDialog |
| [ShowPremiumPage](../events/S.md#ev-showpremiumpage) | *(not in the client docs)* | addon (Lua generic event) |  |
| [SpellCastWithServiceToken](../events/S.md#ev-spellcastwithservicetoken) |  | traced (indirect) | ServerSpellCastResult |
| [StoreBannersReady](../events/S.md#ev-storebannersready) | *(not in the client docs)* | client-internal |  |
| [StoreCatalogReady](../events/S.md#ev-storecatalogready) |  | traced (direct) | ServerStoreFinalise |
| [StoreCatalogUpdated](../events/S.md#ev-storecatalogupdated) |  | traced (direct) | Msg_0x989 |
| [StoreClosed](../events/S.md#ev-storeclosed) |  | traced (indirect) | ServerChangeWorld, ServerForceKick, ServerLogout |
| [StoreCompleteOrderVirtualCurrencyPackageResult](../events/S.md#ev-storecompleteordervirtualcurrencypackageresult) | *(not in the client docs)* | traced (direct) | Msg_0x990 |
| [StoreError](../events/S.md#ev-storeerror) |  | traced (direct) | Msg_0x98A |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) |  | traced (direct) | ServerStoreFinalise |
| [StorePurchaseHistoryReady](../events/S.md#ev-storepurchasehistoryready) |  | traced (direct) | Msg_0x98E |
| [StorePurchaseOfferResult](../events/S.md#ev-storepurchaseofferresult) |  | client-internal |  |
| [StorePurchaseVirtualCurrencyPackageResult](../events/S.md#ev-storepurchasevirtualcurrencypackageresult) |  | traced (direct) | Msg_0x991 |
| [StoreRealCurrencyPurchaseHistoryReady](../events/S.md#ev-storerealcurrencypurchasehistoryready) |  | unknown |  |
| [SuggestedContent_ShowMatch](../events/S.md#ev-suggestedcontent-showmatch) | *(not in the client docs)* | addon (Lua generic event) |  |
| [ToggleAccountInventoryWindow](../events/T.md#ev-toggleaccountinventorywindow) |  | client-internal |  |
| [UnitPvpFlagsChanged](../events/U.md#ev-unitpvpflagschanged) | Fires whenever a nearby player changes their PvP flag state. | traced (direct) | ServerPvpCooldownClear, ServerPvpCooldownUpdate, ServerUnitPvpStateChange |
| [VendorInvokedWindow](../events/V.md#ev-vendorinvokedwindow) | *(not in the client docs)* | addon (Lua generic event) |  |
| [VendorItemsUpdated](../events/V.md#ev-vendoritemsupdated) | Fires whenever the player opens the Vendor UI, any player purchases a limited supply item while the player is interacting with the vendor,… | inferred from naming | (inferred) ServerVendorItemsUpdated |
| [WakeHereServiceTokenCompleted](../events/W.md#ev-wakehereservicetokencompleted) |  | unknown |  |
| [WalletUpdate](../events/W.md#ev-walletupdate) | Fires whenever the wallet tied to a player's account updates. The wallet is used to purchase microtransaction items. | traced (direct) | ServerWalletUpdate |
| [WarPartyMatchResults](../events/W.md#ev-warpartymatchresults) | Fires when a Warplot match ends. This event is sent to every player involved in the match. | traced (direct) | ServerWarPartyMatchResults |
| [WarplotBattleStateChanged](../events/W.md#ev-warplotbattlestatechanged) | Fires when the player enters the warplot or when one of the warparty's plugs is destroyed. | unknown |  |

## Function reference

<a id="fn-getcontrolledunit"></a>
### GetControlledUnit

`GameLib.GetControlledUnit() → Unit`

*Docs flags:* Incomplete

Returns a new unit that is a copy of the controlled unit, or nil if null.

**Returns** *Unit*

*Used by shipped addons:* 26 call sites in 2 addons: [FloatText](../addons/FloatText.md) (21), [CombatLog](../addons/CombatLog.md) (5).

<a id="fn-getplayerunit"></a>
### GetPlayerUnit

`GameLib.GetPlayerUnit() → Unit`

*Docs flags:* Incomplete

Returns a new unit that is a copy of the character unit, or nil if null.

**Returns** *Unit*

*Used by shipped addons:* 200 call sites in 68 addons: [ClassResources](../addons/ClassResources.md) (13), [MatchMaker](../addons/MatchMaker.md) (12), [Death](../addons/Death.md) (10), [Abilities](../addons/Abilities.md) (7), [ActionBarFrame](../addons/ActionBarFrame.md) (7), [Character](../addons/Character.md) (7), [Costumes](../addons/Costumes.md) (7), [ToolTips](../addons/ToolTips.md) (7), [SprintMeter](../addons/SprintMeter.md) (6), [Tradeskills](../addons/Tradeskills.md) (6), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (5), [MiniMap](../addons/MiniMap.md) (5) …and 56 more.

<a id="fn-gettargetunit"></a>
### GetTargetUnit

`GameLib.GetTargetUnit() → Unit`

*Docs flags:* Incomplete

Returns a new unit that is a copy of the target unit, else 0 if null.

**Returns** *Unit*

*Used by shipped addons:* 10 call sites in 6 addons: [Nameplates](../addons/Nameplates.md) (3), [TargetFrame](../addons/TargetFrame.md) (3), [Costumes](../addons/Costumes.md) (1), [GroupFrame](../addons/GroupFrame.md) (1), [HUDAlerts](../addons/HUDAlerts.md) (1), [Trading](../addons/Trading.md) (1).

<a id="fn-settargetunit"></a>
### SetTargetUnit

`GameLib.SetTargetUnit(pUnitToSelect)`

*Docs flags:* Incomplete

Runs the set target id method on pUnitToSelect's unit id.

| Parameter | Type | Description |
|---|---|---|
| `pUnitToSelect` | CUnit |  |

*Used by shipped addons:* 8 call sites in 6 addons: [TargetFrame](../addons/TargetFrame.md) (3), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [GroupFrame](../addons/GroupFrame.md) (1), [Nameplates](../addons/Nameplates.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1), [Who](../addons/Who.md) (1).

<a id="fn-getplayermountunit"></a>
### GetPlayerMountUnit

`GameLib.GetPlayerMountUnit() → Unit`

*Docs flags:* Incomplete

Returns a new unit that is a copy of the mount unit, else 1 and nil if null.

**Returns** *Unit*

*Used by shipped addons:* 1 call site in 1 addon: [FloatText](../addons/FloatText.md) (1).

<a id="fn-getplayertaxiunit"></a>
### GetPlayerTaxiUnit

`GameLib.GetPlayerTaxiUnit() → Unit`

*Docs flags:* Incomplete

Returna the taxi that the player is currently on.

**Returns** *Unit* — The taxi that the player is riding

*Used by shipped addons:* 1 call site in 1 addon: [FloatText](../addons/FloatText.md) (1).

<a id="fn-getplayervehicleunit"></a>
### GetPlayerVehicleUnit

`GameLib.GetPlayerVehicleUnit() → Unit`

*Docs flags:* Incomplete

Returns a new unit that is a copy of the vehicle unit, else 1 and nil if null.

**Returns** *Unit*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-ischaracterloaded"></a>
### IsCharacterLoaded

`GameLib.IsCharacterLoaded()`

*Docs flags:* Incomplete

Does a lua_pushboolean of g_game's IsLoaded as a boolean.

*Used by shipped addons:* 4 call sites in 3 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (2), [CharacterCustomization](../addons/CharacterCustomization.md) (1), [FloatText](../addons/FloatText.md) (1).

<a id="fn-iscontrolledunit"></a>
### IsControlledUnit

`GameLib.IsControlledUnit()`

*Docs flags:* Incomplete

Does a lua_pushboolean whether pUnit is equal to GetControlledUnit. Parameter: unitToCheck: CUnit

*Used by shipped addons:* 4 call sites in 1 addon: [FloatText](../addons/FloatText.md) (4).

<a id="fn-getclassname"></a>
### GetClassName

`GameLib.GetClassName() → String`

*Docs flags:* Incomplete

Does a localized lua_pushwstring corresponding to nId from DbFileTable_Class_GetByID, or nil if null.

**Returns** *String*

*Used by shipped addons:* 2 call sites in 1 addon: [Runecrafting](../addons/Runecrafting.md) (2).

<a id="fn-canvacuum"></a>
### CanVacuum

`GameLib.CanVacuum()`

*Docs flags:* Incomplete

Does a lua_pushboolean of GetCanVacuum.

*Used by shipped addons:* 3 call sites in 2 addons: [HUDAlerts](../addons/HUDAlerts.md) (2), [LootConfirm](../addons/LootConfirm.md) (1).

<a id="fn-getrealmname"></a>
### GetRealmName

`GameLib.GetRealmName()`

*Docs flags:* Incomplete

Does a lua_pushwstring of GetRealmName.

*Used by shipped addons:* 4 call sites in 2 addons: [SuggestedMenu](../addons/SuggestedMenu.md) (3), [Mail](../addons/Mail.md) (1).

<a id="fn-getgametime"></a>
### GetGameTime

`GameLib.GetGameTime()`

*Docs flags:* Incomplete

Does a lua_pushdouble of GetGameTime / 1000.0 as a double.

*Used by shipped addons:* 24 call sites in 5 addons: [NCCB](../addons/NCCB.md) (12), [LootNotificationWindow](../addons/LootNotificationWindow.md) (6), [ChatLog](../addons/ChatLog.md) (2), [FloatText](../addons/FloatText.md) (2), [MiniMap](../addons/MiniMap.md) (2).

<a id="fn-getlocaltime"></a>
### GetLocalTime

`GameLib.GetLocalTime()`

*Docs flags:* Incomplete

Does a lua_newtable with year, month, day, dayOfWeek, hour, minute, second.

*Used by shipped addons:* 2 call sites in 2 addons: [ChatLog](../addons/ChatLog.md) (1), [MiniMap](../addons/MiniMap.md) (1).

<a id="fn-getworldtimeofday"></a>
### GetWorldTimeOfDay

`GameLib.GetWorldTimeOfDay()`

*Docs flags:* Incomplete

Does a lua_pushdouble of GetWorldTimeOfDay as a double. (This is not divided by 1000.0)

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettickcount"></a>
### GetTickCount

`GameLib.GetTickCount()`

*Docs flags:* Incomplete

Does a lua_pushint of GetTickCount casted as an integer.

*Used by shipped addons:* 7 call sites in 3 addons: [Mail](../addons/Mail.md) (3), [GalacticArchive](../addons/GalacticArchive.md) (2), [Nameplates](../addons/Nameplates.md) (2).

<a id="fn-getplayercurrency"></a>
### GetPlayerCurrency

`GameLib.GetPlayerCurrency(nType)`

*Docs flags:* Incomplete

Returns a new LuaGameTypes_Money that is a copy of nType's money value.

| Parameter | Type | Description |
|---|---|---|
| `nType` | ECurrencyType |  |

*Used by shipped addons:* 91 call sites in 23 addons: [Housing](../addons/Housing.md) (31), [PrimalMatrix](../addons/PrimalMatrix.md) (13), [Vendor](../addons/Vendor.md) (7), [Runecrafting](../addons/Runecrafting.md) (5), [Mail](../addons/Mail.md) (4), [AbilityAMPs](../addons/AbilityAMPs.md) (3), [Costumes](../addons/Costumes.md) (3), [XPBar](../addons/XPBar.md) (3), [Crafting](../addons/Crafting.md) (2), [GuildBank](../addons/GuildBank.md) (2), [MarketplaceAuction](../addons/MarketplaceAuction.md) (2), [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (2) …and 11 more.

<a id="fn-getkeybindings"></a>
### GetKeyBindings

`GameLib.GetKeyBindings()`

*Docs flags:* Incomplete

Does a lua_newtable that describes the current key bindings.

*Used by shipped addons:* 4 call sites in 2 addons: [Keybinding](../addons/Keybinding.md) (3), [Abilities](../addons/Abilities.md) (1).

<a id="fn-setkeybindings"></a>
### SetKeyBindings

`GameLib.SetKeyBindings(tInputTable)`

*Docs flags:* Deleted, Incomplete

Runs the SaveInputKeySet after updating the key bindings table.

| Parameter | Type | Description |
|---|---|---|
| `tInputTable` | LuaTable |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getinputkeynametext"></a>
### GetInputKeyNameText

`GameLib.GetInputKeyNameText(inputKey)`

*Docs flags:* Incomplete

Does a lua_pushwstring of the input key's name.

| Parameter | Type | Description |
|---|---|---|
| `inputKey` | SInputKey |  |

*Used by shipped addons:* 12 call sites in 1 addon: [Keybinding](../addons/Keybinding.md) (12).

<a id="fn-pausegameactioninput"></a>
### PauseGameActionInput

`GameLib.PauseGameActionInput(bPaused)`

*Docs flags:* Incomplete

Runs the PauseGameAction with bPaused.

| Parameter | Type | Description |
|---|---|---|
| `bPaused` | Boolean |  |

*Used by shipped addons:* 2 call sites in 1 addon: [Keybinding](../addons/Keybinding.md) (2).

<a id="fn-getinputactioncategories"></a>
### GetInputActionCategories

`GameLib.GetInputActionCategories()`

*Docs flags:* Incomplete

Does a lua_newtable with id, strName of action categories.

*Used by shipped addons:* 2 call sites in 1 addon: [Keybinding](../addons/Keybinding.md) (2).

<a id="fn-getcurrinputkeyset"></a>
### GetCurrInputKeySet

`GameLib.GetCurrInputKeySet()`

*Docs flags:* Incomplete

Does a lua_pushinteger of CurrInputSet.

*Used by shipped addons:* 1 call site in 1 addon: [Keybinding](../addons/Keybinding.md) (1).

<a id="fn-setcurrinputkeyset"></a>
### SetCurrInputKeySet

`GameLib.SetCurrInputKeySet(nInputSet)`

*Docs flags:* Incomplete

Does an update of InputSet specified by nInputSet. Also does a lua_pushboolean of false if a wait is needed for the server to reply for the key binding list.

| Parameter | Type | Description |
|---|---|---|
| `nInputSet` | EInputKeySet |  |

*Client binary trace:* sends `ClientSetInputKeySet` (0x571), `ClientRequestInputKeySet` (0x570) (2 calls deep).

*Used by shipped addons:* 2 call sites in 1 addon: [Keybinding](../addons/Keybinding.md) (2).

<a id="fn-getcharacterlist"></a>
### GetCharacterList

`GameLib.GetCharacterList()`

*Docs flags:* Deprecated, Incomplete

Does a lua_newtable of a counter as an integer and a character name list entry as a string.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getinputkeyset"></a>
### GetInputKeySet

`GameLib.GetInputKeySet(nInputSet)`

*Docs flags:* Incomplete

Runs the GetKeyBindingsFromTable specified by nInputSet. Also does a lua_pushnil if a wait is needed for the server to reply for the key binding list.

| Parameter | Type | Description |
|---|---|---|
| `nInputSet` | EInputKeySet |  |

*Client binary trace:* sends `ClientRequestInputKeySet` (0x570) (2 calls deep).

*Used by shipped addons:* 2 call sites in 1 addon: [Keybinding](../addons/Keybinding.md) (2).

<a id="fn-getcharinputkeyset"></a>
### GetCharInputKeySet

`GameLib.GetCharInputKeySet(nCharIndex)`

*Docs flags:* Deprecated, Incomplete

Runs the GetKeyBindingsFromTable specified by nCharIndex. Also does a lua_pushnil if a wait is needed for the server to reply for the key binding list.

| Parameter | Type | Description |
|---|---|---|
| `nCharIndex` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-caneditkeyset"></a>
### CanEditKeySet

`GameLib.CanEditKeySet(nKeySet)`

*Docs flags:* Incomplete

Does a lua_pushboolean if nKeySet is NOT any of the default 3 input key sets.

| Parameter | Type | Description |
|---|---|---|
| `nKeySet` | Integer |  |

*Used by shipped addons:* 1 call site in 1 addon: [Keybinding](../addons/Keybinding.md) (1).

<a id="fn-uistartcinematics"></a>
### UIStartCinematics

`GameLib.UIStartCinematics()`

*Docs flags:* Incomplete

Runs g_game's UIEnterCinematicsMode method.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-uiexitcinematics"></a>
### UIExitCinematics

`GameLib.UIExitCinematics()`

*Docs flags:* Incomplete

Runs g_game's UIExitCinematicsMode method with 100 as the parameter.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-whiteoutfadein"></a>
### WhiteOutFadeIn

`GameLib.WhiteOutFadeIn()`

*Docs flags:* Incomplete

Runs g_game's WhiteOutFadeIn method.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-whiteoutfadeout"></a>
### WhiteOutFadeOut

`GameLib.WhiteOutFadeOut()`

*Docs flags:* Incomplete

Runs g_game's WhiteOutFadeOut method with 3000 as the parameter.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-dragdropdatatoitemlocation"></a>
### DragDropDataToItemLocation

`GameLib.DragDropDataToItemLocation(nData)`

*Docs flags:* Incomplete

Does a lua_newtable with eType, nBagIndex, and nBagSlot.

| Parameter | Type | Description |
|---|---|---|
| `nData` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-itemlocationtodragdropdata"></a>
### ItemLocationToDragDropData

`GameLib.ItemLocationToDragDropData(nLocationType, nBagIndex, nBagSlot)`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetDragDropData specified by nLocationType, nBagIndex, and nBagSlot.

| Parameter | Type | Description |
|---|---|---|
| `nLocationType` | Integer for enum EInventoryLocation |  |
| `nBagIndex` | Integer |  |
| `nBagSlot` | EBagSlot |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getxpbonusdata"></a>
### GetXpBonusData

`GameLib.GetXpBonusData(nWho)`

*Docs flags:* Incomplete

Does a lua_newtable that describes an xp bonus.

| Parameter | Type | Description |
|---|---|---|
| `nWho` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getinteractiveunit"></a>
### GetInteractiveUnit

`GameLib.GetInteractiveUnit()`

*Docs flags:* Incomplete

Does a lua_pushinteger of g_game's ClosestInteractiveUnit.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getkeybinding"></a>
### GetKeyBinding

`GameLib.GetKeyBinding()`

*Docs flags:* Incomplete

*Used by shipped addons:* 37 call sites in 14 addons: [HUDAlerts](../addons/HUDAlerts.md) (7), [CrowdControlGameplay](../addons/CrowdControlGameplay.md) (4), [QuestTracker](../addons/QuestTracker.md) (4), [TargetFrame](../addons/TargetFrame.md) (4), [CSI](../addons/CSI.md) (3), [InterfaceMenuList](../addons/InterfaceMenuList.md) (3), [Abilities](../addons/Abilities.md) (2), [ContractTracker](../addons/ContractTracker.md) (2), [PathTracker](../addons/PathTracker.md) (2), [RewardIcons](../addons/RewardIcons.md) (2), [ActionBarFrame](../addons/ActionBarFrame.md) (1), [Challenges](../addons/Challenges.md) (1) …and 2 more.

<a id="fn-togglequestunitcallouts"></a>
### ToggleQuestUnitCallouts

`GameLib.ToggleQuestUnitCallouts()`

*Docs flags:* Incomplete

*Client binary trace:* fires [QuestCalloutToggle](../events/Q.md#ev-questcallouttoggle).

*Used by shipped addons:* 3 call sites in 1 addon: [OptionsInterface](../addons/OptionsInterface.md) (3).

<a id="fn-arequestunitcalloutsvisible"></a>
### AreQuestUnitCalloutsVisible

`GameLib.AreQuestUnitCalloutsVisible()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [OptionsInterface](../addons/OptionsInterface.md) (3).

<a id="fn-isinworldzone"></a>
### IsInWorldZone

`GameLib.IsInWorldZone()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [Challenges](../addons/Challenges.md) (1), [LoreWindow](../addons/LoreWindow.md) (1).

<a id="fn-getcurrentzonemap"></a>
### GetCurrentZoneMap

`GameLib.GetCurrentZoneMap()`

*Docs flags:* Incomplete

*Used by shipped addons:* 22 call sites in 8 addons: [ZoneMap](../addons/ZoneMap.md) (11), [TaxiMap](../addons/TaxiMap.md) (3), [BuildMap](../addons/BuildMap.md) (2), [MiniMap](../addons/MiniMap.md) (2), [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (1), [QuestTracker](../addons/QuestTracker.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1), [ZoneCompletion](../addons/ZoneCompletion.md) (1).

<a id="fn-getbindpoint"></a>
### GetBindPoint

`GameLib.GetBindPoint()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-worldloctoscreenpoint"></a>
### WorldLocToScreenPoint

`GameLib.WorldLocToScreenPoint()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-iszoneinzone"></a>
### IsZoneInZone

`GameLib.IsZoneInZone()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Challenges](../addons/Challenges.md) (1).

<a id="fn-getcurrentworldid"></a>
### GetCurrentWorldId

`GameLib.GetCurrentWorldId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentzoneid"></a>
### GetCurrentZoneId

`GameLib.GetCurrentZoneId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Challenges](../addons/Challenges.md) (2).

<a id="fn-gettutorial"></a>
### GetTutorial

`GameLib.GetTutorial()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 1 addon: [Tutorial](../addons/Tutorial.md) (6).

<a id="fn-gettutoriallayouts"></a>
### GetTutorialLayouts

`GameLib.GetTutorialLayouts()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Tutorial](../addons/Tutorial.md) (1).

<a id="fn-getworlddifficulty"></a>
### GetWorldDifficulty

`GameLib.GetWorldDifficulty()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-disembark"></a>
### Disembark

`GameLib.Disembark()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientVehicleDisembark` (0x1AF).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplayergenericvehicleunit"></a>
### GetPlayerGenericVehicleUnit

`GameLib.GetPlayerGenericVehicleUnit()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getunitbyid"></a>
### GetUnitById

`GameLib.GetUnitById()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [MiniMap](../addons/MiniMap.md) (2), [Sabotage](../addons/Sabotage.md) (1), [Trading](../addons/Trading.md) (1).

<a id="fn-getspell"></a>
### GetSpell

`GameLib.GetSpell()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 4 addons: [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md) (3), [Abilities](../addons/Abilities.md) (1), [CastBar](../addons/CastBar.md) (1), [NonCombatSpellbook](../addons/NonCombatSpellbook.md) (1).

<a id="fn-getplayerunitbyname"></a>
### GetPlayerUnitByName

`GameLib.GetPlayerUnitByName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplayerpets"></a>
### GetPlayerPets

`GameLib.GetPlayerPets()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [CombatLog](../addons/CombatLog.md) (1), [TargetFrame](../addons/TargetFrame.md) (1), [VanityPets](../addons/VanityPets.md) (1).

<a id="fn-getnumbankbagslots"></a>
### GetNumBankBagSlots

`GameLib.GetNumBankBagSlots()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [BankViewer](../addons/BankViewer.md) (1), [RealmBankViewer](../addons/RealmBankViewer.md) (1).

<a id="fn-buybankbagslot"></a>
### BuyBankBagSlot

`GameLib.BuyBankBagSlot()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-canrepairall"></a>
### CanRepairAll

`GameLib.CanRepairAll()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrepairallcost"></a>
### GetRepairAllCost

`GameLib.GetRepairAllCost()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Vendor](../addons/Vendor.md) (4).

<a id="fn-getknowndyes"></a>
### GetKnownDyes

`GameLib.GetKnownDyes()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Costumes](../addons/Costumes.md) (1).

<a id="fn-getdyecost"></a>
### GetDyeCost

`GameLib.GetDyeCost()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-dyeitems"></a>
### DyeItems

`GameLib.DyeItems()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpendingtutorials"></a>
### GetPendingTutorials

`GameLib.GetPendingTutorials()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Tutorial](../addons/Tutorial.md) (1).

<a id="fn-disabletutorialtype"></a>
### DisableTutorialType

`GameLib.DisableTutorialType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcostumeindex"></a>
### GetCostumeIndex

`GameLib.GetCostumeIndex()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcostumeindex"></a>
### SetCostumeIndex

`GameLib.SetCostumeIndex()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcostumeitemicon"></a>
### GetCostumeItemIcon

`GameLib.GetCostumeItemIcon()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcostumeitem"></a>
### SetCostumeItem

`GameLib.SetCostumeItem()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-iscostumeslotvisible"></a>
### IsCostumeSlotVisible

`GameLib.IsCostumeSlotVisible()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcostumeslotvisible"></a>
### SetCostumeSlotVisible

`GameLib.SetCostumeSlotVisible()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getreputationinfo"></a>
### GetReputationInfo

`GameLib.GetReputationInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Reputation](../addons/Reputation.md) (1).

<a id="fn-getreputationlevels"></a>
### GetReputationLevels

`GameLib.GetReputationLevels()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Reputation](../addons/Reputation.md) (1).

<a id="fn-getabilitypoints"></a>
### GetAbilityPoints

`GameLib.GetAbilityPoints()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Abilities](../addons/Abilities.md) (2).

<a id="fn-getattributepoints"></a>
### GetAttributePoints

`GameLib.GetAttributePoints()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-spendattributepoints"></a>
### SpendAttributePoints

`GameLib.SpendAttributePoints()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientSpendAttributePoints` (0x17C).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-resetattributepoints"></a>
### ResetAttributePoints

`GameLib.ResetAttributePoints()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientResetAttributePoints` (0x150).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getlootrolls"></a>
### GetLootRolls

`GameLib.GetLootRolls()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [NeedVsGreed](../addons/NeedVsGreed.md) (2).

<a id="fn-rollonloot"></a>
### RollOnLoot

`GameLib.RollOnLoot()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientLootRollAction` (0x15D).

*Used by shipped addons:* 2 call sites in 1 addon: [NeedVsGreed](../addons/NeedVsGreed.md) (2).

<a id="fn-passonloot"></a>
### PassOnLoot

`GameLib.PassOnLoot()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientLootRollAction` (0x15D).

*Used by shipped addons:* 1 call site in 1 addon: [NeedVsGreed](../addons/NeedVsGreed.md) (1).

<a id="fn-getmasterloot"></a>
### GetMasterLoot

`GameLib.GetMasterLoot()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [MasterLoot](../addons/MasterLoot.md) (2), [GroupFrame](../addons/GroupFrame.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="fn-assignmasterloot"></a>
### AssignMasterLoot

`GameLib.AssignMasterLoot()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientLootAssignMaster` (0x0B5).

*Used by shipped addons:* 1 call site in 1 addon: [MasterLoot](../addons/MasterLoot.md) (1).

<a id="fn-geterrorcategories"></a>
### GetErrorCategories

`GameLib.GetErrorCategories()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ErrorDialog](../addons/ErrorDialog.md) (1).

<a id="fn-reportbug"></a>
### ReportBug

`GameLib.ReportBug()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientReportBug` (0x830).

*Used by shipped addons:* 1 call site in 1 addon: [ErrorDialog](../addons/ErrorDialog.md) (1).

<a id="fn-getccstatestuntimeremaining"></a>
### GetCCStateStunTimeRemaining

`GameLib.GetCCStateStunTimeRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [CrowdControlGameplay](../addons/CrowdControlGameplay.md) (1).

<a id="fn-ispvpflagged"></a>
### IsPvpFlagged

`GameLib.IsPvpFlagged()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 4 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Nameplates](../addons/Nameplates.md) (1), [TargetFrame](../addons/TargetFrame.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="fn-getpvpflaginfo"></a>
### GetPvpFlagInfo

`GameLib.GetPvpFlagInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 4 addons: [TargetFrame](../addons/TargetFrame.md) (2), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [Death](../addons/Death.md) (1), [XPBar](../addons/XPBar.md) (1).

<a id="fn-togglepvpflags"></a>
### TogglePvpFlags

`GameLib.TogglePvpFlags()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientPvpToggleFlags` (0x173).

*Used by shipped addons:* 2 call sites in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2).

<a id="fn-showui"></a>
### ShowUI

`GameLib.ShowUI()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getnextbankbagcost"></a>
### GetNextBankBagCost

`GameLib.GetNextBankBagCost()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-hasbindpoint"></a>
### HasBindPoint

`GameLib.HasBindPoint()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 2 addons: [RecallFrame](../addons/RecallFrame.md) (4), [Stuck](../addons/Stuck.md) (1).

<a id="fn-setdefaultrecallcommand"></a>
### SetDefaultRecallCommand

`GameLib.SetDefaultRecallCommand()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 1 addon: [RecallFrame](../addons/RecallFrame.md) (7).

<a id="fn-getdefaultrecallcommand"></a>
### GetDefaultRecallCommand

`GameLib.GetDefaultRecallCommand()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 1 addon: [RecallFrame](../addons/RecallFrame.md) (7).

<a id="fn-gettutorialpopupcontext"></a>
### GetTutorialPopupContext

`GameLib.GetTutorialPopupContext()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getgameexitinfo"></a>
### GetGameExitInfo

`GameLib.GetGameExitInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (4).

<a id="fn-istextvalid"></a>
### IsTextValid

`GameLib.IsTextValid()`

*Docs flags:* Incomplete

*Used by shipped addons:* 35 call sites in 14 addons: [GuildRegistration](../addons/GuildRegistration.md) (12), [FriendsList](../addons/FriendsList.md) (5), [Circles](../addons/Circles.md) (2), [GuildContentInfo](../addons/GuildContentInfo.md) (2), [GuildContentRoster](../addons/GuildContentRoster.md) (2), [Housing](../addons/Housing.md) (2), [Mail](../addons/Mail.md) (2), [Warparty](../addons/Warparty.md) (2), [ArenaTeam](../addons/ArenaTeam.md) (1), [ChatLog](../addons/ChatLog.md) (1), [Communities](../addons/Communities.md) (1), [GuildBank](../addons/GuildBank.md) (1) …and 2 more.

<a id="fn-setinstancesettings"></a>
### SetInstanceSettings

`GameLib.SetInstanceSettings()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientSetInstanceSettings` (0x163).

*Used by shipped addons:* 1 call site in 1 addon: [InstanceSettings](../addons/InstanceSettings.md) (1).

<a id="fn-onclosedinstancesettings"></a>
### OnClosedInstanceSettings

`GameLib.OnClosedInstanceSettings()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientClosedInstanceSettings` (0x0D2).

*Used by shipped addons:* 1 call site in 1 addon: [InstanceSettings](../addons/InstanceSettings.md) (1).

<a id="fn-getaccountrealmcharacter"></a>
### GetAccountRealmCharacter

`GameLib.GetAccountRealmCharacter()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-iskeybindable"></a>
### IsKeyBindable

`GameLib.IsKeyBindable()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Keybinding](../addons/Keybinding.md) (2).

<a id="fn-getgearscore"></a>
### GetGearScore

`GameLib.GetGearScore()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettargetmarkericon"></a>
### GetTargetMarkerIcon

`GameLib.GetTargetMarkerIcon()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-clearalltargetmarkers"></a>
### ClearAllTargetMarkers

`GameLib.ClearAllTargetMarkers()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupMarkUnit` (0x432).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getalltutorials"></a>
### GetAllTutorials

`GameLib.GetAllTutorials()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Tutorial](../addons/Tutorial.md) (1).

<a id="fn-gettutorialsforcategory"></a>
### GetTutorialsForCategory

`GameLib.GetTutorialsForCategory()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Tutorial](../addons/Tutorial.md) (2).

<a id="fn-istutorialviewed"></a>
### IsTutorialViewed

`GameLib.IsTutorialViewed()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 1 addon: [PrimalMatrix](../addons/PrimalMatrix.md) (5).

<a id="fn-marktutorialviewed"></a>
### MarkTutorialViewed

`GameLib.MarkTutorialViewed()`

*Docs flags:* Incomplete

*Used by shipped addons:* 15 call sites in 2 addons: [PrimalMatrix](../addons/PrimalMatrix.md) (9), [Tutorial](../addons/Tutorial.md) (6).

<a id="fn-gettutorialvisibilityflags"></a>
### GetTutorialVisibilityFlags

`GameLib.GetTutorialVisibilityFlags()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Tutorial](../addons/Tutorial.md) (1).

<a id="fn-resettutorials"></a>
### ResetTutorials

`GameLib.ResetTutorials()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Tutorial](../addons/Tutorial.md) (1).

<a id="fn-toggletutorialvisibilityflags"></a>
### ToggleTutorialVisibilityFlags

`GameLib.ToggleTutorialVisibilityFlags()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Tutorial](../addons/Tutorial.md) (4).

<a id="fn-istutorialnopagealert"></a>
### IsTutorialNoPageAlert

`GameLib.IsTutorialNoPageAlert()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Tutorial](../addons/Tutorial.md) (1).

<a id="fn-initiateduel"></a>
### InitiateDuel

`GameLib.InitiateDuel()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientDuelInitate` (0x0EC).

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-acceptduel"></a>
### AcceptDuel

`GameLib.AcceptDuel()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientDuelAccept` (0x0E8).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-declineduel"></a>
### DeclineDuel

`GameLib.DeclineDuel()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientDuelDecline` (0x0E9).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-forfeitduel"></a>
### ForfeitDuel

`GameLib.ForfeitDuel()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientDuelForfeit` (0x0EA).

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-getduelopponent"></a>
### GetDuelOpponent

`GameLib.GetDuelOpponent()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-isignoringduelrequests"></a>
### IsIgnoringDuelRequests

`GameLib.IsIgnoringDuelRequests()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [OptionsInterface](../addons/OptionsInterface.md) (3).

<a id="fn-setignoreduelrequests"></a>
### SetIgnoreDuelRequests

`GameLib.SetIgnoreDuelRequests()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientSetIgnoreDuelRequests` (0x170).

*Used by shipped addons:* 3 call sites in 1 addon: [OptionsInterface](../addons/OptionsInterface.md) (3).

<a id="fn-candisembarkvehicle"></a>
### CanDisembarkVehicle

`GameLib.CanDisembarkVehicle()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplayerlevel"></a>
### GetPlayerLevel

`GameLib.GetPlayerLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* 19 call sites in 11 addons: [MatchMaker](../addons/MatchMaker.md) (5), [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (3), [AbilityVendor](../addons/AbilityVendor.md) (2), [Runecrafting](../addons/Runecrafting.md) (2), [Abilities](../addons/Abilities.md) (1), [ContractTracker](../addons/ContractTracker.md) (1), [Contracts](../addons/Contracts.md) (1), [GuildRegistration](../addons/GuildRegistration.md) (1), [TaxiMap](../addons/TaxiMap.md) (1), [ToolTips](../addons/ToolTips.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-getclassinnateabilityspells"></a>
### GetClassInnateAbilitySpells

`GameLib.GetClassInnateAbilitySpells()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ActionBarFrame](../addons/ActionBarFrame.md) (1).

<a id="fn-getnumclassinnateabilityspells"></a>
### GetNumClassInnateAbilitySpells

`GameLib.GetNumClassInnateAbilitySpells()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentclassinnateabilityspell"></a>
### GetCurrentClassInnateAbilitySpell

`GameLib.GetCurrentClassInnateAbilitySpell()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentclassinnateabilityindex"></a>
### GetCurrentClassInnateAbilityIndex

`GameLib.GetCurrentClassInnateAbilityIndex()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcurrentclassinnateabilityindex"></a>
### SetCurrentClassInnateAbilityIndex

`GameLib.SetCurrentClassInnateAbilityIndex()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientSetStance` (0x16F).

*Used by shipped addons:* 1 call site in 1 addon: [ActionBarFrame](../addons/ActionBarFrame.md) (1).

<a id="fn-iscurrentinnateabilityactive"></a>
### IsCurrentInnateAbilityActive

`GameLib.IsCurrentInnateAbilityActive()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [ClassResources](../addons/ClassResources.md) (4).

<a id="fn-isspellsurgeactive"></a>
### IsSpellSurgeActive

`GameLib.IsSpellSurgeActive()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ClassResources](../addons/ClassResources.md) (1).

<a id="fn-isoverdriveactive"></a>
### IsOverdriveActive

`GameLib.IsOverdriveActive()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ClassResources](../addons/ClassResources.md) (1).

<a id="fn-getgadgetability"></a>
### GetGadgetAbility

`GameLib.GetGadgetAbility()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getservertime"></a>
### GetServerTime

`GameLib.GetServerTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [ChatLog](../addons/ChatLog.md) (2), [MiniMap](../addons/MiniMap.md) (1).

<a id="fn-setmouselock"></a>
### SetMouseLock

`GameLib.SetMouseLock()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-ismouselockon"></a>
### IsMouseLockOn

`GameLib.IsMouseLockOn()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getframerate"></a>
### GetFrameRate

`GameLib.GetFrameRate()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [FloatText](../addons/FloatText.md) (1).

<a id="fn-getspellthresholdtimeprcntdone"></a>
### GetSpellThresholdTimePrcntDone

`GameLib.GetSpellThresholdTimePrcntDone()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [CastBar](../addons/CastBar.md) (3).

<a id="fn-getdyeunlocklevel"></a>
### GetDyeUnlockLevel

`GameLib.GetDyeUnlockLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-candye"></a>
### CanDye

`GameLib.CanDye()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showguildholomark"></a>
### ShowGuildHolomark

`GameLib.ShowGuildHolomark()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildHolomarkUpdate` (0x10C).

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="fn-getguildholomarkvisible"></a>
### GetGuildHolomarkVisible

`GameLib.GetGuildHolomarkVisible()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Character](../addons/Character.md) (3).

<a id="fn-searchrelationshipstatusbycharactername"></a>
### SearchRelationshipStatusByCharacterName

`GameLib.SearchRelationshipStatusByCharacterName()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (3).

<a id="fn-isinlocation"></a>
### IsInLocation

`GameLib.IsInLocation()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Challenges](../addons/Challenges.md) (1).

<a id="fn-getcurrentzonepvprules"></a>
### GetCurrentZonePvpRules

`GameLib.GetCurrentZonePvpRules()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [MiniMap](../addons/MiniMap.md) (1).

<a id="fn-getallzonecompletionmapzones"></a>
### GetAllZoneCompletionMapZones

`GameLib.GetAllZoneCompletionMapZones()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneCompletion](../addons/ZoneCompletion.md) (1).

<a id="fn-istutorialcategoryvisible"></a>
### IsTutorialCategoryVisible

`GameLib.IsTutorialCategoryVisible()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Tutorial](../addons/Tutorial.md) (2).

<a id="fn-playtutorialsound"></a>
### PlayTutorialSound

`GameLib.PlayTutorialSound()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Tutorial](../addons/Tutorial.md) (2).

<a id="fn-stoptutorialsound"></a>
### StopTutorialSound

`GameLib.StopTutorialSound()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [Tutorial](../addons/Tutorial.md) (4).

<a id="fn-hastutorialsound"></a>
### HasTutorialSound

`GameLib.HasTutorialSound()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Tutorial](../addons/Tutorial.md) (2).

<a id="fn-getcostumecount"></a>
### GetCostumeCount

`GameLib.GetCostumeCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcostumeunlocklevel"></a>
### GetCostumeUnlockLevel

`GameLib.GetCostumeUnlockLevel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gettotalabilitypoints"></a>
### GetTotalAbilityPoints

`GameLib.GetTotalAbilityPoints()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Abilities](../addons/Abilities.md) (1).

<a id="fn-isneedrollallowed"></a>
### IsNeedRollAllowed

`GameLib.IsNeedRollAllowed()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [NeedVsGreed](../addons/NeedVsGreed.md) (1).

<a id="fn-supportstuck"></a>
### SupportStuck

`GameLib.SupportStuck()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Stuck](../addons/Stuck.md) (3).

<a id="fn-getstuckcooldowns"></a>
### GetStuckCooldowns

`GameLib.GetStuckCooldowns()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Stuck](../addons/Stuck.md) (2).

<a id="fn-getduelstate"></a>
### GetDuelState

`GameLib.GetDuelState()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-ispvpserver"></a>
### IsPvpServer

`GameLib.IsPvpServer()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="fn-gettexttypemaxlength"></a>
### GetTextTypeMaxLength

`GameLib.GetTextTypeMaxLength()`

*Docs flags:* Incomplete

*Used by shipped addons:* 30 call sites in 9 addons: [GuildRegistration](../addons/GuildRegistration.md) (10), [FriendsList](../addons/FriendsList.md) (4), [Warparty](../addons/Warparty.md) (4), [Circles](../addons/Circles.md) (3), [GuildContentRoster](../addons/GuildContentRoster.md) (3), [ArenaTeam](../addons/ArenaTeam.md) (2), [Communities](../addons/Communities.md) (2), [ReportPlayer](../addons/ReportPlayer.md) (1), `PlayerTicket/PlayerTicket.lua` (1).

<a id="fn-getavailabletargetmarkers"></a>
### GetAvailableTargetMarkers

`GameLib.GetAvailableTargetMarkers()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-getunitscreenposition"></a>
### GetUnitScreenPosition

`GameLib.GetUnitScreenPosition()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getgamecommand"></a>
### GetGameCommand

`GameLib.GetGameCommand()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [NonCombatSpellbook](../addons/NonCombatSpellbook.md) (2).

<a id="fn-getlevelupunlocktypes"></a>
### GetLevelUpUnlockTypes

`GameLib.GetLevelUpUnlockTypes()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getlevelupunlock"></a>
### GetLevelUpUnlock

`GameLib.GetLevelUpUnlock()`

*Docs flags:* Incomplete

*Used by shipped addons:* 5 call sites in 4 addons: [Runecrafting](../addons/Runecrafting.md) (2), [Abilities](../addons/Abilities.md) (1), [Contracts](../addons/Contracts.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-getpendinglevelupunlocks"></a>
### GetPendingLevelUpUnlocks

`GameLib.GetPendingLevelUpUnlocks()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (3).

<a id="fn-getunlocksforlevel"></a>
### GetUnlocksForLevel

`GameLib.GetUnlocksForLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (3).

<a id="fn-islevelupunlockviewed"></a>
### IsLevelUpUnlockViewed

`GameLib.IsLevelUpUnlockViewed()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-marklevelupunlockviewed"></a>
### MarkLevelUpUnlockViewed

`GameLib.MarkLevelUpUnlockViewed()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (2).

<a id="fn-resetlevelupunlocks"></a>
### ResetLevelUpUnlocks

`GameLib.ResetLevelUpUnlocks()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getlevelupfanfareduration"></a>
### GetLevelUpFanfareDuration

`GameLib.GetLevelUpFanfareDuration()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getzonecompletiontypes"></a>
### GetZoneCompletionTypes

`GameLib.GetZoneCompletionTypes()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneCompletion](../addons/ZoneCompletion.md) (1).

<a id="fn-getzonecompletion"></a>
### GetZoneCompletion

`GameLib.GetZoneCompletion()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneCompletion](../addons/ZoneCompletion.md) (1).

<a id="fn-getworldcompletionpercent"></a>
### GetWorldCompletionPercent

`GameLib.GetWorldCompletionPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneCompletion](../addons/ZoneCompletion.md) (1).

<a id="fn-getzoneexplorationpercent"></a>
### GetZoneExplorationPercent

`GameLib.GetZoneExplorationPercent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setworldtooltipcontainer"></a>
### SetWorldTooltipContainer

`GameLib.SetWorldTooltipContainer()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ToolTips](../addons/ToolTips.md) (1).

<a id="fn-getworldtooltipcontainer"></a>
### GetWorldTooltipContainer

`GameLib.GetWorldTooltipContainer()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ToolTips](../addons/ToolTips.md) (2).

<a id="fn-markcitydirection"></a>
### MarkCityDirection

`GameLib.MarkCityDirection()`

*Docs flags:* Incomplete

*Client binary trace:* fires [CityDirectionClear](../events/C.md#ev-citydirectionclear).

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-clearcitydirection"></a>
### ClearCityDirection

`GameLib.ClearCityDirection()`

*Docs flags:* Incomplete

*Client binary trace:* fires [CityDirectionClear](../events/C.md#ev-citydirectionclear).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setsharedchallengepreference"></a>
### SetSharedChallengePreference

`GameLib.SetSharedChallengePreference()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientOptions` (0x12B).

*Used by shipped addons:* 3 call sites in 1 addon: [OptionsInterface](../addons/OptionsInterface.md) (3).

<a id="fn-getguildholomarkdistance"></a>
### GetGuildHolomarkDistance

`GameLib.GetGuildHolomarkDistance()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="fn-getversioninfo"></a>
### GetVersionInfo

`GameLib.GetVersionInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getkeybindingbyenum"></a>
### GetKeyBindingByEnum

`GameLib.GetKeyBindingByEnum()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [Dialog](../addons/Dialog.md) (1), [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (1).

<a id="fn-getinputactionnamebyenum"></a>
### GetInputActionNameByEnum

`GameLib.GetInputActionNameByEnum()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (1).

<a id="fn-cheat-makemelevel50"></a>
### Cheat_MakeMeLevel50

`GameLib.Cheat_MakeMeLevel50()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcredits"></a>
### GetCredits

`GameLib.GetCredits()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getemptyinventoryslots"></a>
### GetEmptyInventorySlots

`GameLib.GetEmptyInventorySlots()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Runecrafting](../addons/Runecrafting.md) (1).

<a id="fn-gettotalinventoryslots"></a>
### GetTotalInventorySlots

`GameLib.GetTotalInventorySlots()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [XPBar](../addons/XPBar.md) (1).

<a id="fn-doanyitemsbeginquest"></a>
### DoAnyItemsBeginQuest

`GameLib.DoAnyItemsBeginQuest()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [XPBar](../addons/XPBar.md) (1).

<a id="fn-areanyitemsnew"></a>
### AreAnyItemsNew

`GameLib.AreAnyItemsNew()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpendingremovalwarningremaining"></a>
### GetPendingRemovalWarningRemaining

`GameLib.GetPendingRemovalWarningRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [InstanceSettings](../addons/InstanceSettings.md) (1).

<a id="fn-leavependingremovalinstance"></a>
### LeavePendingRemovalInstance

`GameLib.LeavePendingRemovalInstance()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientLeavePendingRemovalInstance` (0x57C).

*Used by shipped addons:* 1 call site in 1 addon: [InstanceSettings](../addons/InstanceSettings.md) (1).

<a id="fn-getteleportilliumspell"></a>
### GetTeleportIlliumSpell

`GameLib.GetTeleportIlliumSpell()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [RecallFrame](../addons/RecallFrame.md) (3).

<a id="fn-getteleportthaydspell"></a>
### GetTeleportThaydSpell

`GameLib.GetTeleportThaydSpell()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [RecallFrame](../addons/RecallFrame.md) (3).

<a id="fn-getcostumeitem"></a>
### GetCostumeItem

`GameLib.GetCostumeItem()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getinstancesettings"></a>
### GetInstanceSettings

`GameLib.GetInstanceSettings()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="fn-resetsingleinstance"></a>
### ResetSingleInstance

`GameLib.ResetSingleInstance()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientResetSingleInstance` (0x153).

*Used by shipped addons:* 1 call site in 1 addon: [InstanceSettings](../addons/InstanceSettings.md) (1).

<a id="fn-setshortcutmount"></a>
### SetShortcutMount

`GameLib.SetShortcutMount()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ActionBarFrame](../addons/ActionBarFrame.md) (2).

<a id="fn-getshortcutmount"></a>
### GetShortcutMount

`GameLib.GetShortcutMount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setshortcutpotion"></a>
### SetShortcutPotion

`GameLib.SetShortcutPotion()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ActionBarFrame](../addons/ActionBarFrame.md) (1).

<a id="fn-getshortcutpotion"></a>
### GetShortcutPotion

`GameLib.GetShortcutPotion()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpetdismisscommand"></a>
### GetPetDismissCommand

`GameLib.GetPetDismissCommand()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2).

<a id="fn-getlatency"></a>
### GetLatency

`GameLib.GetLatency()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getpingtime"></a>
### GetPingTime

`GameLib.GetPingTime()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getzonemap"></a>
### GetZoneMap

`GameLib.GetZoneMap()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-invokepreorder"></a>
### InvokePreOrder

`GameLib.InvokePreOrder()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getlevelcap"></a>
### GetLevelCap

`GameLib.GetLevelCap()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (4).

<a id="fn-getunlockedlevelcap"></a>
### GetUnlockedLevelCap

`GameLib.GetUnlockedLevelCap()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-prepareinfractionreport"></a>
### PrepareInfractionReport

`GameLib.PrepareInfractionReport()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (1).

<a id="fn-getlasttargetedplayername"></a>
### GetLastTargetedPlayerName

`GameLib.GetLastTargetedPlayerName()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (1).

<a id="fn-currencycap"></a>
### CurrencyCap

`GameLib.CurrencyCap()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-inratedpvpmatch"></a>
### InRatedPvpMatch

`GameLib.InRatedPvpMatch()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbagitem"></a>
### GetBagItem

`GameLib.GetBagItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-equipbagitem"></a>
### EquipBagItem

`GameLib.EquipBagItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-canequipbagitem"></a>
### CanEquipBagItem

`GameLib.CanEquipBagItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-swapbagitems"></a>
### SwapBagItems

`GameLib.SwapBagItems()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientItemMove` (0x182); fires [ItemConfirmSoulboundOnEquip](../events/I.md#ev-itemconfirmsoulboundonequip), [ItemConfirmClearRestockOnEquip](../events/I.md#ev-itemconfirmclearrestockonequip).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-refreshcustomtelegraphcolors"></a>
### RefreshCustomTelegraphColors

`GameLib.RefreshCustomTelegraphColors()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-togglesettlerstructurecallouts"></a>
### ToggleSettlerStructureCallouts

`GameLib.ToggleSettlerStructureCallouts()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [OptionsInterface](../addons/OptionsInterface.md) (2).

<a id="fn-aresettlerstructurecalloutsvisible"></a>
### AreSettlerStructureCalloutsVisible

`GameLib.AreSettlerStructureCalloutsVisible()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [OptionsInterface](../addons/OptionsInterface.md) (2).

<a id="fn-replaylevelup"></a>
### ReplayLevelUp

`GameLib.ReplayLevelUp()`

*Docs flags:* Incomplete

*Client binary trace:* fires [GenericError](../events/G.md#ev-genericerror).

*Used by shipped addons:* 1 call site in 1 addon: [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (1).

<a id="fn-getmountlist"></a>
### GetMountList

`GameLib.GetMountList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getvanitypetlist"></a>
### GetVanityPetList

`GameLib.GetVanityPetList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-summonvanitypet"></a>
### SummonVanityPet

`GameLib.SummonVanityPet()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientSummonVanityPet` (0x82F).

*Used by shipped addons:* 1 call site in 1 addon: [VanityPets](../addons/VanityPets.md) (1).

<a id="fn-getgamemode"></a>
### GetGameMode

`GameLib.GetGameMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [ChatLog](../addons/ChatLog.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1), [ToolTips](../addons/ToolTips.md) (1).

<a id="fn-gethealthygamingstatus"></a>
### GetHealthyGamingStatus

`GameLib.GetHealthyGamingStatus()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdisabledgameplaysystems"></a>
### GetDisabledGameplaySystems

`GameLib.GetDisabledGameplaySystems()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-codeenumsetnavpointfailed"></a>
### CodeEnumSetNavPointFailed

`GameLib.CodeEnumSetNavPointFailed()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplayerdeathstate"></a>
### GetPlayerDeathState

`GameLib.GetPlayerDeathState()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Death](../addons/Death.md) (2).

<a id="fn-getplayerbuffwindowproperties"></a>
### GetPlayerBuffWindowProperties

`GameLib.GetPlayerBuffWindowProperties()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplayerrewardproperties"></a>
### GetPlayerRewardProperties

`GameLib.GetPlayerRewardProperties()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplayerrewardproperty"></a>
### GetPlayerRewardProperty

`GameLib.GetPlayerRewardProperty()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrewardpropertyname"></a>
### GetRewardPropertyName

`GameLib.GetRewardPropertyName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getunknowndyes"></a>
### GetUnknownDyes

`GameLib.GetUnknownDyes()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-istutorialzone"></a>
### IsTutorialZone

`GameLib.IsTutorialZone()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 6 addons: [LevelUpUnlocks](../addons/LevelUpUnlocks.md) (1), [MiniMap](../addons/MiniMap.md) (1), [QuestTracker](../addons/QuestTracker.md) (1), [TaxiMap](../addons/TaxiMap.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-gettutorialanchorinfo"></a>
### GetTutorialAnchorInfo

`GameLib.GetTutorialAnchorInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Tutorial](../addons/Tutorial.md) (1).

<a id="fn-isnavpointset"></a>
### IsNavPointSet

`GameLib.IsNavPointSet()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [MiniMap](../addons/MiniMap.md) (1), [ObjectiveTracker](../addons/ObjectiveTracker.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-cansetnavpoint"></a>
### CanSetNavPoint

`GameLib.CanSetNavPoint()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-setnavpoint"></a>
### SetNavPoint

`GameLib.SetNavPoint()`

*Docs flags:* Incomplete

*Client binary trace:* fires [NavPointSet](../events/N.md#ev-navpointset), [SetNavPointFailed](../events/S.md#ev-setnavpointfailed).

*Used by shipped addons:* 5 call sites in 4 addons: [WelcomeWindow](../addons/WelcomeWindow.md) (2), [ChatLog](../addons/ChatLog.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-clearnavpoint"></a>
### ClearNavPoint

`GameLib.ClearNavPoint()`

*Docs flags:* Incomplete

*Client binary trace:* fires [NavPointCleared](../events/N.md#ev-navpointcleared).

*Used by shipped addons:* 2 call sites in 2 addons: [ObjectiveTracker](../addons/ObjectiveTracker.md) (1), [ZoneMap](../addons/ZoneMap.md) (1).

<a id="fn-getnavpoint"></a>
### GetNavPoint

`GameLib.GetNavPoint()`

*Docs flags:* Incomplete

*Used by shipped addons:* 9 call sites in 5 addons: [ZoneMap](../addons/ZoneMap.md) (3), [MatchMaker](../addons/MatchMaker.md) (2), [ObjectiveTracker](../addons/ObjectiveTracker.md) (2), [MiniMap](../addons/MiniMap.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-getnavpointchatlinkstring"></a>
### GetNavPointChatLinkString

`GameLib.GetNavPointChatLinkString()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-shownavpointhintarrow"></a>
### ShowNavPointHintArrow

`GameLib.ShowNavPointHintArrow()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 4 addons: [ChatLog](../addons/ChatLog.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [ObjectiveTracker](../addons/ObjectiveTracker.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-initiateptrcharactercopy"></a>
### InitiatePTRCharacterCopy

`GameLib.InitiatePTRCharacterCopy()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientPtrCopy` (0x6E8).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setinteracthintarrowobject"></a>
### SetInteractHintArrowObject

`GameLib.SetInteractHintArrowObject()`

*Docs flags:* Incomplete

*Used by shipped addons:* 14 call sites in 7 addons: [ContractTracker](../addons/ContractTracker.md) (4), [QuestTracker](../addons/QuestTracker.md) (4), [PubliceventTracker](../addons/PubliceventTracker.md) (2), [Challenges](../addons/Challenges.md) (1), [ObjectiveTracker](../addons/ObjectiveTracker.md) (1), [PathTracker](../addons/PathTracker.md) (1), [Who](../addons/Who.md) (1).

<a id="fn-getinteracthintarrowobject"></a>
### GetInteractHintArrowObject

`GameLib.GetInteractHintArrowObject()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 5 addons: [ContractTracker](../addons/ContractTracker.md) (2), [QuestTracker](../addons/QuestTracker.md) (2), [Challenges](../addons/Challenges.md) (1), [PathTracker](../addons/PathTracker.md) (1), [PubliceventTracker](../addons/PubliceventTracker.md) (1).

<a id="fn-openstore"></a>
### OpenStore

`GameLib.OpenStore()`

*Docs flags:* Incomplete

*Client binary trace:* fires [OpenStore](../events/O.md#ev-openstore).

*Used by shipped addons:* 3 call sites in 1 addon: [InterfaceMenuList](../addons/InterfaceMenuList.md) (3).

<a id="fn-openfortunes"></a>
### OpenFortunes

`GameLib.OpenFortunes()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientFortuneNotifyStorefront` (0x3D3) (2 calls deep), `ClientFortuneNotifyGame` (0x793) (2 calls deep).

*Used by shipped addons:* 1 call site in 1 addon: [InterfaceMenuList](../addons/InterfaceMenuList.md) (1).

<a id="fn-isprivilegerestricted"></a>
### IsPrivilegeRestricted

`GameLib.IsPrivilegeRestricted()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Mail](../addons/Mail.md) (1).

<a id="fn-gettaxisforworld"></a>
### GetTaxisForWorld

`GameLib.GetTaxisForWorld()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrapidtransportdestinationsforworld"></a>
### GetRapidTransportDestinationsForWorld

`GameLib.GetRapidTransportDestinationsForWorld()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [TaxiMap](../addons/TaxiMap.md) (1).

<a id="fn-getrapidtransportcooldown"></a>
### GetRapidTransportCooldown

`GameLib.GetRapidTransportCooldown()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [TaxiMap](../addons/TaxiMap.md) (3).

<a id="fn-getomnibitsbonusinfo"></a>
### GetOmnibitsBonusInfo

`GameLib.GetOmnibitsBonusInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [XPBar](../addons/XPBar.md) (1).

<a id="fn-hasxpbonus"></a>
### HasXPBonus

`GameLib.HasXPBonus()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [XPBar](../addons/XPBar.md) (1).

<a id="fn-canshowguildholomark"></a>
### CanShowGuildHolomark

`GameLib.CanShowGuildHolomark()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Character](../addons/Character.md) (1).

<a id="fn-confirmpartialunlock"></a>
### ConfirmPartialUnlock

`GameLib.ConfirmPartialUnlock()`

*Docs flags:* Undocumented

*Client binary trace:* fires [ConfirmPartialUnlock](../events/C.md#ev-confirmpartialunlock), [GenericFloater](../events/G.md#ev-genericfloater).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmoneytradelimit"></a>
### GetMoneyTradeLimit

`GameLib.GetMoneyTradeLimit()`

*Docs flags:* Undocumented

*Used by shipped addons:* 5 call sites in 3 addons: [GuildBank](../addons/GuildBank.md) (2), [Mail](../addons/Mail.md) (2), [Trading](../addons/Trading.md) (1).

<a id="fn-getnearestrapidtransportnodeforworldlocation"></a>
### GetNearestRapidTransportNodeForWorldLocation

`GameLib.GetNearestRapidTransportNodeForWorldLocation()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [TaxiMap](../addons/TaxiMap.md) (1).

<a id="fn-getnuminventorybagslots"></a>
### GetNumInventoryBagSlots

`GameLib.GetNumInventoryBagSlots()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplayerbasefaction"></a>
### GetPlayerBaseFaction

`GameLib.GetPlayerBaseFaction()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Integrations](../addons/Integrations.md) (1).

<a id="fn-getplayercharactername"></a>
### GetPlayerCharacterName

`GameLib.GetPlayerCharacterName()`

*Docs flags:* Undocumented

*Used by shipped addons:* 9 call sites in 2 addons: [Housing](../addons/Housing.md) (7), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2).

<a id="fn-getprimelevelachieved"></a>
### GetPrimeLevelAchieved

`GameLib.GetPrimeLevelAchieved()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (3).

<a id="fn-getprimelevelsachieved"></a>
### GetPrimeLevelsAchieved

`GameLib.GetPrimeLevelsAchieved()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrewardrotation"></a>
### GetRewardRotation

`GameLib.GetRewardRotation()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientRewardRotationsRequestUpdate` (0x7CC) (2 calls deep).

*Used by shipped addons:* 3 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (3).

<a id="fn-getrewardrotations"></a>
### GetRewardRotations

`GameLib.GetRewardRotations()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientRewardRotationsRequestUpdate` (0x7CC) (2 calls deep).

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="fn-getunlocksfortype"></a>
### GetUnlocksForType

`GameLib.GetUnlocksForType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getworldheroismmenacelevel"></a>
### GetWorldHeroismMenaceLevel

`GameLib.GetWorldHeroismMenaceLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getworldmaxprimelevel"></a>
### GetWorldMaxPrimeLevel

`GameLib.GetWorldMaxPrimeLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="fn-getworldprimelevel"></a>
### GetWorldPrimeLevel

`GameLib.GetWorldPrimeLevel()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-openaccountinventory"></a>
### OpenAccountInventory

`GameLib.OpenAccountInventory()`

*Docs flags:* Undocumented

*Client binary trace:* fires [AccountInventoryWindowShow](../events/A.md#ev-accountinventorywindowshow), [OpenStore](../events/O.md#ev-openstore).

*Used by shipped addons:* 1 call site in 1 addon: [AccountInventory](../addons/AccountInventory.md) (1).

<a id="fn-requestrewardupdate"></a>
### RequestRewardUpdate

`GameLib.RequestRewardUpdate()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientRewardRotationsRequestUpdate` (0x7CC).

*Used by shipped addons:* 2 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (2).

<a id="fn-salvagekeycount"></a>
### SalvageKeyCount

`GameLib.SalvageKeyCount()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [Inventory](../addons/Inventory.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for GameLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`CanShowGuildHolomark`](#fn-canshowguildholomark), [`ConfirmPartialUnlock`](#fn-confirmpartialunlock), [`GetMoneyTradeLimit`](#fn-getmoneytradelimit), [`GetNearestRapidTransportNodeForWorldLocation`](#fn-getnearestrapidtransportnodeforworldlocation), [`GetNumInventoryBagSlots`](#fn-getnuminventorybagslots), [`GetPlayerBaseFaction`](#fn-getplayerbasefaction), [`GetPlayerCharacterName`](#fn-getplayercharactername), [`GetPrimeLevelAchieved`](#fn-getprimelevelachieved), [`GetPrimeLevelsAchieved`](#fn-getprimelevelsachieved), [`GetRewardRotation`](#fn-getrewardrotation), [`GetRewardRotations`](#fn-getrewardrotations), [`GetUnlocksForType`](#fn-getunlocksfortype), [`GetWorldHeroismMenaceLevel`](#fn-getworldheroismmenacelevel), [`GetWorldMaxPrimeLevel`](#fn-getworldmaxprimelevel), [`GetWorldPrimeLevel`](#fn-getworldprimelevel), [`OpenAccountInventory`](#fn-openaccountinventory), [`RequestRewardUpdate`](#fn-requestrewardupdate), [`SalvageKeyCount`](#fn-salvagekeycount)

## Enumerations

- **GameLib.CodeEnumInputDevice**: `None`, `Keyboard`, `Mouse`
- **GameLib.CodeEnumInputEventType**: `Raw`, `Click`, `Hold`, `DoubleClick`, `DoubleHold`, `Rapid`
- **GameLib.CodeEnumInputMouse**: `Left`, `Right`, `Middle`, `X1`, `X2`, `WheelUp`, `WheelDown`
- **GameLib.CodeEnumInputModifier**: `Shift`, `Control`, `Alt`
- **GameLib.CodeEnumInputSets**: `Default1`, `Default2`, `Default3`, `Account`, `Character`, `Count`
- **GameLib.CodeEnumDamageType**: `Heal`, `Fall`, `Suffocate`, `Physical`, `Tech`, `Magic`, `HealShields`
- **GameLib.CodeEnumMissType**: `Dodge`
- **GameLib.CodeEnumAddonSaveLevel**: `General`, `Account`, `Realm`, `Character`
- **GameLib.CodeEnumStoryPanel**: `Default`, `Low`, `Center`, `FullScreen`, `Whiteout`, `Urgent`, `FullScreenBlackNoFlash`, `Informational`
- **GameLib.CodeEnumStoryPanelStyle**: `Default`, `Paper`, `Electronic`, `Eldan`, `Arcane`, `Natural`, `Exile`, `Dominion`
- **GameLib.CodeEnumTutorialAnchor**: `Codex`, `Inventory`, `None`, `Abilities`, `Character`, `Mail`, `GalacticArchive`, `Social`, `GroupFinder`, `Challenge`, `Datachron`, `AbilityBar`, `MiniMap`, `QuestTracker`, `HUDAlert`, `PressAndHold`, `RapidTapping`, `PrecisionTapping`, `Memory`, `Keypad`, `Metronome`, `ShieldBar`, `InnateAbility`, `DashMeter`, `SprintMeter`, `HealthBar`, `BuffFrame`, `ClassResource`, `QuestCommunicatorReceived`, `DatachronBody`, `Recall`, `InterruptArmor`, `Contracts`, `CraftingApSp`, `InterfaceMenuListCharacter`, `EquippedBags`, `TradeskillInventory`, `SalvageIcon`, `NPCInteraction`, `QuestIntroduction`, `QuestAccept`, `InterfaceMenuListInventory`, `InventoryItem`, `LASBuilderButton`, `LASSaveActionSetButton`, `LASAmpTabButton`, `LASAbilityTypeTab`, `LASAbilityTier`, `AbandonCraft`, `CraftingSlotColor`, `CraftingSlotCharge`, `CraftingPowerCore`, `CraftingFailChance`, `FloatingActionBar`, `FloatingActionBarBase`, `FloatingActionBarHorz`, `FloatingActionBarVert`, `PathAbility`
- **GameLib.CodeEnumClass**: `Warrior`, `Engineer`, `Esper`, `Medic`, `Stalker`, `Spellslinger`
- **GameLib.CodeEnumRecallCommand**: `BindPoint`, `House`, `Warplot`, `Illium`, `Thayd`
- **GameLib.CodeEnumPetStance**: `Assist`, `Stay`, `Passive`, `Defensive`, `Aggressive`
- **GameLib.CodeEnumUserText**: `CharacterName`, `ScientistScanbotName`, `GuildName`, `GuildRankName`, `GuildBankTabName`, `HousingResidenceName`, `Chat`, `MailSubject`, `MailBody`, `ChatCustomChannelName`, `FriendshipNote`, `ReadyCheck`, `ChatCustomChannelPassword`, `GuildMessageOfTheDay`, `GuildMemberNote`, `GuildRercuitDescription`, `GuildInfoMessage`, `FriendshipAccountName`, `FriendshipAccountPrivateNote`, `FriendshipAccountPublicNote`, `FriendshipAccountEmail`, `FriendshipInviteNote`, `PlayerTicketText`, `GuildRecruitDescription`, `PlayerTicketSubject`
- **GameLib.CodeEnumExitEvent**: `None`, `Camp`, `Quit`
- **GameLib.CodeEnumTutorial**: `Codex`, `CharacterPanel`, `AbilityWindow`, `Crafting_UI_Tutorial`, `Special_Ability_Chips`, `Tradeskill_Codex_Tutorial`, `Crafting_Components_Tutorial`, `Crafting_Station_Tutorial`, `Basic_Salvaging_Tutorial`, `QuestCommunicatorGiven`, `QuestAccepted`, `QuestAchieved`, `QuestBotched`, `QuestCommunicatorReceived`, `ChallengeUnlocked`, `ChallengeCompleted`, `ChallengeRewardPanel`, `AchievementCompleted`, `Telegraphs`, `NewBindpoint`, `Path_MissionComplete`, `Path_EpisodeComplete`, `Soldier_MissionUnlock`, `Soldier_TowerDefense`, `Soldier_Assassinate`, `Soldier_SWAT`, `Soldier_Demolition`, `Soldier_Rescue`, `Explorer_MissionUnlock`, `Explorer_Vista`, `Explorer_ClaimTerritory`, `Explorer_Door`, `Explorer_ScavengerHunt`, `Explorer_PowerMap`, `Scientist_FieldStudy`, `Settler_MissionUnlock`, `Settler_Infrastructure`, `Settler_DepotActivate`, `Death`, `Hazards`, `PublicEventStart`, `GalacticArchive_NewEntry`, `Soldier_StopTheThieves`, `Soldier_WhackAMole`, `Farmer_Powershrooms`, `General_Quest_SpellShortcut`, `CoordinateCrafting`, `CombatBuff`, `General_Social`, `QuestCommunicatorMissed`, `MailMenu`, `CSI_PressAndHold`, `CSI_RapidTapping`, `CSI_PrecisionTapping`, `CSI_Memory`, `CSI_KeyPad`, `CSI_Metronome`, `QuestCommunicatorDeclined`, `General_Lore`, `GroupFinderMenu`, `Renown`, `AMPs`, `Reputation`, `Housing_Landscape`, `Housing_House`, `Housing_Crate`, `Housing_Vendor`, `Housing_Room`, `General_CREDD`, `General_AccountServices`, `Contracts`, `Path_AbilityUnlock`, `LootDropped`, `AMPTab`, `InventoryBag`, `TradeskillsInventory`, `Discoveries`, `QuestGivingItem`, `QuestIntroduction`, `QuestCanAccept`, `AMPSave`, `LASSave`, `LASBuilder`, `CharacterWindow`, `MultipleQuests`, `CraftingPowerCore`, `CraftingSlotColor`, `CraftingSlotCharge`, `CraftingApSp`, `CraftingFailChance`, `AbandonCraft`, `Daze`
- **GameLib.CodeEnumGenericError**: `Ok`, `Params`, `PlayerBusy`, `UnknownTargetUnit`, `TargetFaction`, `DbFailure`, `Item_BadId`, `Vendor_StackSize`, `Vendor_SoldOut`, `Vendor_UnknownItem`, `Vendor_FailedPreReq`, `Vendor_NotAVendor`, `Vendor_TooFar`, `Vendor_BadItemRec`, `Vendor_NotEnoughToFillQuantity`, `Vendor_NotEnoughCash`, `Vendor_UniqueConstraint`, `Vendor_ItemLocked`, `Vendor_IWontBuyThat`, `Vendor_NoQuantity`, `Vendor_BagIsNotEmpty`, `Item_OverFlowChestCreated`, `Item_InventoryFull`, `Item_UnknownItem`, `Item_QuestViolation`, `Item_Unique`, `Item_NotValidforSlot`, `Item_Locked`, `Item_AlreadyEquipped`, `Item_NotEquipped`, `Item_BagMustBeEmpty`, `Item_CannotFindBag`, `Item_BagToSmall`, `Item_CantPutBagInItself`, `Item_WrongRace`, `Item_WrongClass`, `Item_FailedProficiency`, `Item_LevelToLow`, `Embark_PlayerAlreadyinSeat`, `Embark_PlayerUnableToEmbark`, `Embark_InvalidVehicleUnit`, `Embark_NoSplineForTaxi`, `Embark_VehicleIsBroken`, `Embark_InvalidSeat`, `Embark_SeatTaken`, `Embark_SeatEmpty`, `Embark_NotInRange`, `Embark_CannotDoWhileOnTaxi`, `Mail_CannotFindPlayer`, `Mail_FailedToCreate`, `Vendor_CuratorOnlyBuysRelics`, `Vendor_CannotBuyRelics`, `Player_CantDoWhileDead`, `Vendor_NoBuyer`, `Vendor_NoVendor`, `Vendor_Buyer_NoActionCC`, `Vendor_Vendor_NoActionCC`, `Vendor_Vendor_Disposition`, `Player_CannotWhileInCombat`, `Mail_Busy`, `Mail_MailBoxOutOfRange`, `Mail_NoAttachment`, `Mail_InsufficientFunds`, `Mail_InvalidInventorySlot`, `Mail_UniqueExists`, `Mail_CannotDelete`, `Mail_DoesNotExist`, `Item_CannotBeSalvaged`, `Conversion_BadConversionRec`, `Conversion_CannotRemoveSource`, `Conversion_CannotAddTarget`, `Faction_NotEnoughRep`, `Item_NoItems`, `Craft_TierTooLow`, `Craft_MissingMaterials`, `Craft_IncompleteCircuit`, `Craft_SocketNotModdable`, `Craft_DuplicateChip`, `DisEmbark_PlayerNotInWorld`, `Item_NeedsRepair`, `Craft_TooManyAdditives`, `Item_SlotDisabled`, `Matching_NoRoleSelected`, `Instance_NotFound`, `Mail_CannotTransferItem`, `Mail_InvalidText`, `Mail_CanNotHaveCoDAndGift`, `Reserved02`, `Reserved03`, `Reserved04`, `Auction_NotReady`, `Auction_CannotFillOrder`, `Auction_TooManyOrders`, `Auction_OrderTooBig`, `Auction_NotFound`, `Auction_BidTooLow`, `Auction_OwnItem`, `Auction_BidTooHigh`, `Auction_AlreadyHasBid`, `Mail_InvalidDeliverySpeed`, `Housing_InvalidDecorPlacement`, `Instance_LimitExceeded`, `Craft_UnknownSchematic`, `Craft_MicrochipInvalidSocket`, `Craft_MicrochipInvalidSlot`, `Craft_FailChanceTooHigh`, `Instance_EncounterInProgress`, `Instance_Full`, `Housing_CrateFull`, `TargetBusy`, `Mail_CannotReturn`, `Mail_CannotMailSelf`, `Faction_AtMax`, `Housing_MaxDecor`, `Auction_ItemAuctionDisabled`, `Auction_CommodityDisabled`, `Mail_CannotMailTrialAccount`, `MissingEntitlement`, `Instance_TransferPending`, `Instance_InvalidDestination`, `Instance_NotInGroup`, `Instance_DifferentSavedInstance`, `Instance_InstanceInUse`, `Item_WrongFaction`, `Instance_WrongLevel`, `Mail_Squelched`, `LootForge_QualityMismatch`, `LootForge_InvalidItem`, `LootForge_CountMismatch`, `LootForge_Invalid`, `RewardTrack_CannotClaim`, `RewardTrack_InvalidRewardChoice`, `RewardTrack_InvalidTrackChoice`, `RewardTrack_TrackNotActive`, `RewardTrack_TrackAlreadyActive`, `Item_EquipPrereqFailed`, `Instance_PenaltyMap`, `Item_CannotBeDeleted`, `UNUSED81`, `UNUSED113`, `Auction_TooManyBids`, `AccountItem_MaxEntitlementCount`, `Item_BadParams`, `Item_BadStaticData`, `Craft_TooFar`, `Craft_InvalidTier`, `Craft_BadId`, `Craft_BadParams`, `Craft_InvalidPowerCore`, `RewardTrack_Locked`, `MTXChest_AlreadyOpened`
- **GameLib.CodeEnumCombatResult**: `Avoid`, `Critical`, `Hit`, `NeedsTelegraphEvaluation`, `OutsideTelegraph`, `OutsideTelegraphInvalid`, `InsideTelegraph`, `NeedsHitResultCalc`
- **GameLib.CodeEnumVital**: `Invalid`, `Health`, `Breath`, `ShieldCapacity`, `KineticCell`, `Resource0`, `Resource1`, `Resource2`, `Resource3`, `Resource4`, `Resource5`, `Resource6`, `StalkerA`, `StalkerB`, `StalkerC`, `Mana`, `Resource7`, `MedicCore`, `SpellSurge`, `InterruptArmor`, `Absorption`, `PublicResource0`, `PublicResource1`, `PublicResource2`, `Volatility`, `Resource8`, `Resource9`, `Resource10`, `Focus`
- **GameLib.CodeEnumTutorialCategory**: `General`, `Beginner`, `Combat`, `PVP`, `Housing`, `Challenges`, `PublicEvents`, `Adventures`, `Path_Soldier`, `Path_Settler`, `Path_Scientist`, `Path_Explorer`, `Class_Warrior`, `Class_Esper`, `Class_Spellslinger`, `Class_Stalker`, `Class_Medic`, `Class_Engineer`, `Class_Charmer`, `Tradeskill_Outfitter`, `Tradeskill_Tailor`, `Tradeskill_Architect`, `Tradeskill_Miner`, `Tradeskill_Augmentor`, `Tradeskill_Survivalist`, `Tradeskill_Farmer`, `Tradeskill_Weaponsmith`, `Tradeskill_Armorer`, `UNUSED12`, `UNUSED13`, `UNUSED14`, `UNUSED15`, `UNUSED16`, `UNUSED17`, `UNUSED18`, `UNUSED19`, `UNUSED20`, `UNUSED21`, `UNUSED22`, `UNUSED23`, `UNUSED24`, `UNUSED25`, `UNUSED26`, `UNUSED27`, `Tradeskills`, `Zones`, `Classes`
- **GameLib.CodeEnumInputModifierScancode**: `LeftShift`, `LeftCtrl`, `LeftAlt`, `RightShift`, `RightCtrl`, `RightAlt`
- **GameLib.CodeEnumDuelState**: `None`, `Pending`, `WaitingToAccept`, `Dueling`
- **GameLib.CodeEnumRace**: `Human`, `Granok`, `Aurin`, `Draken`, `Mechari`, `Mordesh`, `Chua`
- **GameLib.CodeEnumZonePvpRules**: `None`, `ExileStronghold`, `DominionStronghold`, `Sanctuary`, `Pvp`, `ExilePVPStronghold`, `DominionPVPStronghold`
- **GameLib.CodeEnumEquippedItems**: `Chest`, `Legs`, `Head`, `Shoulder`, `Feet`, `Hands`, `WeaponTool`, `WeaponAttachment`, `System`, `Augment`, `Implant`, `Gadget`, `Shields`, `WeaponPrimary`, `Bag0`, `Bag1`, `Bag2`, `Bag3`, `BankBag0`, `BankBag1`, `BankBag2`, `BankBag3`, `BankBag4`, `DEPRECATED3`, `DEPRECATED2`, `DEPRECATED1`, `BankBag5`, `BankBag6`, `BankBag7`, `BankBag8`, `BankBag9`
- **GameLib.CodeEnumZoneCompletionType**: `EpisodeQuest`, `TaskQuest`, `Challenge`, `TaxiNode`, `Datacube`, `Tale`, `Journal`
- **GameLib.CityDirectionType**: `Mailbox`, `Bank`, `AuctionHouse`, `CommodityMarket`, `AbilityVendor`, `Tradeskill`, `General`, `HousingNpc`, `Transport`, `Fortune`
- **GameLib.CodeEnumConfirmButtonType** — The different types of Action Confirm Buttons available: `SendMail`, `CommitTrade`, `DeleteItem`, `SalvageItem`, `EquipItem`, `CraftingAbandon`, `MarketplaceAuctionSellSubmit`, `MarketplaceAuctionBuySubmit`, `MarketplaceCommoditiesSubmit`, `AccountClaimItem`, `AccountTakeItem`, `AccountGiftItem`, `AccountGiftItemReturn`, `CREDDExchangeSubmit`, `AccountCreddRedeem`, `CopyToClipboard`, `MatchingGameRespondToPending`, `ReportPlayer`, `GenericMapNodeChoose`, `SubmitSupportTicket`, `LootItem`, `RuneSlotReroll`, `EldanForge`, `UnlockCostumeItem`, `ForgetCostumeItem`, `SaveCostumeChanges`, `RuneSlotClear`, `RuneSlotAdd`, `CommitCustomizationChanges`, `WakeHereService`, `CastSpellService`, `RapidTransport`, `SaveKeyBinding`
- **GameLib.CodeEnumMapOverlayType**: `Unit`, `Object`, `PathObjective`, `QuestObjective`
- **GameLib.CodeEnumInputAction**: `Nothing`, `Options`, `CharacterPanel`, `Inventory`, `QuestLog`, `Communicator`, `Escape`, `Shift`, `Control`, `Select`, `MouseInteract`, `Interact`, `HostileInteract`, `TargetSelf`, `TargetParty1`, `TargetParty2`, `TargetParty3`, `TargetParty4`, `TargetNextEnemy`, `TargetPreviousEnemy`, `TargetNextFriend`, `TargetPreviousFriend`, `AssistTarget`, `MoveForward`, `MoveBackward`, `StrafeLeft`, `StrafeRight`, `TurnLeft`, `TurnRight`, `PitchUp`, `PitchDown`, `MouseTurn`, `SprintModifier`, `VacuumLoot`, `PathAction`, `Jump`, `Dismount`, `ToggleSit`, `ToggleWalk`, `ToggleAutoRun`, `CameraUp`, `CameraDown`, `CameraLeft`, `CameraRight`, `CameraIn`, `CameraOut`, `MouseLook`, `CastObjectiveAbility`, `LimitedActionSet1`, `LimitedActionSet2`, `LimitedActionSet3`, `LimitedActionSet4`, `LimitedActionSet5`, `LimitedActionSet6`, `LimitedActionSet7`, `LimitedActionSet8`, `CastGadgetAbility`, `CastPathAbility`, `ActionBar0_Unused1`, `ActionBar0_Unused2`, `ActionBar1_Slot1`, `ActionBar1_Slot2`, `ActionBar1_Slot3`, `ActionBar1_Slot4`, `ActionBar1_Slot5`, `ActionBar1_Slot6`, `ActionBar1_Slot7`, `ActionBar1_Slot8`, `ActionBar1_Slot9`, `ActionBar1_Slot10`, `ActionBar1_Slot11`, `ActionBar1_Slot12`, `ActionBar2_Slot1`, `ActionBar2_Slot2`, `ActionBar2_Slot3`, `ActionBar2_Slot4`, `ActionBar2_Slot5`, `ActionBar2_Slot6`, `ActionBar2_Slot7`, `ActionBar2_Slot8`, `ActionBar2_Slot9`, `ActionBar2_Slot10`, `ActionBar2_Slot11`, `ActionBar2_Slot12`, `ActionBar3_Slot1`, `ActionBar3_Slot2`, `ActionBar3_Slot3`, `ActionBar3_Slot4`, `ActionBar3_Slot5`, `ActionBar3_Slot6`, `ActionBar3_Slot7`, `ActionBar3_Slot8`, `ActionBar3_Slot9`, `ActionBar3_Slot10`, `ActionBar3_Slot11`, `ActionBar3_Slot12`, `Unused1`, `Unused2`, `Unused3`, `Unused4`, `Unused5`, `Unused6`, `SetStance1`, `SetStance2`, `SetStance3`, `Unused7`, `Unused20`, `Unused11`, `ToggleInterface`, `ToggleFramerate`, `Unused21`, `Unused23`, `Unused22`, `WorldMap`, `LimitedActionSetBuilder`, `Unused8`, `Unused9`, `ExplicitMouseLook`, `ToggleWeapons`, `LeftMouseHold`, `RightMouseHold`, `CenterMouseHold`, `CastInnateAbility`, `MarkingMenuLeftClick`, `MarkingMenuLeftHold`, `MarkingMenuRightClick`, `MarkingMenuRightHold`, `HUDShowQuests`, `ToggleCameraAngle`, `ToggleScannerBot`, `Codex`, `PathAction2`, `FloatingActionBar_Slot1`, `FloatingActionBar_Slot2`, `FloatingActionBar_Slot3`, `FloatingActionBar_Slot4`, `FloatingActionBar_Slot5`, `FloatingActionBar_Slot6`, `ScaleRampedMotion`, `ScaleRampedRotation`, `BrakeRampedMotion`, `BrakeRampedRotation`, `MoveDown`, `GroupFinder`, `CastMiscSpell`, `SetTargetMark1`, `SetTargetMark2`, `SetTargetMark3`, `SetTargetMark4`, `SetTargetMark5`, `SetTargetMark6`, `SetTargetMark7`, `SetTargetMark8`, `DashForward`, `DashBackward`, `DashLeft`, `DashRight`, `Unused12`, `Unused13`, `ChatReply`, `ChatReWhisper`, `Unused14`, `Unused15`, `Unused16`, `Unused17`, `Unused18`, `Unused19`, `TargetNearestEnemy`, `TargetNearestFriend`, `Achievements`, `AuctionListings`, `Challenges`, `Unused10`, `FriendsList`, `Lore`, `Mail`, `Path`, `Reputation`, `Social`, `Tradeskills`, `DirectionalDash`, `PrimaryPetActionBar_Slot1`, `PrimaryPetActionBar_Slot2`, `PrimaryPetActionBar_Slot3`, `PrimaryPetActionBar_Slot4`, `PrimaryPetActionBar_Slot5`, `PrimaryPetActionBar_Slot6`, `GhostModeMap`, `Mount`, `UsePotion`, `Guild`, `StunBreakoutUp`, `StunBreakoutDown`, `StunBreakoutLeft`, `StunBreakoutRight`, `ExplicitMouseLookHold`, `Store`, `AccountInventory`, `CreddExchange`, `Collectibles`, `Contracts`, `HoloWardrobe`, `LevelUpUnlocks`, `Who`, `NonCombatAbilities`, `Macros`
- **GameLib.CodeEnumUserTextFilterClass**: `Strict`, `Standard`, `Low`
- **GameLib.CodeEnumItemSlots**: `Chest`, `Legs`, `Head`, `Shoulder`, `Feet`, `Hands`, `Tool`, `Weapon`, `Shields`, `Gadget`, `Attachment`, `System`, `Augment`, `Implant`
- **GameLib.GuildHolomark**: `Left`, `Right`, `Back`
- **GameLib.DuelStateDuelState**: `None`, `WaitingToAccept`, `Pending`, `Dueling`
- **GameLib.MapZone**: `PublicEventIslandStage2`, `LevianBay`, `Thayd`, `Ellevar`, `halonring`, `Grimvault`, `Galeras`, `LevianBayStarComm1`, `EasternGrimvault`, `HalonRingIsland2`, `Malgrave`, `LevianBayStarComm3`, `WesternGrimvault`, `NorthernGrimvault`, `EverstarGrove`, `EternityIslands`, `Celestion`, `CrimsonIsle`, `Auroria`, `Illium`, `NorthernWilds`, `Wilderrun`, `LevianBayStarComm2`, `HalonRingIsland3`, `Whitevale`, `Algoroc`, `Deradune`, `TheDefileScreamingSword`, `HalonRingBCChamberofNurielDom`, `HalonRingBCChamberoftheEntityDom`, `BlighthavenChamberEarth`, `NorthernWildsExoLab729`, `HalonRingBCChamberofMadocExile`, `BlighthavenQueensDen`, `HalonRingBCCrystalCavernsExile`, `TheDefileResonanceTowerControlRoomDominion`, `TheDefileResonanceTowerControlRoomExile`, `HalonRingBCCrystalCavernsDominion`, `BlighthavenDecrepitExoLab`, `HalonRingBCDoomfarer`, `SouthernGrimvaultCreepingCaverns`, `HalonRingBCTerminiteMound`, `BlighthavenTransfusionChamber`, `BlighthavenChamberAir`, `BlighthavenRecontaminationRoom`, `HalonRingBCChamberofAradelExile`, `BlighthavenEmpyrealCaverns`, `HalonRingBCCaptainKrull`, `HalonRingBloodCrater`, `HalonRingBCChamberofAradelDom`, `SouthernGrimvaultEtherealCavity`, `HalonRingBCChamberofEnochDom`, `HalonRingBCChamberofEnochExile`, `TheDefileEmperorsDaughter`, `HalonRingBCRoughrockUnderground`, `HalonRingBCChamberofEshiaDom`, `BlighthavenDecontaminationRoom`, `TheDefileStrainMaw`, `SouthernGrimvaultStrainTunnels`, `SouthernGrimvaultEtherealHollow`, `BlighthavenGenesisChamber`, `BlighthavenChamberLife`, `HalonRingBCChamberoftheEntityExile`, `HalongRingBCCraterofCarnage`, `BlighthavenChamberWater`, `BlighthavenChamberLogic`, `BlighthavenChamberFire`, `HalonRingBCChamberofMadocDom`, `BlighthavenNurseryObservationRoom`, `HalonRingBCBlightmuckAbscess`, `BlighthavenNurseryChecpoint`, `BlighthavenMindoftheGlobellum`, `HalonRingBCChamberofEshiaExile`, `BlighthavenEtherealCaverns`, `BlighthavenAbandonedExoLab`, `HalonRingBCGoldenhandsReach`, `HalonRingBCChamberofNurielExile`, `HalonRingBCGrimvoidDreadvault`, `TheDefileBlackFocusEvacuationHub`, `HalonRingBCChamberofYuriaExile`, `NorthernWildsColdburrowCavern`, `HalonRingBCChamberofYuriaDom`
- **GameLib.CodeEnumWhoResult**: `OK`, `Partial`, `UnderCooldown`
- **GameLib.CodeEnumGameCommandType**: `GadgetAbility`, `DefaultAttack`, `ClassInnateAbility`, `ActivateTarget`, `FollowTarget`, `Sprint`, `ToggleWalk`, `Dismount`, `Vacuum`, `PathAction`, `ToggleScannerBot`, `DashForward`, `DashBackward`, `DashLeft`, `DashRight`, `PathAction2`, `Interact`, `GoToBind`, `GoToHouse`, `EscapeHouse`, `GoToWarplot`, `WarplotBossTokenUI`, `SummonMount`, `UsePotion`, `GoToIllium`, `GoToThayd`, `HousingLandscape`, `HousingRemodel`, `HousingCrate`, `HousingVendor`, `HousingList`, `HousingEditMode`
- **GameLib.SharedChallengePreference**: `AutoAccept`, `Prompt`, `AutoReject`
- **GameLib.LevelUpUnlockType**: `Dungeon_New`, `Raid_40`, `Adventure_New`, `Content_Capital`, `Content_Feature`, `Class_LAS_Slot`, `General_Expanded_Feature`, `Class_Feature`, `Class_Attribute`, `Path_ScanBot`, `Path_Spell`, `Path_Title`, `Gear_Slot`, `Path_Quest`, `Social_Feature`, `Class_Improvement`, `Raid_20`, `Path_Item`, `Class_Tier`, `Class_Ability`, `PvP_Battleground`, `General_Feature`, `Content_Zone`, `PvP_Feature`, `Shiphand_New`
- **GameLib.LevelUpUnlockSystem**: `Path`, `Level`
- **GameLib.LevelUpUnlock**: `Builder_NewTierPoint`, `Builder_LASSlot2`, `Character_GearSlot_Shield`, `WorldMapNewZone_Deradune`, `WorldMapAdventure_Astrovoid`, `Character_GearSlot_Implants`, `GroupFinder_Dungeons`, `Character_CostumeSlot6`, `Builder_AMPPoint`, `Customization_Mount`, `WorldMapNewZone_Ellevar`, `Inventory_Salvage`, `Character_GearSlot_Gloves`, `GroupFinder_Warplots`, `WorldMapNewZone_Malgrave`, `Builder_LASSlot8`, `Builder_LASSlot7`, `Builder_LASSlot4`, `Builder_AbilityTier2`, `WorldMapDungeon_Stormtalon`, `WorldMapAdventure_Galeras`, `Character_GearSlot_Shoulders`, `WorldMapDungeon_KelVoreth`, `GroupFinder_Arenas`, `Character_GearSlot_Gadgets`, `Customization_Scanbot`, `WorldMapNewZone_Grimvault`, `Character_CostumeSlot2`, `WorldMapNewZone_Wilderrun`, `Character_CostumeSlot4`, `WorldMapAdventure_Whitevale`, `Character_GearSlot_Helm`, `WorldMapNewZone_Farside`, `WorldMapNewZone_Algoroc`, `Builder_LASSlot6`, `WorldMapNewZone_NorthernWilds`, `Builder_AbilityTier8`, `WorldMapNewZone_EverstarGrove`, `WorldMapNewZone_Whitevale`, `Character_GearSlot_WeaponAttachment`, `GroupFinder_General`, `WorldMapDungeon_Skullcano`, `WorldMapNewZone_CrimsonIsle`, `WorldMapCapital_Illium`, `Builder_LASSlot5`, `Builder_AbilityTier5`, `Character_GearSlot_SupportSystem`, `WorldMapAdventure_Hycrest`, `Character_CostumeSlot3`, `WorldMapNewZone_LevianBay`, `Builder_AbilityTier6`, `WorldMapNewZone_Celestion`, `WorldMapNewZone_Auroria`, `WorldMapAdventure_NorthernWilds`, `Builder_AbilityTier4`, `WorldMapNewZone_Galeras`, `Builder_AbilityTier3`, `Character_CostumeSystem`, `WorldMapCapital_Thayd`, `Builder_LASSlot3`, `WorldMapAdventure_Malgrave`, `Builder_AMPSystem`, `Character_CostumeSlot5`, `Builder_TierPointSystem`, `Builder_AbilityTier7`, `WorldMapDungeon_SwordMaiden`, `GroupFinder_Adventures`, `Character_GearSlot_RaidKey`, `Tradeskills`, `Runecrafting`, `WorldMapDungeon_UltimateProtogames`, `WorldMapDungeon_ProtogamesAcademyExile`, `WorldMapDungeon_ProtogamesAcademyDominion`, `GroupFinder_Expeditions`, `Expedition_FragmentZero`, `Expedition_OutpostM13`, `Expedition_Infestation`, `Expedition_RageLogic`, `Expedition_SpaceMadness`, `Expedition_DeepSpaceExploration`, `Expedition_Gauntlet`, `Contracts`, `ActionSetBuilder`, `HoloWardrobe`, `Inventory`, `LevelUpUnlocks`
- **GameLib.SupportStuckAction**: `RecallBind`, `RecallDeath`, `RecallHouse`
- **GameLib.CodeEnumInputKeyLookupGroup**: `Main`, `StunBreakoutGameplay`, `Count`, `First`, `Last`
- **GameLib.CodeEnumEquipItemResult**: `Ok`, `Cooldown`, `Invalid`, `LevelTooLow`, `WrongClass`, `WrongRace`
- **GameLib.TelegraphColorSet**: `Default`, `Deuteranopia`, `Protanopia`, `Tritanopia`, `Custom1`, `Custom2`
- **GameLib.CodeEnumGameMode**: `West`, `China`
- **GameLib.CharacterRecustomizationResultCharacterRecustomizationResult**: `Success`, `UnknownError`, `NoChanges`, `InsufficientFunds`, `OutOfRange`
- **GameLib.RezType**: `WakeHere`, `Holocrypt`, `ExitInstance`, `SpellCasterLocation`, `WakeHereServiceToken`
- **GameLib.CodeEnumTutorialAnchorOrientation**: `North`, `Northeast`, `East`, `Southeast`, `South`, `Southwest`, `West`, `Northwest`
- **GameLib.DisabledGameplaySystem**: `Mail`, `Store`, `Omnibits`
- **GameLib.HealthyGamingStatus**: `Normal`, `Fatigue`, `Unhealthy`
- **GameLib.RewardProperty**: `XP`, `CurrencyType`, `RewardTrackId`, `RewardTrackType`, `OmniBits`, `Reputation`, `OmnibitDropChance`
- **GameLib.RewardModifierOwner**: `None`, `Spell`, `System`, `PublicEvent`, `HybridTier`, `Entitlement`
- **GameLib.CodeEnumHintType**: `None`, `PathMission`, `Quest`, `PublicEvent`, `PublicEventObjective`, `Unit`, `Challenge`, `NavPoint`
- **GameLib.CodeEnumMoveSpeed**: `Walk`, `Run`, `Sprint`
- **GameLib.CodeEnumAccountPrivilegeRestriction**: `Chat`, `Invite`, `PvpMatch`, `Trade`
- **GameLib.CodeEnumSetNavPointFailed**: `Unknown`, `InMicro`
- **GameLib.ChannelUpdateLootType**: `Item`, `Currency`, `ItemDestroy`
- **GameLib.ChannelUpdateCraftingType**: `Item`
- **GameLib.ChannelUpdateProgressType**: `RewardPoints`, `Experience`, `RestExperience`, `ElderPoints`, `RestElderPoints`, `SignatureExperience`, `SignatureElderPoints`

## Constants

`str.c_str(`, `ElderPointsPerGem`, `ElderPointsDailyMax`, `ElderGemsMax`, `knMaxBankBagSlots`
