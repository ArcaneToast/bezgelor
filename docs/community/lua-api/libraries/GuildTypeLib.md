# GuildTypeLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 3 | 89 | 0 | 0 | 2 | 2 |

## Functions

[is](#fn-is) · [GetMyPvpRatings](#fn-getmypvpratings) · [SetRankBankRepairLimitToAll](#fn-setrankbankrepairlimittoall)

## Methods

[GetType](#m-gettype) · [GetName](#m-getname) · [Modify](#m-modify) · [Kick](#m-kick) · [Invite](#m-invite) · [Leave](#m-leave) · [Promote](#m-promote) · [PromoteMaster](#m-promotemaster) · [Demote](#m-demote) · [AddRank](#m-addrank) · [ModifyRank](#m-modifyrank) · [RenameRank](#m-renamerank) · [RemoveRank](#m-removerank) · [Vote](#m-vote) · [Nominate](#m-nominate) · [Disband](#m-disband) · [GetRanks](#m-getranks) · [GetFlags](#m-getflags) · [SetFlags](#m-setflags) · [GetChannel](#m-getchannel) · [RequestMembers](#m-requestmembers) · [GetMyRank](#m-getmyrank) · [SetAsNameplate](#m-setasnameplate) · [IsNameplate](#m-isnameplate) · [GetMemberCount](#m-getmembercount) · [GetOnlineMemberCount](#m-getonlinemembercount) · [GetStandard](#m-getstandard) · [SetStandard](#m-setstandard) · [GetInfluence](#m-getinfluence) · [GetBonusInfluenceRemaining](#m-getbonusinfluenceremaining) · [BeginBankItemTransfer](#m-beginbankitemtransfer) · [EndBankItemTransfer](#m-endbankitemtransfer) · [MoveBankItemToInventory](#m-movebankitemtoinventory) · [OpenBankTab](#m-openbanktab) · [CloseBankTab](#m-closebanktab) · [GetBankTab](#m-getbanktab) · [RenameBankTab](#m-renamebanktab) · [GetBankTabName](#m-getbanktabname) · [GetBankTabCount](#m-getbanktabcount) · [GetBankTabSlots](#m-getbanktabslots) · [ListBossTokens](#m-listbosstokens) · [GetBossTokens](#m-getbosstokens) · [UseBossToken](#m-usebosstoken) · [IsArenaTeam](#m-isarenateam) · [GetMoney](#m-getmoney) · [GetBankMoneyWithdrawnToday](#m-getbankmoneywithdrawntoday) · [GetBankMoneyRepairToday](#m-getbankmoneyrepairtoday) · [GetBankTabItemWithdrawnToday](#m-getbanktabitemwithdrawntoday) · [DepositMoney](#m-depositmoney) · [WithdrawMoney](#m-withdrawmoney) · [GetWarCoins](#m-getwarcoins) · [SetBankTabPermissions](#m-setbanktabpermissions) · [SetRankBankMoneyLimit](#m-setrankbankmoneylimit) · [SetRankBankRepairLimit](#m-setrankbankrepairlimit) · [IsUnitMember](#m-isunitmember) · [GetPvpRatings](#m-getpvpratings) · [GetQueueState](#m-getqueuestate) · [GetPerks](#m-getperks) · [GetPerk](#m-getperk) · [PurchasePerk](#m-purchaseperk) · [ActivatePerk](#m-activateperk) · [GetMessageOfTheDay](#m-getmessageoftheday) · [SetMessageOfTheDay](#m-setmessageoftheday) · [GetInfoMessage](#m-getinfomessage) · [SetInfoMessage](#m-setinfomessage) · [SetMemberNoteSelf](#m-setmembernoteself) · [RepairItemVendor](#m-repairitemvendor) · [RepairAllItemsVendor](#m-repairallitemsvendor) · [GetCreationDate](#m-getcreationdate) · [RequestEventLogList](#m-requesteventloglist) · [GetEventLogs](#m-geteventlogs) · [RequestRepairLogs](#m-requestrepairlogs) · [RequestMoneyLogs](#m-requestmoneylogs) · [RequestBankLogs](#m-requestbanklogs) · [SetRankBankMoneyLimitToAll](#m-setrankbankmoneylimittoall) · [__eq](#m-eq) · [__gc](#m-gc) · [GetBankMoneyRepairRemaining](#m-getbankmoneyrepairremaining) · [Rename](#m-rename) · [SetRecruitmentDescription](#m-setrecruitmentdescription) · [GetRecruitmentDescription](#m-getrecruitmentdescription) · [SetRecruitmentDemand](#m-setrecruitmentdemand) · [GetRecruitmentDemands](#m-getrecruitmentdemands) · [SetGuildClassification](#m-setguildclassification) · [GetGuildClassification](#m-getguildclassification) · [SetRecruitmentMinLevel](#m-setrecruitmentminlevel) · [GetRecruitmentMinLevel](#m-getrecruitmentminlevel) · [SetMyRecruitmentAvailability](#m-setmyrecruitmentavailability) · [GetMyRecruitmentAvailability](#m-getmyrecruitmentavailability)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with GuildTypeLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [EventGeneric_OpenCircleRegistrationPanel](../events/E.md#ev-eventgeneric-opencircleregistrationpanel) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Event_GuildDesignerOn](../events/E.md#ev-event-guilddesigneron) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Event_ShowWarpartyInfo](../events/E.md#ev-event-showwarpartyinfo) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ClearGuild](../events/G.md#ev-genericevent-clearguild) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_DestroyCircles](../events/G.md#ev-genericevent-destroycircles) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_DestroyGuild](../events/G.md#ev-genericevent-destroyguild) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_InitializeCircles](../events/G.md#ev-genericevent-initializecircles) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_InitializeGuild](../events/G.md#ev-genericevent-initializeguild) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_OpenGuildPanel](../events/G.md#ev-genericevent-openguildpanel) | *(not in the client docs)* | unknown |  |
| [GenericEvent_RegisterArenaTeam](../events/G.md#ev-genericevent-registerarenateam) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_RegisterWarparty](../events/G.md#ev-genericevent-registerwarparty) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerCircleInvite](../events/G.md#ev-genericevent-reportplayercircleinvite) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerGuildInvite](../events/G.md#ev-genericevent-reportplayerguildinvite) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerWarpartyInvite](../events/G.md#ev-genericevent-reportplayerwarpartyinvite) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GuildBankItem](../events/G.md#ev-guildbankitem) | Fires whenever an item is added or removed from the guild bank, or moved to a different slot within the bank. | traced (indirect) | ServerGuildBankInventoryCount |
| [GuildBankLog](../events/G.md#ev-guildbanklog) | Returns the results from Guild:RequestBankLogs(), Guild:RequestMoneyLogs(), and Guild:RequestRepairLogs(). | traced (direct) | ServerGuildEventLog |
| [GuildBankTab](../events/G.md#ev-guildbanktab) | Fires in response to Guild:OpenBankTab(), verifying that the tab was successfully opened. | inferred from naming | (inferred) ServerGuildBankTabCount, ServerGuildBankTabRename |
| [GuildBankTabCount](../events/G.md#ev-guildbanktabcount) | Fires whenever a Bank Tab perk is purchased for the guild. | traced (direct) | ServerGuildBankTabCount |
| [GuildBankTabRename](../events/G.md#ev-guildbanktabrename) | Fires whenever the player successfully renames a guild bank tab. To actually get the new tab names, Guild:GetBankTabName() will have to be… | traced (direct) | ServerGuildBankTabRename |
| [GuildBankWithdraw](../events/G.md#ev-guildbankwithdraw) | Fires whenever a player successfully withdraws money or items from the guild bank. This only fires for the player who performed the withdra… | traced (direct) | ServerGuildBankWithdraw |
| [GuildBank_ShowPersonalInventory](../events/G.md#ev-guildbank-showpersonalinventory) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GuildBankerClose](../events/G.md#ev-guildbankerclose) | Fires whenever the player interacts with another target or moves away from a guild bank while interacting with it. | client (NPC interaction) | NPC interaction GuildBank close |
| [GuildBankerOpen](../events/G.md#ev-guildbankeropen) | Fires whenever the player interacts with a guild bank. | client (NPC interaction) | NPC interaction GuildBank open |
| [GuildChange](../events/G.md#ev-guildchange) | Fired whenever the player is added to or removed from a guild, circle, arena team, or warparty. | traced (direct) | ServerGuildRemove, ServerGuildJoin, ServerGuildInit |
| [GuildClassification](../events/G.md#ev-guildclassification) |  | traced (direct) | ServerGuildClassification |
| [GuildEmblem](../events/G.md#ev-guildemblem) |  | unknown |  |
| [GuildEventLogChange](../events/G.md#ev-guildeventlogchange) | Fires whenever a player joins the guild, a player leaves the guild, the guild unlocks a perk, activates a perk, or calls Guild:RequestEvent… | traced (direct) | ServerGuildEventLogChange, ServerGuildEventLog, ServerGuildEventLogDeleteEntry |
| [GuildFlags](../events/G.md#ev-guildflags) | Fires whenever the guild turns taxes or recruitment on or off. | traced (direct) | ServerGuildFlagsUpdate |
| [GuildInfluenceAndMoney](../events/G.md#ev-guildinfluenceandmoney) | Fires whenever a guild's credits or influence are gained, withdrawn, or spent. | inferred from naming | (inferred) ServerGuildInfluenceAndMoney |
| [GuildInfoMessage](../events/G.md#ev-guildinfomessage) | Fires whenever a guild's Info Message is updated. | traced (direct) | ServerGuildInfoMessageUpdate |
| [GuildInvite](../events/G.md#ev-guildinvite) | Fired whenever the player receives an invitation to a guild. | traced (direct) | ServerGuildInvite |
| [GuildLoaded](../events/G.md#ev-guildloaded) | *(not in the client docs)* | unknown |  |
| [GuildMainLoaded](../events/G.md#ev-guildmainloaded) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GuildMemberChange](../events/G.md#ev-guildmemberchange) | Fires whenever information about a guild member has changed. This includes coming online, going offline, leveling up, having their guild ra… | traced (direct) | ServerGuildMemberRemove, ServerGuildMemberChange |
| [GuildMessageOfTheDay](../events/G.md#ev-guildmessageoftheday) | Fires whenever the guild's Message of the Day has been updated and when the player logs in on a character. | traced (direct) | ServerGuildJoin, ServerGuildInit, ServerGuildMotdUpdate |
| [GuildName](../events/G.md#ev-guildname) | Fires whenever the guild's name is changed. This is only done when a player or GM sets up a new guild name after a forced name change. | traced (direct) | ServerGuildRename |
| [GuildNameplateChange](../events/G.md#ev-guildnameplatechange) | Fires whenever a player changes the guild name on their nameplate. This event only fires for the character that changed the nameplate. | traced (direct) | ServerGuildNameplateChange |
| [GuildPerkActivated](../events/G.md#ev-guildperkactivated) | Fires whenever a limited duration guild perk has been activated. | traced (direct) | ServerGuildPerkActivated |
| [GuildPerkDeactivated](../events/G.md#ev-guildperkdeactivated) | Fires whenever a guild perk is turned off or runs out of time. | traced (direct) | ServerGuildPerkDeactivated |
| [GuildPerkUnlocked](../events/G.md#ev-guildperkunlocked) |  | traced (direct) | ServerGuildPerkUnlocked |
| [GuildPvp](../events/G.md#ev-guildpvp) | Fires whenever an Arena Team's or Warparty's win/loss record or rating has updated. | traced (direct) | ServerGuildPvpStatsUpdate |
| [GuildQueueStateChanged](../events/G.md#ev-guildqueuestatechanged) | Fires whenever the arena team's or warparty's enters a queue, leaves a queue, enters a match, or leaves a match. | traced (direct) | ServerGuildQueueStateChanged |
| [GuildRankChange](../events/G.md#ev-guildrankchange) | Fires whenever a guild, circle, or warparty adds a rank, removes a rank, renames a rank, or changes a rank's permissions. | traced (direct) | ServerGuildRankChange |
| [GuildRegistrarClose](../events/G.md#ev-guildregistrarclose) | Fires whenever the player was interacting with a Guild Registrar and either interacts with another NPC or moves too far from the Registrar | client (NPC interaction) | NPC interaction GuildRegistrar close |
| [GuildRegistrarOpen](../events/G.md#ev-guildregistraropen) | Fires whenever the player interacts with a Guild Registrar NPC. | client (NPC interaction) | NPC interaction GuildRegistrar open |
| [GuildRegistrationWindowChange](../events/G.md#ev-guildregistrationwindowchange) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GuildResult](../events/G.md#ev-guildresult) | Fires the result of various guild operations. These can be error messages, operation types, or success messages | traced (direct) | ServerGuildBankTabInventory, ServerGuildResult, ServerGuildResult2 |
| [GuildResultInterceptRequest](../events/G.md#ev-guildresultinterceptrequest) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GuildResultInterceptResponse](../events/G.md#ev-guildresultinterceptresponse) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GuildRoster](../events/G.md#ev-guildroster) | Fires in response to Guild:RequestMembers(). This returns a list of the guild's members. | traced (indirect) | ServerGuildRoster |
| [GuildStandard](../events/G.md#ev-guildstandard) | Fires whenever the guild's holomark is updated. | inferred from naming | (inferred) ServerGuildStandard |
| [GuildWarCoinsChanged](../events/G.md#ev-guildwarcoinschanged) | Fires whenever the Warparty gains or spends warcoins. | traced (direct) | ServerGuildInfluenceAndMoney |
| [GuildWindowHasBeenClosed](../events/G.md#ev-guildwindowhasbeenclosed) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Guild_TabChanged](../events/G.md#ev-guild-tabchanged) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Guild_ToggleInfo](../events/G.md#ev-guild-toggleinfo) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Guild_TogglePerks](../events/G.md#ev-guild-toggleperks) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Guild_ToggleRoster](../events/G.md#ev-guild-toggleroster) | *(not in the client docs)* | addon (Lua generic event) |  |
| [Guild_WindowLoaded](../events/G.md#ev-guild-windowloaded) | *(not in the client docs)* | addon (Lua generic event) |  |
| [HousingGuildNeighborhoodBrokerClose](../events/H.md#ev-housingguildneighborhoodbrokerclose) | *(not in the client docs)* | client (NPC interaction) | NPC interaction HousingGuildBroker close |
| [HousingGuildNeighborhoodBrokerOpen](../events/H.md#ev-housingguildneighborhoodbrokeropen) | *(not in the client docs)* | client-internal |  |
| [RecruitmentDemands](../events/R.md#ev-recruitmentdemands) |  | traced (direct) | ServerRecruitmentGuildDemands |
| [RecruitmentDescription](../events/R.md#ev-recruitmentdescription) |  | traced (direct) | ServerRecruitmentGuildDescription |
| [RecruitmentDetailedGuildInfo](../events/R.md#ev-recruitmentdetailedguildinfo) |  | traced (indirect) | ServerRecruitmentGuildDetails |
| [RecruitmentDetailedInfoRequestsUnblocked](../events/R.md#ev-recruitmentdetailedinforequestsunblocked) |  | unknown |  |
| [RecruitmentGuildsList](../events/R.md#ev-recruitmentguildslist) |  | traced (direct) | ServerRecruitmentGuildsList |
| [RecruitmentGuildsUpdated](../events/R.md#ev-recruitmentguildsupdated) |  | traced (direct) | ServerRecruitmentGuildsUpdate, ServerRecruitmentGuildsRecruiters |
| [RecruitmentMinLevel](../events/R.md#ev-recruitmentminlevel) |  | traced (direct) | ServerRecruitmentGuildMinLevel |
| [RecruitmentUnsubscribed](../events/R.md#ev-recruitmentunsubscribed) |  | client-internal |  |
| [ToggleGuild](../events/T.md#ev-toggleguild) | Fired whenever the player presses the keybinding tied to the Guild UI. This event is only handled by the player who pressed the keybinding. | client-internal |  |
| [UnitGuildNameplateChanged](../events/U.md#ev-unitguildnameplatechanged) | Fires whenever a nearby player updates their guild tag on their nameplate. | traced (direct) | ServerUnitGuildNameplateChanged |
| [UnitMemberOfGuildChange](../events/U.md#ev-unitmemberofguildchange) | Fires whenever a nearby player is added or removed from a guild. | traced (direct) | ServerUnitMemberOfGuildChange |
| [WarPartyBankerClose](../events/W.md#ev-warpartybankerclose) | Fires whenever the player interacts with another NPC or moves too far away while interacting with the warparty bank, or whenever the UI cal… | client (NPC interaction) | NPC interaction WarPartyBank close |
| [WarPartyBankerOpen](../events/W.md#ev-warpartybankeropen) | Fires whenever the player interacts with the Warparty Bank. | client (NPC interaction) | NPC interaction WarPartyBank open |
| [WarPartyBattleClose](../events/W.md#ev-warpartybattleclose) | Fires whenever the player's UI reloads and they are not on a warplot or in a warplot match. | traced (indirect) | ServerHousingOwnership, ServerHousingNeighbourUpdate |
| [WarPartyBattleOpen](../events/W.md#ev-warpartybattleopen) | Fires whenever the player presses the Warparty Crate button in the Warplot UI. | unknown |  |
| [WarPartyBossTokensUpdated](../events/W.md#ev-warpartybosstokensupdated) | Fires whenever a player uses a boss token during a Warplot match or the player adds a boss token to the Warparty Bank. | traced (direct) | ServerWarPartyBossTokens |
| [WarPartyMatchResults](../events/W.md#ev-warpartymatchresults) | Fires when a Warplot match ends. This event is sent to every player involved in the match. | traced (direct) | ServerWarPartyMatchResults |
| [WarPartyRegistrarClose](../events/W.md#ev-warpartyregistrarclose) |  | client (NPC interaction) | NPC interaction WarPartyRegistrar close |
| [WarPartyRegistrarOpen](../events/W.md#ev-warpartyregistraropen) |  | client (NPC interaction) | NPC interaction WarPartyRegistrar open |

## Function reference

<a id="fn-is"></a>
### is

`GuildTypeLib.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getmypvpratings"></a>
### GetMyPvpRatings

`GuildTypeLib.GetMyPvpRatings()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setrankbankrepairlimittoall"></a>
### SetRankBankRepairLimitToAll

`GuildTypeLib.SetRankBankRepairLimitToAll()`

*Docs flags:* Undocumented

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 30 RepairLimitChange.

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-gettype"></a>
### GetType

`GuildTypeLib:GetType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getname"></a>
### GetName

`GuildTypeLib:GetName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-modify"></a>
### Modify

`GuildTypeLib:Modify()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildStandardModify` (0x4A6).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-kick"></a>
### Kick

`GuildTypeLib:Kick()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 9 MemberRemove.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-invite"></a>
### Invite

`GuildTypeLib:Invite()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 8 MemberInvite.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-leave"></a>
### Leave

`GuildTypeLib:Leave()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 10 MemberQuit.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-promote"></a>
### Promote

`GuildTypeLib:Promote()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 6 MemberPromote.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-promotemaster"></a>
### PromoteMaster

`GuildTypeLib:PromoteMaster()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 21 MakeLeader.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-demote"></a>
### Demote

`GuildTypeLib:Demote()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 7 MemberDemote.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-addrank"></a>
### AddRank

`GuildTypeLib:AddRank()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 2 RankAdd.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-modifyrank"></a>
### ModifyRank

`GuildTypeLib:ModifyRank()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 4 RankPermissions.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-renamerank"></a>
### RenameRank

`GuildTypeLib:RenameRank()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 15 RankRename.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removerank"></a>
### RemoveRank

`GuildTypeLib:RemoveRank()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 3 RankDelete.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-vote"></a>
### Vote

`GuildTypeLib:Vote()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 5 NominateOrVote.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-nominate"></a>
### Nominate

`GuildTypeLib:Nominate()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 5 NominateOrVote.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-disband"></a>
### Disband

`GuildTypeLib:Disband()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 1 Disband.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getranks"></a>
### GetRanks

`GuildTypeLib:GetRanks()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getflags"></a>
### GetFlags

`GuildTypeLib:GetFlags()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setflags"></a>
### SetFlags

`GuildTypeLib:SetFlags()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 29 TaxUpdate.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getchannel"></a>
### GetChannel

`GuildTypeLib:GetChannel()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestmembers"></a>
### RequestMembers

`GuildTypeLib:RequestMembers()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 11 RosterRequest.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmyrank"></a>
### GetMyRank

`GuildTypeLib:GetMyRank()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setasnameplate"></a>
### SetAsNameplate

`GuildTypeLib:SetAsNameplate()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 16 SetNameplateAffiliation.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isnameplate"></a>
### IsNameplate

`GuildTypeLib:IsNameplate()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmembercount"></a>
### GetMemberCount

`GuildTypeLib:GetMemberCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getonlinemembercount"></a>
### GetOnlineMemberCount

`GuildTypeLib:GetOnlineMemberCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstandard"></a>
### GetStandard

`GuildTypeLib:GetStandard()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setstandard"></a>
### SetStandard

`GuildTypeLib:SetStandard()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildSetStandard` (0x4CF).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getinfluence"></a>
### GetInfluence

`GuildTypeLib:GetInfluence()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbonusinfluenceremaining"></a>
### GetBonusInfluenceRemaining

`GuildTypeLib:GetBonusInfluenceRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-beginbankitemtransfer"></a>
### BeginBankItemTransfer

`GuildTypeLib:BeginBankItemTransfer()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-endbankitemtransfer"></a>
### EndBankItemTransfer

`GuildTypeLib:EndBankItemTransfer()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildBankTransaction` (0x471) (2 calls deep), `ClientGuildBankTransaction2` (0x473) (2 calls deep); fires [GuildResult](../events/G.md#ev-guildresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-movebankitemtoinventory"></a>
### MoveBankItemToInventory

`GuildTypeLib:MoveBankItemToInventory()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildBankTransaction` (0x471), `ClientGuildBankTransaction2` (0x473); fires [GuildResult](../events/G.md#ev-guildresult).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-openbanktab"></a>
### OpenBankTab

`GuildTypeLib:OpenBankTab()`

*Docs flags:* Incomplete

*Client binary trace:* fires [GuildBankTab](../events/G.md#ev-guildbanktab).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-closebanktab"></a>
### CloseBankTab

`GuildTypeLib:CloseBankTab()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbanktab"></a>
### GetBankTab

`GuildTypeLib:GetBankTab()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-renamebanktab"></a>
### RenameBankTab

`GuildTypeLib:RenameBankTab()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildBankTabRename` (0x4B3).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbanktabname"></a>
### GetBankTabName

`GuildTypeLib:GetBankTabName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbanktabcount"></a>
### GetBankTabCount

`GuildTypeLib:GetBankTabCount()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbanktabslots"></a>
### GetBankTabSlots

`GuildTypeLib:GetBankTabSlots()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-listbosstokens"></a>
### ListBossTokens

`GuildTypeLib:ListBossTokens()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientWarPartyBossTokensRequest` (0x956); fires [WarPartyBossTokensUpdated](../events/W.md#ev-warpartybosstokensupdated).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbosstokens"></a>
### GetBossTokens

`GuildTypeLib:GetBossTokens()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-usebosstoken"></a>
### UseBossToken

`GuildTypeLib:UseBossToken()`

*Docs flags:* Incomplete

*Client binary trace:* deeper shared call paths (3–4 calls, often conditional or unrelated side effects) also reach `ClientEmote` (0x37E), `ClientP2PTradingCancelTrade` (0x18F).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isarenateam"></a>
### IsArenaTeam

`GuildTypeLib:IsArenaTeam()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmoney"></a>
### GetMoney

`GuildTypeLib:GetMoney()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbankmoneywithdrawntoday"></a>
### GetBankMoneyWithdrawnToday

`GuildTypeLib:GetBankMoneyWithdrawnToday()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbankmoneyrepairtoday"></a>
### GetBankMoneyRepairToday

`GuildTypeLib:GetBankMoneyRepairToday()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbanktabitemwithdrawntoday"></a>
### GetBankTabItemWithdrawnToday

`GuildTypeLib:GetBankTabItemWithdrawnToday()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-depositmoney"></a>
### DepositMoney

`GuildTypeLib:DepositMoney()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildBankMoneyTransaction` (0x4A8).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-withdrawmoney"></a>
### WithdrawMoney

`GuildTypeLib:WithdrawMoney()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildBankMoneyTransaction` (0x4A8).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getwarcoins"></a>
### GetWarCoins

`GuildTypeLib:GetWarCoins()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setbanktabpermissions"></a>
### SetBankTabPermissions

`GuildTypeLib:SetBankTabPermissions()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setrankbankmoneylimit"></a>
### SetRankBankMoneyLimit

`GuildTypeLib:SetRankBankMoneyLimit()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 24 WithdrawalLimitChange.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setrankbankrepairlimit"></a>
### SetRankBankRepairLimit

`GuildTypeLib:SetRankBankRepairLimit()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 30 RepairLimitChange.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isunitmember"></a>
### IsUnitMember

`GuildTypeLib:IsUnitMember()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpvpratings"></a>
### GetPvpRatings

`GuildTypeLib:GetPvpRatings()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getqueuestate"></a>
### GetQueueState

`GuildTypeLib:GetQueueState()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getperks"></a>
### GetPerks

`GuildTypeLib:GetPerks()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getperk"></a>
### GetPerk

`GuildTypeLib:GetPerk()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-purchaseperk"></a>
### PurchasePerk

`GuildTypeLib:PurchasePerk()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 25 PurchasePerk.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-activateperk"></a>
### ActivatePerk

`GuildTypeLib:ActivatePerk()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildPerkActivate` (0x4B2).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmessageoftheday"></a>
### GetMessageOfTheDay

`GuildTypeLib:GetMessageOfTheDay()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmessageoftheday"></a>
### SetMessageOfTheDay

`GuildTypeLib:SetMessageOfTheDay()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 27 MessageOfTheDay.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getinfomessage"></a>
### GetInfoMessage

`GuildTypeLib:GetInfoMessage()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setinfomessage"></a>
### SetInfoMessage

`GuildTypeLib:SetInfoMessage()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmembernoteself"></a>
### SetMemberNoteSelf

`GuildTypeLib:SetMemberNoteSelf()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 28 EditPlayerNote.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-repairitemvendor"></a>
### RepairItemVendor

`GuildTypeLib:RepairItemVendor()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x14C` (0x14C).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-repairallitemsvendor"></a>
### RepairAllItemsVendor

`GuildTypeLib:RepairAllItemsVendor()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x14C` (0x14C).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcreationdate"></a>
### GetCreationDate

`GuildTypeLib:GetCreationDate()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requesteventloglist"></a>
### RequestEventLogList

`GuildTypeLib:RequestEventLogList()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 32 RequestEventLog; fires [GuildEventLogChange](../events/G.md#ev-guildeventlogchange).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-geteventlogs"></a>
### GetEventLogs

`GuildTypeLib:GetEventLogs()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestrepairlogs"></a>
### RequestRepairLogs

`GuildTypeLib:RequestRepairLogs()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 31 RequestBankLog.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestmoneylogs"></a>
### RequestMoneyLogs

`GuildTypeLib:RequestMoneyLogs()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 31 RequestBankLog.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestbanklogs"></a>
### RequestBankLogs

`GuildTypeLib:RequestBankLogs()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 31 RequestBankLog.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setrankbankmoneylimittoall"></a>
### SetRankBankMoneyLimitToAll

`GuildTypeLib:SetRankBankMoneyLimitToAll()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 24 WithdrawalLimitChange.

*Used by shipped addons:* 1 call site in 1 addon: [GuildBank](../addons/GuildBank.md) (1).

<a id="m-eq"></a>
### __eq

`GuildTypeLib:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`GuildTypeLib:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbankmoneyrepairremaining"></a>
### GetBankMoneyRepairRemaining

`GuildTypeLib:GetBankMoneyRepairRemaining()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-rename"></a>
### Rename

`GuildTypeLib:Rename()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [GuildRegistration](../addons/GuildRegistration.md) (1).

<a id="m-setrecruitmentdescription"></a>
### SetRecruitmentDescription

`GuildTypeLib:SetRecruitmentDescription()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrecruitmentdescription"></a>
### GetRecruitmentDescription

`GuildTypeLib:GetRecruitmentDescription()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setrecruitmentdemand"></a>
### SetRecruitmentDemand

`GuildTypeLib:SetRecruitmentDemand()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1).

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrecruitmentdemands"></a>
### GetRecruitmentDemands

`GuildTypeLib:GetRecruitmentDemands()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setguildclassification"></a>
### SetGuildClassification

`GuildTypeLib:SetGuildClassification()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 37 GuildClassification.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getguildclassification"></a>
### GetGuildClassification

`GuildTypeLib:GetGuildClassification()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setrecruitmentminlevel"></a>
### SetRecruitmentMinLevel

`GuildTypeLib:SetRecruitmentMinLevel()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 38 RecruitmentMinLevel.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrecruitmentminlevel"></a>
### GetRecruitmentMinLevel

`GuildTypeLib:GetRecruitmentMinLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmyrecruitmentavailability"></a>
### SetMyRecruitmentAvailability

`GuildTypeLib:SetMyRecruitmentAvailability()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGuildOperation` (0x4B1) with op 39 SetMyRecruitmentAvailability.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmyrecruitmentavailability"></a>
### GetMyRecruitmentAvailability

`GuildTypeLib:GetMyRecruitmentAvailability()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for GuildTypeLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetMyPvpRatings`](#fn-getmypvpratings), [`SetRankBankRepairLimitToAll`](#fn-setrankbankrepairlimittoall)
