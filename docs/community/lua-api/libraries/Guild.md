# Guild

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Deprecated, Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 76 | 0 | 0 | 0 | 0 |

## Functions

[is](#fn-is)

## Methods

[GetType](#m-gettype) · [GetName](#m-getname) · [Modify](#m-modify) · [Kick](#m-kick) · [Invite](#m-invite) · [Leave](#m-leave) · [Promote](#m-promote) · [PromoteMaster](#m-promotemaster) · [Demote](#m-demote) · [AddRank](#m-addrank) · [ModifyRank](#m-modifyrank) · [RenameRank](#m-renamerank) · [RemoveRank](#m-removerank) · [Vote](#m-vote) · [Nominate](#m-nominate) · [Disband](#m-disband) · [GetRanks](#m-getranks) · [GetFlags](#m-getflags) · [SetFlags](#m-setflags) · [GetChannel](#m-getchannel) · [RequestMembers](#m-requestmembers) · [GetMyRank](#m-getmyrank) · [SetAsNameplate](#m-setasnameplate) · [IsNameplate](#m-isnameplate) · [GetMemberCount](#m-getmembercount) · [GetOnlineMemberCount](#m-getonlinemembercount) · [GetStandard](#m-getstandard) · [SetStandard](#m-setstandard) · [GetInfluence](#m-getinfluence) · [GetBonusInfluenceRemaining](#m-getbonusinfluenceremaining) · [BeginBankItemTransfer](#m-beginbankitemtransfer) · [EndBankItemTransfer](#m-endbankitemtransfer) · [MoveBankItemToInventory](#m-movebankitemtoinventory) · [OpenBankTab](#m-openbanktab) · [CloseBankTab](#m-closebanktab) · [GetBankTab](#m-getbanktab) · [RenameBankTab](#m-renamebanktab) · [GetBankTabName](#m-getbanktabname) · [GetBankTabCount](#m-getbanktabcount) · [GetBankTabSlots](#m-getbanktabslots) · [ListBossTokens](#m-listbosstokens) · [GetBossTokens](#m-getbosstokens) · [UseBossToken](#m-usebosstoken) · [IsArenaTeam](#m-isarenateam) · [GetMoney](#m-getmoney) · [GetBankMoneyWithdrawnToday](#m-getbankmoneywithdrawntoday) · [GetBankMoneyRepairToday](#m-getbankmoneyrepairtoday) · [GetBankTabItemWithdrawnToday](#m-getbanktabitemwithdrawntoday) · [DepositMoney](#m-depositmoney) · [WithdrawMoney](#m-withdrawmoney) · [GetWarCoins](#m-getwarcoins) · [SetBankTabPermissions](#m-setbanktabpermissions) · [SetRankBankMoneyLimit](#m-setrankbankmoneylimit) · [SetRankBankRepairLimit](#m-setrankbankrepairlimit) · [IsUnitMember](#m-isunitmember) · [GetPvpRatings](#m-getpvpratings) · [GetQueueState](#m-getqueuestate) · [GetPerks](#m-getperks) · [GetPerk](#m-getperk) · [PurchasePerk](#m-purchaseperk) · [ActivatePerk](#m-activateperk) · [GetMessageOfTheDay](#m-getmessageoftheday) · [SetMessageOfTheDay](#m-setmessageoftheday) · [GetInfoMessage](#m-getinfomessage) · [SetInfoMessage](#m-setinfomessage) · [SetMemberNoteSelf](#m-setmembernoteself) · [RepairItemVendor](#m-repairitemvendor) · [RepairAllItemsVendor](#m-repairallitemsvendor) · [GetCreationDate](#m-getcreationdate) · [RequestEventLogList](#m-requesteventloglist) · [GetEventLogs](#m-geteventlogs) · [RequestRepairLogs](#m-requestrepairlogs) · [RequestMoneyLogs](#m-requestmoneylogs) · [RequestBankLogs](#m-requestbanklogs) · [__eq](#m-eq) · [__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Related global events

The client documents most events in a single global namespace. These are associated with Guild by name or because one of its functions fires them in the client binary.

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

`Guild.is()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-gettype"></a>
### GetType

`Guild:GetType()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getname"></a>
### GetName

`Guild:GetName()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-modify"></a>
### Modify

`Guild:Modify()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-kick"></a>
### Kick

`Guild:Kick()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-invite"></a>
### Invite

`Guild:Invite()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-leave"></a>
### Leave

`Guild:Leave()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-promote"></a>
### Promote

`Guild:Promote()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-promotemaster"></a>
### PromoteMaster

`Guild:PromoteMaster()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-demote"></a>
### Demote

`Guild:Demote()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-addrank"></a>
### AddRank

`Guild:AddRank()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-modifyrank"></a>
### ModifyRank

`Guild:ModifyRank()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-renamerank"></a>
### RenameRank

`Guild:RenameRank()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removerank"></a>
### RemoveRank

`Guild:RemoveRank()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-vote"></a>
### Vote

`Guild:Vote()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-nominate"></a>
### Nominate

`Guild:Nominate()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-disband"></a>
### Disband

`Guild:Disband()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getranks"></a>
### GetRanks

`Guild:GetRanks()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getflags"></a>
### GetFlags

`Guild:GetFlags()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setflags"></a>
### SetFlags

`Guild:SetFlags()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getchannel"></a>
### GetChannel

`Guild:GetChannel()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestmembers"></a>
### RequestMembers

`Guild:RequestMembers()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmyrank"></a>
### GetMyRank

`Guild:GetMyRank()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setasnameplate"></a>
### SetAsNameplate

`Guild:SetAsNameplate()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isnameplate"></a>
### IsNameplate

`Guild:IsNameplate()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmembercount"></a>
### GetMemberCount

`Guild:GetMemberCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getonlinemembercount"></a>
### GetOnlineMemberCount

`Guild:GetOnlineMemberCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getstandard"></a>
### GetStandard

`Guild:GetStandard()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setstandard"></a>
### SetStandard

`Guild:SetStandard()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getinfluence"></a>
### GetInfluence

`Guild:GetInfluence()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbonusinfluenceremaining"></a>
### GetBonusInfluenceRemaining

`Guild:GetBonusInfluenceRemaining()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-beginbankitemtransfer"></a>
### BeginBankItemTransfer

`Guild:BeginBankItemTransfer()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-endbankitemtransfer"></a>
### EndBankItemTransfer

`Guild:EndBankItemTransfer()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-movebankitemtoinventory"></a>
### MoveBankItemToInventory

`Guild:MoveBankItemToInventory()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-openbanktab"></a>
### OpenBankTab

`Guild:OpenBankTab()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-closebanktab"></a>
### CloseBankTab

`Guild:CloseBankTab()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbanktab"></a>
### GetBankTab

`Guild:GetBankTab()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-renamebanktab"></a>
### RenameBankTab

`Guild:RenameBankTab()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbanktabname"></a>
### GetBankTabName

`Guild:GetBankTabName()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbanktabcount"></a>
### GetBankTabCount

`Guild:GetBankTabCount()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbanktabslots"></a>
### GetBankTabSlots

`Guild:GetBankTabSlots()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-listbosstokens"></a>
### ListBossTokens

`Guild:ListBossTokens()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbosstokens"></a>
### GetBossTokens

`Guild:GetBossTokens()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-usebosstoken"></a>
### UseBossToken

`Guild:UseBossToken()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isarenateam"></a>
### IsArenaTeam

`Guild:IsArenaTeam()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmoney"></a>
### GetMoney

`Guild:GetMoney()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbankmoneywithdrawntoday"></a>
### GetBankMoneyWithdrawnToday

`Guild:GetBankMoneyWithdrawnToday()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbankmoneyrepairtoday"></a>
### GetBankMoneyRepairToday

`Guild:GetBankMoneyRepairToday()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbanktabitemwithdrawntoday"></a>
### GetBankTabItemWithdrawnToday

`Guild:GetBankTabItemWithdrawnToday()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-depositmoney"></a>
### DepositMoney

`Guild:DepositMoney()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-withdrawmoney"></a>
### WithdrawMoney

`Guild:WithdrawMoney()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getwarcoins"></a>
### GetWarCoins

`Guild:GetWarCoins()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setbanktabpermissions"></a>
### SetBankTabPermissions

`Guild:SetBankTabPermissions()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setrankbankmoneylimit"></a>
### SetRankBankMoneyLimit

`Guild:SetRankBankMoneyLimit()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setrankbankrepairlimit"></a>
### SetRankBankRepairLimit

`Guild:SetRankBankRepairLimit()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isunitmember"></a>
### IsUnitMember

`Guild:IsUnitMember()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getpvpratings"></a>
### GetPvpRatings

`Guild:GetPvpRatings()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getqueuestate"></a>
### GetQueueState

`Guild:GetQueueState()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getperks"></a>
### GetPerks

`Guild:GetPerks()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getperk"></a>
### GetPerk

`Guild:GetPerk()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-purchaseperk"></a>
### PurchasePerk

`Guild:PurchasePerk()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-activateperk"></a>
### ActivatePerk

`Guild:ActivatePerk()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmessageoftheday"></a>
### GetMessageOfTheDay

`Guild:GetMessageOfTheDay()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmessageoftheday"></a>
### SetMessageOfTheDay

`Guild:SetMessageOfTheDay()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getinfomessage"></a>
### GetInfoMessage

`Guild:GetInfoMessage()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setinfomessage"></a>
### SetInfoMessage

`Guild:SetInfoMessage()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmembernoteself"></a>
### SetMemberNoteSelf

`Guild:SetMemberNoteSelf()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-repairitemvendor"></a>
### RepairItemVendor

`Guild:RepairItemVendor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-repairallitemsvendor"></a>
### RepairAllItemsVendor

`Guild:RepairAllItemsVendor()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcreationdate"></a>
### GetCreationDate

`Guild:GetCreationDate()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requesteventloglist"></a>
### RequestEventLogList

`Guild:RequestEventLogList()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-geteventlogs"></a>
### GetEventLogs

`Guild:GetEventLogs()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestrepairlogs"></a>
### RequestRepairLogs

`Guild:RequestRepairLogs()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestmoneylogs"></a>
### RequestMoneyLogs

`Guild:RequestMoneyLogs()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-requestbanklogs"></a>
### RequestBankLogs

`Guild:RequestBankLogs()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`Guild:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`Guild:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.
