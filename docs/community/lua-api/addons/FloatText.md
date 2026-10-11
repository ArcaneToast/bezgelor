# FloatText

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

World-space combat and notification floaters (damage, heals, misses, XP, path XP, cast errors, zone names, realm broadcasts) plus FloatTextPanel center-screen alerts for quests, achievements, entitlements and public events.

*Files:* `FloatText.lua`, `FloatTextPanel.lua`, `FloatTextPanel.xml`, `TestFloatTextForms.xml`, `toc.xml` · 2077 lines of Lua

## Server-driven state it needs

- DamageOrHealingDone(caster, target, eDamageType, nDamage, nShieldDamaged, nAbsorption, bCritical), AttackMissed, UnitEvaded, CombatMomentum, FloaterMultiHit/MultiHeal/Transference
- ExperienceGained(eReason, unitTarget, strText, fDelay, nAmount), ElderPointsGained, UpdatePathXp, FactionFloater
- SpellCastFailed(eMessageType, eCastResult, unitTarget, unitSource, strMessage), GenericError(eError, strMessage), PrereqFailureMessage
- RealmBroadcastTierHigh/Medium, SubZoneChanged, QuestFloater, EpisodeStateChanged, AchievementGranted, PublicEventEnd

## Notable logic

- Floaters are queued through Float_RequestShowTextFloater to MessageManager, which calls CombatFloater.ShowTextFloater
- Damage to the controlled unit, the mount or the player's pets uses the 'player damaged' style; everything is gated on the ui.showCombatFloater console variable

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [AchievementGranted](../events/A.md#ev-achievementgranted) | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [ActionBarNonSpellShortcutAddFailed](../events/A.md#ev-actionbarnonspellshortcutaddfailed) | client-internal |  |
| [AlertAchievement](../events/A.md#ev-alertachievement) | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [AlertTitle](../events/A.md#ev-alerttitle) | client-internal |  |
| [AttackMissed](../events/A.md#ev-attackmissed) | client-internal |  |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [ChannelUpdate_Loot](../events/C.md#ev-channelupdate-loot) | traced (indirect) | ServerChannelUpdateLoot, ServerItemAdd, ServerItemStackCountUpdate |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [CombatLogCCState](../events/C.md#ev-combatlogccstate) | inferred from naming | ServerCombatLog |
| [CombatLogImmunity](../events/C.md#ev-combatlogimmunity) | traced (indirect) | ServerCombatLog |
| [CombatMomentum](../events/C.md#ev-combatmomentum) | client-internal |  |
| [CountdownTick](../events/C.md#ev-countdowntick) | traced (indirect) | ServerResurrectionState, Msg_0x63F |
| [DamageOrHealingDone](../events/D.md#ev-damageorhealingdone) | traced (direct) | ServerPlayerHealthUpdate |
| [Death](../events/D.md#ev-death) | unknown |  |
| [ElderPointsGained](../events/E.md#ev-elderpointsgained) | traced (direct) | Msg_0x1A4 |
| [EpisodeStateChanged](../events/E.md#ev-episodestatechanged) | client-internal |  |
| [ExperienceGained](../events/E.md#ev-experiencegained) | inferred from naming | ServerExperienceGained |
| [FactionFloater](../events/F.md#ev-factionfloater) | client-internal |  |
| [FloaterMultiHeal](../events/F.md#ev-floatermultiheal) | client-internal |  |
| [FloaterMultiHit](../events/F.md#ev-floatermultihit) | client-internal |  |
| [FloaterTransference](../events/F.md#ev-floatertransference) | traced (indirect) | ServerCombatLog |
| [GenericError](../events/G.md#ev-genericerror) | traced (direct) | ServerGenericError, Msg_0x110, ServerHousingResult |
| [GenericEvent_GenericError](../events/G.md#ev-genericevent-genericerror) | inferred from naming | ServerGenericError |
| [GenericFloater](../events/G.md#ev-genericfloater) | traced (direct) | ServerGenericFloaterLocalised, ServerGenericFloaterString, ServerGenericFloaterComplex |
| [HintArrowDistanceUpdate](../events/H.md#ev-hintarrowdistanceupdate) | client-internal |  |
| [OptionsUpdated_Floaters](../events/O.md#ev-optionsupdated-floaters) | addon (Lua generic event) |  |
| [PlayerPathMissionUnlocked](../events/P.md#ev-playerpathmissionunlocked) | traced (direct) | ServerPathMissionActivate |
| [PlayerPathMissionUpdate](../events/P.md#ev-playerpathmissionupdate) | traced (direct) | ServerQuestSpellShortcut, ServerPathSoldierHoldoutEnd, ServerPathMissionActivate |
| [PrereqFailureMessage](../events/P.md#ev-prereqfailuremessage) | client-internal |  |
| [ProfessionAchievementUpdated](../events/P.md#ev-professionachievementupdated) | traced (direct) | ServerAchievementUpdate |
| [PublicEventEnd](../events/P.md#ev-publiceventend) | inferred from naming | ServerPublicEventEnd |
| [PublicEventObjectiveJoinedMessage](../events/P.md#ev-publiceventobjectivejoinedmessage) | client-internal |  |
| [PublicEventObjectiveStartMessage](../events/P.md#ev-publiceventobjectivestartmessage) | traced (direct) | ServerPublicEventObjectiveStart |
| [QuestFloater](../events/Q.md#ev-questfloater) | traced (indirect) | ServerQuestStateChange |
| [QuestInit](../events/Q.md#ev-questinit) | traced (direct) | ServerQuestInit |
| [QuestShareFloater](../events/Q.md#ev-questsharefloater) | unknown |  |
| [RealmBroadcastTierHigh](../events/R.md#ev-realmbroadcasttierhigh) | traced (direct) | ServerRealmBroadcast |
| [RealmBroadcastTierMedium](../events/R.md#ev-realmbroadcasttiermedium) | traced (direct) | ServerRealmBroadcast |
| [SettlerHubReward](../events/S.md#ev-settlerhubreward) | traced (direct) | ServerPathSettlerHubReward |
| [SpellCastFailed](../events/S.md#ev-spellcastfailed) | traced (indirect) | ServerSpellReflect |
| [SubZoneChanged](../events/S.md#ev-subzonechanged) | client-internal |  |
| [ToggleFramerate](../events/T.md#ev-toggleframerate) | client-internal |  |
| [TradeSkillFloater](../events/T.md#ev-tradeskillfloater) | client-internal |  |
| [UnitEvaded](../events/U.md#ev-unitevaded) | traced (direct) | Msg_0x897 |
| [UpdatePathXp](../events/U.md#ev-updatepathxp) | traced (direct) | ServerPathUpdateXP |

## Events it fires (Event_FireGenericEvent)

[FloatTextPanel_ToggleAchievementWindow](../events/F.md#ev-floattextpanel-toggleachievementwindow), [FloatTextPanel_ToggleTechTreeWindow](../events/F.md#ev-floattextpanel-toggletechtreewindow), [Float_RequestShowTextFloater](../events/F.md#ev-float-requestshowtextfloater), [PlayerPath_NotificationSent](../events/P.md#ev-playerpath-notificationsent), [PopupText_ShowEpisodeAlert](../events/P.md#ev-popuptext-showepisodealert), [PopupText_ShowPathAlert](../events/P.md#ev-popuptext-showpathalert)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Achievement](../libraries/Achievement.md) | [GetTradeskillLayout](../libraries/Achievement.md#m-gettradeskilllayout) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 63 |  |
| [Apollo](../libraries/Apollo.md) | [GetTextWidth](../libraries/Apollo.md#fn-gettextwidth) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [LoadSprites](../libraries/Apollo.md#fn-loadsprites) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 46 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 9 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 7 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 9 |  |
| [CombatFloater](../libraries/CombatFloater.md) | [AddDigitSpriteSet](../libraries/CombatFloater.md#fn-adddigitspriteset) | 6 |  |
| [CombatFloater](../libraries/CombatFloater.md) | [AddTextBGSprite](../libraries/CombatFloater.md#fn-addtextbgsprite) | 5 |  |
| [CombatFloater](../libraries/CombatFloater.md) | [SetMaxFloaterCount](../libraries/CombatFloater.md#fn-setmaxfloatercount) | 1 |  |
| [CombatFloater](../libraries/CombatFloater.md) | [SetMaxFloaterPerUnitCount](../libraries/CombatFloater.md#fn-setmaxfloaterperunitcount) | 1 |  |
| [CombatFloater](../libraries/CombatFloater.md) | [ShowTextFloater](../libraries/CombatFloater.md#fn-showtextfloater) | 19 |  |
| [Episode](../libraries/Episode.md) | [IsTaskOnly](../libraries/Episode.md#m-istaskonly) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetControlledUnit](../libraries/GameLib.md#fn-getcontrolledunit) | 21 |  |
| [GameLib](../libraries/GameLib.md) | [GetFrameRate](../libraries/GameLib.md#fn-getframerate) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGameTime](../libraries/GameLib.md#fn-getgametime) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerMountUnit](../libraries/GameLib.md#fn-getplayermountunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerTaxiUnit](../libraries/GameLib.md#fn-getplayertaxiunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsCharacterLoaded](../libraries/GameLib.md#fn-ischaracterloaded) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsControlledUnit](../libraries/GameLib.md#fn-iscontrolledunit) | 4 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 10 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 36 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 2 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 2 |  |
| [Money](../libraries/Money.md) | [GetTypeString](../libraries/Money.md#m-gettypestring) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 8 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetEpisode](../libraries/QuestLib.md#fn-getepisode) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 5 |  |
| [Unit](../libraries/Unit.md) | [GetUnitOwner](../libraries/Unit.md#m-getunitowner) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInCCState](../libraries/Unit.md#m-isinccstate) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 43 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 17 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 5 |  |
| [Window](../libraries/Window.md) | [GetTextColor](../libraries/Window.md#m-gettextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 4 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 8 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 14 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 11 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 15 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 5 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (14), `WindowKeyDown` (3), `EditBoxChanged` (2), `ButtonCheck` (1), `ButtonUncheck` (1)
