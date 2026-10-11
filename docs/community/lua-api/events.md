# Events

[← Index](index.md) · [Server feature guide](server-feature-guide.md)

Every event the client documents, plus events that shipped addons register for or that the client binary fires but the docs omit. Register with `Apollo.RegisterEventHandler("EventName", "HandlerMethod", self)`.

## How triggers were determined

- **traced (direct)** — in the client binary, the `HandleGameMessage` case for the listed server message fires the event itself or in the function it calls.
- **traced (indirect)** — the handler reaches a function that fires the event through 2–3 levels of direct calls. Very likely, but conditional branches may apply.
- **client (NPC interaction)** — fired by the client's interaction dispatcher when the player opens or closes an NPC service window; see the [interaction table](server-feature-guide.md#npc-interactions).
- **server (ServerQuestLuaEvent by id)** — listed in `LuaEvent.tbl`; the server fires it by id with `ServerQuestLuaEvent` (0x359), which scripted content uses for custom HUD events.
- **client-internal** — the client fires it, but no path from a server message handler was found (UI-, input- or timer-driven, or reached through virtual calls).
- **inferred from naming** — no code path found; the event name matches a server message name.
- **addon (Lua generic event)** — only fired by addons through `Event_FireGenericEvent`.
- **unknown** — none of the above.

*Argument types passed by the client binary* is the type string the client passes to its event dispatcher (`i` Integer, `S` String, `b` Boolean, `f` Float, `U` Unit, `O` Item, `T` Table, `Z` Guild, …). It is authoritative where the docs are missing or wrong.

| Trigger | All events | Documented events |
|---|---|---|
| traced (direct) | 307 | 282 |
| traced (indirect) | 86 | 83 |
| client (NPC interaction) | 51 | 48 |
| server (ServerQuestLuaEvent by id) | 39 | 1 |
| client-internal | 238 | 206 |
| inferred from naming | 68 | 62 |
| addon (Lua generic event) | 296 | 1 |
| unknown | 366 | 219 |
| **total** | **1451** | **902** |

## All events

Full entries are split by first letter: [A](events/A.md) · [B](events/B.md) · [C](events/C.md) · [D](events/D.md) · [E](events/E.md) · [F](events/F.md) · [G](events/G.md) · [H](events/H.md) · [I](events/I.md) · [K](events/K.md) · [L](events/L.md) · [M](events/M.md) · [N](events/N.md) · [O](events/O.md) · [P](events/P.md) · [Q](events/Q.md) · [R](events/R.md) · [S](events/S.md) · [T](events/T.md) · [U](events/U.md) · [V](events/V.md) · [W](events/W.md) · [Z](events/Z.md)

### A

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [AbilitiesWindowClose](events/A.md#ev-abilitieswindowclose) | client (NPC interaction) | NPC interaction Trainer close | 1 |
| [AbilityAMPs_ToggleDirtyBit](events/A.md#ev-abilityamps-toggledirtybit) | addon (Lua generic event) |  | 1 |
| [AbilityBookChange](events/A.md#ev-abilitybookchange) | traced (direct) | ServerActionSetClearCache, ServerAbilityPoints, ServerSpellUpdate … | 6 |
| [AbilitySelected](events/A.md#ev-abilityselected) | unknown |  | 0 |
| [AbilityWindowHasBeenToggled](events/A.md#ev-abilitywindowhasbeentoggled) | addon (Lua generic event) |  | 0 |
| [AcceptProgressInput](events/A.md#ev-acceptprogressinput) | client-internal |  | 1 |
| [AccountCREDDRedeemed](events/A.md#ev-accountcreddredeemed) | unknown |  | 0 |
| [AccountCurrencyChanged](events/A.md#ev-accountcurrencychanged) | unknown |  | 12 |
| [AccountEntitlementUpdate](events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement … | 19 |
| [AccountInventoryUpdate](events/A.md#ev-accountinventoryupdate) | unknown |  | 4 |
| [AccountInventoryWindowShow](events/A.md#ev-accountinventorywindowshow) | client-internal |  | 2 |
| [AccountItemUpdate](events/A.md#ev-accountitemupdate) | traced (direct) | ServerAccountItemInProgressUpdate, ServerAccountItems, ServerAccountItemAdd … | 1 |
| [AccountOperationResults](events/A.md#ev-accountoperationresults) | traced (direct) | ServerAccountOperationResult | 3 |
| [AccountPendingItemsClaimed](events/A.md#ev-accountpendingitemsclaimed) | unknown |  | 0 |
| [AccountPendingItemsGifted](events/A.md#ev-accountpendingitemsgifted) | unknown |  | 0 |
| [AccountPendingItemsReturned](events/A.md#ev-accountpendingitemsreturned) | unknown |  | 0 |
| [AccountPendingItemsUpdate](events/A.md#ev-accountpendingitemsupdate) | traced (direct) | ServerPendingAccountItemAdd, ServerPendingAccountItemsAdd, ServerPendingAccountItemGroupRemove | 2 |
| [AccountPendingItemTook](events/A.md#ev-accountpendingitemtook) | unknown |  | 0 |
| [AccountPrivilegeRestrictionUpdate](events/A.md#ev-accountprivilegerestrictionupdate) | traced (direct) | ServerAccountPrivilegeRestrictionUpdate | 1 |
| [AccountSupportTicketResult](events/A.md#ev-accountsupportticketresult) | traced (direct) | ServerSupportTicketResult | 1 |
| [AchievementGranted](events/A.md#ev-achievementgranted) | traced (direct) | ServerAchievementInit, ServerAchievementUpdate | 3 |
| [AchievementUpdated](events/A.md#ev-achievementupdated) | traced (direct) | ServerAchievementUpdate | 2 |
| [ActionBarDescriptionSpell](events/A.md#ev-actionbardescriptionspell) | client-internal |  | 0 |
| [ActionBarLoaded](events/A.md#ev-actionbarloaded) | addon (Lua generic event) |  | 1 |
| [ActionBarNonSpellShortcutAddFailed](events/A.md#ev-actionbarnonspellshortcutaddfailed) | client-internal |  | 2 |
| [ActionBarReady](events/A.md#ev-actionbarready) | addon (Lua generic event) |  | 1 |
| [ActionSetError](events/A.md#ev-actionseterror) | traced (direct) | ServerActionSet | 1 |
| [ActivateCCStateStun](events/A.md#ev-activateccstatestun) | client-internal |  | 3 |
| [ActorClicked](events/A.md#ev-actorclicked) | client-internal |  | 1 |
| [ActorMouseEnter](events/A.md#ev-actormouseenter) | client-internal |  | 1 |
| [ActorMouseExit](events/A.md#ev-actormouseexit) | client-internal |  | 1 |
| [AddHeaderDisplay](events/A.md#ev-addheaderdisplay) | addon (Lua generic event) |  | 1 |
| [AddSpellShortcut](events/A.md#ev-addspellshortcut) | traced (direct) | ServerQuestSpellShortcut | 1 |
| [AdvLevianBayHideUI](events/A.md#ev-advlevianbayhideui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [AdvLevianBayTeamDead](events/A.md#ev-advlevianbayteamdead) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [AdvLevianBayUpdatePosition](events/A.md#ev-advlevianbayupdateposition) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [AdvLevianBayUpdateProgress](events/A.md#ev-advlevianbayupdateprogress) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [AdvMalgraveHideResource](events/A.md#ev-advmalgravehideresource) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [AdvMalgraveResourceSet](events/A.md#ev-advmalgraveresourceset) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [AdvMalgraveShowResource](events/A.md#ev-advmalgraveshowresource) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [AdvMalgraveUpdateResource](events/A.md#ev-advmalgraveupdateresource) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [AlertAchievement](events/A.md#ev-alertachievement) | traced (direct) | ServerAchievementInit, ServerAchievementUpdate | 1 |
| [AlertMailInfo](events/A.md#ev-alertmailinfo) | client-internal |  | 0 |
| [AlertTitle](events/A.md#ev-alerttitle) | client-internal |  | 1 |
| [AlternateTargetUnitChanged](events/A.md#ev-alternatetargetunitchanged) | client-internal |  | 1 |
| [AlwaysHideTradeskills](events/A.md#ev-alwayshidetradeskills) | addon (Lua generic event) |  | 1 |
| [AlwaysShowTradeskills](events/A.md#ev-alwaysshowtradeskills) | addon (Lua generic event) |  | 1 |
| [AnimationFinished](events/A.md#ev-animationfinished) | client-internal |  | 3 |
| [AnimEnded](events/A.md#ev-animended) | unknown |  | 0 |
| [AnimStarted](events/A.md#ev-animstarted) | unknown |  | 0 |
| [AnimStopped](events/A.md#ev-animstopped) | unknown |  | 0 |
| [AppearanceChanged](events/A.md#ev-appearancechanged) | unknown |  | 1 |
| [ApplicationWindowSizeChanged](events/A.md#ev-applicationwindowsizechanged) | unknown |  | 5 |
| [ApplyCCState](events/A.md#ev-applyccstate) | client-internal |  | 0 |
| [AttackMissed](events/A.md#ev-attackmissed) | client-internal |  | 1 |
| [AuctionWindowClose](events/A.md#ev-auctionwindowclose) | client (NPC interaction) | NPC interaction ItemAuctionhouse close | 1 |
| [AvailableMail](events/A.md#ev-availablemail) | inferred from naming | (inferred) ServerMailAvailable | 1 |

### B

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [BankSlotPurchased](events/B.md#ev-bankslotpurchased) | unknown |  | 0 |
| [BarberClose](events/B.md#ev-barberclose) | client (NPC interaction) | NPC interaction Barber close | 0 |
| [BarberOpen](events/B.md#ev-barberopen) | client (NPC interaction) | NPC interaction Barber open | 0 |
| [BonusEventsChanged](events/B.md#ev-bonuseventschanged) | unknown |  | 1 |
| [Breath_FlashEvent](events/B.md#ev-breath-flashevent) | traced (direct) | ServerPlayerHealthUpdate | 1 |
| [BreathChanged](events/B.md#ev-breathchanged) | client-internal |  | 1 |
| [BuffAdded](events/B.md#ev-buffadded) | client-internal |  | 0 |
| [BuffRemoved](events/B.md#ev-buffremoved) | traced (indirect) | ServerSpellBuffRemoveSingle | 0 |
| [BuffUpdated](events/B.md#ev-buffupdated) | traced (indirect) | ServerSpellBuffRemoveSingle, ServerSpellAuraCancel | 0 |
| [ButtonCheck](events/B.md#ev-buttoncheck) | unknown |  | 0 |
| [ButtonDown](events/B.md#ev-buttondown) | unknown |  | 0 |
| [ButtonHoldBegin](events/B.md#ev-buttonholdbegin) | unknown |  | 0 |
| [ButtonSignal](events/B.md#ev-buttonsignal) | unknown |  | 0 |
| [ButtonUncheck](events/B.md#ev-buttonuncheck) | unknown |  | 0 |
| [ButtonUp](events/B.md#ev-buttonup) | unknown |  | 0 |
| [ButtonUpCancel](events/B.md#ev-buttonupcancel) | unknown |  | 0 |
| [BuybackItemsUpdated](events/B.md#ev-buybackitemsupdated) | traced (direct) | ServerBuybackItemUpdated, ServerBuybackItems, ServerBuybackItemRemoved | 1 |

### C

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [CanVacuumChange](events/C.md#ev-canvacuumchange) | client-internal |  | 1 |
| [CardFlipped](events/C.md#ev-cardflipped) | client-internal |  | 1 |
| [CashWindowAmountChanged](events/C.md#ev-cashwindowamountchanged) | unknown |  | 0 |
| [CasterResurrectedPlayer](events/C.md#ev-casterresurrectedplayer) | traced (direct) | ServerResurrectRequest | 1 |
| [ChallengeAbandon](events/C.md#ev-challengeabandon) | client-internal |  | 2 |
| [ChallengeAbandonConfirmed](events/C.md#ev-challengeabandonconfirmed) | unknown |  | 1 |
| [ChallengeActivate](events/C.md#ev-challengeactivate) | client-internal |  | 3 |
| [ChallengeAreaRestriction](events/C.md#ev-challengearearestriction) | client-internal |  | 1 |
| [ChallengeCompleted](events/C.md#ev-challengecompleted) | client-internal |  | 2 |
| [ChallengeCompletedSound](events/C.md#ev-challengecompletedsound) | client-internal |  | 1 |
| [ChallengeCooldownActive](events/C.md#ev-challengecooldownactive) | client-internal |  | 1 |
| [ChallengeFailArea](events/C.md#ev-challengefailarea) | client-internal |  | 3 |
| [ChallengeFailGeneric](events/C.md#ev-challengefailgeneric) | client-internal |  | 1 |
| [ChallengeFailSound](events/C.md#ev-challengefailsound) | client-internal |  | 1 |
| [ChallengeFailTime](events/C.md#ev-challengefailtime) | client-internal |  | 3 |
| [ChallengeFlashStartLocation](events/C.md#ev-challengeflashstartlocation) | client-internal |  | 2 |
| [ChallengeLeftArea](events/C.md#ev-challengeleftarea) | client-internal |  | 1 |
| [ChallengeLog_UpdateShareChallengePreference](events/C.md#ev-challengelog-updatesharechallengepreference) | addon (Lua generic event) |  | 1 |
| [ChallengeLogStartBtn](events/C.md#ev-challengelogstartbtn) | addon (Lua generic event) |  | 0 |
| [ChallengeRewardListReady](events/C.md#ev-challengerewardlistready) | unknown |  | 1 |
| [ChallengeRewardReady](events/C.md#ev-challengerewardready) | unknown |  | 1 |
| [ChallengeShared](events/C.md#ev-challengeshared) | traced (direct) | ServerChallengeShared | 1 |
| [ChallengeShareTimedOut](events/C.md#ev-challengesharetimedout) | traced (direct) | ServerChallengeShareTimeout | 0 |
| [ChallengesShow_NoHide](events/C.md#ev-challengesshow-nohide) | addon (Lua generic event) |  | 1 |
| [ChallengeTierAchieved](events/C.md#ev-challengetierachieved) | client-internal |  | 1 |
| [ChallengeTimeUpdated](events/C.md#ev-challengetimeupdated) | unknown |  | 1 |
| [ChallengeTypeAlreadyActive](events/C.md#ev-challengetypealreadyactive) | client-internal |  | 0 |
| [ChallengeUnlocked](events/C.md#ev-challengeunlocked) | client-internal |  | 2 |
| [ChallengeUpdated](events/C.md#ev-challengeupdated) | traced (direct) | ServerChallengeUpdate | 2 |
| [ChangeWorld](events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld | 35 |
| [ChannelUpdate_Crafting](events/C.md#ev-channelupdate-crafting) | traced (indirect) | ServerItemAdd, ServerItemStackCountUpdate | 1 |
| [ChannelUpdate_Loot](events/C.md#ev-channelupdate-loot) | traced (indirect) | ServerChannelUpdateLoot, ServerItemAdd, ServerItemStackCountUpdate … | 3 |
| [ChannelUpdate_Progress](events/C.md#ev-channelupdate-progress) | traced (indirect) | Msg_0x1A4, ServerRewardTrackUpdate | 1 |
| [CharacterBack](events/C.md#ev-characterback) | client-internal |  | 1 |
| [CharacterCreated](events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate | 25 |
| [CharacterCreateFailed](events/C.md#ev-charactercreatefailed) | inferred from naming | (inferred) ServerCharacterCreate | 1 |
| [CharacterDelete](events/C.md#ev-characterdelete) | inferred from naming | (inferred) ServerCharacterDeleteResult, ServerCharacterDeletedInfo | 1 |
| [CharacterDisabled](events/C.md#ev-characterdisabled) | inferred from naming | (inferred) ServerCharacterDisabled | 1 |
| [CharacterEldanAugmentationsReset](events/C.md#ev-charactereldanaugmentationsreset) | traced (direct) | ServerAmpRespecResult | 0 |
| [CharacterEldanAugmentationsUpdated](events/C.md#ev-charactereldanaugmentationsupdated) | traced (direct) | ServerAmpPowerUpdate, ServerAmpList, Msg_0x6DF | 3 |
| [CharacterEntitlementUpdate](events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate | 15 |
| [CharacterFlagsUpdated](events/C.md#ev-characterflagsupdated) | traced (direct) | ServerCharacterFlagsUpdated | 1 |
| [CharacterList](events/C.md#ev-characterlist) | inferred from naming | (inferred) ServerCharacterList, ServerGenericUnlockCharacterList | 2 |
| [CharacterRecustomizationResult](events/C.md#ev-characterrecustomizationresult) | traced (direct) | ServerCharacterAppearanceResult | 0 |
| [CharacterRename](events/C.md#ev-characterrename) | inferred from naming | (inferred) ServerCharacterRenameResult | 2 |
| [CharacterSelectFail](events/C.md#ev-characterselectfail) | inferred from naming | (inferred) ServerCharacterSelectFail | 1 |
| [CharacterUnlockedInlaidEldanAugmentation](events/C.md#ev-characterunlockedinlaideldanaugmentation) | traced (direct) | Msg_0x19C | 2 |
| [CharacterWindowHasBeenClosed](events/C.md#ev-characterwindowhasbeenclosed) | addon (Lua generic event) |  | 0 |
| [CharacterWindowHasBeenToggled](events/C.md#ev-characterwindowhasbeentoggled) | addon (Lua generic event) |  | 0 |
| [ChatAccountTellFailed](events/C.md#ev-chataccounttellfailed) | client-internal |  | 1 |
| [ChatAction](events/C.md#ev-chataction) | traced (direct) | ServerChatAction | 1 |
| [ChatFlag](events/C.md#ev-chatflag) | traced (direct) | ServerChatFlag | 1 |
| [ChatJoin](events/C.md#ev-chatjoin) | traced (direct) | ServerChatJoin | 1 |
| [ChatJoinResult](events/C.md#ev-chatjoinresult) | traced (direct) | ServerChatJoinResult | 1 |
| [ChatLeave](events/C.md#ev-chatleave) | traced (direct) | ServerChatLeave | 1 |
| [ChatList](events/C.md#ev-chatlist) | traced (direct) | ServerChatList | 1 |
| [ChatMessage](events/C.md#ev-chatmessage) | traced (indirect) | ServerChat | 1 |
| [ChatReply](events/C.md#ev-chatreply) | client-internal |  | 1 |
| [ChatResult](events/C.md#ev-chatresult) | traced (direct) | ServerChatResult | 1 |
| [ChatReWhisper](events/C.md#ev-chatrewhisper) | client-internal |  | 0 |
| [ChatTellFailed](events/C.md#ev-chattellfailed) | traced (direct) | ServerChatWhisperFail | 1 |
| [ChatZone](events/C.md#ev-chatzone) | unknown |  | 1 |
| [ChatZoneChange](events/C.md#ev-chatzonechange) | traced (direct) | ServerChatZoneChange | 0 |
| [CinematicsCancel](events/C.md#ev-cinematicscancel) | unknown |  | 1 |
| [CinematicsNotify](events/C.md#ev-cinematicsnotify) | traced (direct) | ServerCinematicNotify | 1 |
| [CityDirectionClear](events/C.md#ev-citydirectionclear) | client-internal |  | 0 |
| [CityDirectionMarked](events/C.md#ev-citydirectionmarked) | client-internal |  | 2 |
| [CityDirectionsClose](events/C.md#ev-citydirectionsclose) | client (NPC interaction) | NPC interaction CityDirections close | 1 |
| [CityDirectionsList](events/C.md#ev-citydirectionslist) | client-internal |  | 1 |
| [ClearSpellThreshold](events/C.md#ev-clearspellthreshold) | traced (indirect) | ServerChangeWorld, ServerSpellThresholdClear | 1 |
| [CloseAllOpenAccountWindows](events/C.md#ev-closeallopenaccountwindows) | addon (Lua generic event) |  | 1 |
| [CloseCommDisplay](events/C.md#ev-closecommdisplay) | addon (Lua generic event) |  | 1 |
| [CloseCraftingWindow](events/C.md#ev-closecraftingwindow) | client-internal |  | 0 |
| [CloseDialog](events/C.md#ev-closedialog) | addon (Lua generic event) |  | 3 |
| [CloseNeedsFunds](events/C.md#ev-closeneedsfunds) | addon (Lua generic event) |  | 2 |
| [CloseStore](events/C.md#ev-closestore) | addon (Lua generic event) |  | 1 |
| [CloseTradeskillTrainerWindow](events/C.md#ev-closetradeskilltrainerwindow) | client (NPC interaction) | NPC interaction TradeskillTrainer close | 1 |
| [CloseVendorWindow](events/C.md#ev-closevendorwindow) | client (NPC interaction) | NPC interaction Vendor close | 5 |
| [CodexWindowHasBeenClosed](events/C.md#ev-codexwindowhasbeenclosed) | addon (Lua generic event) |  | 1 |
| [ColorChanged](events/C.md#ev-colorchanged) | unknown |  | 0 |
| [CombatFloaters_Configure](events/C.md#ev-combatfloaters-configure) | unknown |  | 1 |
| [CombatLogAbsorption](events/C.md#ev-combatlogabsorption) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogBuildSwitch](events/C.md#ev-combatlogbuildswitch) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogCCState](events/C.md#ev-combatlogccstate) | inferred from naming | (inferred) ServerCombatLog | 2 |
| [CombatLogCCStateBreak](events/C.md#ev-combatlogccstatebreak) | inferred from naming | (inferred) ServerCombatLog | 1 |
| [CombatLogCrafting](events/C.md#ev-combatlogcrafting) | inferred from naming | (inferred) ServerCombatLog | 0 |
| [CombatLogDamage](events/C.md#ev-combatlogdamage) | inferred from naming | (inferred) ServerCombatLog | 1 |
| [CombatLogDamageShields](events/C.md#ev-combatlogdamageshields) | inferred from naming | (inferred) ServerCombatLog | 1 |
| [CombatLogDatacube](events/C.md#ev-combatlogdatacube) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogDeath](events/C.md#ev-combatlogdeath) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogDeflect](events/C.md#ev-combatlogdeflect) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogDelayDeath](events/C.md#ev-combatlogdelaydeath) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogDispel](events/C.md#ev-combatlogdispel) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogDurabilityLoss](events/C.md#ev-combatlogdurabilityloss) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogElderPointsLimitReached](events/C.md#ev-combatlogelderpointslimitreached) | inferred from naming | (inferred) ServerCombatLog | 1 |
| [CombatLogEndGameCurrencies](events/C.md#ev-combatlogendgamecurrencies) | inferred from naming | (inferred) ServerCombatLog | 0 |
| [CombatLogExperience](events/C.md#ev-combatlogexperience) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogExtracting](events/C.md#ev-combatlogextracting) | inferred from naming | (inferred) ServerCombatLog | 0 |
| [CombatLogFallingDamage](events/C.md#ev-combatlogfallingdamage) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogHeal](events/C.md#ev-combatlogheal) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogHealingAbsorption](events/C.md#ev-combatloghealingabsorption) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogImmunity](events/C.md#ev-combatlogimmunity) | traced (indirect) | ServerCombatLog | 2 |
| [CombatLogInterrupted](events/C.md#ev-combatloginterrupted) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogItemDestroy](events/C.md#ev-combatlogitemdestroy) | inferred from naming | (inferred) ServerCombatLog | 0 |
| [CombatLogKillPVP](events/C.md#ev-combatlogkillpvp) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogKillStreak](events/C.md#ev-combatlogkillstreak) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogLAS](events/C.md#ev-combatloglas) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogLifeSteal](events/C.md#ev-combatloglifesteal) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogLoot](events/C.md#ev-combatlogloot) | inferred from naming | (inferred) ServerCombatLog | 0 |
| [CombatLogModifying](events/C.md#ev-combatlogmodifying) | traced (indirect) | ServerCombatLog | 2 |
| [CombatLogModifyInterruptArmor](events/C.md#ev-combatlogmodifyinterruptarmor) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogMount](events/C.md#ev-combatlogmount) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogMultiHeal](events/C.md#ev-combatlogmultiheal) | inferred from naming | (inferred) ServerCombatLog | 1 |
| [CombatLogMultiHit](events/C.md#ev-combatlogmultihit) | inferred from naming | (inferred) ServerCombatLog | 1 |
| [CombatLogMultiHitShields](events/C.md#ev-combatlogmultihitshields) | inferred from naming | (inferred) ServerCombatLog | 1 |
| [CombatLogPet](events/C.md#ev-combatlogpet) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogReflect](events/C.md#ev-combatlogreflect) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogResurrect](events/C.md#ev-combatlogresurrect) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogStealth](events/C.md#ev-combatlogstealth) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogString](events/C.md#ev-combatlogstring) | inferred from naming | (inferred) ServerCombatLog | 1 |
| [CombatLogTransference](events/C.md#ev-combatlogtransference) | traced (indirect) | ServerCombatLog | 1 |
| [CombatLogVitalModifier](events/C.md#ev-combatlogvitalmodifier) | traced (indirect) | ServerCombatLog | 1 |
| [CombatMomentum](events/C.md#ev-combatmomentum) | client-internal |  | 1 |
| [ComboBoxSelectionChanged](events/C.md#ev-comboboxselectionchanged) | unknown |  | 0 |
| [ComboBoxSelectionChanging](events/C.md#ev-comboboxselectionchanging) | unknown |  | 0 |
| [CommDisplay_Closed](events/C.md#ev-commdisplay-closed) | addon (Lua generic event) |  | 1 |
| [CommDisplayQuestText](events/C.md#ev-commdisplayquesttext) | addon (Lua generic event) |  | 1 |
| [CommDisplayRegularText](events/C.md#ev-commdisplayregulartext) | addon (Lua generic event) |  | 1 |
| [CommitCustomizationChangesResult](events/C.md#ev-commitcustomizationchangesresult) | unknown |  | 0 |
| [CommodityAuctionFilledPartial](events/C.md#ev-commodityauctionfilledpartial) | traced (direct) | ServerCommodityAuctionFilledPartial | 1 |
| [CommodityAuctionRemoved](events/C.md#ev-commodityauctionremoved) | inferred from naming | (inferred) ServerCommodityAuctionRemoved | 2 |
| [CommodityAuctionsDisabled](events/C.md#ev-commodityauctionsdisabled) | traced (indirect) | ServerMarketplaceStatus | 0 |
| [CommodityInfoResults](events/C.md#ev-commodityinforesults) | traced (direct) | ServerCommodityInfoResults | 1 |
| [Communicator_EndIncoming](events/C.md#ev-communicator-endincoming) | client-internal |  | 1 |
| [Communicator_ShowQuestMsg](events/C.md#ev-communicator-showquestmsg) | client-internal |  | 3 |
| [Communicator_ShowQueuedMsg](events/C.md#ev-communicator-showqueuedmsg) | client-internal |  | 1 |
| [Communicator_ShowSpamMsg](events/C.md#ev-communicator-showspammsg) | traced (indirect) | ServerCommunicatorMessage, ServerStoryTextCommunicator | 1 |
| [Communicator_SpamVOEnded](events/C.md#ev-communicator-spamvoended) | client-internal |  | 1 |
| [Communicator_UpdateCallback](events/C.md#ev-communicator-updatecallback) | traced (indirect) | ServerQuestStateChange, ServerCommunicatorMessage | 0 |
| [CommunityRegistrarClose](events/C.md#ev-communityregistrarclose) | client (NPC interaction) | NPC interaction CommunityRegistrar close | 1 |
| [CommunityRegistrarOpen](events/C.md#ev-communityregistraropen) | client (NPC interaction) | NPC interaction CommunityRegistrar open | 1 |
| [CommunityRenameResult](events/C.md#ev-communityrenameresult) | traced (direct) | ServerHousingCommunityRename | 1 |
| [ConfirmPartialUnlock](events/C.md#ev-confirmpartialunlock) | client-internal |  | 0 |
| [ContentFinder_OpenMapToNavPoint](events/C.md#ev-contentfinder-openmaptonavpoint) | addon (Lua generic event) |  | 1 |
| [ContractBoardClose](events/C.md#ev-contractboardclose) | client (NPC interaction) | NPC interaction ContractBoard close | 1 |
| [ContractBoardOpen](events/C.md#ev-contractboardopen) | client (NPC interaction) | NPC interaction ContractBoard open | 1 |
| [ContractFloater](events/C.md#ev-contractfloater) | traced (indirect) | ServerQuestStateChange | 0 |
| [ContractGoodQualityChanged](events/C.md#ev-contractgoodqualitychanged) | traced (direct) | ServerQuestContractGoodQualityChanged | 1 |
| [ContractObjectiveUpdated](events/C.md#ev-contractobjectiveupdated) | traced (direct) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate | 2 |
| [ContractStateChanged](events/C.md#ev-contractstatechanged) | traced (direct) | ServerQuestSpellShortcut, ServerQuestStateChange | 2 |
| [CostumeCooldownComplete](events/C.md#ev-costumecooldowncomplete) | unknown |  | 2 |
| [CostumeForgetResult](events/C.md#ev-costumeforgetresult) | traced (direct) | ServerCostumeItemUnlockMultiple, ServerCostumeItemUnlock | 1 |
| [CostumeSaveResult](events/C.md#ev-costumesaveresult) | traced (direct) | ServerCostumeSaveResult | 2 |
| [CostumeSet](events/C.md#ev-costumeset) | addon (Lua generic event) |  | 2 |
| [CostumeUnlockResult](events/C.md#ev-costumeunlockresult) | traced (direct) | ServerCostumeItemUnlockMultiple, ServerCostumeItemUnlock | 1 |
| [CountdownTick](events/C.md#ev-countdowntick) | traced (indirect) | ServerResurrectionState, Msg_0x63F | 1 |
| [CraftingBotched](events/C.md#ev-craftingbotched) | unknown |  | 0 |
| [CraftingDiscoveryHotCold](events/C.md#ev-craftingdiscoveryhotcold) | traced (direct) | ServerCraftingFinish | 2 |
| [CraftingExtractItem](events/C.md#ev-craftingextractitem) | unknown |  | 0 |
| [CraftingInterrupted](events/C.md#ev-craftinginterrupted) | traced (direct) | ServerSpellInterrupted1, ServerSpellInterrupted2 | 3 |
| [CraftingModItem](events/C.md#ev-craftingmoditem) | client-internal |  | 0 |
| [CraftingSchematicComplete](events/C.md#ev-craftingschematiccomplete) | traced (indirect) | ServerCraftingFinish | 1 |
| [CraftingSchematicInfoReceived](events/C.md#ev-craftingschematicinforeceived) | unknown |  | 0 |
| [CraftingSchematicLearned](events/C.md#ev-craftingschematiclearned) | client-internal |  | 3 |
| [CraftingSchematicList](events/C.md#ev-craftingschematiclist) | unknown |  | 0 |
| [CraftingStationClose](events/C.md#ev-craftingstationclose) | client (NPC interaction) | NPC interaction CraftingStation close | 1 |
| [CraftingUpdateCurrent](events/C.md#ev-craftingupdatecurrent) | unknown |  | 3 |
| [CREDDExchangeInfoResults](events/C.md#ev-creddexchangeinforesults) | traced (direct) | ServerCreddExchangeInfo | 2 |
| [CREDDExchangeOperationResults](events/C.md#ev-creddexchangeoperationresults) | unknown |  | 0 |
| [CREDDExchangeOrderSubmitted](events/C.md#ev-creddexchangeordersubmitted) | unknown |  | 0 |
| [CREDDExchangeWindowClose](events/C.md#ev-creddexchangewindowclose) | client (NPC interaction) | NPC interaction CREDDExchange close | 1 |
| [CREDDOperationHistoryResults](events/C.md#ev-creddoperationhistoryresults) | inferred from naming | (inferred) ServerCreddOperationHistory | 1 |
| [CREDDRedeemResult](events/C.md#ev-creddredeemresult) | traced (direct) | ServerCreddRedeemResult | 1 |
| [CrystalTooltip](events/C.md#ev-crystaltooltip) | unknown |  | 0 |
| [CSIKeyPressed](events/C.md#ev-csikeypressed) | client-internal |  | 1 |

### D

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [DailyLoginUpdate](events/D.md#ev-dailyloginupdate) | traced (indirect) | ServerDailyLoginUpdate | 1 |
| [DamageOrHealingDone](events/D.md#ev-damageorhealingdone) | traced (direct) | ServerPlayerHealthUpdate | 1 |
| [DashCastFail](events/D.md#ev-dashcastfail) | client-internal |  | 0 |
| [DashCastSuccess](events/D.md#ev-dashcastsuccess) | client-internal |  | 0 |
| [DashEnergyUpdated](events/D.md#ev-dashenergyupdated) | traced (indirect) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger | 1 |
| [Datachron_HideCallPulse](events/D.md#ev-datachron-hidecallpulse) | addon (Lua generic event) |  | 1 |
| [Datachron_LoadHousingContent](events/D.md#ev-datachron-loadhousingcontent) | unknown |  | 1 |
| [Datachron_LoadPathExplorerContent](events/D.md#ev-datachron-loadpathexplorercontent) | addon (Lua generic event) |  | 0 |
| [Datachron_LoadPathScientistContent](events/D.md#ev-datachron-loadpathscientistcontent) | addon (Lua generic event) |  | 0 |
| [Datachron_LoadPathSettlerContent](events/D.md#ev-datachron-loadpathsettlercontent) | addon (Lua generic event) |  | 0 |
| [Datachron_LoadPathSoldierContent](events/D.md#ev-datachron-loadpathsoldiercontent) | addon (Lua generic event) |  | 0 |
| [Datachron_LoadQuestHoldoutContent](events/D.md#ev-datachron-loadquestholdoutcontent) | addon (Lua generic event) |  | 0 |
| [Datachron_SoldierMissionsClosed](events/D.md#ev-datachron-soldiermissionsclosed) | addon (Lua generic event) |  | 0 |
| [Datachron_ToggleHoldoutContent](events/D.md#ev-datachron-toggleholdoutcontent) | addon (Lua generic event) |  | 0 |
| [Datachron_TogglePathContent](events/D.md#ev-datachron-togglepathcontent) | addon (Lua generic event) |  | 0 |
| [DatachronCallCleared](events/D.md#ev-datachroncallcleared) | addon (Lua generic event) |  | 1 |
| [DatachronCallIncoming](events/D.md#ev-datachroncallincoming) | addon (Lua generic event) |  | 1 |
| [DatachronCallMissed](events/D.md#ev-datachroncallmissed) | addon (Lua generic event) |  | 1 |
| [DatachronDecorateBtn](events/D.md#ev-datachrondecoratebtn) | addon (Lua generic event) |  | 0 |
| [DatachronHousingListBtn](events/D.md#ev-datachronhousinglistbtn) | addon (Lua generic event) |  | 0 |
| [DatachronLandscapeBtn](events/D.md#ev-datachronlandscapebtn) | addon (Lua generic event) |  | 0 |
| [DatachronMinimized](events/D.md#ev-datachronminimized) | addon (Lua generic event) |  | 0 |
| [DatachronOptionsBtn](events/D.md#ev-datachronoptionsbtn) | addon (Lua generic event) |  | 0 |
| [DatachronPanel_PlayerPathShow](events/D.md#ev-datachronpanel-playerpathshow) | addon (Lua generic event) |  | 1 |
| [DatachronRemodel2Btn](events/D.md#ev-datachronremodel2btn) | addon (Lua generic event) |  | 0 |
| [DatachronRemodelBtn](events/D.md#ev-datachronremodelbtn) | addon (Lua generic event) |  | 0 |
| [DatachronRestored](events/D.md#ev-datachronrestored) | addon (Lua generic event) |  | 0 |
| [DatacubePlaybackEnded](events/D.md#ev-datacubeplaybackended) | unknown |  | 2 |
| [DatacubeUpdated](events/D.md#ev-datacubeupdated) | traced (direct) | Msg_0x0DF, ServerDatacubeUpdateList, ServerDatacubeUpdate … | 2 |
| [Death](events/D.md#ev-death) | unknown |  | 2 |
| [DebugPrerequisite](events/D.md#ev-debugprerequisite) | unknown |  | 0 |
| [DecorPreviewClose](events/D.md#ev-decorpreviewclose) | unknown |  | 1 |
| [DecorPreviewOpen](events/D.md#ev-decorpreviewopen) | client-internal |  | 1 |
| [DeleteItemRequested](events/D.md#ev-deleteitemrequested) | unknown |  | 0 |
| [Dialog_Close](events/D.md#ev-dialog-close) | traced (direct) | NPC interaction QuestReward close, QuestInstant close | 3 |
| [Dialog_QuestShare](events/D.md#ev-dialog-questshare) | traced (direct) | ServerQuestShared | 1 |
| [Dialog_ResponseText](events/D.md#ev-dialog-responsetext) | client-internal |  | 0 |
| [Dialog_ShowPvpFlagWarningChanged](events/D.md#ev-dialog-showpvpflagwarningchanged) | addon (Lua generic event) |  | 1 |
| [Dialog_ShowState](events/D.md#ev-dialog-showstate) | client-internal |  | 3 |
| [Dialog_ViewIntro](events/D.md#ev-dialog-viewintro) | unknown |  | 0 |
| [DialogClosing](events/D.md#ev-dialogclosing) | unknown |  | 0 |
| [DisabledGameplaySystemNotification](events/D.md#ev-disabledgameplaysystemnotification) | traced (direct) | ServerDisabledGameplaySystems | 0 |
| [DragDrop](events/D.md#ev-dragdrop) | unknown |  | 0 |
| [DragDropCancel](events/D.md#ev-dragdropcancel) | unknown |  | 0 |
| [DragDropClear](events/D.md#ev-dragdropclear) | unknown |  | 0 |
| [DragDropEnd](events/D.md#ev-dragdropend) | unknown |  | 0 |
| [DragDropNothingCursor](events/D.md#ev-dragdropnothingcursor) | unknown |  | 0 |
| [DragDropSysBegin](events/D.md#ev-dragdropsysbegin) | unknown |  | 3 |
| [DragDropSysEnd](events/D.md#ev-dragdropsysend) | unknown |  | 4 |
| [DragDropTargetNotify](events/D.md#ev-dragdroptargetnotify) | unknown |  | 0 |
| [DuelAccepted](events/D.md#ev-duelaccepted) | traced (direct) | ServerDuelCountdown | 1 |
| [DuelCancelWarning](events/D.md#ev-duelcancelwarning) | traced (direct) | ServerDuelCancelWarning | 1 |
| [DuelLeftArea](events/D.md#ev-duelleftarea) | traced (direct) | ServerDuelLeftArea | 1 |
| [DuelStateChanged](events/D.md#ev-duelstatechanged) | traced (direct) | ServerDuelCountdown, ServerDuelStart, ServerDuelResult … | 1 |
| [DyeLearned](events/D.md#ev-dyelearned) | client-internal |  | 1 |

### E

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [EditBoxChanged](events/E.md#ev-editboxchanged) | unknown |  | 0 |
| [EditBoxChanging](events/E.md#ev-editboxchanging) | unknown |  | 0 |
| [EditBoxEscape](events/E.md#ev-editboxescape) | unknown |  | 0 |
| [EditBoxReturn](events/E.md#ev-editboxreturn) | unknown |  | 0 |
| [EditBoxTab](events/E.md#ev-editboxtab) | unknown |  | 0 |
| [EditBoxTextTooLarge](events/E.md#ev-editboxtexttoolarge) | unknown |  | 0 |
| [EldanForgeClose](events/E.md#ev-eldanforgeclose) | unknown |  | 0 |
| [EldanForgeOpen](events/E.md#ev-eldanforgeopen) | unknown |  | 0 |
| [EldanForgeRequested](events/E.md#ev-eldanforgerequested) | unknown |  | 0 |
| [EldanForgeResult](events/E.md#ev-eldanforgeresult) | traced (direct) | Msg_0x5A0 | 0 |
| [ElderPointsGained](events/E.md#ev-elderpointsgained) | traced (direct) | Msg_0x1A4 | 2 |
| [ElderPointsLimitReached](events/E.md#ev-elderpointslimitreached) | traced (direct) | Msg_0x0EE | 0 |
| [EmailSent](events/E.md#ev-emailsent) | unknown |  | 0 |
| [EnteredCombat](events/E.md#ev-enteredcombat) | inferred from naming | (inferred) ServerUnitEnteredCombat | 1 |
| [EpisodeStateChanged](events/E.md#ev-episodestatechanged) | client-internal |  | 3 |
| [EquipItemRequested](events/E.md#ev-equipitemrequested) | unknown |  | 0 |
| [ErrorDialogSetSelection](events/E.md#ev-errordialogsetselection) | unknown |  | 1 |
| [EscapeKeyPressed_Gacha](events/E.md#ev-escapekeypressed-gacha) | client-internal |  | 1 |
| [Event_EngageAccountWhisper](events/E.md#ev-event-engageaccountwhisper) | addon (Lua generic event) |  | 1 |
| [Event_EngageWhisper](events/E.md#ev-event-engagewhisper) | unknown |  | 1 |
| [Event_GuildDesignerOn](events/E.md#ev-event-guilddesigneron) | addon (Lua generic event) |  | 1 |
| [Event_ShowArenaInfo](events/E.md#ev-event-showarenainfo) | addon (Lua generic event) |  | 1 |
| [Event_ShowWarpartyInfo](events/E.md#ev-event-showwarpartyinfo) | addon (Lua generic event) |  | 1 |
| [EventGeneric_ConfirmRemoveAccountFriend](events/E.md#ev-eventgeneric-confirmremoveaccountfriend) | addon (Lua generic event) |  | 1 |
| [EventGeneric_FriendInviteSeen](events/E.md#ev-eventgeneric-friendinviteseen) | addon (Lua generic event) |  | 1 |
| [EventGeneric_OpenCircleRegistrationPanel](events/E.md#ev-eventgeneric-opencircleregistrationpanel) | addon (Lua generic event) |  | 1 |
| [EventGeneric_OpenSocialPanel](events/E.md#ev-eventgeneric-opensocialpanel) | addon (Lua generic event) |  | 1 |
| [ExitWindow_RequestContent](events/E.md#ev-exitwindow-requestcontent) | addon (Lua generic event) |  | 1 |
| [ExitWindow_RequestParent](events/E.md#ev-exitwindow-requestparent) | addon (Lua generic event) |  | 1 |
| [ExperienceGained](events/E.md#ev-experiencegained) | inferred from naming | (inferred) ServerExperienceGained | 1 |

### F

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [FactionFloater](events/F.md#ev-factionfloater) | client-internal |  | 2 |
| [FlightPathUpdate](events/F.md#ev-flightpathupdate) | traced (direct) | ServerFlightPathUpdate | 1 |
| [FlippedCardMouseEnter](events/F.md#ev-flippedcardmouseenter) | client-internal |  | 1 |
| [FlippedCardMouseLeave](events/F.md#ev-flippedcardmouseleave) | unknown |  | 1 |
| [Float_RequestShowTextFloater](events/F.md#ev-float-requestshowtextfloater) | addon (Lua generic event) |  | 1 |
| [FloaterMultiHeal](events/F.md#ev-floatermultiheal) | client-internal |  | 1 |
| [FloaterMultiHit](events/F.md#ev-floatermultihit) | client-internal |  | 1 |
| [FloaterTransference](events/F.md#ev-floatertransference) | traced (indirect) | ServerCombatLog | 1 |
| [FloatTextPanel_ToggleAchievementWindow](events/F.md#ev-floattextpanel-toggleachievementwindow) | addon (Lua generic event) |  | 1 |
| [FloatTextPanel_ToggleTechTreeWindow](events/F.md#ev-floattextpanel-toggletechtreewindow) | addon (Lua generic event) |  | 1 |
| [ForceResurrect](events/F.md#ev-forceresurrect) | traced (direct) | Msg_0x101 | 1 |
| [ForceTutorial](events/F.md#ev-forcetutorial) | addon (Lua generic event) |  | 1 |
| [FortuneCoinSpent](events/F.md#ev-fortunecoinspent) | client-internal |  | 1 |
| [FrameCount](events/F.md#ev-framecount) | client-internal |  | 0 |
| [FriendshipAccountCharacterLevelUpdate](events/F.md#ev-friendshipaccountcharacterlevelupdate) | traced (direct) | ServerFriendshipAccountCharacterLevelUpdate | 1 |
| [FriendshipAccountDataUpdate](events/F.md#ev-friendshipaccountdataupdate) | traced (direct) | ServerFriendshipAccountUpdate, ServerFriendshipAccountRemovedCharacter, ServerFriendshipAccountDisplayNameUpdate … | 2 |
| [FriendshipAccountFriendRemoved](events/F.md#ev-friendshipaccountfriendremoved) | traced (direct) | ServerFriendshipAccountRemoved | 4 |
| [FriendshipAccountFriendsRecieved](events/F.md#ev-friendshipaccountfriendsrecieved) | client-internal |  | 3 |
| [FriendshipAccountInviteRemoved](events/F.md#ev-friendshipaccountinviteremoved) | traced (direct) | ServerFriendshipAccountInviteRemove | 2 |
| [FriendshipAccountInvitesRecieved](events/F.md#ev-friendshipaccountinvitesrecieved) | client-internal |  | 2 |
| [FriendshipAccountPersonalStatusUpdate](events/F.md#ev-friendshipaccountpersonalstatusupdate) | traced (direct) | ServerFriendshipIgnoreStrangersState, ServerFriendshipAccountDisplayNameUpdate, ServerFriendshipAccountPersonalStatus … | 1 |
| [FriendshipAdd](events/F.md#ev-friendshipadd) | traced (direct) | ServerFriendshipAdd | 2 |
| [FriendshipInviteRemoved](events/F.md#ev-friendshipinviteremoved) | traced (direct) | ServerFriendshipInviteRemove | 2 |
| [FriendshipInvitesRecieved](events/F.md#ev-friendshipinvitesrecieved) | client-internal |  | 2 |
| [FriendshipLoaded](events/F.md#ev-friendshiploaded) | traced (direct) | ServerFriendshipList | 2 |
| [FriendshipLocation](events/F.md#ev-friendshiplocation) | inferred from naming | (inferred) ServerFriendshipLocationUpdate | 1 |
| [FriendshipPostRemove](events/F.md#ev-friendshippostremove) | traced (direct) | ServerFriendshipRemove | 0 |
| [FriendshipRemove](events/F.md#ev-friendshipremove) | traced (direct) | ServerFriendshipRemove | 6 |
| [FriendshipRequest](events/F.md#ev-friendshiprequest) | unknown |  | 1 |
| [FriendshipRequestWithdrawn](events/F.md#ev-friendshiprequestwithdrawn) | unknown |  | 1 |
| [FriendshipResult](events/F.md#ev-friendshipresult) | traced (direct) | ServerFriendshipResult, ServerFriendshipAccountPresenceUpdate | 1 |
| [FriendshipSuggestedAdd](events/F.md#ev-friendshipsuggestedadd) | client-internal |  | 1 |
| [FriendshipSuggestedRemove](events/F.md#ev-friendshipsuggestedremove) | traced (indirect) | ServerP2PTradeResult, ServerFriendshipAdd, ServerFriendshipTypeUpdate … | 1 |
| [FriendshipSuggestedUpdate](events/F.md#ev-friendshipsuggestedupdate) | client-internal |  | 1 |
| [FriendshipUpdate](events/F.md#ev-friendshipupdate) | traced (direct) | ServerFriendshipLevelUpdate, ServerFriendshipTypeUpdate | 4 |
| [FriendshipUpdateOnline](events/F.md#ev-friendshipupdateonline) | client-internal |  | 2 |

### G

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [GalacticArchiveArticleAdded](events/G.md#ev-galacticarchivearticleadded) | traced (indirect) | ServerGalacticArchiveUpdate | 2 |
| [GalacticArchiveEntryAdded](events/G.md#ev-galacticarchiveentryadded) | traced (indirect) | ServerGalacticArchiveUpdate | 1 |
| [GalacticArchiveLinkClick](events/G.md#ev-galacticarchivelinkclick) | client-internal |  | 0 |
| [GalacticArchiveRefresh](events/G.md#ev-galacticarchiverefresh) | traced (direct) | ServerGalacticArchiveRefresh, ServerChangeWorld, ServerGalacticArchiveUpdate … | 1 |
| [GameClickProp](events/G.md#ev-gameclickprop) | unknown |  | 1 |
| [GameClickSky](events/G.md#ev-gameclicksky) | client-internal |  | 0 |
| [GameClickUnit](events/G.md#ev-gameclickunit) | unknown |  | 1 |
| [GameClickWorld](events/G.md#ev-gameclickworld) | unknown |  | 1 |
| [GameEnd](events/G.md#ev-gameend) | client-internal |  | 1 |
| [GameTimeHoursRemaining](events/G.md#ev-gametimehoursremaining) | client-internal |  | 0 |
| [GenerateTooltip](events/G.md#ev-generatetooltip) | unknown |  | 0 |
| [GenerciEvent_CostumesWindowClosed](events/G.md#ev-genercievent-costumeswindowclosed) | addon (Lua generic event) |  | 1 |
| [GenerciEvent_CostumesWindowOpened](events/G.md#ev-genercievent-costumeswindowopened) | addon (Lua generic event) |  | 1 |
| [Generic_MatchMaker_ToggleCombatRole](events/G.md#ev-generic-matchmaker-togglecombatrole) | addon (Lua generic event) |  | 1 |
| [GenericError](events/G.md#ev-genericerror) | traced (direct) | ServerGenericError, Msg_0x110, ServerHousingResult … | 2 |
| [GenericEvent_](events/G.md#ev-genericevent) | addon (Lua generic event) |  | 0 |
| [GenericEvent_ArchiveArticleLink](events/G.md#ev-genericevent-archivearticlelink) | addon (Lua generic event) |  | 1 |
| [GenericEvent_AttachWindow_GroupDisplayOptions](events/G.md#ev-genericevent-attachwindow-groupdisplayoptions) | unknown |  | 1 |
| [GenericEvent_BotchCraft](events/G.md#ev-genericevent-botchcraft) | addon (Lua generic event) |  | 2 |
| [GenericEvent_ChatLogWhisper](events/G.md#ev-genericevent-chatlogwhisper) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ClearCraftSummary](events/G.md#ev-genericevent-clearcraftsummary) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ClearGuild](events/G.md#ev-genericevent-clearguild) | addon (Lua generic event) |  | 1 |
| [GenericEvent_CloseCollectablesWindow](events/G.md#ev-genericevent-closecollectableswindow) | addon (Lua generic event) |  | 1 |
| [GenericEvent_CloseEldanAugmentation](events/G.md#ev-genericevent-closeeldanaugmentation) | addon (Lua generic event) |  | 1 |
| [GenericEvent_CloseGAReader](events/G.md#ev-genericevent-closegareader) | addon (Lua generic event) |  | 1 |
| [GenericEvent_CloseZoneCompletion](events/G.md#ev-genericevent-closezonecompletion) | addon (Lua generic event) |  | 1 |
| [GenericEvent_CollectablesClose](events/G.md#ev-genericevent-collectablesclose) | addon (Lua generic event) |  | 2 |
| [GenericEvent_CollectablesReady](events/G.md#ev-genericevent-collectablesready) | addon (Lua generic event) |  | 2 |
| [GenericEvent_Collections_StopDatacube](events/G.md#ev-genericevent-collections-stopdatacube) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ContextMenuItem](events/G.md#ev-genericevent-contextmenuitem) | addon (Lua generic event) |  | 1 |
| [GenericEvent_CostumeUnlock](events/G.md#ev-genericevent-costumeunlock) | addon (Lua generic event) |  | 1 |
| [GenericEvent_CraftFromPL](events/G.md#ev-genericevent-craftfrompl) | addon (Lua generic event) |  | 1 |
| [GenericEvent_CraftingResume_CloseCraftingWindows](events/G.md#ev-genericevent-craftingresume-closecraftingwindows) | addon (Lua generic event) |  | 2 |
| [GenericEvent_CraftingResume_CloseEngraving](events/G.md#ev-genericevent-craftingresume-closeengraving) | addon (Lua generic event) |  | 1 |
| [GenericEvent_CraftingResume_OpenEngraving](events/G.md#ev-genericevent-craftingresume-openengraving) | addon (Lua generic event) |  | 2 |
| [GenericEvent_CraftingSummary_Closed](events/G.md#ev-genericevent-craftingsummary-closed) | addon (Lua generic event) |  | 2 |
| [GenericEvent_CraftingSummaryIsFinished](events/G.md#ev-genericevent-craftingsummaryisfinished) | addon (Lua generic event) |  | 2 |
| [GenericEvent_CraftSummaryMsg](events/G.md#ev-genericevent-craftsummarymsg) | addon (Lua generic event) |  | 1 |
| [GenericEvent_DestroyCircles](events/G.md#ev-genericevent-destroycircles) | addon (Lua generic event) |  | 1 |
| [GenericEvent_DestroyCommunities](events/G.md#ev-genericevent-destroycommunities) | addon (Lua generic event) |  | 1 |
| [GenericEvent_DestroyFriends](events/G.md#ev-genericevent-destroyfriends) | addon (Lua generic event) |  | 1 |
| [GenericEvent_DestroyGuild](events/G.md#ev-genericevent-destroyguild) | addon (Lua generic event) |  | 1 |
| [GenericEvent_DestroyNeighbors](events/G.md#ev-genericevent-destroyneighbors) | addon (Lua generic event) |  | 1 |
| [GenericEvent_DestroyReputation](events/G.md#ev-genericevent-destroyreputation) | addon (Lua generic event) |  | 1 |
| [GenericEvent_GenericError](events/G.md#ev-genericevent-genericerror) | inferred from naming | (inferred) ServerGenericError | 1 |
| [GenericEvent_HideInteractPrompt](events/G.md#ev-genericevent-hideinteractprompt) | addon (Lua generic event) |  | 1 |
| [GenericEvent_HUDAlerts_ToggleInteractPopoutText](events/G.md#ev-genericevent-hudalerts-toggleinteractpopouttext) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InitializeAchievementTree](events/G.md#ev-genericevent-initializeachievementtree) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InitializeCircles](events/G.md#ev-genericevent-initializecircles) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InitializeCommunities](events/G.md#ev-genericevent-initializecommunities) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InitializeFriends](events/G.md#ev-genericevent-initializefriends) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InitializeGroupLeaderOptions](events/G.md#ev-genericevent-initializegroupleaderoptions) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InitializeGuild](events/G.md#ev-genericevent-initializeguild) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InitializeNeighbors](events/G.md#ev-genericevent-initializeneighbors) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InitializeReputation](events/G.md#ev-genericevent-initializereputation) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InitializeSchematicsTree](events/G.md#ev-genericevent-initializeschematicstree) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InitializeTradeskillTalents](events/G.md#ev-genericevent-initializetradeskilltalents) | addon (Lua generic event) |  | 1 |
| [GenericEvent_InterfaceMenu_OpenContracts](events/G.md#ev-genericevent-interfacemenu-opencontracts) | unknown |  | 1 |
| [GenericEvent_InterfaceMenu_OpenEngraving](events/G.md#ev-genericevent-interfacemenu-openengraving) | unknown |  | 1 |
| [GenericEvent_InterfaceMenu_ToggleEngraving](events/G.md#ev-genericevent-interfacemenu-toggleengraving) | unknown |  | 1 |
| [GenericEvent_LinkItemToChat](events/G.md#ev-genericevent-linkitemtochat) | addon (Lua generic event) |  | 1 |
| [GenericEvent_LoadDecorPreview](events/G.md#ev-genericevent-loaddecorpreview) | addon (Lua generic event) |  | 1 |
| [GenericEvent_LoadItemPreview](events/G.md#ev-genericevent-loaditempreview) | addon (Lua generic event) |  | 1 |
| [GenericEvent_LootChannelMessage](events/G.md#ev-genericevent-lootchannelmessage) | addon (Lua generic event) |  | 1 |
| [GenericEvent_MinimizeZoneCompletion](events/G.md#ev-genericevent-minimizezonecompletion) | unknown |  | 1 |
| [GenericEvent_MountsChecked](events/G.md#ev-genericevent-mountschecked) | unknown |  | 1 |
| [GenericEvent_MountsUnchecked](events/G.md#ev-genericevent-mountsunchecked) | unknown |  | 1 |
| [GenericEvent_NewContextMenuFriend](events/G.md#ev-genericevent-newcontextmenufriend) | addon (Lua generic event) |  | 1 |
| [GenericEvent_NewContextMenuPlayer](events/G.md#ev-genericevent-newcontextmenuplayer) | addon (Lua generic event) |  | 1 |
| [GenericEvent_NewContextMenuPlayerDetailed](events/G.md#ev-genericevent-newcontextmenuplayerdetailed) | addon (Lua generic event) |  | 1 |
| [GenericEvent_OpenCollectables](events/G.md#ev-genericevent-opencollectables) | addon (Lua generic event) |  | 1 |
| [GenericEvent_OpenCostumes](events/G.md#ev-genericevent-opencostumes) | addon (Lua generic event) |  | 1 |
| [GenericEvent_OpenEldanAugmentation](events/G.md#ev-genericevent-openeldanaugmentation) | addon (Lua generic event) |  | 1 |
| [GenericEvent_OpenEventStats](events/G.md#ev-genericevent-openeventstats) | addon (Lua generic event) |  | 1 |
| [GenericEvent_OpenEventStatsZombie](events/G.md#ev-genericevent-openeventstatszombie) | addon (Lua generic event) |  | 1 |
| [GenericEvent_OpenFriendsPanel](events/G.md#ev-genericevent-openfriendspanel) | unknown |  | 1 |
| [GenericEvent_OpenGuildPanel](events/G.md#ev-genericevent-openguildpanel) | unknown |  | 1 |
| [GenericEvent_OpenNeighborsPanel](events/G.md#ev-genericevent-openneighborspanel) | unknown |  | 1 |
| [GenericEvent_OpenNonCombatSpellbook](events/G.md#ev-genericevent-opennoncombatspellbook) | unknown |  | 1 |
| [GenericEvent_OpenReportPlayerTicket](events/G.md#ev-genericevent-openreportplayerticket) | addon (Lua generic event) |  | 1 |
| [GenericEvent_OpenTo](events/G.md#ev-genericevent-opento) | unknown |  | 1 |
| [GenericEvent_OpenToSearchSchematic](events/G.md#ev-genericevent-opentosearchschematic) | addon (Lua generic event) |  | 1 |
| [GenericEvent_OpenToSpecificSchematic](events/G.md#ev-genericevent-opentospecificschematic) | unknown |  | 1 |
| [GenericEvent_OpenToSpecificTechTree](events/G.md#ev-genericevent-opentospecifictechtree) | addon (Lua generic event) |  | 1 |
| [GenericEvent_OpenTutorialMenu](events/G.md#ev-genericevent-opentutorialmenu) | addon (Lua generic event) |  | 1 |
| [GenericEvent_OpenZoneCompletion](events/G.md#ev-genericevent-openzonecompletion) | addon (Lua generic event) |  | 1 |
| [GenericEvent_PlayerCampStart](events/G.md#ev-genericevent-playercampstart) | unknown |  | 0 |
| [GenericEvent_PlayerExitCancel](events/G.md#ev-genericevent-playerexitcancel) | unknown |  | 0 |
| [GenericEvent_QuestLink](events/G.md#ev-genericevent-questlink) | addon (Lua generic event) |  | 1 |
| [GenericEvent_QuestLog_TrackBtnClicked](events/G.md#ev-genericevent-questlog-trackbtnclicked) | addon (Lua generic event) |  | 1 |
| [GenericEvent_QuestTrackerRenumbered](events/G.md#ev-genericevent-questtrackerrenumbered) | unknown |  | 2 |
| [GenericEvent_Raid_ToggleLeaderOptions](events/G.md#ev-genericevent-raid-toggleleaderoptions) | addon (Lua generic event) |  | 1 |
| [GenericEvent_Raid_ToggleMasterLoot](events/G.md#ev-genericevent-raid-togglemasterloot) | addon (Lua generic event) |  | 1 |
| [GenericEvent_Raid_UncheckLeaderOptions](events/G.md#ev-genericevent-raid-uncheckleaderoptions) | addon (Lua generic event) |  | 1 |
| [GenericEvent_Raid_UncheckMasterLoot](events/G.md#ev-genericevent-raid-uncheckmasterloot) | addon (Lua generic event) |  | 1 |
| [GenericEvent_RegisterArenaTeam](events/G.md#ev-genericevent-registerarenateam) | addon (Lua generic event) |  | 1 |
| [GenericEvent_RegisterCollectableWindow](events/G.md#ev-genericevent-registercollectablewindow) | addon (Lua generic event) |  | 1 |
| [GenericEvent_RegisterWarparty](events/G.md#ev-genericevent-registerwarparty) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerArenaInvite](events/G.md#ev-genericevent-reportplayerarenainvite) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerChat](events/G.md#ev-genericevent-reportplayerchat) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerCircleInvite](events/G.md#ev-genericevent-reportplayercircleinvite) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerCommunityInvite](events/G.md#ev-genericevent-reportplayercommunityinvite) | addon (Lua generic event) |  | 0 |
| [GenericEvent_ReportPlayerFriendInvite](events/G.md#ev-genericevent-reportplayerfriendinvite) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerGroupInvite](events/G.md#ev-genericevent-reportplayergroupinvite) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerGuildInvite](events/G.md#ev-genericevent-reportplayerguildinvite) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerMail](events/G.md#ev-genericevent-reportplayermail) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerNeighborInvite](events/G.md#ev-genericevent-reportplayerneighborinvite) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerPvP](events/G.md#ev-genericevent-reportplayerpvp) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerTrade](events/G.md#ev-genericevent-reportplayertrade) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerUnit](events/G.md#ev-genericevent-reportplayerunit) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ReportPlayerWarpartyInvite](events/G.md#ev-genericevent-reportplayerwarpartyinvite) | addon (Lua generic event) |  | 1 |
| [GenericEvent_RequestCollectablesReady](events/G.md#ev-genericevent-requestcollectablesready) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ResetCachedAMPs](events/G.md#ev-genericevent-resetcachedamps) | addon (Lua generic event) |  | 0 |
| [GenericEvent_RestoreDatachron](events/G.md#ev-genericevent-restoredatachron) | addon (Lua generic event) |  | 1 |
| [GenericEvent_RightClick_OpenEngraving](events/G.md#ev-genericevent-rightclick-openengraving) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ServiceTokenPrompt](events/G.md#ev-genericevent-servicetokenprompt) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ShowConfirmLeaveDisband](events/G.md#ev-genericevent-showconfirmleavedisband) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ShowGalacticArchive](events/G.md#ev-genericevent-showgalacticarchive) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ShowQuestLog](events/G.md#ev-genericevent-showquestlog) | addon (Lua generic event) |  | 1 |
| [GenericEvent_SplitItemStack](events/G.md#ev-genericevent-splititemstack) | addon (Lua generic event) |  | 1 |
| [GenericEvent_StartCircuitCraft](events/G.md#ev-genericevent-startcircuitcraft) | addon (Lua generic event) |  | 2 |
| [GenericEvent_StartCraftCastBar](events/G.md#ev-genericevent-startcraftcastbar) | addon (Lua generic event) |  | 1 |
| [GenericEvent_StartCraftingGrid](events/G.md#ev-genericevent-startcraftinggrid) | addon (Lua generic event) |  | 2 |
| [GenericEvent_StopCircuitCraft](events/G.md#ev-genericevent-stopcircuitcraft) | addon (Lua generic event) |  | 1 |
| [GenericEvent_StopCraftingGrid](events/G.md#ev-genericevent-stopcraftinggrid) | addon (Lua generic event) |  | 1 |
| [GenericEvent_StopPlayingDatacube](events/G.md#ev-genericevent-stopplayingdatacube) | addon (Lua generic event) |  | 1 |
| [GenericEvent_SystemChannelMessage](events/G.md#ev-genericevent-systemchannelmessage) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ToggleAccountInventory](events/G.md#ev-genericevent-toggleaccountinventory) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ToggleCollectiblesWindow](events/G.md#ev-genericevent-togglecollectibleswindow) | unknown |  | 1 |
| [GenericEvent_ToggleCostumes](events/G.md#ev-genericevent-togglecostumes) | unknown |  | 1 |
| [GenericEvent_ToggleGroupBag](events/G.md#ev-genericevent-togglegroupbag) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ToggleNameplate_bDrawToT](events/G.md#ev-genericevent-togglenameplate-bdrawtot) | addon (Lua generic event) |  | 0 |
| [GenericEvent_ToggleReputation](events/G.md#ev-genericevent-togglereputation) | unknown |  | 1 |
| [GenericEvent_ToggleScanBotCustomize](events/G.md#ev-genericevent-togglescanbotcustomize) | addon (Lua generic event) |  | 1 |
| [GenericEvent_UpdateGroupLeaderOptions](events/G.md#ev-genericevent-updategroupleaderoptions) | addon (Lua generic event) |  | 1 |
| [GenericEvent_VanityPetsChecked](events/G.md#ev-genericevent-vanitypetschecked) | unknown |  | 1 |
| [GenericEvent_VanityPetsUnchecked](events/G.md#ev-genericevent-vanitypetsunchecked) | unknown |  | 1 |
| [GenericEvent_ZoneMap_SetMapCompletionShown](events/G.md#ev-genericevent-zonemap-setmapcompletionshown) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ZoneMap_ZoneChanged](events/G.md#ev-genericevent-zonemap-zonechanged) | addon (Lua generic event) |  | 1 |
| [GenericEvent_ZoneMap_ZoomLevelChanged](events/G.md#ev-genericevent-zonemap-zoomlevelchanged) | addon (Lua generic event) |  | 1 |
| [GenericFloater](events/G.md#ev-genericfloater) | traced (direct) | ServerGenericFloaterLocalised, ServerGenericFloaterString, ServerGenericFloaterComplex | 1 |
| [GenericMapNodeChosen](events/G.md#ev-genericmapnodechosen) | inferred from naming | (inferred) ServerGenericMapNode | 0 |
| [GenericMapNodeDisabled](events/G.md#ev-genericmapnodedisabled) | traced (direct) | ServerGenericMapNode | 0 |
| [GenericMapNodeEnabled](events/G.md#ev-genericmapnodeenabled) | traced (direct) | ServerGenericMapNode | 0 |
| [GenericMapShow](events/G.md#ev-genericmapshow) | inferred from naming | (inferred) ServerGenericMapShow | 0 |
| [GMChatTellFailed](events/G.md#ev-gmchattellfailed) | unknown |  | 0 |
| [GridDoubleClick](events/G.md#ev-griddoubleclick) | unknown |  | 0 |
| [GridSelChange](events/G.md#ev-gridselchange) | unknown |  | 0 |
| [GridSelChanging](events/G.md#ev-gridselchanging) | unknown |  | 0 |
| [GridSort](events/G.md#ev-gridsort) | unknown |  | 0 |
| [Group_AcceptInvite](events/G.md#ev-group-acceptinvite) | client-internal |  | 1 |
| [Group_Add](events/G.md#ev-group-add) | traced (direct) | ServerGroupMemberAdd | 6 |
| [Group_Changed](events/G.md#ev-group-changed) | unknown |  | 0 |
| [Group_DeclineInvite](events/G.md#ev-group-declineinvite) | client-internal |  | 1 |
| [Group_Disbanded](events/G.md#ev-group-disbanded) | unknown |  | 0 |
| [Group_FlagsChanged](events/G.md#ev-group-flagschanged) | traced (direct) | ServerGroupFlagsChanged | 4 |
| [Group_Invite_Declined](events/G.md#ev-group-invite-declined) | unknown |  | 0 |
| [Group_Invite_Result](events/G.md#ev-group-invite-result) | traced (direct) | ServerGroupInviteResult | 1 |
| [Group_Invited](events/G.md#ev-group-invited) | traced (direct) | ServerGroupInviteReceived | 1 |
| [Group_Join](events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin | 10 |
| [Group_JoinRequest](events/G.md#ev-group-joinrequest) | traced (direct) | ServerGroupRequestJoinResponse | 1 |
| [Group_Left](events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin | 11 |
| [Group_LootRulesChanged](events/G.md#ev-group-lootruleschanged) | traced (direct) | ServerGroupLootRulesChange | 2 |
| [Group_MemberFlagsChanged](events/G.md#ev-group-memberflagschanged) | traced (direct) | ServerGroupMemberFlagsChanged | 2 |
| [Group_MemberOrderChanged](events/G.md#ev-group-memberorderchanged) | client-internal |  | 0 |
| [Group_MemberPromoted](events/G.md#ev-group-memberpromoted) | traced (direct) | ServerGroupPromote | 1 |
| [Group_Mentor](events/G.md#ev-group-mentor) | client-internal |  | 1 |
| [Group_MentorLeftAOI](events/G.md#ev-group-mentorleftaoi) | traced (direct) | Msg_0x43A | 1 |
| [Group_MentorRelationship](events/G.md#ev-group-mentorrelationship) | client-internal |  | 1 |
| [Group_Operation_Result](events/G.md#ev-group-operation-result) | traced (direct) | ServerGroupActionResult | 1 |
| [Group_Other_Joined](events/G.md#ev-group-other-joined) | unknown |  | 0 |
| [Group_Other_Left](events/G.md#ev-group-other-left) | unknown |  | 0 |
| [Group_Other_Promoted](events/G.md#ev-group-other-promoted) | unknown |  | 0 |
| [Group_Player_Joined](events/G.md#ev-group-player-joined) | unknown |  | 0 |
| [Group_Player_Left](events/G.md#ev-group-player-left) | unknown |  | 0 |
| [Group_Player_Promoted](events/G.md#ev-group-player-promoted) | unknown |  | 0 |
| [Group_QuestList](events/G.md#ev-group-questlist) | unknown |  | 0 |
| [Group_ReadyCheck](events/G.md#ev-group-readycheck) | traced (direct) | ServerGroupSendReadyCheck | 2 |
| [Group_ReadyCheckCooldownExpired](events/G.md#ev-group-readycheckcooldownexpired) | unknown |  | 1 |
| [Group_Referral](events/G.md#ev-group-referral) | traced (direct) | ServerGroupReferral | 1 |
| [Group_Remove](events/G.md#ev-group-remove) | traced (direct) | ServerGroupRemove | 7 |
| [Group_Request_Result](events/G.md#ev-group-request-result) | traced (direct) | ServerGroupRequestJoinResult | 1 |
| [Group_SetMark](events/G.md#ev-group-setmark) | traced (direct) | Msg_0x431, ServerGroupJoin | 1 |
| [Group_Updated](events/G.md#ev-group-updated) | unknown |  | 2 |
| [Group_UpdatePosition](events/G.md#ev-group-updateposition) | inferred from naming | (inferred) ServerGroupPositionUpdate | 2 |
| [GroupBag_Changed](events/G.md#ev-groupbag-changed) | unknown |  | 0 |
| [GroupBag_ItemDistributed](events/G.md#ev-groupbag-itemdistributed) | unknown |  | 0 |
| [GroupBagItemAdded](events/G.md#ev-groupbagitemadded) | unknown |  | 1 |
| [GroupLeaderPhaseChanged](events/G.md#ev-groupleaderphasechanged) | traced (direct) | Msg_0x42A | 0 |
| [Guild_TabChanged](events/G.md#ev-guild-tabchanged) | addon (Lua generic event) |  | 0 |
| [Guild_ToggleInfo](events/G.md#ev-guild-toggleinfo) | addon (Lua generic event) |  | 1 |
| [Guild_TogglePerks](events/G.md#ev-guild-toggleperks) | addon (Lua generic event) |  | 1 |
| [Guild_ToggleRoster](events/G.md#ev-guild-toggleroster) | addon (Lua generic event) |  | 1 |
| [Guild_WindowLoaded](events/G.md#ev-guild-windowloaded) | addon (Lua generic event) |  | 0 |
| [GuildBank_ShowPersonalInventory](events/G.md#ev-guildbank-showpersonalinventory) | addon (Lua generic event) |  | 1 |
| [GuildBankerClose](events/G.md#ev-guildbankerclose) | client (NPC interaction) | NPC interaction GuildBank close | 2 |
| [GuildBankerOpen](events/G.md#ev-guildbankeropen) | client (NPC interaction) | NPC interaction GuildBank open | 1 |
| [GuildBankItem](events/G.md#ev-guildbankitem) | traced (indirect) | ServerGuildBankInventoryCount | 2 |
| [GuildBankLog](events/G.md#ev-guildbanklog) | traced (direct) | ServerGuildEventLog | 2 |
| [GuildBankTab](events/G.md#ev-guildbanktab) | inferred from naming | (inferred) ServerGuildBankTabCount, ServerGuildBankTabRename, ServerGuildBankTabInventory | 2 |
| [GuildBankTabCount](events/G.md#ev-guildbanktabcount) | traced (direct) | ServerGuildBankTabCount | 2 |
| [GuildBankTabRename](events/G.md#ev-guildbanktabrename) | traced (direct) | ServerGuildBankTabRename | 2 |
| [GuildBankWithdraw](events/G.md#ev-guildbankwithdraw) | traced (direct) | ServerGuildBankWithdraw | 2 |
| [GuildChange](events/G.md#ev-guildchange) | traced (direct) | ServerGuildRemove, ServerGuildJoin, ServerGuildInit | 8 |
| [GuildClassification](events/G.md#ev-guildclassification) | traced (direct) | ServerGuildClassification | 0 |
| [GuildEmblem](events/G.md#ev-guildemblem) | unknown |  | 0 |
| [GuildEventLogChange](events/G.md#ev-guildeventlogchange) | traced (direct) | ServerGuildEventLogChange, ServerGuildEventLog, ServerGuildEventLogDeleteEntry | 1 |
| [GuildFlags](events/G.md#ev-guildflags) | traced (direct) | ServerGuildFlagsUpdate | 2 |
| [GuildInfluenceAndMoney](events/G.md#ev-guildinfluenceandmoney) | inferred from naming | (inferred) ServerGuildInfluenceAndMoney | 6 |
| [GuildInfoMessage](events/G.md#ev-guildinfomessage) | traced (direct) | ServerGuildInfoMessageUpdate | 1 |
| [GuildInvite](events/G.md#ev-guildinvite) | traced (direct) | ServerGuildInvite | 5 |
| [GuildLoaded](events/G.md#ev-guildloaded) | unknown |  | 2 |
| [GuildMainLoaded](events/G.md#ev-guildmainloaded) | addon (Lua generic event) |  | 0 |
| [GuildMemberChange](events/G.md#ev-guildmemberchange) | traced (direct) | ServerGuildMemberRemove, ServerGuildMemberChange | 6 |
| [GuildMessageOfTheDay](events/G.md#ev-guildmessageoftheday) | traced (direct) | ServerGuildJoin, ServerGuildInit, ServerGuildMotdUpdate | 2 |
| [GuildName](events/G.md#ev-guildname) | traced (direct) | ServerGuildRename | 3 |
| [GuildNameplateChange](events/G.md#ev-guildnameplatechange) | traced (direct) | ServerGuildNameplateChange | 1 |
| [GuildPerkActivated](events/G.md#ev-guildperkactivated) | traced (direct) | ServerGuildPerkActivated | 1 |
| [GuildPerkDeactivated](events/G.md#ev-guildperkdeactivated) | traced (direct) | ServerGuildPerkDeactivated | 0 |
| [GuildPerkUnlocked](events/G.md#ev-guildperkunlocked) | traced (direct) | ServerGuildPerkUnlocked | 2 |
| [GuildPvp](events/G.md#ev-guildpvp) | traced (direct) | ServerGuildPvpStatsUpdate | 2 |
| [GuildQueueStateChanged](events/G.md#ev-guildqueuestatechanged) | traced (direct) | ServerGuildQueueStateChanged | 0 |
| [GuildRankChange](events/G.md#ev-guildrankchange) | traced (direct) | ServerGuildRankChange | 7 |
| [GuildRegistrarClose](events/G.md#ev-guildregistrarclose) | client (NPC interaction) | NPC interaction GuildRegistrar close | 2 |
| [GuildRegistrarOpen](events/G.md#ev-guildregistraropen) | client (NPC interaction) | NPC interaction GuildRegistrar open | 1 |
| [GuildRegistrationWindowChange](events/G.md#ev-guildregistrationwindowchange) | addon (Lua generic event) |  | 0 |
| [GuildResult](events/G.md#ev-guildresult) | traced (direct) | ServerGuildBankTabInventory, ServerGuildResult, ServerGuildResult2 | 7 |
| [GuildResultInterceptRequest](events/G.md#ev-guildresultinterceptrequest) | addon (Lua generic event) |  | 1 |
| [GuildResultInterceptResponse](events/G.md#ev-guildresultinterceptresponse) | addon (Lua generic event) |  | 4 |
| [GuildRoster](events/G.md#ev-guildroster) | traced (indirect) | ServerGuildRoster | 7 |
| [GuildStandard](events/G.md#ev-guildstandard) | inferred from naming | (inferred) ServerGuildStandard | 1 |
| [GuildWarCoinsChanged](events/G.md#ev-guildwarcoinschanged) | traced (direct) | ServerGuildInfluenceAndMoney | 2 |
| [GuildWindowHasBeenClosed](events/G.md#ev-guildwindowhasbeenclosed) | addon (Lua generic event) |  | 3 |

### H

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [HarvestItemsSentToOwner](events/H.md#ev-harvestitemssenttoowner) | inferred from naming | (inferred) ServerHousingHarvestItemsSentToOwner | 1 |
| [HazardEnabled](events/H.md#ev-hazardenabled) | traced (direct) | ServerHazardAction | 1 |
| [HazardRemoved](events/H.md#ev-hazardremoved) | traced (direct) | ServerHazardAction, ServerChangeWorld | 1 |
| [HazardRemoveMinimapUnit](events/H.md#ev-hazardremoveminimapunit) | traced (direct) | ServerHazardAction, ServerChangeWorld | 2 |
| [HazardShowMinimapUnit](events/H.md#ev-hazardshowminimapunit) | traced (direct) | ServerHazardAction | 2 |
| [HazardUpdated](events/H.md#ev-hazardupdated) | unknown |  | 1 |
| [HealthyGamingUpdate](events/H.md#ev-healthygamingupdate) | traced (indirect) | ServerHealthyGamingUpdate | 0 |
| [HideAllTutorials](events/H.md#ev-hidealltutorials) | inferred from naming | (inferred) ServerTutorial | 1 |
| [HideBank](events/H.md#ev-hidebank) | client (NPC interaction) | NPC interaction Bank close | 1 |
| [HideClueUI](events/H.md#ev-hideclueui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [HideCommDisplay](events/H.md#ev-hidecommdisplay) | addon (Lua generic event) |  | 1 |
| [HideCredits](events/H.md#ev-hidecredits) | client-internal |  | 1 |
| [HideDye](events/H.md#ev-hidedye) | client (NPC interaction) | NPC interaction Dye close | 1 |
| [HideFullDialog](events/H.md#ev-hidefulldialog) | addon (Lua generic event) |  | 2 |
| [HideGachaUI](events/H.md#ev-hidegachaui) | client-internal |  | 0 |
| [HideIncapacitationBar](events/H.md#ev-hideincapacitationbar) | unknown |  | 1 |
| [HideInstanceGameModeDialog](events/H.md#ev-hideinstancegamemodedialog) | traced (direct) | NPC interaction InstancePortal close | 1 |
| [HidePremiumPage](events/H.md#ev-hidepremiumpage) | addon (Lua generic event) |  | 1 |
| [HideQuestLog](events/H.md#ev-hidequestlog) | client-internal |  | 0 |
| [HideRealmBank](events/H.md#ev-hiderealmbank) | client (NPC interaction) | NPC interaction SharedRealmBank close | 1 |
| [HighlightProgressOption](events/H.md#ev-highlightprogressoption) | client-internal |  | 1 |
| [HintArrowDistanceUpdate](events/H.md#ev-hintarrowdistanceupdate) | client-internal |  | 1 |
| [HousingActivateDecorIcon](events/H.md#ev-housingactivatedecoricon) | addon (Lua generic event) |  | 1 |
| [HousingBasicsUpdated](events/H.md#ev-housingbasicsupdated) | traced (direct) | ServerHousingBasics | 1 |
| [HousingBuildComplete](events/H.md#ev-housingbuildcomplete) | client-internal |  | 1 |
| [HousingBuildStarted](events/H.md#ev-housingbuildstarted) | traced (indirect) | ServerHousingBuildState | 1 |
| [HousingButtonCrate](events/H.md#ev-housingbuttoncrate) | addon (Lua generic event) |  | 1 |
| [HousingButtonLandscape](events/H.md#ev-housingbuttonlandscape) | unknown |  | 1 |
| [HousingButtonList](events/H.md#ev-housingbuttonlist) | unknown |  | 1 |
| [HousingButtonRemodel](events/H.md#ev-housingbuttonremodel) | unknown |  | 1 |
| [HousingButtonVendor](events/H.md#ev-housingbuttonvendor) | unknown |  | 1 |
| [HousingCommunityPlacedResidencesListRecieved](events/H.md#ev-housingcommunityplacedresidenceslistrecieved) | client-internal |  | 1 |
| [HousingConfirmReplace](events/H.md#ev-housingconfirmreplace) | client-internal |  | 1 |
| [HousingContributionsOpen](events/H.md#ev-housingcontributionsopen) | client-internal |  | 0 |
| [HousingDeactivateDecorIcon](events/H.md#ev-housingdeactivatedecoricon) | addon (Lua generic event) |  | 1 |
| [HousingDestroyDecorControlOpen](events/H.md#ev-housingdestroydecorcontrolopen) | unknown |  | 1 |
| [HousingDestroyDecorControlOpen2](events/H.md#ev-housingdestroydecorcontrolopen2) | addon (Lua generic event) |  | 1 |
| [HousingEditModeChanged](events/H.md#ev-housingeditmodechanged) | client-internal |  | 0 |
| [HousingEnterEditMode](events/H.md#ev-housingentereditmode) | addon (Lua generic event) |  | 2 |
| [HousingExitEditMode](events/H.md#ev-housingexiteditmode) | client-internal |  | 2 |
| [HousingFreePlaceControlClose](events/H.md#ev-housingfreeplacecontrolclose) | addon (Lua generic event) |  | 1 |
| [HousingFreePlaceDecorCancelled](events/H.md#ev-housingfreeplacedecorcancelled) | client-internal |  | 1 |
| [HousingFreePlaceDecorMoveBegin](events/H.md#ev-housingfreeplacedecormovebegin) | client-internal |  | 1 |
| [HousingFreePlaceDecorMoveEnd](events/H.md#ev-housingfreeplacedecormoveend) | client-internal |  | 1 |
| [HousingFreePlaceDecorMoving](events/H.md#ev-housingfreeplacedecormoving) | client-internal |  | 1 |
| [HousingFreePlaceDecorPlaced](events/H.md#ev-housingfreeplacedecorplaced) | client-internal |  | 1 |
| [HousingFreePlaceDecorQuery](events/H.md#ev-housingfreeplacedecorquery) | client-internal |  | 1 |
| [HousingFreePlaceDecorSelected](events/H.md#ev-housingfreeplacedecorselected) | client-internal |  | 1 |
| [HousingGuildNeighborhoodBrokerClose](events/H.md#ev-housingguildneighborhoodbrokerclose) | client (NPC interaction) | NPC interaction HousingGuildBroker close | 0 |
| [HousingGuildNeighborhoodBrokerOpen](events/H.md#ev-housingguildneighborhoodbrokeropen) | client-internal |  | 0 |
| [HousingHookDecorPlaced](events/H.md#ev-housinghookdecorplaced) | client-internal |  | 1 |
| [HousingMannequinClose](events/H.md#ev-housingmannequinclose) | client (NPC interaction) | NPC interaction HousingMannequin close | 1 |
| [HousingMannequinOpen](events/H.md#ev-housingmannequinopen) | client (NPC interaction) | NPC interaction HousingMannequin open | 1 |
| [HousingMyResidenceDecorChanged](events/H.md#ev-housingmyresidencedecorchanged) | client-internal |  | 1 |
| [HousingNamePropertyOpen](events/H.md#ev-housingnamepropertyopen) | client-internal |  | 1 |
| [HousingNeighborhoodRecieved](events/H.md#ev-housingneighborhoodrecieved) | traced (direct) | ServerHousingNeighbourhoods | 1 |
| [HousingNeighborInviteAccepted](events/H.md#ev-housingneighborinviteaccepted) | traced (direct) | ServerHousingResult | 1 |
| [HousingNeighborInviteDeclined](events/H.md#ev-housingneighborinvitedeclined) | traced (direct) | ServerHousingResult | 1 |
| [HousingNeighborInviteRecieved](events/H.md#ev-housingneighborinviterecieved) | traced (direct) | ServerHousingNeighbourInviteReceived | 1 |
| [HousingNeighborsLoaded](events/H.md#ev-housingneighborsloaded) | traced (direct) | ServerHousingNeighbours, ServerHousingNeighbourUpdate | 2 |
| [HousingNeighborUpdate](events/H.md#ev-housingneighborupdate) | traced (direct) | ServerHousingNeighbourUpdate | 2 |
| [HousingOwnershipRecieved](events/H.md#ev-housingownershiprecieved) | inferred from naming | (inferred) ServerHousingOwnership | 0 |
| [HousingPanelControlClose](events/H.md#ev-housingpanelcontrolclose) | traced (direct) | ServerHousingOwnership, ServerChangeWorld, ServerHousingNeighbourUpdate | 1 |
| [HousingPanelControlOpen](events/H.md#ev-housingpanelcontrolopen) | traced (indirect) | ServerHousingOwnership, ServerHousingNeighbourUpdate | 1 |
| [HousingPlotsRecieved](events/H.md#ev-housingplotsrecieved) | traced (direct) | ServerHousingPlots | 1 |
| [HousingPrivacyUpdated](events/H.md#ev-housingprivacyupdated) | traced (direct) | ServerHousingBasics | 1 |
| [HousingPropertiesRecieved](events/H.md#ev-housingpropertiesrecieved) | traced (direct) | ServerHousingResidences | 1 |
| [HousingPropertyUpkeepOpen](events/H.md#ev-housingpropertyupkeepopen) | client-internal |  | 0 |
| [HousingRandomCommunityListReceived](events/H.md#ev-housingrandomcommunitylistreceived) | traced (direct) | ServerHousingRandomCommunityList | 1 |
| [HousingRandomResidenceListRecieved](events/H.md#ev-housingrandomresidencelistrecieved) | traced (direct) | ServerHousingRandomResidenceList | 1 |
| [HousingRealtorOpen](events/H.md#ev-housingrealtoropen) | unknown |  | 0 |
| [HousingResult](events/H.md#ev-housingresult) | traced (direct) | ServerHousingResult | 2 |
| [HousingResultInterceptRequest](events/H.md#ev-housingresultinterceptrequest) | addon (Lua generic event) |  | 1 |
| [HousingResultInterceptResponse](events/H.md#ev-housingresultinterceptresponse) | addon (Lua generic event) |  | 1 |
| [HousingSelectHook](events/H.md#ev-housingselecthook) | unknown |  | 1 |
| [HousingSelectIvalidHook](events/H.md#ev-housingselectivalidhook) | unknown |  | 1 |
| [HousingStorageListRecieved](events/H.md#ev-housingstoragelistrecieved) | unknown |  | 1 |
| [HousingTheseResourcesRequired](events/H.md#ev-housingtheseresourcesrequired) | client-internal |  | 0 |
| [HousingVendorListRecieved](events/H.md#ev-housingvendorlistrecieved) | traced (direct) | ServerHousingVendorList | 1 |
| [HudAlert_ToggleLoreWindow](events/H.md#ev-hudalert-togglelorewindow) | addon (Lua generic event) |  | 1 |

### I

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [IconListBoxClicked](events/I.md#ev-iconlistboxclicked) | unknown |  | 0 |
| [InputChangedUpdateSuggested](events/I.md#ev-inputchangedupdatesuggested) | unknown |  | 1 |
| [InputReturn](events/I.md#ev-inputreturn) | unknown |  | 1 |
| [Inspect](events/I.md#ev-inspect) | traced (direct) | ServerInspectPlayerResponse | 1 |
| [InstanceSetBusy](events/I.md#ev-instancesetbusy) | traced (direct) | ServerInstanceBusy | 0 |
| [Interaction](events/I.md#ev-interaction) | inferred from naming | (inferred) ServerInteractionChange | 1 |
| [InteractiveUnitChanged](events/I.md#ev-interactiveunitchanged) | client-internal |  | 1 |
| [InterfaceMenu_InvokeTaxiWindow](events/I.md#ev-interfacemenu-invoketaxiwindow) | unknown |  | 1 |
| [InterfaceMenu_Keybindings](events/I.md#ev-interfacemenu-keybindings) | unknown |  | 1 |
| [InterfaceMenu_ToggleInventory](events/I.md#ev-interfacemenu-toggleinventory) | addon (Lua generic event) |  | 1 |
| [InterfaceMenu_ToggleLoreWindow](events/I.md#ev-interfacemenu-togglelorewindow) | client-internal |  | 1 |
| [InterfaceMenu_ToggleMacro](events/I.md#ev-interfacemenu-togglemacro) | unknown |  | 1 |
| [InterfaceMenu_ToggleMarketplaceListings](events/I.md#ev-interfacemenu-togglemarketplacelistings) | addon (Lua generic event) |  | 1 |
| [InterfaceMenuList_AlertAddOn](events/I.md#ev-interfacemenulist-alertaddon) | addon (Lua generic event) |  | 1 |
| [InterfaceMenuList_NewAddOn](events/I.md#ev-interfacemenulist-newaddon) | addon (Lua generic event) |  | 1 |
| [InterfaceMenuListHasLoaded](events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  | 29 |
| [InvokeCraftingWindow](events/I.md#ev-invokecraftingwindow) | client-internal |  | 1 |
| [InvokeEscapeMenu](events/I.md#ev-invokeescapemenu) | unknown |  | 0 |
| [InvokeFriendsList](events/I.md#ev-invokefriendslist) | client-internal |  | 1 |
| [InvokeNeighborsList](events/I.md#ev-invokeneighborslist) | unknown |  | 1 |
| [InvokeOptionsDialog](events/I.md#ev-invokeoptionsdialog) | client-internal |  | 0 |
| [InvokeScientistExperimentation](events/I.md#ev-invokescientistexperimentation) | client-internal |  | 1 |
| [InvokeSettlerBuild](events/I.md#ev-invokesettlerbuild) | client-internal |  | 1 |
| [InvokeShuttlePrompt](events/I.md#ev-invokeshuttleprompt) | client (NPC interaction) | NPC interaction Shuttle open | 1 |
| [InvokeSoldierBuild](events/I.md#ev-invokesoldierbuild) | traced (direct) | ServerPathSoldierSoldierBuildInvoke | 1 |
| [InvokeTaxiWindow](events/I.md#ev-invoketaxiwindow) | client (NPC interaction) | NPC interaction FlightPathNew open, FlightPath open | 1 |
| [InvokeTradeskillTrainerWindow](events/I.md#ev-invoketradeskilltrainerwindow) | client (NPC interaction) | NPC interaction TradeskillTrainer open | 1 |
| [InvokeVendorWindow](events/I.md#ev-invokevendorwindow) | traced (direct) | ServerVendorItemsUpdated | 2 |
| [ItemAdded](events/I.md#ev-itemadded) | traced (indirect) | ServerItemAdd, ServerItemStackCountUpdate | 1 |
| [ItemAuctionBidPosted](events/I.md#ev-itemauctionbidposted) | traced (direct) | ServerAuctionBidPosted | 1 |
| [ItemAuctionBidResult](events/I.md#ev-itemauctionbidresult) | traced (direct) | ServerAuctionBidResult | 2 |
| [ItemAuctionBuyOrderSubmitted](events/I.md#ev-itemauctionbuyordersubmitted) | unknown |  | 0 |
| [ItemAuctionExpired](events/I.md#ev-itemauctionexpired) | traced (direct) | ServerAuctionExpired | 2 |
| [ItemAuctionOutbid](events/I.md#ev-itemauctionoutbid) | traced (direct) | ServerAuctionOutbid | 2 |
| [ItemAuctionsDisabled](events/I.md#ev-itemauctionsdisabled) | traced (direct) | ServerMarketplaceStatus | 0 |
| [ItemAuctionSearchResults](events/I.md#ev-itemauctionsearchresults) | traced (direct) | ServerAuctionSearchResults | 1 |
| [ItemAuctionSellOrderSubmitted](events/I.md#ev-itemauctionsellordersubmitted) | unknown |  | 0 |
| [ItemAuctionWon](events/I.md#ev-itemauctionwon) | traced (direct) | ServerAuctionWon | 2 |
| [ItemCancelResult](events/I.md#ev-itemcancelresult) | traced (direct) | ServerAuctionCancelResult | 2 |
| [ItemClick](events/I.md#ev-itemclick) | unknown |  | 0 |
| [ItemConfirmClearRestockOnEquip](events/I.md#ev-itemconfirmclearrestockonequip) | client-internal |  | 1 |
| [ItemConfirmSoulboundOnEquip](events/I.md#ev-itemconfirmsoulboundonequip) | client-internal |  | 1 |
| [ItemDeprecationAlert](events/I.md#ev-itemdeprecationalert) | traced (indirect) | ServerMailItemDeprecation, ServerMailAvailable | 0 |
| [ItemDropOnTarget](events/I.md#ev-itemdropontarget) | addon (Lua generic event) |  | 0 |
| [ItemDurabilityUpdate](events/I.md#ev-itemdurabilityupdate) | traced (direct) | Msg_0x1A7 | 3 |
| [ItemLink](events/I.md#ev-itemlink) | client-internal |  | 1 |
| [ItemModified](events/I.md#ev-itemmodified) | traced (direct) | Msg_0x07E, Msg_0x56B, Msg_0x56D … | 2 |
| [ItemRemoved](events/I.md#ev-itemremoved) | traced (indirect) | ServerItemDelete, ServerItemStackCountUpdate, ServerItemAdd | 1 |
| [ItemSentToCrate](events/I.md#ev-itemsenttocrate) | traced (indirect) | ServerItemDelete, ServerItemStackCountUpdate, ServerItemAdd | 1 |

### K

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [KeyBindingKeyChanged](events/K.md#ev-keybindingkeychanged) | client-internal |  | 7 |
| [KeyBindingSaved](events/K.md#ev-keybindingsaved) | unknown |  | 0 |
| [KeyBindingUpdated](events/K.md#ev-keybindingupdated) | traced (direct) | BiInputKeySet | 2 |
| [KeybindInterfaceClosed](events/K.md#ev-keybindinterfaceclosed) | addon (Lua generic event) |  | 0 |
| [KeyDown](events/K.md#ev-keydown) | unknown |  | 2 |

### L

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [LeaderboardUpdate](events/L.md#ev-leaderboardupdate) | traced (direct) | ServerLeaderboardPve, ServerLeaderboardPvp | 1 |
| [LevelUpUnlock_AbilityTier2](events/L.md#ev-levelupunlock-abilitytier2) | unknown |  | 1 |
| [LevelUpUnlock_AbilityTier3](events/L.md#ev-levelupunlock-abilitytier3) | unknown |  | 1 |
| [LevelUpUnlock_AbilityTier4](events/L.md#ev-levelupunlock-abilitytier4) | unknown |  | 1 |
| [LevelUpUnlock_AbilityTier5](events/L.md#ev-levelupunlock-abilitytier5) | unknown |  | 1 |
| [LevelUpUnlock_AbilityTier6](events/L.md#ev-levelupunlock-abilitytier6) | unknown |  | 1 |
| [LevelUpUnlock_AbilityTier7](events/L.md#ev-levelupunlock-abilitytier7) | unknown |  | 1 |
| [LevelUpUnlock_AbilityTier8](events/L.md#ev-levelupunlock-abilitytier8) | unknown |  | 1 |
| [LevelUpUnlock_AMPPoint](events/L.md#ev-levelupunlock-amppoint) | unknown |  | 2 |
| [LevelUpUnlock_AMPSystem](events/L.md#ev-levelupunlock-ampsystem) | unknown |  | 1 |
| [LevelUpUnlock_Character_CostumeSlot2](events/L.md#ev-levelupunlock-character-costumeslot2) | unknown |  | 1 |
| [LevelUpUnlock_Character_CostumeSlot3](events/L.md#ev-levelupunlock-character-costumeslot3) | unknown |  | 1 |
| [LevelUpUnlock_Character_CostumeSlot4](events/L.md#ev-levelupunlock-character-costumeslot4) | unknown |  | 1 |
| [LevelUpUnlock_Character_CostumeSlot5](events/L.md#ev-levelupunlock-character-costumeslot5) | unknown |  | 1 |
| [LevelUpUnlock_Character_CostumeSlot6](events/L.md#ev-levelupunlock-character-costumeslot6) | unknown |  | 1 |
| [LevelUpUnlock_Character_CostumeSystem](events/L.md#ev-levelupunlock-character-costumesystem) | unknown |  | 1 |
| [LevelUpUnlock_Character_GearSlot_Gadgets](events/L.md#ev-levelupunlock-character-gearslot-gadgets) | unknown |  | 1 |
| [LevelUpUnlock_Character_GearSlot_Gloves](events/L.md#ev-levelupunlock-character-gearslot-gloves) | unknown |  | 1 |
| [LevelUpUnlock_Character_GearSlot_Helm](events/L.md#ev-levelupunlock-character-gearslot-helm) | unknown |  | 1 |
| [LevelUpUnlock_Character_GearSlot_Implants](events/L.md#ev-levelupunlock-character-gearslot-implants) | unknown |  | 1 |
| [LevelUpUnlock_Character_GearSlot_RaidKey](events/L.md#ev-levelupunlock-character-gearslot-raidkey) | unknown |  | 1 |
| [LevelUpUnlock_Character_GearSlot_Shield](events/L.md#ev-levelupunlock-character-gearslot-shield) | unknown |  | 1 |
| [LevelUpUnlock_Character_GearSlot_Shoulders](events/L.md#ev-levelupunlock-character-gearslot-shoulders) | unknown |  | 1 |
| [LevelUpUnlock_Character_GearSlot_SupportSystem](events/L.md#ev-levelupunlock-character-gearslot-supportsystem) | unknown |  | 1 |
| [LevelUpUnlock_Character_GearSlot_WeaponAttachment](events/L.md#ev-levelupunlock-character-gearslot-weaponattachment) | unknown |  | 1 |
| [LevelUpUnlock_Class_Ability](events/L.md#ev-levelupunlock-class-ability) | unknown |  | 1 |
| [LevelUpUnlock_Class_Attribute](events/L.md#ev-levelupunlock-class-attribute) | unknown |  | 1 |
| [LevelUpUnlock_GroupFinder_General](events/L.md#ev-levelupunlock-groupfinder-general) | unknown |  | 1 |
| [LevelUpUnlock_Inventory_Salvage](events/L.md#ev-levelupunlock-inventory-salvage) | unknown |  | 1 |
| [LevelUpUnlock_LASSlot2](events/L.md#ev-levelupunlock-lasslot2) | unknown |  | 1 |
| [LevelUpUnlock_LASSlot3](events/L.md#ev-levelupunlock-lasslot3) | unknown |  | 1 |
| [LevelUpUnlock_LASSlot4](events/L.md#ev-levelupunlock-lasslot4) | unknown |  | 1 |
| [LevelUpUnlock_LASSlot5](events/L.md#ev-levelupunlock-lasslot5) | unknown |  | 1 |
| [LevelUpUnlock_LASSlot6](events/L.md#ev-levelupunlock-lasslot6) | unknown |  | 1 |
| [LevelUpUnlock_LASSlot7](events/L.md#ev-levelupunlock-lasslot7) | unknown |  | 1 |
| [LevelUpUnlock_LASSlot8](events/L.md#ev-levelupunlock-lasslot8) | unknown |  | 1 |
| [LevelUpUnlock_NewTierPoint](events/L.md#ev-levelupunlock-newtierpoint) | unknown |  | 1 |
| [LevelUpUnlock_Path_Item](events/L.md#ev-levelupunlock-path-item) | unknown |  | 1 |
| [LevelUpUnlock_Path_Title](events/L.md#ev-levelupunlock-path-title) | unknown |  | 1 |
| [LevelUpUnlock_PvE_Contracts](events/L.md#ev-levelupunlock-pve-contracts) | unknown |  | 1 |
| [LevelUpUnlock_TierPointSystem](events/L.md#ev-levelupunlock-tierpointsystem) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapAdventure_Astrovoid](events/L.md#ev-levelupunlock-worldmapadventure-astrovoid) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapAdventure_Galeras](events/L.md#ev-levelupunlock-worldmapadventure-galeras) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapAdventure_Hycrest](events/L.md#ev-levelupunlock-worldmapadventure-hycrest) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapAdventure_Malgrave](events/L.md#ev-levelupunlock-worldmapadventure-malgrave) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapAdventure_NorthernWilds](events/L.md#ev-levelupunlock-worldmapadventure-northernwilds) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapAdventure_Whitevale](events/L.md#ev-levelupunlock-worldmapadventure-whitevale) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapCapital_Illium](events/L.md#ev-levelupunlock-worldmapcapital-illium) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapCapital_Thayd](events/L.md#ev-levelupunlock-worldmapcapital-thayd) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapDungeon_KelVoreth](events/L.md#ev-levelupunlock-worldmapdungeon-kelvoreth) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapDungeon_ProtogamesAcademyDominion](events/L.md#ev-levelupunlock-worldmapdungeon-protogamesacademydominion) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapDungeon_ProtogamesAcademyExile](events/L.md#ev-levelupunlock-worldmapdungeon-protogamesacademyexile) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapDungeon_Skullcano](events/L.md#ev-levelupunlock-worldmapdungeon-skullcano) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapDungeon_Stormtalon](events/L.md#ev-levelupunlock-worldmapdungeon-stormtalon) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapDungeon_SwordMaiden](events/L.md#ev-levelupunlock-worldmapdungeon-swordmaiden) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapDungeon_UltimateProtogames](events/L.md#ev-levelupunlock-worldmapdungeon-ultimateprotogames) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Algoroc](events/L.md#ev-levelupunlock-worldmapnewzone-algoroc) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Auroria](events/L.md#ev-levelupunlock-worldmapnewzone-auroria) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Celestion](events/L.md#ev-levelupunlock-worldmapnewzone-celestion) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_CrimsonIsle](events/L.md#ev-levelupunlock-worldmapnewzone-crimsonisle) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Deradune](events/L.md#ev-levelupunlock-worldmapnewzone-deradune) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Ellevar](events/L.md#ev-levelupunlock-worldmapnewzone-ellevar) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_EverstarGrove](events/L.md#ev-levelupunlock-worldmapnewzone-everstargrove) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Farside](events/L.md#ev-levelupunlock-worldmapnewzone-farside) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Galeras](events/L.md#ev-levelupunlock-worldmapnewzone-galeras) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Grimvault](events/L.md#ev-levelupunlock-worldmapnewzone-grimvault) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_LevianBay](events/L.md#ev-levelupunlock-worldmapnewzone-levianbay) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Malgrave](events/L.md#ev-levelupunlock-worldmapnewzone-malgrave) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_NorthernWilds](events/L.md#ev-levelupunlock-worldmapnewzone-northernwilds) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Whitevale](events/L.md#ev-levelupunlock-worldmapnewzone-whitevale) | unknown |  | 1 |
| [LevelUpUnlock_WorldMapNewZone_Wilderrun](events/L.md#ev-levelupunlock-worldmapnewzone-wilderrun) | unknown |  | 1 |
| [LFGWindowHasBeenClosed](events/L.md#ev-lfgwindowhasbeenclosed) | addon (Lua generic event) |  | 2 |
| [LoadExplorerMission](events/L.md#ev-loadexplorermission) | addon (Lua generic event) |  | 1 |
| [LoadFromCharacter](events/L.md#ev-loadfromcharacter) | addon (Lua generic event) |  | 1 |
| [LoadSettlerMission](events/L.md#ev-loadsettlermission) | addon (Lua generic event) |  | 1 |
| [LoadSoldierMission](events/L.md#ev-loadsoldiermission) | addon (Lua generic event) |  | 1 |
| [LoginError](events/L.md#ev-loginerror) | client-internal |  | 1 |
| [LogOut](events/L.md#ev-logout) | traced (direct) | ServerLogout | 1 |
| [LootAssigned](events/L.md#ev-lootassigned) | client-internal |  | 1 |
| [LootBindcheck](events/L.md#ev-lootbindcheck) | traced (indirect) | ServerLootBindOnPickup | 1 |
| [LootedItem](events/L.md#ev-looteditem) | unknown |  | 0 |
| [LootedMoney](events/L.md#ev-lootedmoney) | unknown |  | 0 |
| [LootItemRequested](events/L.md#ev-lootitemrequested) | unknown |  | 0 |
| [LootRoll](events/L.md#ev-lootroll) | inferred from naming | (inferred) ServerLootRoll | 1 |
| [LootRollAllPassed](events/L.md#ev-lootrollallpassed) | inferred from naming | (inferred) ServerLootRoll | 1 |
| [LootRollPassed](events/L.md#ev-lootrollpassed) | traced (indirect) | ServerLootRoll | 1 |
| [LootRollSelected](events/L.md#ev-lootrollselected) | traced (indirect) | ServerLootRoll | 1 |
| [LootRollUpdate](events/L.md#ev-lootrollupdate) | inferred from naming | (inferred) ServerLootRoll | 2 |
| [LootRollWon](events/L.md#ev-lootrollwon) | inferred from naming | (inferred) ServerLootRoll | 1 |
| [LootStackItemSentToTradeskillBag](events/L.md#ev-lootstackitemsenttotradeskillbag) | addon (Lua generic event) |  | 2 |
| [LootTakenBy](events/L.md#ev-loottakenby) | traced (indirect) | ServerLootGrant | 1 |
| [LoreWindowHasBeenClosed](events/L.md#ev-lorewindowhasbeenclosed) | addon (Lua generic event) |  | 0 |
| [LoreWindowHasBeenToggled](events/L.md#ev-lorewindowhasbeentoggled) | addon (Lua generic event) |  | 0 |
| [LuaChatLogMessage](events/L.md#ev-luachatlogmessage) | unknown |  | 1 |
| [LuaError](events/L.md#ev-luaerror) | unknown |  | 1 |

### M

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [MailAddAttachment](events/M.md#ev-mailaddattachment) | client-internal |  | 1 |
| [MailBoxActivate](events/M.md#ev-mailboxactivate) | client (NPC interaction) | NPC interaction Mail open | 1 |
| [MailBoxDeactivate](events/M.md#ev-mailboxdeactivate) | client (NPC interaction) | NPC interaction Mail close | 1 |
| [MailRead](events/M.md#ev-mailread) | client-internal |  | 1 |
| [MailResult](events/M.md#ev-mailresult) | traced (direct) | ServerMailResult, ServerMailTakeAttachment | 1 |
| [MailWindowHasBeenClosed](events/M.md#ev-mailwindowhasbeenclosed) | addon (Lua generic event) |  | 0 |
| [MailWindowHasBeenToggled](events/M.md#ev-mailwindowhasbeentoggled) | addon (Lua generic event) |  | 0 |
| [MannequinWindowClose](events/M.md#ev-mannequinwindowclose) | client (NPC interaction) | NPC interaction Mannequin close | 0 |
| [MannequinWindowOpen](events/M.md#ev-mannequinwindowopen) | client (NPC interaction) | NPC interaction Mannequin open | 0 |
| [MapGhostMode](events/M.md#ev-mapghostmode) | addon (Lua generic event) |  | 1 |
| [MapHexesRevealed](events/M.md#ev-maphexesrevealed) | unknown |  | 0 |
| [MapPulseTimer](events/M.md#ev-mappulsetimer) | unknown |  | 1 |
| [MapTrackedUnitDisable](events/M.md#ev-maptrackedunitdisable) | traced (direct) | ServerMapTrackedUnitDisable | 1 |
| [MapTrackedUnitUpdate](events/M.md#ev-maptrackedunitupdate) | traced (indirect) | ServerMapTrackedUnitUpdate | 1 |
| [MarketplaceCommoditiesSubmitted](events/M.md#ev-marketplacecommoditiessubmitted) | unknown |  | 0 |
| [MarketplaceWindowClose](events/M.md#ev-marketplacewindowclose) | client (NPC interaction) | NPC interaction CommodityMarketplace close | 1 |
| [MasterCraftsmanClose](events/M.md#ev-mastercraftsmanclose) | client (NPC interaction) | NPC interaction MasterCraftsman close | 1 |
| [MasterCraftsmanOpen](events/M.md#ev-mastercraftsmanopen) | client (NPC interaction) | NPC interaction MasterCraftsman open | 1 |
| [MasterLootUpdate](events/M.md#ev-masterlootupdate) | unknown |  | 3 |
| [MatchEntered](events/M.md#ev-matchentered) | traced (direct) | ServerMatchingMatchEntered | 8 |
| [MatchExited](events/M.md#ev-matchexited) | traced (direct) | ServerMatchingMatchExited | 4 |
| [MatchFinished](events/M.md#ev-matchfinished) | traced (direct) | ServerMatchingMatchFinished | 0 |
| [MatchingAverageWaitTimeUpdated](events/M.md#ev-matchingaveragewaittimeupdated) | traced (direct) | ServerMatchingAverageWaitTimeUpdate | 0 |
| [MatchingCancelPendingGame](events/M.md#ev-matchingcancelpendinggame) | traced (direct) | ServerMatchingMatchReadyCancel, ServerMatchingQueueResultAnnounce | 1 |
| [MatchingEligibilityChanged](events/M.md#ev-matchingeligibilitychanged) | inferred from naming | (inferred) ServerMatchingEligibilityChanged | 1 |
| [MatchingGamePendingUpdate](events/M.md#ev-matchinggamependingupdate) | traced (direct) | ServerMatchingMatchInProgressReady, ServerMatchingMatchParticipantCountUpdate | 1 |
| [MatchingGameReady](events/M.md#ev-matchinggameready) | traced (direct) | ServerMatchingMatchInProgressReady, ServerMatchingMatchReady | 1 |
| [MatchingGameRespondedToPending](events/M.md#ev-matchinggamerespondedtopending) | unknown |  | 0 |
| [MatchingJoinQueue](events/M.md#ev-matchingjoinqueue) | traced (direct) | ServerMatchingQueueJoin | 2 |
| [MatchingLeaveQueue](events/M.md#ev-matchingleavequeue) | traced (indirect) | ServerMatchingQueueResultAnnounce, ServerMatchingQueueStatus | 2 |
| [MatchingPenaltyUpdated](events/M.md#ev-matchingpenaltyupdated) | traced (direct) | Msg_0x436, ServerMatchingPenaltyUpdated | 1 |
| [MatchingPvpInactivityAlert](events/M.md#ev-matchingpvpinactivityalert) | traced (direct) | ServerMatchingPvpInactivityAlert | 1 |
| [MatchingRoleCheckCanceled](events/M.md#ev-matchingrolecheckcanceled) | traced (direct) | ServerMatchingQueueResultAnnounce | 1 |
| [MatchingRoleCheckHidden](events/M.md#ev-matchingrolecheckhidden) | unknown |  | 0 |
| [MatchingRoleCheckStarted](events/M.md#ev-matchingrolecheckstarted) | traced (direct) | ServerMatchingRoleCheckStarted | 1 |
| [MatchJoined](events/M.md#ev-matchjoined) | traced (direct) | ServerMatchingMatchJoined | 0 |
| [MatchLeft](events/M.md#ev-matchleft) | traced (direct) | ServerMatchingMatchLeft, ServerMatchingQueueResultAnnounce, ServerMatchingQueueStatus | 1 |
| [MatchLookingForReplacements](events/M.md#ev-matchlookingforreplacements) | traced (direct) | ServerMatchingGroupIsQueued | 1 |
| [MatchStoppedLookingForReplacements](events/M.md#ev-matchstoppedlookingforreplacements) | traced (direct) | ServerMatchingLeftQueue | 1 |
| [MatchVoteKickBegin](events/M.md#ev-matchvotekickbegin) | traced (direct) | ServerMatchingMatchVoteKickBegin | 1 |
| [MatchVoteKickEnd](events/M.md#ev-matchvotekickend) | traced (direct) | ServerMatchingMatchVoteKickCancelled, ServerMatchingMatchVoteKickFailed, ServerMatchingMatchVoteKickSucceeded | 1 |
| [MatchVoteSurrenderBegin](events/M.md#ev-matchvotesurrenderbegin) | traced (direct) | ServerMatchingMatchVoteSurrenderBegin | 1 |
| [MatchVoteSurrenderEnd](events/M.md#ev-matchvotesurrenderend) | traced (direct) | ServerMatchingMatchVoteSurrenderFailed | 1 |
| [MaxCharacterLevelAchieved](events/M.md#ev-maxcharacterlevelachieved) | inferred from naming | (inferred) ServerMaxCharacterLevelAchieved | 0 |
| [MenuSelection](events/M.md#ev-menuselection) | unknown |  | 0 |
| [MessageFinished](events/M.md#ev-messagefinished) | client-internal |  | 1 |
| [MessageManager_DisplayStoryPanel](events/M.md#ev-messagemanager-displaystorypanel) | client-internal |  | 0 |
| [MessageManager_HideStoryPanel](events/M.md#ev-messagemanager-hidestorypanel) | client-internal |  | 0 |
| [MLNodeClick](events/M.md#ev-mlnodeclick) | unknown |  | 0 |
| [ModelLoaded](events/M.md#ev-modelloaded) | unknown |  | 0 |
| [ModuleLoaded](events/M.md#ev-moduleloaded) | unknown |  | 0 |
| [ModuleRestore](events/M.md#ev-modulerestore) | unknown |  | 0 |
| [MoneyTradeLimitChanged](events/M.md#ev-moneytradelimitchanged) | unknown |  | 3 |
| [Mount](events/M.md#ev-mount) | traced (direct) | ServerVehiclePassengerAdd, Server089B, ServerVehiclePassengerRemove | 1 |
| [MountUnlocked](events/M.md#ev-mountunlocked) | traced (direct) | ServerUnlockMount | 1 |
| [MouseButtonDown](events/M.md#ev-mousebuttondown) | unknown |  | 0 |
| [MouseButtonUp](events/M.md#ev-mousebuttonup) | unknown |  | 1 |
| [MouseEnter](events/M.md#ev-mouseenter) | unknown |  | 0 |
| [MouseExit](events/M.md#ev-mouseexit) | unknown |  | 0 |
| [MouseMove](events/M.md#ev-mousemove) | unknown |  | 0 |
| [MouseOverUnitChanged](events/M.md#ev-mouseoverunitchanged) | client-internal |  | 1 |
| [MouseWheel](events/M.md#ev-mousewheel) | unknown |  | 1 |
| [MovieFinished](events/M.md#ev-moviefinished) | unknown |  | 0 |

### N

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [NavPointCleared](events/N.md#ev-navpointcleared) | client-internal |  | 3 |
| [NavPointSet](events/N.md#ev-navpointset) | client-internal |  | 3 |
| [NetworkStatus](events/N.md#ev-networkstatus) | client-internal |  | 2 |
| [NewCustomerSurveyRequest](events/N.md#ev-newcustomersurveyrequest) | traced (direct) | ServerCustomerSurveyRequest | 2 |
| [NextFrame](events/N.md#ev-nextframe) | client-internal |  | 8 |
| [NWADV_HideUI](events/N.md#ev-nwadv-hideui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [NWADV_HunterShrine](events/N.md#ev-nwadv-huntershrine) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [NWADV_KillDeathRatio](events/N.md#ev-nwadv-killdeathratio) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [NWADV_MagicShrine](events/N.md#ev-nwadv-magicshrine) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [NWADV_MeleeShrine](events/N.md#ev-nwadv-meleeshrine) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [NWADV_MoodieBases](events/N.md#ev-nwadv-moodiebases) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [NWADV_ShowUI](events/N.md#ev-nwadv-showui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [NWADV_SkeechBases](events/N.md#ev-nwadv-skeechbases) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [NWADV_UpdateLevel](events/N.md#ev-nwadv-updatelevel) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [NWADV_UpdateProgress](events/N.md#ev-nwadv-updateprogress) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |

### O

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [ObjectiveTracker_ButtonAdded](events/O.md#ev-objectivetracker-buttonadded) | addon (Lua generic event) |  | 0 |
| [ObjectiveTracker_ExternalRequestRedraw](events/O.md#ev-objectivetracker-externalrequestredraw) | unknown |  | 1 |
| [ObjectiveTracker_NewAddOn](events/O.md#ev-objectivetracker-newaddon) | addon (Lua generic event) |  | 1 |
| [ObjectiveTracker_RemoveAddOn](events/O.md#ev-objectivetracker-removeaddon) | addon (Lua generic event) |  | 1 |
| [ObjectiveTracker_RequestParent](events/O.md#ev-objectivetracker-requestparent) | addon (Lua generic event) |  | 1 |
| [ObjectiveTracker_UpdateAddOn](events/O.md#ev-objectivetracker-updateaddon) | addon (Lua generic event) |  | 1 |
| [ObjectiveTrackerLoaded](events/O.md#ev-objectivetrackerloaded) | addon (Lua generic event) |  | 6 |
| [ObjectiveTrackerUpdated](events/O.md#ev-objectivetrackerupdated) | addon (Lua generic event) |  | 1 |
| [OnInstanceResetResult](events/O.md#ev-oninstanceresetresult) | traced (direct) | ServerInstanceResetFailed, ServerInstanceResetResult | 2 |
| [OpenAddons](events/O.md#ev-openaddons) | client-internal |  | 0 |
| [OpenCharacterCreate50Btn](events/O.md#ev-opencharactercreate50btn) | addon (Lua generic event) |  | 1 |
| [OpenCharacterCreateBtn](events/O.md#ev-opencharactercreatebtn) | addon (Lua generic event) |  | 2 |
| [OpenContentFinderToUnlock](events/O.md#ev-opencontentfindertounlock) | unknown |  | 1 |
| [OpenDailyLogin](events/O.md#ev-opendailylogin) | addon (Lua generic event) |  | 0 |
| [OpenOptions](events/O.md#ev-openoptions) | client-internal |  | 1 |
| [OpenQueueWindow](events/O.md#ev-openqueuewindow) | addon (Lua generic event) |  | 1 |
| [OpenSignature](events/O.md#ev-opensignature) | client-internal |  | 1 |
| [OpenStore](events/O.md#ev-openstore) | client-internal |  | 1 |
| [OpenStoreFromBanner](events/O.md#ev-openstorefrombanner) | client-internal |  | 1 |
| [OpenStoreLinkCategory](events/O.md#ev-openstorelinkcategory) | client-internal |  | 1 |
| [OpenStoreLinkSingle](events/O.md#ev-openstorelinksingle) | client-internal |  | 2 |
| [Options_UpdateActionBarTooltipLocation](events/O.md#ev-options-updateactionbartooltiplocation) | addon (Lua generic event) |  | 1 |
| [OptionsInterface_ShowPvpFlagWarningChanged](events/O.md#ev-optionsinterface-showpvpflagwarningchanged) | addon (Lua generic event) |  | 1 |
| [OptionsUpdated_Floaters](events/O.md#ev-optionsupdated-floaters) | addon (Lua generic event) |  | 1 |
| [OptionsUpdated_HUDInteract](events/O.md#ev-optionsupdated-hudinteract) | addon (Lua generic event) |  | 1 |
| [OptionsUpdated_HUDPreferences](events/O.md#ev-optionsupdated-hudpreferences) | addon (Lua generic event) |  | 6 |
| [OptionsUpdated_HUDTriggerTutorial](events/O.md#ev-optionsupdated-hudtriggertutorial) | addon (Lua generic event) |  | 1 |
| [OptionsUpdated_QuestTracker](events/O.md#ev-optionsupdated-questtracker) | addon (Lua generic event) |  | 4 |
| [OptionsUpdated_ShowTutorials](events/O.md#ev-optionsupdated-showtutorials) | addon (Lua generic event) |  | 1 |
| [OptionsUpdated_UnitFramesUpdated](events/O.md#ev-optionsupdated-unitframesupdated) | addon (Lua generic event) |  | 1 |
| [OverView_Loaded](events/O.md#ev-overview-loaded) | addon (Lua generic event) |  | 1 |
| [OverView_RequestParent](events/O.md#ev-overview-requestparent) | addon (Lua generic event) |  | 1 |
| [OwnedCommodityOrders](events/O.md#ev-ownedcommodityorders) | traced (direct) | ServerOwnedCommodityOrders | 2 |
| [OwnedItemAuctions](events/O.md#ev-owneditemauctions) | traced (direct) | ServerOwnedItemAuctions | 2 |

### P

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [P2PCancelTrade](events/P.md#ev-p2pcanceltrade) | traced (direct) | ServerChangeWorld, ServerP2PTradeResult | 1 |
| [P2PTradeChange](events/P.md#ev-p2ptradechange) | traced (direct) | ServerP2PTradeUpdateItem, ServerP2PTradeUpdateMoney, ServerP2PTradeItemRemoved | 1 |
| [P2PTradeCommit](events/P.md#ev-p2ptradecommit) | client-internal |  | 1 |
| [P2PTradeInvite](events/P.md#ev-p2ptradeinvite) | traced (direct) | ServerP2PTradeInvite | 3 |
| [P2PTradeResult](events/P.md#ev-p2ptraderesult) | traced (direct) | ServerP2PTradeResult | 1 |
| [P2PTradeWithTarget](events/P.md#ev-p2ptradewithtarget) | addon (Lua generic event) |  | 3 |
| [PartyBagItemAdded](events/P.md#ev-partybagitemadded) | unknown |  | 0 |
| [PartyBagItemAwarded](events/P.md#ev-partybagitemawarded) | unknown |  | 0 |
| [PartyBagItemRemoved](events/P.md#ev-partybagitemremoved) | unknown |  | 0 |
| [PartyBagItemTimerStarted](events/P.md#ev-partybagitemtimerstarted) | unknown |  | 0 |
| [PartyBagItemTimerStopped](events/P.md#ev-partybagitemtimerstopped) | unknown |  | 0 |
| [PartyBagItemTimerTick](events/P.md#ev-partybagitemtimertick) | unknown |  | 0 |
| [PartyBagItemUpdated](events/P.md#ev-partybagitemupdated) | unknown |  | 0 |
| [PartyBagSharedItemsChanged](events/P.md#ev-partybagshareditemschanged) | unknown |  | 0 |
| [PathAbilityUpdated](events/P.md#ev-pathabilityupdated) | addon (Lua generic event) |  | 1 |
| [PathChangeResult](events/P.md#ev-pathchangeresult) | traced (direct) | ServerPathChangeResult | 1 |
| [PathLevelUp](events/P.md#ev-pathlevelup) | traced (direct) | ServerPathUpdateXP | 2 |
| [PathUnlockResult](events/P.md#ev-pathunlockresult) | inferred from naming | (inferred) ServerPathUnlockResult | 1 |
| [PendingLootInteract](events/P.md#ev-pendinglootinteract) | client-internal |  | 0 |
| [PendingWorldRemovalCancel](events/P.md#ev-pendingworldremovalcancel) | traced (direct) | ServerChangeWorld, Msg_0x687, ServerPendingWorldRemovalCancel | 1 |
| [PendingWorldRemovalWarning](events/P.md#ev-pendingworldremovalwarning) | traced (direct) | ServerPendingWorldRemoval | 1 |
| [PersonaUpdateCharacterStats](events/P.md#ev-personaupdatecharacterstats) | client-internal |  | 5 |
| [PetCustomizationFailed](events/P.md#ev-petcustomizationfailed) | traced (direct) | ServerPetCustomisationFailed | 1 |
| [PetCustomizationUpdated](events/P.md#ev-petcustomizationupdated) | traced (direct) | ServerPetCustomisation | 1 |
| [PetDespawned](events/P.md#ev-petdespawned) | traced (direct) | ServerPetDespawned | 1 |
| [PetFlairCleared](events/P.md#ev-petflaircleared) | traced (direct) | ServerPetClearFlair | 0 |
| [PetFlairUnlocked](events/P.md#ev-petflairunlocked) | client-internal |  | 2 |
| [PetSpawned](events/P.md#ev-petspawned) | traced (direct) | ServerPetSpawned | 2 |
| [PetStanceChanged](events/P.md#ev-petstancechanged) | traced (direct) | ServerPetStanceChanged | 1 |
| [PL_TabChanged](events/P.md#ev-pl-tabchanged) | addon (Lua generic event) |  | 2 |
| [PL_ToggleAchievementWindow](events/P.md#ev-pl-toggleachievementwindow) | addon (Lua generic event) |  | 1 |
| [PL_ToggleChallengesWindow](events/P.md#ev-pl-togglechallengeswindow) | addon (Lua generic event) |  | 1 |
| [PL_TogglePlayerPath](events/P.md#ev-pl-toggleplayerpath) | addon (Lua generic event) |  | 1 |
| [PlayedTime](events/P.md#ev-playedtime) | client-internal |  | 1 |
| [PlayerCampCancel](events/P.md#ev-playercampcancel) | client-internal |  | 1 |
| [PlayerCampStart](events/P.md#ev-playercampstart) | client-internal |  | 1 |
| [PlayerChanged](events/P.md#ev-playerchanged) | traced (direct) | ServerPlayerChanged | 3 |
| [PlayerCreated](events/P.md#ev-playercreated) | inferred from naming | (inferred) ServerPlayerCreate | 2 |
| [PlayerCurrencyChanged](events/P.md#ev-playercurrencychanged) | unknown |  | 17 |
| [PlayerEnteredWorld](events/P.md#ev-playerenteredworld) | traced (direct) | ServerPlayerEnteredWorld | 3 |
| [PlayerEquippedItemChanged](events/P.md#ev-playerequippeditemchanged) | traced (direct) | ServerItemSwap | 6 |
| [PlayerLevelChange](events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger | 15 |
| [PlayerMovementSpeedUpdate](events/P.md#ev-playermovementspeedupdate) | client-internal |  | 1 |
| [PlayerPath_EpisodeRewardsLootedLog](events/P.md#ev-playerpath-episoderewardslootedlog) | addon (Lua generic event) |  | 0 |
| [PlayerPath_NotificationSent](events/P.md#ev-playerpath-notificationsent) | addon (Lua generic event) |  | 0 |
| [PlayerPathAdd](events/P.md#ev-playerpathadd) | traced (indirect) | ServerPathMissionActivate | 0 |
| [PlayerPathExplorerPlaceBeacon](events/P.md#ev-playerpathexplorerplacebeacon) | unknown |  | 0 |
| [PlayerPathExplorerPowerMapEntered](events/P.md#ev-playerpathexplorerpowermapentered) | traced (direct) | ServerPathExplorerPowerMapEntered | 1 |
| [PlayerPathExplorerPowerMapExited](events/P.md#ev-playerpathexplorerpowermapexited) | traced (direct) | ServerPathExplorerPowerMapExited | 2 |
| [PlayerPathExplorerPowerMapFailed](events/P.md#ev-playerpathexplorerpowermapfailed) | traced (direct) | ServerPathExplorerPowerMapFailed | 4 |
| [PlayerPathExplorerPowerMapStarted](events/P.md#ev-playerpathexplorerpowermapstarted) | traced (direct) | ServerPathExplorerPowerMapStarted | 4 |
| [PlayerPathExplorerPowerMapWaiting](events/P.md#ev-playerpathexplorerpowermapwaiting) | traced (direct) | ServerPathExplorerPowerMapWaiting | 2 |
| [PlayerPathExplorerScavengerHuntStarted](events/P.md#ev-playerpathexplorerscavengerhuntstarted) | unknown |  | 2 |
| [PlayerPathExplorerZoneChange](events/P.md#ev-playerpathexplorerzonechange) | unknown |  | 0 |
| [PlayerPathMissionActivate](events/P.md#ev-playerpathmissionactivate) | inferred from naming | (inferred) ServerPathMissionActivate | 3 |
| [PlayerPathMissionAdvanced](events/P.md#ev-playerpathmissionadvanced) | traced (direct) | ServerPathMissionAdvanced | 1 |
| [PlayerPathMissionComplete](events/P.md#ev-playerpathmissioncomplete) | client-internal |  | 2 |
| [PlayerPathMissionCompleteSound](events/P.md#ev-playerpathmissioncompletesound) | traced (indirect) | ServerPathMissionUpdate | 0 |
| [PlayerPathMissionDeactivate](events/P.md#ev-playerpathmissiondeactivate) | unknown |  | 3 |
| [PlayerPathMissionUnlocked](events/P.md#ev-playerpathmissionunlocked) | traced (direct) | ServerPathMissionActivate | 2 |
| [PlayerPathMissionUnlockedSound](events/P.md#ev-playerpathmissionunlockedsound) | traced (direct) | ServerPathMissionActivate | 0 |
| [PlayerPathMissionUpdate](events/P.md#ev-playerpathmissionupdate) | traced (direct) | ServerQuestSpellShortcut, ServerPathSoldierHoldoutEnd, ServerPathMissionActivate … | 6 |
| [PlayerPathRefresh](events/P.md#ev-playerpathrefresh) | traced (direct) | ServerPathRefresh, ServerPathSetCurrentEpisode, ServerChangeWorld … | 3 |
| [PlayerPathRewardAvailable](events/P.md#ev-playerpathrewardavailable) | traced (indirect) | ServerPathMissionUpdate | 0 |
| [PlayerPathScientistScanBotCooldown](events/P.md#ev-playerpathscientistscanbotcooldown) | traced (direct) | ServerPathScientistScanbotState | 2 |
| [PlayerPathScientistScanBotDeployed](events/P.md#ev-playerpathscientistscanbotdeployed) | traced (direct) | ServerPathScientistScanbotState | 2 |
| [PlayerPathScientistScanBotDespawned](events/P.md#ev-playerpathscientistscanbotdespawned) | traced (direct) | ServerPathScientistScanbotState | 2 |
| [PlayerPathScientistScanData](events/P.md#ev-playerpathscientistscandata) | client-internal |  | 1 |
| [PlayerPathScientistScanEnd](events/P.md#ev-playerpathscientistscanend) | unknown |  | 0 |
| [PlayerPathScientistScanStart](events/P.md#ev-playerpathscientistscanstart) | unknown |  | 0 |
| [PlayerPathShow](events/P.md#ev-playerpathshow) | client-internal |  | 1 |
| [PlayerPathShow_NoHide](events/P.md#ev-playerpathshow-nohide) | addon (Lua generic event) |  | 1 |
| [PlayerPathSoldierNewWhackAMoleBurrows](events/P.md#ev-playerpathsoldiernewwhackamoleburrows) | traced (direct) | ServerPathSoliderWhackAMoleBurrows | 1 |
| [PlayerPathUpdate](events/P.md#ev-playerpathupdate) | unknown |  | 0 |
| [PlayerPortraitMessage](events/P.md#ev-playerportraitmessage) | unknown |  | 0 |
| [PlayerRealmName](events/P.md#ev-playerrealmname) | client-internal |  | 1 |
| [PlayerResurrected](events/P.md#ev-playerresurrected) | addon (Lua generic event) |  | 5 |
| [PlayerTicketSetSelection](events/P.md#ev-playerticketsetselection) | unknown |  | 1 |
| [PlayerTitleChange](events/P.md#ev-playertitlechange) | traced (direct) | ServerTitleSet, Msg_0x939 | 2 |
| [PlayerTitleUpdate](events/P.md#ev-playertitleupdate) | traced (direct) | ServerTitles | 1 |
| [PlugPreviewClose](events/P.md#ev-plugpreviewclose) | unknown |  | 1 |
| [PlugPreviewOpen](events/P.md#ev-plugpreviewopen) | unknown |  | 1 |
| [PopulateClueUI](events/P.md#ev-populateclueui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PopupText_ShowEpisodeAlert](events/P.md#ev-popuptext-showepisodealert) | addon (Lua generic event) |  | 1 |
| [PopupText_ShowPathAlert](events/P.md#ev-popuptext-showpathalert) | addon (Lua generic event) |  | 1 |
| [PostCommodityOrderResult](events/P.md#ev-postcommodityorderresult) | traced (direct) | ServerCommodityOrderResult | 2 |
| [PostItemAuctionResult](events/P.md#ev-postitemauctionresult) | traced (direct) | ServerAuctionPostResult | 2 |
| [Pregame_CharacterSelected](events/P.md#ev-pregame-characterselected) | addon (Lua generic event) |  | 1 |
| [Pregame_CreationToSelection](events/P.md#ev-pregame-creationtoselection) | addon (Lua generic event) |  | 1 |
| [PremiumSystemUpdate](events/P.md#ev-premiumsystemupdate) | unknown |  | 3 |
| [PremiumTierChanged](events/P.md#ev-premiumtierchanged) | client-internal |  | 14 |
| [PrereqFailureMessage](events/P.md#ev-prereqfailuremessage) | client-internal |  | 1 |
| [PreviousActionBar](events/P.md#ev-previousactionbar) | unknown |  | 0 |
| [PrimalMatrixUpdated](events/P.md#ev-primalmatrixupdated) | traced (direct) | Msg_0x6DF | 1 |
| [ProfessionAchievementUpdated](events/P.md#ev-professionachievementupdated) | traced (direct) | ServerAchievementUpdate | 2 |
| [ProfessionsLoaded](events/P.md#ev-professionsloaded) | traced (direct) | ServerProfessionsLoad | 0 |
| [ProfessionUpdated](events/P.md#ev-professionupdated) | traced (direct) | ServerTradeskillRelearnCooldown, ServerProfessionsLoad, ServerProfessionUpdate … | 0 |
| [ProgressClickHighlightTime](events/P.md#ev-progressclickhighlighttime) | client-internal |  | 1 |
| [ProgressClickWindowCompletionLevel](events/P.md#ev-progressclickwindowcompletionlevel) | client-internal |  | 1 |
| [ProgressClickWindowDisplay](events/P.md#ev-progressclickwindowdisplay) | client-internal |  | 1 |
| [ProgressLogLoaded](events/P.md#ev-progresslogloaded) | addon (Lua generic event) |  | 0 |
| [Protogames_EventTally](events/P.md#ev-protogames-eventtally) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [Protogames_PersonalPoint](events/P.md#ev-protogames-personalpoint) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PTRCharacterCopyQueued](events/P.md#ev-ptrcharactercopyqueued) | inferred from naming | (inferred) ServerPtrCharacterCopyQueued | 1 |
| [PublicEventBombDropped](events/P.md#ev-publiceventbombdropped) | traced (direct) | ServerPublicEventBombDropped | 1 |
| [PublicEventBombStatus](events/P.md#ev-publiceventbombstatus) | traced (direct) | ServerPublicEventBombStatus | 1 |
| [PublicEventCleared](events/P.md#ev-publiceventcleared) | client-internal |  | 1 |
| [PublicEventEnd](events/P.md#ev-publiceventend) | inferred from naming | (inferred) ServerPublicEventEnd | 6 |
| [PublicEventInitiateVote](events/P.md#ev-publiceventinitiatevote) | traced (direct) | ServerPublicEventVoteInitate, ServerPublicEventDetailedVoteInitiate | 1 |
| [PublicEventLeave](events/P.md#ev-publiceventleave) | inferred from naming | (inferred) ServerPublicEventLeave | 4 |
| [PublicEventLiveStatsUpdate](events/P.md#ev-publiceventlivestatsupdate) | client-internal |  | 2 |
| [PublicEventLocationAdded](events/P.md#ev-publiceventlocationadded) | client-internal |  | 2 |
| [PublicEventLocationRemoved](events/P.md#ev-publiceventlocationremoved) | client-internal |  | 2 |
| [PublicEventObjectiveJoinedMessage](events/P.md#ev-publiceventobjectivejoinedmessage) | client-internal |  | 1 |
| [PublicEventObjectiveLocationAdded](events/P.md#ev-publiceventobjectivelocationadded) | client-internal |  | 2 |
| [PublicEventObjectiveLocationRemoved](events/P.md#ev-publiceventobjectivelocationremoved) | client-internal |  | 2 |
| [PublicEventObjectiveStartMessage](events/P.md#ev-publiceventobjectivestartmessage) | traced (direct) | ServerPublicEventObjectiveStart | 1 |
| [PublicEventObjectiveUpdate](events/P.md#ev-publiceventobjectiveupdate) | inferred from naming | (inferred) ServerPublicEventObjectiveUpdate | 4 |
| [PublicEventStart](events/P.md#ev-publiceventstart) | inferred from naming | (inferred) ServerPublicEventStart | 8 |
| [PublicEventStatsUpdate](events/P.md#ev-publiceventstatsupdate) | inferred from naming | (inferred) ServerPublicEventStatsUpdate | 1 |
| [PublicEventUnitUpdate](events/P.md#ev-publiceventunitupdate) | traced (direct) | ServerPublicEventUnitAdd, ServerPublicEventUnitUpdate | 0 |
| [PublicEventUpdate](events/P.md#ev-publiceventupdate) | client-internal |  | 1 |
| [PublicEventVoteEnded](events/P.md#ev-publiceventvoteended) | traced (direct) | ServerPublicEventVoteEnd | 1 |
| [PublicEventVoteTallied](events/P.md#ev-publiceventvotetallied) | traced (direct) | ServerPublicEventVoteTally | 1 |
| [PurchaseConfirmed](events/P.md#ev-purchaseconfirmed) | unknown |  | 1 |
| [PveRatingUpdated](events/P.md#ev-pveratingupdated) | traced (direct) | ServerPveRatingUpdate | 0 |
| [PVP_BG_HALLS_ROUND_WINNER](events/P.md#ev-pvp-bg-halls-round-winner) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_CTF_FlagCollected](events/P.md#ev-pvp-ctf-flagcollected) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_CTF_FlagDropped](events/P.md#ev-pvp-ctf-flagdropped) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_CTF_FlagRecovered](events/P.md#ev-pvp-ctf-flagrecovered) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_CTF_FlagSocketed](events/P.md#ev-pvp-ctf-flagsocketed) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_CTF_FlagSpawned](events/P.md#ev-pvp-ctf-flagspawned) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_CTF_FlagStolen](events/P.md#ev-pvp-ctf-flagstolen) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_CTF_FlagStolenDroppedCollected](events/P.md#ev-pvp-ctf-flagstolendroppedcollected) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_CTF_NeutralDespawned](events/P.md#ev-pvp-ctf-neutraldespawned) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_HTL_CaptureModifier](events/P.md#ev-pvp-htl-capturemodifier) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_HTL_PrepPhase](events/P.md#ev-pvp-htl-prepphase) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_HTL_Respawn](events/P.md#ev-pvp-htl-respawn) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PvP_HTL_TimeToBeat](events/P.md#ev-pvp-htl-timetobeat) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [PVPDeathmatchPoolUpdated](events/P.md#ev-pvpdeathmatchpoolupdated) | traced (direct) | ServerMatchingMatchPvpPoolUpdated | 2 |
| [PvpKillNotification](events/P.md#ev-pvpkillnotification) | traced (direct) | ServerMatchingPvpKillNotification | 1 |
| [PVPMatchFinished](events/P.md#ev-pvpmatchfinished) | traced (direct) | ServerMatchingMatchPvpFinished | 2 |
| [PVPMatchStateUpdated](events/P.md#ev-pvpmatchstateupdated) | traced (direct) | ServerMatchingMatchPvpStateInitial, ServerMatchingMatchPvpStateUpdated | 1 |
| [PVPMatchTeamInfoUpdated](events/P.md#ev-pvpmatchteaminfoupdated) | traced (direct) | ServerMatchingPvpTeamInfoUpdate | 0 |
| [PvpRatingUpdated](events/P.md#ev-pvpratingupdated) | traced (direct) | ServerPvpRatingUpdate, ServerMatchingPvpRatingUpdated | 0 |

### Q

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [QueryBeginClickStick](events/Q.md#ev-querybeginclickstick) | unknown |  | 0 |
| [QueryBeginDragDrop](events/Q.md#ev-querybegindragdrop) | unknown |  | 0 |
| [QueryCursor](events/Q.md#ev-querycursor) | unknown |  | 0 |
| [QueryDragDrop](events/Q.md#ev-querydragdrop) | unknown |  | 0 |
| [QuestCalloutToggle](events/Q.md#ev-questcallouttoggle) | client-internal |  | 0 |
| [QuestFloater](events/Q.md#ev-questfloater) | traced (indirect) | ServerQuestStateChange | 1 |
| [QuestGetCurrentQuestId](events/Q.md#ev-questgetcurrentquestid) | unknown |  | 0 |
| [QuestHighlightChanged](events/Q.md#ev-questhighlightchanged) | client-internal |  | 1 |
| [QuestInit](events/Q.md#ev-questinit) | traced (direct) | ServerQuestInit | 3 |
| [QuestLog_ToggleLongQuestText](events/Q.md#ev-questlog-togglelongquesttext) | unknown |  | 1 |
| [QuestObjectiveUpdated](events/Q.md#ev-questobjectiveupdated) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate | 6 |
| [QuestPeriodicReset](events/Q.md#ev-questperiodicreset) | traced (direct) | ServerQuestPeriodicReset | 0 |
| [QuestShareFloater](events/Q.md#ev-questsharefloater) | unknown |  | 1 |
| [QuestStateChanged](events/Q.md#ev-queststatechanged) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestStateChange | 7 |
| [QuestTrackedChanged](events/Q.md#ev-questtrackedchanged) | client-internal |  | 2 |
| [QueueFinished](events/Q.md#ev-queuefinished) | inferred from naming | (inferred) ServerQueueFinish | 1 |
| [QueueStatus](events/Q.md#ev-queuestatus) | inferred from naming | (inferred) ServerMatchingQueueStatus, ServerQueueStatus | 2 |

### R

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [RaidInfoResponse](events/R.md#ev-raidinforesponse) | inferred from naming | (inferred) ServerRaidInfoResponse | 1 |
| [RapidTransportResult](events/R.md#ev-rapidtransportresult) | unknown |  | 0 |
| [RealmBack](events/R.md#ev-realmback) | client-internal |  | 1 |
| [RealmBroadcast](events/R.md#ev-realmbroadcast) | inferred from naming | (inferred) ServerRealmBroadcast | 1 |
| [RealmBroadcastTierHigh](events/R.md#ev-realmbroadcasttierhigh) | traced (direct) | ServerRealmBroadcast | 1 |
| [RealmBroadcastTierMedium](events/R.md#ev-realmbroadcasttiermedium) | traced (direct) | ServerRealmBroadcast | 1 |
| [RealmFirstAchievementAnnounce](events/R.md#ev-realmfirstachievementannounce) | traced (direct) | ServerRealmFirstAchievement | 0 |
| [RealmListChanged](events/R.md#ev-realmlistchanged) | inferred from naming | (inferred) ServerRealmList | 1 |
| [RealmTransferFlags](events/R.md#ev-realmtransferflags) | client-internal |  | 0 |
| [RealmTransferResult](events/R.md#ev-realmtransferresult) | inferred from naming | (inferred) ServerRealmTransferResult | 1 |
| [RealmTrasnferResult](events/R.md#ev-realmtrasnferresult) | unknown |  | 0 |
| [RecallShardChanged](events/R.md#ev-recallshardchanged) | unknown |  | 0 |
| [RecruitmentDemands](events/R.md#ev-recruitmentdemands) | traced (direct) | ServerRecruitmentGuildDemands | 0 |
| [RecruitmentDescription](events/R.md#ev-recruitmentdescription) | traced (direct) | ServerRecruitmentGuildDescription | 0 |
| [RecruitmentDetailedGuildInfo](events/R.md#ev-recruitmentdetailedguildinfo) | traced (indirect) | ServerRecruitmentGuildDetails | 0 |
| [RecruitmentDetailedInfoRequestsUnblocked](events/R.md#ev-recruitmentdetailedinforequestsunblocked) | unknown |  | 0 |
| [RecruitmentGuildsList](events/R.md#ev-recruitmentguildslist) | traced (direct) | ServerRecruitmentGuildsList | 0 |
| [RecruitmentGuildsUpdated](events/R.md#ev-recruitmentguildsupdated) | traced (direct) | ServerRecruitmentGuildsUpdate, ServerRecruitmentGuildsRecruiters | 0 |
| [RecruitmentMinLevel](events/R.md#ev-recruitmentminlevel) | traced (direct) | ServerRecruitmentGuildMinLevel | 0 |
| [RecruitmentUnsubscribed](events/R.md#ev-recruitmentunsubscribed) | client-internal |  | 0 |
| [RefreshHealthCeiling](events/R.md#ev-refreshhealthceiling) | traced (direct) | Msg_0x93F | 0 |
| [RefreshHealthFloor](events/R.md#ev-refreshhealthfloor) | traced (direct) | Msg_0x940 | 0 |
| [RefreshHealthShieldBar](events/R.md#ev-refreshhealthshieldbar) | traced (direct) | ServerPlayerHealthUpdate, ServerEntityStatUpdateFloat, ServerEntityHealthUpdate … | 0 |
| [RefreshInventoryBags](events/R.md#ev-refreshinventorybags) | client-internal |  | 0 |
| [RefreshMail](events/R.md#ev-refreshmail) | traced (indirect) | ServerMailResult, ServerMailTakeAttachment | 1 |
| [RefreshOptionsDialog](events/R.md#ev-refreshoptionsdialog) | unknown |  | 0 |
| [RemoveCCState](events/R.md#ev-removeccstate) | client-internal |  | 0 |
| [RemoveCCStateStun](events/R.md#ev-removeccstatestun) | traced (indirect) | ServerEntityCCStateRemove | 3 |
| [RemoveSpellShortcut](events/R.md#ev-removespellshortcut) | traced (direct) | ServerQuestSpellShortcut | 0 |
| [RepairItemCompleted](events/R.md#ev-repairitemcompleted) | traced (direct) | Msg_0x14D | 0 |
| [ReportPlayerComplete](events/R.md#ev-reportplayercomplete) | unknown |  | 0 |
| [ReputationBoundryWarning](events/R.md#ev-reputationboundrywarning) | client-internal |  | 0 |
| [ReputationChanged](events/R.md#ev-reputationchanged) | client-internal |  | 2 |
| [ReputationLevel](events/R.md#ev-reputationlevel) | client-internal |  | 0 |
| [RequestContinueOffer](events/R.md#ev-requestcontinueoffer) | addon (Lua generic event) |  | 1 |
| [RequestContinueShopping](events/R.md#ev-requestcontinueshopping) | unknown |  | 1 |
| [RequestConvertDialog](events/R.md#ev-requestconvertdialog) | addon (Lua generic event) |  | 0 |
| [RequestFullDialogPrompt](events/R.md#ev-requestfulldialogprompt) | addon (Lua generic event) |  | 2 |
| [RequestFullDialogSpinner](events/R.md#ev-requestfulldialogspinner) | addon (Lua generic event) |  | 2 |
| [RequestHeaderDisplay](events/R.md#ev-requestheaderdisplay) | addon (Lua generic event) |  | 1 |
| [RequestSalvageAll](events/R.md#ev-requestsalvageall) | addon (Lua generic event) |  | 1 |
| [RequestShowPvpFlagWarningState](events/R.md#ev-requestshowpvpflagwarningstate) | addon (Lua generic event) |  | 1 |
| [RequestTopupDialog](events/R.md#ev-requesttopupdialog) | addon (Lua generic event) |  | 2 |
| [ResolutionChanged](events/R.md#ev-resolutionchanged) | client-internal |  | 4 |
| [ResourceConversionClose](events/R.md#ev-resourceconversionclose) | client (NPC interaction) | NPC interaction ConvertItem close, ConvertRep close | 1 |
| [ResourceConversionOpen](events/R.md#ev-resourceconversionopen) | client (NPC interaction) | NPC interaction ConvertItem open, ConvertRep open | 1 |
| [RewardRotationsUpdated](events/R.md#ev-rewardrotationsupdated) | traced (direct) | ServerRewardRotations | 0 |
| [RewardTrackActive](events/R.md#ev-rewardtrackactive) | traced (direct) | ServerRewardTrackUpdate | 4 |
| [RewardTracksLoaded](events/R.md#ev-rewardtracksloaded) | traced (direct) | ServerRewardTracksReload | 0 |
| [RewardTrackUpdated](events/R.md#ev-rewardtrackupdated) | traced (indirect) | ServerRewardTrackUpdate | 4 |
| [RuneSlotAdded](events/R.md#ev-runeslotadded) | unknown |  | 0 |
| [RuneSlotCleared](events/R.md#ev-runeslotcleared) | unknown |  | 0 |
| [RuneSlotRerolled](events/R.md#ev-runeslotrerolled) | unknown |  | 0 |
| [RuneTooltip](events/R.md#ev-runetooltip) | unknown |  | 1 |

### S

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [SalvageItemRequested](events/S.md#ev-salvageitemrequested) | unknown |  | 0 |
| [SalvageKeyRequiresConfirm](events/S.md#ev-salvagekeyrequiresconfirm) | client-internal |  | 1 |
| [SaveModules](events/S.md#ev-savemodules) | unknown |  | 0 |
| [ScanBotCooldownComplete](events/S.md#ev-scanbotcooldowncomplete) | unknown |  | 1 |
| [ScientistExperimentationResult](events/S.md#ev-scientistexperimentationresult) | client-internal |  | 1 |
| [ScriptResurrect](events/S.md#ev-scriptresurrect) | traced (direct) | Msg_0x160 | 1 |
| [Select_SetModel](events/S.md#ev-select-setmodel) | addon (Lua generic event) |  | 1 |
| [SelectCharacter](events/S.md#ev-selectcharacter) | addon (Lua generic event) |  | 1 |
| [ServiceTokenCastResult](events/S.md#ev-servicetokencastresult) | unknown |  | 0 |
| [ServiceTokenClosed_CharacterCustomization](events/S.md#ev-servicetokenclosed-charactercustomization) | unknown |  | 1 |
| [ServiceTokenClosed_Community](events/S.md#ev-servicetokenclosed-community) | unknown |  | 1 |
| [ServiceTokenClosed_Costumes](events/S.md#ev-servicetokenclosed-costumes) | unknown |  | 1 |
| [ServiceTokenClosed_PlayerPath](events/S.md#ev-servicetokenclosed-playerpath) | unknown |  | 1 |
| [ServiceTokenClosed_RenameCommunity](events/S.md#ev-servicetokenclosed-renamecommunity) | unknown |  | 1 |
| [ServiceTokenClosed_RuneCrafting](events/S.md#ev-servicetokenclosed-runecrafting) | unknown |  | 1 |
| [SetNavPointFailed](events/S.md#ev-setnavpointfailed) | client-internal |  | 1 |
| [SetPlayerPath](events/S.md#ev-setplayerpath) | traced (direct) | ServerPathInitialise | 5 |
| [SetProgressClickTimes](events/S.md#ev-setprogressclicktimes) | client-internal |  | 1 |
| [SettlerBuildResult](events/S.md#ev-settlerbuildresult) | traced (direct) | ServerPathSettlerBuildResult | 1 |
| [SettlerBuildStatusUpdate](events/S.md#ev-settlerbuildstatusupdate) | traced (direct) | ServerPathSettlerBuildStatus | 1 |
| [SettlerHubClose](events/S.md#ev-settlerhubclose) | client (NPC interaction) | NPC interaction SettlerImprovement close | 1 |
| [SettlerHubReward](events/S.md#ev-settlerhubreward) | traced (direct) | ServerPathSettlerHubReward | 1 |
| [SettlerHubUpdated](events/S.md#ev-settlerhubupdated) | traced (direct) | ServerPathSettlerHubUpdate | 1 |
| [SettlerInfrastructureAdvanced](events/S.md#ev-settlerinfrastructureadvanced) | unknown |  | 0 |
| [SettlerInfrastructureComplete](events/S.md#ev-settlerinfrastructurecomplete) | traced (direct) | ServerPathSettlerInfrastructureComplete | 0 |
| [SettlerInfrastructureStarted](events/S.md#ev-settlerinfrastructurestarted) | traced (direct) | ServerPathSettlerInfrastructureStarted | 0 |
| [SettlerInfrastructureUpdated](events/S.md#ev-settlerinfrastructureupdated) | inferred from naming | (inferred) ServerPathSettlerInfrastructureUpdated | 0 |
| [SettlerNotifyUse](events/S.md#ev-settlernotifyuse) | inferred from naming | (inferred) ServerPathSettlerNotifyUse | 0 |
| [ShieldsOverloaded](events/S.md#ev-shieldsoverloaded) | client-internal |  | 0 |
| [ShinyTooltip](events/S.md#ev-shinytooltip) | unknown |  | 1 |
| [ShowActionBarShortcut](events/S.md#ev-showactionbarshortcut) | traced (direct) | Msg_0x16B, ServerShowActionBar, ServerChangeWorld | 3 |
| [ShowActionBarShortcutDocked](events/S.md#ev-showactionbarshortcutdocked) | addon (Lua generic event) |  | 1 |
| [ShowBank](events/S.md#ev-showbank) | client (NPC interaction) | NPC interaction Bank open | 2 |
| [ShowClueUI](events/S.md#ev-showclueui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [ShowCredits](events/S.md#ev-showcredits) | client-internal |  | 1 |
| [ShowDialog](events/S.md#ev-showdialog) | addon (Lua generic event) |  | 3 |
| [ShowDye](events/S.md#ev-showdye) | client (NPC interaction) | NPC interaction Dye open | 1 |
| [ShowFraudReminder](events/S.md#ev-showfraudreminder) | client-internal |  | 1 |
| [ShowGachaUI](events/S.md#ev-showgachaui) | client-internal |  | 1 |
| [ShowIncapacitationBar](events/S.md#ev-showincapacitationbar) | unknown |  | 1 |
| [ShowInstanceGameModeDialog](events/S.md#ev-showinstancegamemodedialog) | traced (indirect) | ServerShowInstanceGameModeDialog | 1 |
| [ShowInstanceRestrictedDialog](events/S.md#ev-showinstancerestricteddialog) | traced (direct) | ServerShowInstanceRestrictedDialog | 1 |
| [ShowInstanceWaitingDialog](events/S.md#ev-showinstancewaitingdialog) | unknown |  | 0 |
| [ShowInventory](events/S.md#ev-showinventory) | client-internal |  | 1 |
| [ShowItemInDressingRoom](events/S.md#ev-showitemindressingroom) | client-internal |  | 1 |
| [ShowLocOnWorldMap](events/S.md#ev-showloconworldmap) | client-internal |  | 1 |
| [ShowNearestRapidTransportNode](events/S.md#ev-shownearestrapidtransportnode) | addon (Lua generic event) |  | 1 |
| [ShowNeedsFunds](events/S.md#ev-showneedsfunds) | addon (Lua generic event) |  | 2 |
| [ShowPremiumPage](events/S.md#ev-showpremiumpage) | addon (Lua generic event) |  | 1 |
| [ShowPurchaseReminder](events/S.md#ev-showpurchasereminder) | client-internal |  | 1 |
| [ShowQuestLog](events/S.md#ev-showquestlog) | client-internal |  | 2 |
| [ShowRealmBank](events/S.md#ev-showrealmbank) | client (NPC interaction) | NPC interaction SharedRealmBank open | 1 |
| [ShowResurrectDialog](events/S.md#ev-showresurrectdialog) | traced (indirect) | ServerResurrectionShow | 7 |
| [ShowTutorial](events/S.md#ev-showtutorial) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [ShuttlePromptClose](events/S.md#ev-shuttlepromptclose) | client (NPC interaction) | NPC interaction Shuttle close | 0 |
| [SliderBarChanged](events/S.md#ev-sliderbarchanged) | unknown |  | 0 |
| [SliderBarChanging](events/S.md#ev-sliderbarchanging) | unknown |  | 0 |
| [SocialWindowHasBeenClosed](events/S.md#ev-socialwindowhasbeenclosed) | addon (Lua generic event) |  | 0 |
| [SoldierHoldoutDeath](events/S.md#ev-soldierholdoutdeath) | traced (direct) | ServerPathSoldierHoldoutDeath | 1 |
| [SoldierHoldoutEnd](events/S.md#ev-soldierholdoutend) | traced (direct) | ServerPathSoldierHoldoutEnd | 2 |
| [SoldierHoldoutNextWave](events/S.md#ev-soldierholdoutnextwave) | traced (direct) | ServerPathSoldierHoldOutNextWave | 2 |
| [SoldierHoldoutStatus](events/S.md#ev-soldierholdoutstatus) | traced (direct) | ServerPathSoldierHoldoutStatus | 4 |
| [SpecChanged](events/S.md#ev-specchanged) | traced (direct) | ServerSpecChanged | 1 |
| [SpellCastFailed](events/S.md#ev-spellcastfailed) | traced (indirect) | ServerSpellReflect | 1 |
| [SpellCastWithServiceToken](events/S.md#ev-spellcastwithservicetoken) | traced (indirect) | ServerSpellCastResult | 1 |
| [SpinnerChanged](events/S.md#ev-spinnerchanged) | unknown |  | 0 |
| [SpinnerChanging](events/S.md#ev-spinnerchanging) | unknown |  | 0 |
| [SplineHintObjectEnd](events/S.md#ev-splinehintobjectend) | client-internal |  | 0 |
| [SplitItemStack](events/S.md#ev-splititemstack) | client-internal |  | 1 |
| [SprintEnergyUpdated](events/S.md#ev-sprintenergyupdated) | traced (indirect) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger | 1 |
| [SprintStateUpdated](events/S.md#ev-sprintstateupdated) | traced (direct) | ServerSpellFinish, ServerSpellCastResult, ServerSpellConfirmCast … | 1 |
| [StalkerWoundsUpdate](events/S.md#ev-stalkerwoundsupdate) | unknown |  | 0 |
| [StanceChanged](events/S.md#ev-stancechanged) | traced (direct) | ServerStanceChanged | 1 |
| [StartSpellThreshold](events/S.md#ev-startspellthreshold) | inferred from naming | (inferred) ServerSpellThresholdStart | 1 |
| [StopTalkingCommDisplay](events/S.md#ev-stoptalkingcommdisplay) | addon (Lua generic event) |  | 1 |
| [StoreBannersReady](events/S.md#ev-storebannersready) | client-internal |  | 2 |
| [StoreCatalogReady](events/S.md#ev-storecatalogready) | traced (direct) | ServerStoreFinalise | 4 |
| [StoreCatalogUpdated](events/S.md#ev-storecatalogupdated) | traced (direct) | Msg_0x989 | 1 |
| [StoreClosed](events/S.md#ev-storeclosed) | traced (indirect) | ServerChangeWorld, ServerForceKick, ServerLogout | 1 |
| [StoreCompleteOrderVirtualCurrencyPackageResult](events/S.md#ev-storecompleteordervirtualcurrencypackageresult) | traced (direct) | Msg_0x990 | 0 |
| [StoreError](events/S.md#ev-storeerror) | traced (direct) | Msg_0x98A | 1 |
| [StoreLinksRefresh](events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise | 23 |
| [StorePurchaseHistoryReady](events/S.md#ev-storepurchasehistoryready) | traced (direct) | Msg_0x98E | 1 |
| [StorePurchaseOfferResult](events/S.md#ev-storepurchaseofferresult) | client-internal |  | 1 |
| [StorePurchaseVirtualCurrencyPackageResult](events/S.md#ev-storepurchasevirtualcurrencypackageresult) | traced (direct) | Msg_0x991 | 1 |
| [StoreRealCurrencyPurchaseHistoryReady](events/S.md#ev-storerealcurrencypurchasehistoryready) | unknown |  | 1 |
| [StoryPanelDialog_Hide](events/S.md#ev-storypaneldialog-hide) | traced (direct) | ServerStoryPanelHide, ServerCinematicComplete, ServerCinematicCamera | 1 |
| [StoryPanelDialog_Show](events/S.md#ev-storypaneldialog-show) | client-internal |  | 1 |
| [StringCopiedToClipboard](events/S.md#ev-stringcopiedtoclipboard) | unknown |  | 0 |
| [StunVGPressed](events/S.md#ev-stunvgpressed) | client-internal |  | 1 |
| [SubscriptionExpired](events/S.md#ev-subscriptionexpired) | client-internal |  | 1 |
| [SubZoneChanged](events/S.md#ev-subzonechanged) | client-internal |  | 9 |
| [SuggestedContent_ShowMatch](events/S.md#ev-suggestedcontent-showmatch) | addon (Lua generic event) |  | 1 |
| [SuggestedMenuResult](events/S.md#ev-suggestedmenuresult) | addon (Lua generic event) |  | 2 |
| [SupplySatchelClosed](events/S.md#ev-supplysatchelclosed) | addon (Lua generic event) |  | 1 |
| [SupplySatchelOpen](events/S.md#ev-supplysatchelopen) | addon (Lua generic event) |  | 1 |
| [SupportTicketSubmitted](events/S.md#ev-supportticketsubmitted) | unknown |  | 0 |
| [SystemKeyDown](events/S.md#ev-systemkeydown) | unknown |  | 2 |

### T

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [TalentRespecPointsChanged](events/T.md#ev-talentrespecpointschanged) | unknown |  | 0 |
| [TalentsChanged](events/T.md#ev-talentschanged) | unknown |  | 0 |
| [TargetedByUnit](events/T.md#ev-targetedbyunit) | traced (direct) | ServerEntityThreatUpdate, ServerEntityTargetUnit | 0 |
| [TargetThreatListUpdated](events/T.md#ev-targetthreatlistupdated) | unknown |  | 0 |
| [TargetUnitChanged](events/T.md#ev-targetunitchanged) | client-internal |  | 4 |
| [TaxiWindowClose](events/T.md#ev-taxiwindowclose) | client (NPC interaction) | NPC interaction FlightPathSettler close, FlightPathNew close | 1 |
| [Test_MouseReturnSignal](events/T.md#ev-test-mousereturnsignal) | addon (Lua generic event) |  | 0 |
| [TextMessage](events/T.md#ev-textmessage) | unknown |  | 0 |
| [TickClaimCount](events/T.md#ev-tickclaimcount) | client-internal |  | 1 |
| [TicketToBugDialog](events/T.md#ev-tickettobugdialog) | addon (Lua generic event) |  | 1 |
| [ToggleAbilitiesWindow](events/T.md#ev-toggleabilitieswindow) | client (NPC interaction) | NPC interaction Trainer open | 2 |
| [ToggleAccountInventoryWindow](events/T.md#ev-toggleaccountinventorywindow) | client-internal |  | 1 |
| [ToggleAchievementWindow](events/T.md#ev-toggleachievementwindow) | client-internal |  | 1 |
| [ToggleAuctionList](events/T.md#ev-toggleauctionlist) | client-internal |  | 0 |
| [ToggleAuctionWindow](events/T.md#ev-toggleauctionwindow) | client (NPC interaction) | NPC interaction ItemAuctionhouse open | 1 |
| [ToggleBank](events/T.md#ev-togglebank) | unknown |  | 1 |
| [ToggleBlockBarsVisibility](events/T.md#ev-toggleblockbarsvisibility) | addon (Lua generic event) |  | 0 |
| [ToggleChallengeOptions](events/T.md#ev-togglechallengeoptions) | unknown |  | 1 |
| [ToggleChallengesWindow](events/T.md#ev-togglechallengeswindow) | client-internal |  | 1 |
| [ToggleCharacterWindow](events/T.md#ev-togglecharacterwindow) | client-internal |  | 2 |
| [ToggleCodex](events/T.md#ev-togglecodex) | client-internal |  | 1 |
| [ToggleCollectiblesWindow](events/T.md#ev-togglecollectibleswindow) | client-internal |  | 1 |
| [ToggleContractsWindow](events/T.md#ev-togglecontractswindow) | client-internal |  | 1 |
| [ToggleCREDDExchangeWindow](events/T.md#ev-togglecreddexchangewindow) | client (NPC interaction) | NPC interaction CREDDExchange open | 1 |
| [ToggleErrorDialog](events/T.md#ev-toggleerrordialog) | client-internal |  | 1 |
| [ToggleFramerate](events/T.md#ev-toggleframerate) | client-internal |  | 1 |
| [ToggleGalacticArchiveWindow](events/T.md#ev-togglegalacticarchivewindow) | addon (Lua generic event) |  | 1 |
| [ToggleGhostModeMap](events/T.md#ev-toggleghostmodemap) | client-internal |  | 2 |
| [ToggleGroupFinder](events/T.md#ev-togglegroupfinder) | client-internal |  | 1 |
| [ToggleGroupSharedBag](events/T.md#ev-togglegroupsharedbag) | unknown |  | 0 |
| [ToggleGroupsWindow](events/T.md#ev-togglegroupswindow) | unknown |  | 0 |
| [ToggleGuild](events/T.md#ev-toggleguild) | client-internal |  | 1 |
| [ToggleHoloWardrobeWindow](events/T.md#ev-toggleholowardrobewindow) | client-internal |  | 1 |
| [ToggleInventory](events/T.md#ev-toggleinventory) | client-internal |  | 1 |
| [ToggleItemContextMenu](events/T.md#ev-toggleitemcontextmenu) | client-internal |  | 1 |
| [ToggleLeaderboardsWindow](events/T.md#ev-toggleleaderboardswindow) | client-internal |  | 1 |
| [ToggleLevelUpUnlocks](events/T.md#ev-togglelevelupunlocks) | unknown |  | 1 |
| [ToggleLevelUpUnlockWindow](events/T.md#ev-togglelevelupunlockwindow) | client-internal |  | 1 |
| [ToggleListingsFromAuctionHouse](events/T.md#ev-togglelistingsfromauctionhouse) | addon (Lua generic event) |  | 1 |
| [ToggleListingsFromCommodities](events/T.md#ev-togglelistingsfromcommodities) | unknown |  | 1 |
| [ToggleListingsFromCREDD](events/T.md#ev-togglelistingsfromcredd) | addon (Lua generic event) |  | 1 |
| [ToggleMacrosWindow](events/T.md#ev-togglemacroswindow) | client-internal |  | 1 |
| [ToggleMailWindow](events/T.md#ev-togglemailwindow) | client-internal |  | 1 |
| [ToggleMarketplaceWindow](events/T.md#ev-togglemarketplacewindow) | client (NPC interaction) | NPC interaction CommodityMarketplace open | 1 |
| [ToggleNonCombatAbilitiesWindow](events/T.md#ev-togglenoncombatabilitieswindow) | client-internal |  | 1 |
| [ToggleNonCombatSpellbook](events/T.md#ev-togglenoncombatspellbook) | unknown |  | 1 |
| [TogglePlayerTicketWindow](events/T.md#ev-toggleplayerticketwindow) | unknown |  | 1 |
| [TogglePrimalMatrix](events/T.md#ev-toggleprimalmatrix) | client-internal |  | 1 |
| [ToggleProgressLog](events/T.md#ev-toggleprogresslog) | unknown |  | 1 |
| [ToggleQuestLog](events/T.md#ev-togglequestlog) | client-internal |  | 1 |
| [ToggleQuestOptions](events/T.md#ev-togglequestoptions) | unknown |  | 1 |
| [ToggleRealmBank](events/T.md#ev-togglerealmbank) | unknown |  | 1 |
| [ToggleReputationInterface](events/T.md#ev-togglereputationinterface) | client-internal |  | 1 |
| [ToggleShowChallenges](events/T.md#ev-toggleshowchallenges) | unknown |  | 1 |
| [ToggleShowContracts](events/T.md#ev-toggleshowcontracts) | unknown |  | 1 |
| [ToggleShowPathMissions](events/T.md#ev-toggleshowpathmissions) | unknown |  | 1 |
| [ToggleShowPathOptions](events/T.md#ev-toggleshowpathoptions) | unknown |  | 1 |
| [ToggleShowPublicEvents](events/T.md#ev-toggleshowpublicevents) | unknown |  | 1 |
| [ToggleShowQuests](events/T.md#ev-toggleshowquests) | unknown |  | 1 |
| [ToggleSocialWindow](events/T.md#ev-togglesocialwindow) | client-internal |  | 1 |
| [ToggleStuckWindow](events/T.md#ev-togglestuckwindow) | client-internal |  | 1 |
| [ToggleTradeskillInventoryFromBag](events/T.md#ev-toggletradeskillinventoryfrombag) | addon (Lua generic event) |  | 1 |
| [ToggleTradeskills](events/T.md#ev-toggletradeskills) | client-internal |  | 1 |
| [ToggleTradeSkillsInventory](events/T.md#ev-toggletradeskillsinventory) | client-internal |  | 1 |
| [ToggleWelcomeWindow](events/T.md#ev-togglewelcomewindow) | client-internal |  | 1 |
| [ToggleWhoWindow](events/T.md#ev-togglewhowindow) | client-internal |  | 1 |
| [ToggleZoneMap](events/T.md#ev-togglezonemap) | client-internal |  | 1 |
| [TopLevelWindowMove](events/T.md#ev-toplevelwindowmove) | unknown |  | 2 |
| [TradeskillAchievementComplete](events/T.md#ev-tradeskillachievementcomplete) | traced (direct) | ServerAchievementInit, ServerAchievementUpdate | 0 |
| [TradeskillAchievementUpdate](events/T.md#ev-tradeskillachievementupdate) | traced (direct) | ServerAchievementInit, ServerAchievementUpdate | 1 |
| [TradeskillEngravingStationClose](events/T.md#ev-tradeskillengravingstationclose) | client (NPC interaction) | NPC interaction EngravingStation close | 1 |
| [TradeskillEngravingStationOpen](events/T.md#ev-tradeskillengravingstationopen) | client (NPC interaction) | NPC interaction EngravingStation open | 1 |
| [TradeSkillFloater](events/T.md#ev-tradeskillfloater) | client-internal |  | 2 |
| [TradeskillLearnedFromTHOR](events/T.md#ev-tradeskilllearnedfromthor) | addon (Lua generic event) |  | 1 |
| [TradeSkills_Crafting](events/T.md#ev-tradeskills-crafting) | unknown |  | 0 |
| [TradeSkills_Learned](events/T.md#ev-tradeskills-learned) | client-internal |  | 1 |
| [TradeSkills_Show](events/T.md#ev-tradeskills-show) | unknown |  | 0 |
| [TradeSkills_UpdateQuantities](events/T.md#ev-tradeskills-updatequantities) | unknown |  | 0 |
| [TradeSkillsBreakdown_Show](events/T.md#ev-tradeskillsbreakdown-show) | unknown |  | 0 |
| [TradeSkillSigilResult](events/T.md#ev-tradeskillsigilresult) | traced (direct) | ServerTradeskillSigilResult | 1 |
| [TradeSkillsItemBreakdown_BreakCompleted](events/T.md#ev-tradeskillsitembreakdown-breakcompleted) | unknown |  | 0 |
| [TransferDestinationRealmList](events/T.md#ev-transferdestinationrealmlist) | inferred from naming | (inferred) ServerRealmList, ServerTransferDestinationRealmList | 1 |
| [TreeDoubleClick](events/T.md#ev-treedoubleclick) | unknown |  | 0 |
| [TreeNodeCollapse](events/T.md#ev-treenodecollapse) | unknown |  | 0 |
| [TreeNodeExpand](events/T.md#ev-treenodeexpand) | unknown |  | 0 |
| [TreeSelectionChanged](events/T.md#ev-treeselectionchanged) | unknown |  | 0 |
| [TreeSelectionChanging](events/T.md#ev-treeselectionchanging) | unknown |  | 0 |
| [TriggerDemoOptions](events/T.md#ev-triggerdemooptions) | client-internal |  | 1 |
| [TrustedIPListReady](events/T.md#ev-trustediplistready) | client-internal |  | 1 |
| [Tutorial_CalloutClosed](events/T.md#ev-tutorial-calloutclosed) | addon (Lua generic event) |  | 1 |
| [Tutorial_HideCallout](events/T.md#ev-tutorial-hidecallout) | addon (Lua generic event) |  | 1 |
| [Tutorial_RequestUIAnchor](events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  | 30 |
| [Tutorial_ShowCallout](events/T.md#ev-tutorial-showcallout) | addon (Lua generic event) |  | 1 |
| [TutorialPlaybackEnded](events/T.md#ev-tutorialplaybackended) | inferred from naming | (inferred) ServerTutorial | 1 |

### U

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [UDE](events/U.md#ev-ude) | unknown |  | 0 |
| [UI_EffectiveLevelChanged](events/U.md#ev-ui-effectivelevelchanged) | traced (indirect) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger | 1 |
| [UI_EnergyChanged](events/U.md#ev-ui-energychanged) | unknown |  | 0 |
| [UI_HealthChanged](events/U.md#ev-ui-healthchanged) | traced (direct) | ServerPlayerHealthUpdate, ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger | 0 |
| [UI_LevelChanged](events/U.md#ev-ui-levelchanged) | traced (indirect) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger | 1 |
| [UI_XPBonusAwarded](events/U.md#ev-ui-xpbonusawarded) | unknown |  | 0 |
| [UI_XPBonusUpdated](events/U.md#ev-ui-xpbonusupdated) | unknown |  | 0 |
| [UI_XPChanged](events/U.md#ev-ui-xpchanged) | traced (indirect) | ServerExperienceGained, ServerPlayerCreate | 1 |
| [UnavailableMail](events/U.md#ev-unavailablemail) | traced (direct) | ServerMailUnavailable | 1 |
| [UnitActivationTypeChanged](events/U.md#ev-unitactivationtypechanged) | traced (indirect) | ServerEntityHealthUpdate | 2 |
| [UnitCreated](events/U.md#ev-unitcreated) | client-internal |  | 5 |
| [UnitDestroyed](events/U.md#ev-unitdestroyed) | traced (direct) | ServerLootGrant, ServerChangeWorld, ServerEntityDestroy | 7 |
| [UnitEnteredCombat](events/U.md#ev-unitenteredcombat) | inferred from naming | (inferred) ServerUnitEnteredCombat | 12 |
| [UnitEvaded](events/U.md#ev-unitevaded) | traced (direct) | Msg_0x897 | 1 |
| [UnitGibbed](events/U.md#ev-unitgibbed) | client-internal |  | 1 |
| [UnitGroupChanged](events/U.md#ev-unitgroupchanged) | traced (direct) | ServerEntityGroupAssociation | 0 |
| [UnitGuildNameplateChanged](events/U.md#ev-unitguildnameplatechanged) | traced (direct) | ServerUnitGuildNameplateChanged | 1 |
| [UnitLevelChanged](events/U.md#ev-unitlevelchanged) | client-internal |  | 3 |
| [UnitMemberOfGuildChange](events/U.md#ev-unitmemberofguildchange) | traced (direct) | ServerUnitMemberOfGuildChange | 1 |
| [UnitMiniMapMarkerChanged](events/U.md#ev-unitminimapmarkerchanged) | traced (direct) | Msg_0x88A, Msg_0x8AC | 2 |
| [UnitNameChanged](events/U.md#ev-unitnamechanged) | traced (direct) | Msg_0x8CC, Msg_0x939 | 2 |
| [UnitOcclusionChanged](events/U.md#ev-unitocclusionchanged) | unknown |  | 0 |
| [UnitPvpFlagsChanged](events/U.md#ev-unitpvpflagschanged) | traced (direct) | ServerPvpCooldownClear, ServerPvpCooldownUpdate, ServerUnitPvpStateChange | 3 |
| [UnitTextBubbleCreate](events/U.md#ev-unittextbubblecreate) | traced (indirect) | ServerStoryTextUnit | 2 |
| [UnitTextBubblesDestroyed](events/U.md#ev-unittextbubblesdestroyed) | client-internal |  | 2 |
| [UnitTitleChanged](events/U.md#ev-unittitlechanged) | traced (direct) | ServerTitleSet, Msg_0x939 | 1 |
| [UnlockCostumeItem](events/U.md#ev-unlockcostumeitem) | inferred from naming | (inferred) ServerCostumeItemUnlock | 0 |
| [UnTargetedByUnit](events/U.md#ev-untargetedbyunit) | traced (direct) | ServerEntityThreatUpdate, ServerEntityTargetUnit | 0 |
| [UpdateCCStateStun](events/U.md#ev-updateccstatestun) | traced (indirect) | ServerEntityCCStateRemove | 1 |
| [UpdateGearScore](events/U.md#ev-updategearscore) | traced (direct) | Msg_0x1A6 | 0 |
| [UpdateHeaderDisplay](events/U.md#ev-updateheaderdisplay) | addon (Lua generic event) |  | 1 |
| [UpdateInventory](events/U.md#ev-updateinventory) | unknown |  | 14 |
| [UpdatePathXp](events/U.md#ev-updatepathxp) | traced (direct) | ServerPathUpdateXP | 5 |
| [UpdateRecent](events/U.md#ev-updaterecent) | addon (Lua generic event) |  | 1 |
| [UpdateResurrectDialog](events/U.md#ev-updateresurrectdialog) | traced (direct) | ServerResurrectionUpdate | 1 |
| [UpdateRewardProperties](events/U.md#ev-updaterewardproperties) | client-internal |  | 3 |
| [UpdateRuneSets](events/U.md#ev-updaterunesets) | addon (Lua generic event) |  | 1 |
| [UpdateSoldierBuild](events/U.md#ev-updatesoldierbuild) | client-internal |  | 1 |
| [UpdateSpellThreshold](events/U.md#ev-updatespellthreshold) | inferred from naming | (inferred) ServerSpellThresholdUpdate | 1 |

### V

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [Vacuum](events/V.md#ev-vacuum) | client-internal |  | 0 |
| [VanityPetUnlocked](events/V.md#ev-vanitypetunlocked) | traced (direct) | ServerUnlockVanityPet | 0 |
| [VarChange_ZoneName](events/V.md#ev-varchange-zonename) | unknown |  | 1 |
| [VendorInvokedWindow](events/V.md#ev-vendorinvokedwindow) | addon (Lua generic event) |  | 0 |
| [VendorItemsUpdated](events/V.md#ev-vendoritemsupdated) | inferred from naming | (inferred) ServerVendorItemsUpdated | 1 |

### W

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [WakeHereServiceTokenCompleted](events/W.md#ev-wakehereservicetokencompleted) | unknown |  | 0 |
| [WalletUpdate](events/W.md#ev-walletupdate) | traced (direct) | ServerWalletUpdate | 0 |
| [WarPartyBankerClose](events/W.md#ev-warpartybankerclose) | client (NPC interaction) | NPC interaction WarPartyBank close | 0 |
| [WarPartyBankerOpen](events/W.md#ev-warpartybankeropen) | client (NPC interaction) | NPC interaction WarPartyBank open | 1 |
| [WarPartyBattleClose](events/W.md#ev-warpartybattleclose) | traced (indirect) | ServerHousingOwnership, ServerHousingNeighbourUpdate | 2 |
| [WarPartyBattleOpen](events/W.md#ev-warpartybattleopen) | unknown |  | 2 |
| [WarPartyBossTokensUpdated](events/W.md#ev-warpartybosstokensupdated) | traced (direct) | ServerWarPartyBossTokens | 1 |
| [WarPartyMatchResults](events/W.md#ev-warpartymatchresults) | traced (direct) | ServerWarPartyMatchResults | 1 |
| [WarPartyRegistrarClose](events/W.md#ev-warpartyregistrarclose) | client (NPC interaction) | NPC interaction WarPartyRegistrar close | 0 |
| [WarPartyRegistrarOpen](events/W.md#ev-warpartyregistraropen) | client (NPC interaction) | NPC interaction WarPartyRegistrar open | 0 |
| [WarplotBattleStateChanged](events/W.md#ev-warplotbattlestatechanged) | unknown |  | 1 |
| [WelcomeWindow_Closed](events/W.md#ev-welcomewindow-closed) | addon (Lua generic event) |  | 1 |
| [WelcomeWindow_EnableTab](events/W.md#ev-welcomewindow-enabletab) | addon (Lua generic event) |  | 1 |
| [WelcomeWindow_Loaded](events/W.md#ev-welcomewindow-loaded) | addon (Lua generic event) |  | 1 |
| [WelcomeWindow_Open](events/W.md#ev-welcomewindow-open) | unknown |  | 1 |
| [WelcomeWindow_RequestParent](events/W.md#ev-welcomewindow-requestparent) | addon (Lua generic event) |  | 1 |
| [WelcomeWindow_RequestTabChange](events/W.md#ev-welcomewindow-requesttabchange) | addon (Lua generic event) |  | 1 |
| [WelcomeWindow_TabContent](events/W.md#ev-welcomewindow-tabcontent) | addon (Lua generic event) |  | 1 |
| [WelcomeWindow_TabSelected](events/W.md#ev-welcomewindow-tabselected) | addon (Lua generic event) |  | 1 |
| [WelcomeWindow_Toggle](events/W.md#ev-welcomewindow-toggle) | unknown |  | 1 |
| [WhitevaleAdvResource](events/W.md#ev-whitevaleadvresource) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [WhitevaleAdvShow](events/W.md#ev-whitevaleadvshow) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent | 1 |
| [WhoResponse](events/W.md#ev-whoresponse) | inferred from naming | (inferred) ServerWhoResponse | 1 |
| [WindowClosed](events/W.md#ev-windowclosed) | unknown |  | 0 |
| [WindowGainedFocus](events/W.md#ev-windowgainedfocus) | unknown |  | 0 |
| [WindowHide](events/W.md#ev-windowhide) | unknown |  | 0 |
| [WindowKeyDown](events/W.md#ev-windowkeydown) | unknown |  | 0 |
| [WindowKeyEscape](events/W.md#ev-windowkeyescape) | unknown |  | 0 |
| [WindowKeyReturn](events/W.md#ev-windowkeyreturn) | unknown |  | 0 |
| [WindowKeyTab](events/W.md#ev-windowkeytab) | unknown |  | 0 |
| [WindowLoad](events/W.md#ev-windowload) | unknown |  | 0 |
| [WindowLostFocus](events/W.md#ev-windowlostfocus) | unknown |  | 0 |
| [WindowManagementAdd](events/W.md#ev-windowmanagementadd) | addon (Lua generic event) |  | 1 |
| [WindowManagementReady](events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  | 62 |
| [WindowManagementRegister](events/W.md#ev-windowmanagementregister) | addon (Lua generic event) |  | 1 |
| [WindowManagementRegisterd](events/W.md#ev-windowmanagementregisterd) | addon (Lua generic event) |  | 0 |
| [WindowManagementRemove](events/W.md#ev-windowmanagementremove) | addon (Lua generic event) |  | 1 |
| [WindowManagementUpdate](events/W.md#ev-windowmanagementupdate) | addon (Lua generic event) |  | 3 |
| [WindowMove](events/W.md#ev-windowmove) | unknown |  | 0 |
| [WindowShow](events/W.md#ev-windowshow) | unknown |  | 0 |
| [WindowSizeChanged](events/W.md#ev-windowsizechanged) | unknown |  | 0 |
| [WindowToFront](events/W.md#ev-windowtofront) | unknown |  | 0 |
| [WindowTransitionComplete](events/W.md#ev-windowtransitioncomplete) | unknown |  | 0 |
| [WorkOrderLocate](events/W.md#ev-workorderlocate) | traced (indirect) | ServerQuestStateChange, ServerQuestObjectiveUpdate | 1 |
| [WorldLocationOnScreen](events/W.md#ev-worldlocationonscreen) | unknown |  | 0 |
| [WrangleCreature](events/W.md#ev-wranglecreature) | unknown |  | 0 |

### Z

| Event | Trigger | Server message(s) / trigger | Registered by |
|---|---|---|---|
| [ZoneCompletionUpdated](events/Z.md#ev-zonecompletionupdated) | traced (direct) | ServerPlayerEnteredWorld, ServerChallengeUpdate, ServerDatacubeUpdateList … | 0 |
| [ZoneMap_OpenMapToPublicEvent](events/Z.md#ev-zonemap-openmaptopublicevent) | addon (Lua generic event) |  | 1 |
| [ZoneMap_OpenMapToQuest](events/Z.md#ev-zonemap-openmaptoquest) | addon (Lua generic event) |  | 1 |
| [ZoneMap_TimeOutCityDirectionEvent](events/Z.md#ev-zonemap-timeoutcitydirectionevent) | addon (Lua generic event) |  | 1 |
| [ZoneMapPing](events/Z.md#ev-zonemapping) | traced (direct) | Msg_0x45A | 1 |
| [ZoneMapPlayerIndicatorUpdated](events/Z.md#ev-zonemapplayerindicatorupdated) | client-internal |  | 2 |
| [ZoneMapUpdateHexGroup](events/Z.md#ev-zonemapupdatehexgroup) | traced (direct) | ServerMapUpdateHexGroup | 1 |
| [ZoneMapWindowChange](events/Z.md#ev-zonemapwindowchange) | client-internal |  | 0 |
| [ZoneMapWindowModeChange](events/Z.md#ev-zonemapwindowmodechange) | client-internal |  | 2 |
