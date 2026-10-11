# Message index

[README](README.md) · [Structures](structs.md) · [Layout notes](layout-notes.md) · [Unknown messages](unknown-messages.md) · [messages.json](messages.json)

All 1132 messages the client registers, grouped by feature family. *Items* is the number of top-level items in the layout (per direction for messages registered in both directions). Unnamed messages are listed as `Unknown_0xNNNN` under *Unidentified*.

| Family | Messages |
|---|---|
| [Login & Realm](#login-realm) | 60 |
| [Entities](#entities) | 50 |
| [Abilities & Spells](#abilities-spells) | 74 |
| [Combat](#combat) | 14 |
| [Items](#items) | 20 |
| [Loot](#loot) | 14 |
| [Quests & Story](#quests-story) | 43 |
| [Paths](#paths) | 61 |
| [Achievements](#achievements) | 4 |
| [Reputation](#reputation) | 3 |
| [Groups](#groups) | 32 |
| [Chat](#chat) | 34 |
| [Friendship](#friendship) | 48 |
| [Guilds](#guilds) | 58 |
| [Housing](#housing) | 46 |
| [Mail](#mail) | 13 |
| [Trading](#trading) | 13 |
| [Marketplace](#marketplace) | 24 |
| [Storefront](#storefront) | 7 |
| [Account](#account) | 47 |
| [Tradeskills](#tradeskills) | 22 |
| [Costumes](#costumes) | 10 |
| [Pets](#pets) | 12 |
| [Matching & PvP](#matching-pvp) | 59 |
| [Public Events](#public-events) | 28 |
| [Instances](#instances) | 14 |
| [Rewards](#rewards) | 24 |
| [World & Map](#world-map) | 20 |
| [Cinematics](#cinematics) | 40 |
| [Social & Info](#social-info) | 16 |
| [Options & UI](#options-ui) | 15 |
| [Support](#support) | 8 |
| [Miscellaneous](#miscellaneous) | 5 |
| [Unidentified](#unidentified) | 194 |

<a id="login-realm"></a>
## Login & Realm

Details: [families/login-realm.md](families/login-realm.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0003 | [ServerHello](families/login-realm.md#0x0003) | S→C C→S | 11 / 11 | emulator-verified |
| 0x0036 | [ServerMaxCharacterLevelAchieved](families/login-realm.md#0x0036) | S→C | 1 | oracle-verified |
| 0x0076 | [ServerAuthEncrypted](families/login-realm.md#0x0076) | S→C | 2 | hand-documented |
| 0x0092 | [ServerLogoutUpdate](families/login-realm.md#0x0092) | S→C | 3 | emulator-verified |
| 0x00bf | [ClientLogoutRequest](families/login-realm.md#0x00bf) | C→S | 1 | emulator-verified |
| 0x00c0 | [ClientLogoutConfirm](families/login-realm.md#0x00c0) | C→S | 0 | emulator-verified |
| 0x00dc | [ServerCharacterCreate](families/login-realm.md#0x00dc) | S→C | 3 | emulator-verified |
| 0x00e6 | [ServerCharacterDeleteResult](families/login-realm.md#0x00e6) | S→C | 2 | emulator-verified |
| 0x00e7 | [ServerCharacterDisabled](families/login-realm.md#0x00e7) | S→C | 2 | emulator-verified |
| 0x0116 | [ServerCharacterDeletedInfo](families/login-realm.md#0x0116) | S→C | 2 | emulator-verified |
| 0x0117 | [ServerCharacterList](families/login-realm.md#0x0117) | S→C | 15 | emulator-verified |
| 0x0141 | [ClientRapidTransport](families/login-realm.md#0x0141) | C→S | 2 | emulator-verified |
| 0x014b | [ServerCharacterRenameResult](families/login-realm.md#0x014b) | S→C | 3 | emulator-verified |
| 0x0162 | [ServerCharacterSelectFail](families/login-realm.md#0x0162) | S→C | 1 | emulator-verified |
| 0x0241 | [ClientPregameKeepAlive](families/login-realm.md#0x0241) | C→S | 0 | emulator-verified |
| 0x0244 | [ClientEncrypted](families/login-realm.md#0x0244) | C→S | 2 | hand-documented |
| 0x025b | [ClientCharacterCreate](families/login-realm.md#0x025b) | C→S | 8 | emulator-verified |
| 0x025c | [ClientPacked](families/login-realm.md#0x025c) | C→S | 2 | hand-documented |
| 0x033d | [ServerSubscriptionInfo](families/login-realm.md#0x033d) | S→C | 3 | emulator-verified |
| 0x0352 | [ClientCharacterDelete](families/login-realm.md#0x0352) | C→S | 1 | emulator-verified |
| 0x036a | [ServerForceKick](families/login-realm.md#0x036a) | S→C | 1 | emulator-verified |
| 0x038c | [ClientPackedWorld](families/login-realm.md#0x038c) | C→S | 3 | hand-documented |
| 0x03db | [ServerRealmInfo](families/login-realm.md#0x03db) | S→C | 8 | emulator-verified |
| 0x03dc | [ServerRealmEncrypted](families/login-realm.md#0x03dc) | S→C | 2 | hand-documented |
| 0x03e1 | [ServerRealmBroadcast](families/login-realm.md#0x03e1) | S→C | 2 | emulator-verified |
| 0x03ee | [ClientGetRealmTransferDestinations](families/login-realm.md#0x03ee) | C→S | 1 | emulator-verified |
| 0x0467 | [ServerGroupUpdatePlayerRealm](families/login-realm.md#0x0467) | S→C | 5 | oracle-verified |
| 0x058f | [ClientHelloRealm](families/login-realm.md#0x058f) | C→S | 5 | emulator-verified |
| 0x0591 | [ServerAuthAccepted](families/login-realm.md#0x0591) | S→C | 1 | emulator-verified |
| 0x0592 | [ClientHelloAuth](families/login-realm.md#0x0592) | C→S | 11 | emulator-verified |
| 0x0594 | [ServerLogout](families/login-realm.md#0x0594) | S→C | 2 | emulator-verified |
| 0x05b4 | [ClientMatchingQueueLeaveAll](families/login-realm.md#0x05b4) | C→S | 0 | emulator-verified |
| 0x05b5 | [ClientMatchingQueueLeave](families/login-realm.md#0x05b5) | C→S | 1 | emulator-verified |
| 0x05b6 | [ClientMatchingQueueLeaveAsGroup](families/login-realm.md#0x05b6) | C→S | 1 | emulator-verified |
| 0x05df | [ServerMatchingQueueJoin](families/login-realm.md#0x05df) | S→C | 3 | emulator-verified |
| 0x05e1 | [ServerMatchingQueueResultAnnounce](families/login-realm.md#0x05e1) | S→C | 2 | emulator-verified |
| 0x05e3 | [ServerMatchingQueueStatus](families/login-realm.md#0x05e3) | S→C | 4 | emulator-verified |
| 0x05ef | [ClientMatchingQueue](families/login-realm.md#0x05ef) | C→S | 3 | emulator-verified |
| 0x05f2 | [ServerMatchingGroupIsQueued](families/login-realm.md#0x05f2) | S→C | 0 | emulator-verified |
| 0x05f3 | [ClientMatchingQueueParty](families/login-realm.md#0x05f3) | C→S | 3 | emulator-verified |
| 0x05f8 | [ClientMatchingQueueRandom](families/login-realm.md#0x05f8) | C→S | 3 | emulator-verified |
| 0x05f9 | [ClientMatchingQueueRandomParty](families/login-realm.md#0x05f9) | C→S | 3 | emulator-verified |
| 0x0604 | [ServerMatchingLeftQueue](families/login-realm.md#0x0604) | S→C | 0 | emulator-verified |
| 0x0606 | [ClientMatchingTransferIntoMatch](families/login-realm.md#0x0606) | C→S | 0 | emulator-verified |
| 0x060a | [ServerMatchingListPlayersQueuedForMap](families/login-realm.md#0x060a) | S→C | 3 | emulator-verified |
| 0x063d | [ServerAuthDenied](families/login-realm.md#0x063d) | S→C | 3 | emulator-verified |
| 0x06e8 | [ClientPtrCopy](families/login-realm.md#0x06e8) | C→S | 0 | emulator-verified |
| 0x06ea | [ServerPtrCharacterCopyQueued](families/login-realm.md#0x06ea) | S→C | 0 | emulator-verified |
| 0x0715 | [ServerQueueFinish](families/login-realm.md#0x0715) | S→C | 0 | emulator-verified |
| 0x0717 | [ServerQueueStatus](families/login-realm.md#0x0717) | S→C | 3 | emulator-verified |
| 0x0761 | [ServerRealmList](families/login-realm.md#0x0761) | S→C C→S | 5 / 5 | emulator-verified |
| 0x0763 | [ServerRealmMessages](families/login-realm.md#0x0763) | S→C | 2 | emulator-verified |
| 0x0765 | [ServerRealmTransferResult](families/login-realm.md#0x0765) | S→C | 1 | emulator-verified |
| 0x0786 | [ClientCharacterRename](families/login-realm.md#0x0786) | C→S | 2 | emulator-verified |
| 0x07a1 | [ServerNewRealm](families/login-realm.md#0x07a1) | S→C | 8 | emulator-verified |
| 0x07a4 | [ClientRealmList](families/login-realm.md#0x07a4) | C→S | 0 | emulator-verified |
| 0x07dd | [ClientCharacterSelect](families/login-realm.md#0x07dd) | C→S | 1 | emulator-verified |
| 0x07df | [ClientSelectRealm](families/login-realm.md#0x07df) | C→S | 1 | emulator-verified |
| 0x07e0 | [ClientCharacterList](families/login-realm.md#0x07e0) | C→S | 0 | emulator-verified |
| 0x0862 | [ServerTransferDestinationRealmList](families/login-realm.md#0x0862) | S→C C→S | 2 / 2 | emulator-verified |

<a id="entities"></a>
## Entities

Details: [families/entities.md](families/entities.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0070 | [ServerClientEntityUpdateInterval](families/entities.md#0x0070) | S→C | 1 | emulator-verified |
| 0x00c3 | [ClientCCStateStunUpdate](families/entities.md#0x00c3) | C→S | 2 | emulator-verified |
| 0x00c4 | [ServerCCStateStunDirection](families/entities.md#0x00c4) | S→C | 1 | emulator-verified |
| 0x00de | [ClientDash](families/entities.md#0x00de) | C→S | 1 | emulator-verified |
| 0x00fe | [ServerCharacterFlagsUpdated](families/entities.md#0x00fe) | S→C | 1 | emulator-verified |
| 0x0144 | [ClientCharacterAppearanceChange](families/entities.md#0x0144) | C→S | 8 | emulator-verified |
| 0x0145 | [ServerCharacterAppearanceResult](families/entities.md#0x0145) | S→C | 1 | emulator-verified |
| 0x014e | [ClientEntityInteractChair](families/entities.md#0x014e) | C→S | 2 | emulator-verified |
| 0x0150 | [ClientResetAttributePoints](families/entities.md#0x0150) | C→S | 0 | emulator-verified |
| 0x015c | [ClientCCStateKnockdownBreak](families/entities.md#0x015c) | C→S | 1 | emulator-verified |
| 0x017c | [ClientSpendAttributePoints](families/entities.md#0x017c) | C→S | 1 | emulator-verified |
| 0x017e | [ClientSetSprintState](families/entities.md#0x017e) | C→S | 1 | emulator-verified |
| 0x0185 | [ClientEntitySelect](families/entities.md#0x0185) | C→S | 1 | emulator-verified |
| 0x0189 | [ServerTitleSet](families/entities.md#0x0189) | S→C | 2 | emulator-verified |
| 0x018a | [ServerTitleUpdate](families/entities.md#0x018a) | S→C | 3 | emulator-verified |
| 0x018b | [ServerTitles](families/entities.md#0x018b) | S→C | 2 | emulator-verified |
| 0x019b | [ServerPlayerChanged](families/entities.md#0x019b) | S→C | 2 | emulator-verified |
| 0x019e | [ServerAttributePoints](families/entities.md#0x019e) | S→C | 1 | emulator-verified |
| 0x01af | [ClientVehicleDisembark](families/entities.md#0x01af) | C→S | 0 | emulator-verified |
| 0x023c | [ClientStatisticsWatchdog](families/entities.md#0x023c) | C→S | 7 | emulator-verified |
| 0x023d | [ClientStatisticsWindowOpen](families/entities.md#0x023d) | C→S | 9 | emulator-verified |
| 0x023e | [ClientStatisticsGfx](families/entities.md#0x023e) | C→S | 8 | emulator-verified |
| 0x023f | [ClientStatisticsConnection](families/entities.md#0x023f) | C→S | 4 | emulator-verified |
| 0x0240 | [ClientStatisticsFramerate](families/entities.md#0x0240) | C→S | 7 | emulator-verified |
| 0x025e | [ServerPlayerCreate](families/entities.md#0x025e) | S→C | 28 | oracle-verified |
| 0x0262 | [ServerEntityCreate](families/entities.md#0x0262) | S→C | 29 | oracle-verified |
| 0x0355 | [ServerEntityDestroy](families/entities.md#0x0355) | S→C | 2 | oracle-verified |
| 0x0636 | [ServerMovementControl](families/entities.md#0x0636) | S→C C→S | 3 / 3 | oracle-verified, emulator-verified |
| 0x0637 | [ClientEntityCommand](families/entities.md#0x0637) | S→C C→S | 3 / 3 | emulator-verified |
| 0x0638 | [ServerEntityCommand](families/entities.md#0x0638) | S→C C→S | 6 / 6 | oracle-verified, emulator-verified |
| 0x0639 | [ServerMovementControlRemove](families/entities.md#0x0639) | S→C C→S | 0 / 0 | oracle-verified, emulator-verified |
| 0x063b | [ClientPlayerMovementSpeedUpdate](families/entities.md#0x063b) | C→S | 1 | emulator-verified |
| 0x0755 | [ServerUnitInUse](families/entities.md#0x0755) | S→C | 2 | emulator-verified |
| 0x078e | [ClientTitleSet](families/entities.md#0x078e) | C→S | 1 | emulator-verified |
| 0x07ea | [ClientEntityInteract](families/entities.md#0x07ea) | C→S | 2 | emulator-verified |
| 0x086f | [ServerVehiclePassengerAdd](families/entities.md#0x086f) | S→C | 2 | oracle-verified |
| 0x087f | [ServerEntityCCStateSet](families/entities.md#0x087f) | S→C | 3 | oracle-verified |
| 0x0880 | [ServerEntityCCStateRemove](families/entities.md#0x0880) | S→C | 5 | oracle-verified |
| 0x0881 | [ServerEntityCCTetherUnit](families/entities.md#0x0881) | S→C | 1 | emulator-verified |
| 0x08c7 | [ServerVehiclePassengerRemove](families/entities.md#0x08c7) | S→C | 2 | oracle-verified |
| 0x08cf | [ServerUnitSetChair](families/entities.md#0x08cf) | S→C | 3 | emulator-verified |
| 0x0905 | [ServerEntityVisualUpdate](families/entities.md#0x0905) | S→C | 10 | oracle-verified |
| 0x0908 | [ServerEntityTargetUnit](families/entities.md#0x0908) | S→C | 3 | oracle-verified |
| 0x0931 | [ServerEntityBoneUpdate](families/entities.md#0x0931) | S→C | 3 | emulator-verified |
| 0x0934 | [ServerEntityFaction](families/entities.md#0x0934) | S→C | 2 | oracle-verified |
| 0x0935 | [ServerEntityStatUpdateFloat](families/entities.md#0x0935) | S→C | 3 | oracle-verified |
| 0x0938 | [ServerEntityStatUpdateInteger](families/entities.md#0x0938) | S→C | 3 | oracle-verified |
| 0x093a | [ServerEntityPropertiesUpdate](families/entities.md#0x093a) | S→C | 3 | oracle-verified |
| 0x093b | [ServerUnitUpdateObjectiveIndex](families/entities.md#0x093b) | S→C | 2 | emulator-verified |
| 0x093c | [ServerEntityStandState](families/entities.md#0x093c) | S→C | 3 | oracle-verified |

<a id="abilities-spells"></a>
## Abilities & Spells

Details: [families/abilities-spells.md](families/abilities-spells.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0096 | [ClientGameCommand](families/abilities-spells.md#0x0096) | C→S | 5 | emulator-verified |
| 0x0097 | [ClientActivateUnitCast](families/abilities-spells.md#0x0097) | C→S | 2 | emulator-verified |
| 0x0098 | [ClientCastBindPointSpell](families/abilities-spells.md#0x0098) | C→S | 2 | emulator-verified |
| 0x009a | [ClientCastSpell](families/abilities-spells.md#0x009a) | C→S | 4 | emulator-verified |
| 0x009b | [ClientMoveToCast](families/abilities-spells.md#0x009b) | C→S | 5 | emulator-verified |
| 0x009d | [ClientCastObjectiveAbility](families/abilities-spells.md#0x009d) | C→S | 4 | emulator-verified |
| 0x00b1 | [ClientRequestActionSetChanges](families/abilities-spells.md#0x00b1) | C→S | 7 | emulator-verified |
| 0x00b2 | [ServerActionSetClearCache](families/abilities-spells.md#0x00b2) | S→C | 1 | emulator-verified |
| 0x00b3 | [ClientActivateUnit](families/abilities-spells.md#0x00b3) | C→S | 1 | emulator-verified |
| 0x00c2 | [ClientCastServiceToken](families/abilities-spells.md#0x00c2) | C→S | 2 | emulator-verified |
| 0x00e3 | [ClientCastDefaultAttack](families/abilities-spells.md#0x00e3) | C→S | 1 | emulator-verified |
| 0x0143 | [ServerSpell0x143](families/abilities-spells.md#0x0143) | S→C | 0 | emulator-verified |
| 0x014a | [ServerAbilityRemove](families/abilities-spells.md#0x014a) | S→C | 2 | emulator-verified |
| 0x0151 | [ClientRespecAmps](families/abilities-spells.md#0x0151) | C→S | 3 | emulator-verified |
| 0x0152 | [ServerAmpRespecResult](families/abilities-spells.md#0x0152) | S→C | 3 | emulator-verified |
| 0x0169 | [ServerAbilityPoints](families/abilities-spells.md#0x0169) | S→C | 2 | oracle-verified |
| 0x016a | [ClientNonSpellActionSetChanges](families/abilities-spells.md#0x016a) | C→S | 4 | emulator-verified |
| 0x016c | [ServerShowActionBar](families/abilities-spells.md#0x016c) | S→C | 3 | emulator-verified |
| 0x016f | [ClientSetStance](families/abilities-spells.md#0x016f) | C→S | 1 | emulator-verified |
| 0x0172 | [ServerPlaneVisibilitySpellSlingerVoid](families/abilities-spells.md#0x0172) | S→C | 2 | emulator-verified |
| 0x0174 | [ClientSetSpec](families/abilities-spells.md#0x0174) | C→S | 1 | emulator-verified |
| 0x0175 | [ServerSpecChanged](families/abilities-spells.md#0x0175) | S→C | 2 | emulator-verified |
| 0x017a | [ClientAbilityBookActivateSpell](families/abilities-spells.md#0x017a) | C→S | 2 | emulator-verified |
| 0x017b | [ServerSpellUpdate](families/abilities-spells.md#0x017b) | S→C | 4 | oracle-verified |
| 0x019d | [ServerActionSet](families/abilities-spells.md#0x019d) | S→C | 5 | oracle-verified |
| 0x019f | [ServerStanceChanged](families/abilities-spells.md#0x019f) | S→C | 1 | emulator-verified |
| 0x01a0 | [ServerAbilityBook](families/abilities-spells.md#0x01a0) | S→C | 2 | oracle-verified |
| 0x01a1 | [ServerAmpPowerUpdate](families/abilities-spells.md#0x01a1) | S→C | 1 | emulator-verified |
| 0x01a2 | [ClientCommitAmpSpec](families/abilities-spells.md#0x01a2) | C→S | 2 | emulator-verified |
| 0x01a3 | [ServerAmpList](families/abilities-spells.md#0x01a3) | S→C | 3 | oracle-verified |
| 0x0237 | [ServerInteractionChange](families/abilities-spells.md#0x0237) | S→C | 1 | oracle-verified |
| 0x025f | [ServerMissileActorAdd](families/abilities-spells.md#0x025f) | S→C | 7 | emulator-verified |
| 0x0260 | [ServerMissileActorListAdd](families/abilities-spells.md#0x0260) | S→C | 2 | emulator-verified |
| 0x0261 | [ServerSpellVisualListAdd](families/abilities-spells.md#0x0261) | S→C | 2 | emulator-verified |
| 0x0263 | [ServerSpellVisualAdd](families/abilities-spells.md#0x0263) | S→C | 7 | emulator-verified |
| 0x0264 | [ServerSpellVisualGroupAdd](families/abilities-spells.md#0x0264) | S→C | 5 | emulator-verified |
| 0x04db | [ClientCastSpellContinuous](families/abilities-spells.md#0x04db) | C→S | 3 | emulator-verified |
| 0x0551 | [ServerSpellList](families/abilities-spells.md#0x0551) | S→C | 2 | emulator-verified |
| 0x077d | [ServerMissileActorRemove](families/abilities-spells.md#0x077d) | S→C | 1 | emulator-verified |
| 0x077e | [ServerSpellVisualEffectRemoveList](families/abilities-spells.md#0x077e) | S→C | 2 | emulator-verified |
| 0x0784 | [ServerSpellVisualEffectRemove](families/abilities-spells.md#0x0784) | S→C | 1 | emulator-verified |
| 0x0785 | [ServerSpellVisualEffectRemoveFromUnit](families/abilities-spells.md#0x0785) | S→C | 1 | emulator-verified |
| 0x07f4 | [ServerSpellGo](families/abilities-spells.md#0x07f4) | S→C | 12 | oracle-verified |
| 0x07f5 | [ServerSpellEffectExecute](families/abilities-spells.md#0x07f5) | S→C | 3 | emulator-verified |
| 0x07f6 | [ServerSpellReflect](families/abilities-spells.md#0x07f6) | S→C | 5 | emulator-verified |
| 0x07f7 | [ServerSpellEffectRemove](families/abilities-spells.md#0x07f7) | S→C | 3 | emulator-verified |
| 0x07f8 | [ServerSpellEffectResultAnnounce](families/abilities-spells.md#0x07f8) | S→C | 5 | emulator-verified |
| 0x07f9 | [ServerSpellInterrupted1](families/abilities-spells.md#0x07f9) | S→C | 4 | oracle-verified |
| 0x07fa | [ServerSpellInterrupted2](families/abilities-spells.md#0x07fa) | S→C | 3 | emulator-verified |
| 0x07fb | [ServerSpellRemove](families/abilities-spells.md#0x07fb) | S→C | 3 | emulator-verified |
| 0x07fc | [ServerSpellCastResult](families/abilities-spells.md#0x07fc) | S→C | 3 | oracle-verified |
| 0x07fd | [ServerSpellConfirmCast](families/abilities-spells.md#0x07fd) | S→C | 9 | emulator-verified |
| 0x07fe | [ServerSpellFinish](families/abilities-spells.md#0x07fe) | S→C | 1 | oracle-verified |
| 0x07ff | [ServerSpellStart](families/abilities-spells.md#0x07ff) | S→C | 15 | oracle-verified |
| 0x0801 | [ClientSpellStopCast](families/abilities-spells.md#0x0801) | C→S | 3 | emulator-verified |
| 0x0802 | [ClientCancelEffect](families/abilities-spells.md#0x0802) | C→S | 1 | emulator-verified |
| 0x0804 | [ServerSpellCooldownStart](families/abilities-spells.md#0x0804) | S→C | 4 | oracle-verified |
| 0x0805 | [ClientSpellClientSideInteraction](families/abilities-spells.md#0x0805) | C→S | 3 | emulator-verified |
| 0x080e | [ServerSpellDisableCooldowns](families/abilities-spells.md#0x080e) | S→C | 1 | emulator-verified |
| 0x080f | [ServerSpellBuffsAdd](families/abilities-spells.md#0x080f) | S→C | 2 | emulator-verified |
| 0x0810 | [ServerSpellBuffsUpdate](families/abilities-spells.md#0x0810) | S→C | 2 | emulator-verified |
| 0x0811 | [ServerSpellBuffRemove](families/abilities-spells.md#0x0811) | S→C | 3 | oracle-verified |
| 0x0812 | [ServerSpellUpdateEffectDuration](families/abilities-spells.md#0x0812) | S→C | 4 | emulator-verified |
| 0x0813 | [ServerSpellBuffRemoveSingle](families/abilities-spells.md#0x0813) | S→C | 2 | emulator-verified |
| 0x0814 | [ServerSpellThresholdClear](families/abilities-spells.md#0x0814) | S→C | 2 | oracle-verified |
| 0x0815 | [ServerSpellThresholdCancel](families/abilities-spells.md#0x0815) | S→C | 1 | emulator-verified |
| 0x0816 | [ServerSpellThresholdStart](families/abilities-spells.md#0x0816) | S→C | 4 | oracle-verified |
| 0x0817 | [ServerSpellThresholdUpdate](families/abilities-spells.md#0x0817) | S→C | 2 | oracle-verified |
| 0x0818 | [ServerSpellExecute](families/abilities-spells.md#0x0818) | S→C | 2 | emulator-verified |
| 0x0819 | [ServerSpellAuraCancel](families/abilities-spells.md#0x0819) | S→C | 2 | emulator-verified |
| 0x0832 | [ServerAnnounceCommandOnCooldown](families/abilities-spells.md#0x0832) | S→C | 1 | emulator-verified |
| 0x0914 | [ServerSpellAbilityCharges](families/abilities-spells.md#0x0914) | S→C | 2 | oracle-verified |
| 0x091b | [ServerCooldownList](families/abilities-spells.md#0x091b) | S→C | 2 | oracle-verified |
| 0x094f | [ClientCastGuildBossToken](families/abilities-spells.md#0x094f) | C→S | 3 | emulator-verified |

<a id="combat"></a>
## Combat

Details: [families/combat.md](families/combat.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00e4 | [ClientResurrectRequest](families/combat.md#0x00e4) | C→S | 0 | emulator-verified |
| 0x0100 | [ServerResurrectionState](families/combat.md#0x0100) | S→C | 2 | oracle-verified |
| 0x015a | [ClientResurrectAccept](families/combat.md#0x015a) | C→S | 3 | emulator-verified |
| 0x015b | [ServerResurrectRequest](families/combat.md#0x015b) | S→C | 9 | emulator-verified |
| 0x01ab | [ServerResurrectionUpdate](families/combat.md#0x01ab) | S→C | 2 | emulator-verified |
| 0x01b3 | [ServerResurrectionShow](families/combat.md#0x01b3) | S→C | 8 | oracle-verified |
| 0x0247 | [ServerCombatLog](families/combat.md#0x0247) | S→C | 2 | oracle-verified |
| 0x0876 | [ServerEntityAggroSwitch](families/combat.md#0x0876) | S→C | 2 | oracle-verified |
| 0x088c | [ServerEntityDeathState](families/combat.md#0x088c) | S→C | 4 | oracle-verified |
| 0x089a | [ServerUnitEnteredCombat](families/combat.md#0x089a) | S→C | 2 | oracle-verified |
| 0x0909 | [ServerEntityThreatListUpdate](families/combat.md#0x0909) | S→C | 3 | emulator-verified |
| 0x090a | [ServerEntityThreatUpdate](families/combat.md#0x090a) | S→C | 3 | emulator-verified |
| 0x092f | [ServerPlayerHealthUpdate](families/combat.md#0x092f) | S→C | 3 | oracle-verified |
| 0x0937 | [ServerEntityHealthUpdate](families/combat.md#0x0937) | S→C | 3 | oracle-verified |

<a id="items"></a>
## Items

Details: [families/items.md](families/items.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00ba | [ServerBuybackItemUpdated](families/items.md#0x00ba) | S→C | 15 | oracle-verified |
| 0x00bb | [ClientBuybackItemFromVendor](families/items.md#0x00bb) | C→S | 1 | emulator-verified |
| 0x00bc | [ServerBuybackItems](families/items.md#0x00bc) | S→C | 2 | oracle-verified |
| 0x00bd | [ServerBuybackItemRemoved](families/items.md#0x00bd) | S→C | 1 | oracle-verified |
| 0x0111 | [ServerItemAdd](families/items.md#0x0111) | S→C | 2 | oracle-verified |
| 0x012a | [ClientItemMoveToSupplySatchel](families/items.md#0x012a) | C→S | 2 | emulator-verified |
| 0x0148 | [ServerItemDelete](families/items.md#0x0148) | S→C | 2 | oracle-verified |
| 0x0149 | [ClientItemDelete](families/items.md#0x0149) | C→S | 1 | emulator-verified |
| 0x0166 | [ClientSellItemToVendor](families/items.md#0x0166) | C→S | 2 | emulator-verified |
| 0x017d | [ClientItemSplit](families/items.md#0x017d) | C→S | 3 | emulator-verified |
| 0x017f | [ServerItemStackCountUpdate](families/items.md#0x017f) | S→C | 3 | oracle-verified |
| 0x0182 | [ClientItemMove](families/items.md#0x0182) | C→S | 2 | emulator-verified |
| 0x0184 | [ClientItemMoveFromSupplySatchel](families/items.md#0x0184) | C→S | 3 | emulator-verified |
| 0x0199 | [ServerSupplySatchelUpdate](families/items.md#0x0199) | S→C | 2 | emulator-verified |
| 0x0568 | [ServerItemSwap](families/items.md#0x0568) | S→C | 1 | oracle-verified |
| 0x0569 | [ServerItemMove](families/items.md#0x0569) | S→C | 2 | oracle-verified |
| 0x056a | [ServerItemError](families/items.md#0x056a) | S→C | 2 | oracle-verified |
| 0x090b | [ServerVendorItemsUpdated](families/items.md#0x090b) | S→C | 10 | oracle-verified |
| 0x0933 | [ServerItemVisualUpdate](families/items.md#0x0933) | S→C | 3 | emulator-verified |
| 0x0943 | [ClientItemUse](families/items.md#0x0943) | C→S | 5 | emulator-verified |

<a id="loot"></a>
## Loot

Details: [families/loot.md](families/loot.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00b5 | [ClientLootAssignMaster](families/loot.md#0x00b5) | C→S | 3 | emulator-verified |
| 0x00dd | [ServerChannelUpdateLoot](families/loot.md#0x00dd) | S→C | 3 | oracle-verified |
| 0x011c | [ServerLootBindOnPickup](families/loot.md#0x011c) | S→C | 2 | emulator-verified |
| 0x014f | [ClientLootItem](families/loot.md#0x014f) | C→S | 3 | emulator-verified |
| 0x015d | [ClientLootRollAction](families/loot.md#0x015d) | C→S | 3 | emulator-verified |
| 0x015e | [ClientItemUseLootBag](families/loot.md#0x015e) | C→S | 2 | emulator-verified |
| 0x01ad | [ClientLootVacuum](families/loot.md#0x01ad) | C→S | 0 | emulator-verified |
| 0x07f2 | [ServerLootNotify](families/loot.md#0x07f2) | S→C | 5 | emulator-verified |
| 0x089f | [ServerLootCanLoot](families/loot.md#0x089f) | S→C | 1 | emulator-verified |
| 0x08a1 | [ServerLootRemove](families/loot.md#0x08a1) | S→C | 1 | emulator-verified |
| 0x08a2 | [ServerLootRoll](families/loot.md#0x08a2) | S→C | 5 | emulator-verified |
| 0x08a3 | [ServerLootWinner](families/loot.md#0x08a3) | S→C | 5 | emulator-verified |
| 0x08a5 | [ServerLootGrant](families/loot.md#0x08a5) | S→C | 3 | emulator-verified |
| 0x08a6 | [ServerLootNotification](families/loot.md#0x08a6) | S→C | 8 | emulator-verified |

<a id="quests-story"></a>
## Quests & Story

Details: [families/quests-story.md](families/quests-story.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00a9 | [ServerChallengeShared](families/quests-story.md#0x00a9) | S→C | 2 | emulator-verified |
| 0x00aa | [ServerChallengeShareTimeout](families/quests-story.md#0x00aa) | S→C | 1 | emulator-verified |
| 0x00c5 | [ClientChallengeChoice](families/quests-story.md#0x00c5) | C→S | 3 | emulator-verified |
| 0x00c6 | [ServerChallengeResult](families/quests-story.md#0x00c6) | S→C | 3 | emulator-verified |
| 0x00c7 | [ServerChallengeUpdate](families/quests-story.md#0x00c7) | S→C C→S | 2 / 2 | emulator-verified |
| 0x00e0 | [ServerDatacubeUpdateList](families/quests-story.md#0x00e0) | S→C | 4 | emulator-verified |
| 0x00e1 | [ServerDatacubeUpdate](families/quests-story.md#0x00e1) | S→C | 2 | emulator-verified |
| 0x00e2 | [ServerDatacubeVolumeUpdate](families/quests-story.md#0x00e2) | S→C | 2 | emulator-verified |
| 0x0102 | [ServerGalacticArchiveRefresh](families/quests-story.md#0x0102) | S→C | 0 | emulator-verified |
| 0x0103 | [ClientGalacticArchiveUnlock](families/quests-story.md#0x0103) | C→S | 1 | emulator-verified |
| 0x0104 | [ServerGalacticArchiveUpdate](families/quests-story.md#0x0104) | S→C | 3 | emulator-verified |
| 0x0105 | [ClientGalacticArchiveViewed](families/quests-story.md#0x0105) | C→S | 1 | emulator-verified |
| 0x012c | [ServerQuestObjectiveWorldLocation](families/quests-story.md#0x012c) | S→C | 3 | emulator-verified |
| 0x0176 | [ServerQuestSpellShortcut](families/quests-story.md#0x0176) | S→C | 4 | emulator-verified |
| 0x0179 | [ServerTutorial](families/quests-story.md#0x0179) | S→C | 1 | emulator-verified |
| 0x0252 | [ServerQuestContractGoodQualityChanged](families/quests-story.md#0x0252) | S→C | 1 | emulator-verified |
| 0x0356 | [ClientDialogOpened](families/quests-story.md#0x0356) | C→S | 0 | emulator-verified |
| 0x0357 | [ServerDialogStart](families/quests-story.md#0x0357) | S→C | 2 | oracle-verified |
| 0x0358 | [ServerDialogEnd](families/quests-story.md#0x0358) | S→C | 1 | emulator-verified |
| 0x0359 | [ServerQuestLuaEvent](families/quests-story.md#0x0359) | S→C | 3 | emulator-verified |
| 0x035a | [ClientQuestAbandon](families/quests-story.md#0x035a) | C→S | 1 | emulator-verified |
| 0x035b | [ClientQuestAccept](families/quests-story.md#0x035b) | C→S | 2 | emulator-verified |
| 0x035c | [ServerQuestStateChange](families/quests-story.md#0x035c) | S→C | 3 | oracle-verified |
| 0x035d | [ClientQuestComplete](families/quests-story.md#0x035d) | C→S | 3 | emulator-verified |
| 0x035f | [ServerQuestInit](families/quests-story.md#0x035f) | S→C | 7 | oracle-verified |
| 0x0360 | [ClientCommunicatorAction](families/quests-story.md#0x0360) | C→S | 2 | emulator-verified |
| 0x0361 | [ServerQuestObjectiveUpdate](families/quests-story.md#0x0361) | S→C | 3 | oracle-verified |
| 0x0362 | [ServerQuestPeriodicReset](families/quests-story.md#0x0362) | S→C | 2 | emulator-verified |
| 0x0363 | [ServerQuestShared](families/quests-story.md#0x0363) | S→C | 2 | oracle-verified |
| 0x0364 | [ClientQuestSetTracked](families/quests-story.md#0x0364) | C→S | 2 | emulator-verified |
| 0x0365 | [ClientQuestRetry](families/quests-story.md#0x0365) | C→S | 1 | emulator-verified |
| 0x045e | [ClientQuestShareResult](families/quests-story.md#0x045e) | C→S | 2 | emulator-verified |
| 0x045f | [ClientQuestShare](families/quests-story.md#0x045f) | C→S | 1 | emulator-verified |
| 0x0723 | [ServerGenericFloaterLocalised](families/quests-story.md#0x0723) | S→C | 1 | emulator-verified |
| 0x0724 | [ServerGenericFloaterString](families/quests-story.md#0x0724) | S→C | 1 | emulator-verified |
| 0x0738 | [ServerGenericFloaterComplex](families/quests-story.md#0x0738) | S→C | 1 | emulator-verified |
| 0x073a | [ServerStoryTextCommunicator](families/quests-story.md#0x073a) | S→C | 6 | emulator-verified |
| 0x0753 | [ServerStoryTextUnit](families/quests-story.md#0x0753) | S→C | 5 | emulator-verified |
| 0x0757 | [ServerCommunicatorMessage](families/quests-story.md#0x0757) | S→C | 2 | oracle-verified |
| 0x0759 | [ServerStoryPanelHide](families/quests-story.md#0x0759) | S→C | 0 | emulator-verified |
| 0x075a | [ServerStoryPanelShow](families/quests-story.md#0x075a) | S→C | 1 | emulator-verified |
| 0x075b | [ServerStoryPanelCustomShow](families/quests-story.md#0x075b) | S→C | 5 | emulator-verified |
| 0x075c | [ServerStoryTextUnitYell](families/quests-story.md#0x075c) | S→C | 4 | emulator-verified |

<a id="paths"></a>
## Paths

Details: [families/paths.md](families/paths.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0099 | [ClientCastPathExplorerSearching](families/paths.md#0x0099) | C→S | 3 | emulator-verified |
| 0x00f0 | [ClientPathScientistDismissScanbot](families/paths.md#0x00f0) | C→S | 0 | emulator-verified |
| 0x00f3 | [ClientPathExplorerProgressReport](families/paths.md#0x00f3) | C→S | 2 | emulator-verified |
| 0x00f4 | [ServerPathMissionAdvanced](families/paths.md#0x00f4) | S→C | 1 | oracle-verified |
| 0x00f5 | [ServerPathExplorerPowerMapStarted](families/paths.md#0x00f5) | S→C | 2 | emulator-verified |
| 0x00f6 | [ServerPathExplorerPowerMapEntered](families/paths.md#0x00f6) | S→C | 1 | emulator-verified |
| 0x00f7 | [ServerPathExplorerPowerMapExited](families/paths.md#0x00f7) | S→C | 1 | emulator-verified |
| 0x00f8 | [ServerPathExplorerPowerMapFailed](families/paths.md#0x00f8) | S→C | 1 | emulator-verified |
| 0x00f9 | [ClientPathExplorerPowerMapProgress](families/paths.md#0x00f9) | C→S | 1 | emulator-verified |
| 0x00fa | [ServerPathExplorerPowerMapWaiting](families/paths.md#0x00fa) | S→C | 1 | emulator-verified |
| 0x015f | [ClientPathScientistDismissScanbotPathAction](families/paths.md#0x015f) | C→S | 0 | emulator-verified |
| 0x0180 | [ClientPathScientistRequestScanbot](families/paths.md#0x0180) | C→S | 2 | emulator-verified |
| 0x0188 | [ServerFlightPathUpdate](families/paths.md#0x0188) | S→C | 2 | oracle-verified |
| 0x01aa | [ServerPathUpdateXP](families/paths.md#0x01aa) | S→C | 1 | oracle-verified |
| 0x0667 | [ServerPathScientistExperimentationInvoke](families/paths.md#0x0667) | S→C | 2 | emulator-verified |
| 0x0669 | [ServerPathScientistScanbotState](families/paths.md#0x0669) | S→C | 2 | emulator-verified |
| 0x066a | [ClientPathMissionAttemptScientistExperimentation](families/paths.md#0x066a) | C→S | 1 | emulator-verified |
| 0x066c | [ServerPathSettlerBuildResult](families/paths.md#0x066c) | S→C | 3 | emulator-verified |
| 0x066d | [ServerPathSettlerBuildInvoke](families/paths.md#0x066d) | S→C | 3 | emulator-verified |
| 0x066e | [ServerPathSettlerBuildStatusList](families/paths.md#0x066e) | S→C | 3 | emulator-verified |
| 0x066f | [ServerPathSettlerHubReward](families/paths.md#0x066f) | S→C | 1 | emulator-verified |
| 0x0670 | [ClientPathSettlerImprovementBuildTier](families/paths.md#0x0670) | C→S | 2 | emulator-verified |
| 0x0671 | [ServerPathSettlerBuildStatus](families/paths.md#0x0671) | S→C | 2 | emulator-verified |
| 0x0672 | [ServerPathSettlerNotifyUse](families/paths.md#0x0672) | S→C | 2 | emulator-verified |
| 0x0673 | [ServerPathSettlerInfrastructureComplete](families/paths.md#0x0673) | S→C | 1 | emulator-verified |
| 0x0674 | [ServerPathSettlerInfrastructureUpdated](families/paths.md#0x0674) | S→C | 3 | emulator-verified |
| 0x0675 | [ServerPathSettlerInfrastructureStarted](families/paths.md#0x0675) | S→C | 1 | emulator-verified |
| 0x0676 | [ServerPathSoldierSoldierBuildInvoke](families/paths.md#0x0676) | S→C | 4 | emulator-verified |
| 0x0677 | [ServerPathSoldierTriggerOrdersTextOnUnit](families/paths.md#0x0677) | S→C | 2 | emulator-verified |
| 0x0678 | [ServerPathSoldierTowerDefenseUnitUpdate](families/paths.md#0x0678) | S→C | 3 | emulator-verified |
| 0x0679 | [ServerPathSoldierHoldOutNextWave](families/paths.md#0x0679) | S→C | 3 | emulator-verified |
| 0x067a | [ServerPathSoldierTowerDefenseUnitRemove](families/paths.md#0x067a) | S→C | 2 | emulator-verified |
| 0x067b | [ServerPathSoldierHoldoutStatus](families/paths.md#0x067b) | S→C | 11 | emulator-verified |
| 0x067c | [ServerPathSoldierHoldoutEnd](families/paths.md#0x067c) | S→C | 2 | emulator-verified |
| 0x067d | [ClientPathSoldierImprovementBuild](families/paths.md#0x067d) | C→S | 1 | emulator-verified |
| 0x067e | [ServerPathSoliderWhackAMoleBurrows](families/paths.md#0x067e) | S→C | 3 | emulator-verified |
| 0x067f | [ServerPathSoldierHoldoutDeath](families/paths.md#0x067f) | S→C | 1 | emulator-verified |
| 0x0680 | [ServerPathSoldierBuildCredits](families/paths.md#0x0680) | S→C | 2 | emulator-verified |
| 0x0681 | [ServerPathSoldierAddTowerDefense](families/paths.md#0x0681) | S→C | 2 | emulator-verified |
| 0x068c | [ClientPathScientistSetScannerName](families/paths.md#0x068c) | C→S | 3 | emulator-verified |
| 0x06b2 | [ClientPathChangeRequest](families/paths.md#0x06b2) | C→S | 2 | emulator-verified |
| 0x06b3 | [ServerPathChangeResult](families/paths.md#0x06b3) | S→C | 1 | oracle-verified |
| 0x06b4 | [ServerPathRefresh](families/paths.md#0x06b4) | S→C | 0 | oracle-verified |
| 0x06b5 | [ServerPathEpisodeProgress](families/paths.md#0x06b5) | S→C | 3 | oracle-verified |
| 0x06b6 | [ServerPathExplorerScavengerHuntClueRemoveByClueIdAndUnitId](families/paths.md#0x06b6) | S→C | 2 | emulator-verified |
| 0x06b7 | [ServerPathExplorerScavengerHuntClueRemoveByClueId](families/paths.md#0x06b7) | S→C | 1 | emulator-verified |
| 0x06b8 | [ServerPathExplorerScavengerHuntClueAddWorldLocation](families/paths.md#0x06b8) | S→C | 2 | emulator-verified |
| 0x06b9 | [ServerPathExplorerScavengerHuntClueAddUnitList](families/paths.md#0x06b9) | S→C | 3 | emulator-verified |
| 0x06ba | [ServerPathMissionActivate](families/paths.md#0x06ba) | S→C | 2 | oracle-verified |
| 0x06bb | [ServerPathMissionUpdate](families/paths.md#0x06bb) | S→C | 4 | oracle-verified |
| 0x06bc | [ServerPathInitialise](families/paths.md#0x06bc) | S→C | 4 | oracle-verified |
| 0x06bd | [ClientPathUnlockRequest](families/paths.md#0x06bd) | C→S | 1 | emulator-verified |
| 0x06be | [ServerPathUnlockResult](families/paths.md#0x06be) | S→C | 2 | oracle-verified |
| 0x06bf | [ServerPathSetCurrentEpisode](families/paths.md#0x06bf) | S→C | 2 | oracle-verified |
| 0x08b2 | [ServerPathScientistAddCreatureInfoToCreature](families/paths.md#0x08b2) | S→C | 2 | emulator-verified |
| 0x08b3 | [ServerPathScientistUnitScanParameters](families/paths.md#0x08b3) | S→C | 3 | oracle-verified |
| 0x08b4 | [ServerPathScientistAddSpecimenSurveyToCreature](families/paths.md#0x08b4) | S→C | 3 | emulator-verified |
| 0x08b5 | [ServerPathScientistAddFieldStudyToCreature](families/paths.md#0x08b5) | S→C | 2 | emulator-verified |
| 0x08b6 | [ServerPathSettlerAddImprovementInfoToUnit](families/paths.md#0x08b6) | S→C | 7 | emulator-verified |
| 0x08b7 | [ServerPathSettlerHubUpdate](families/paths.md#0x08b7) | S→C | 2 | emulator-verified |
| 0x08b8 | [ServerSetUnitPathType](families/paths.md#0x08b8) | S→C | 2 | oracle-verified |

<a id="achievements"></a>
## Achievements

Details: [families/achievements.md](families/achievements.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00ae | [ServerAchievementInit](families/achievements.md#0x00ae) | S→C | 2 | oracle-verified |
| 0x00af | [ServerAchievementUpdate](families/achievements.md#0x00af) | S→C | 3 | emulator-verified |
| 0x075f | [ServerRealmFirstAchievement](families/achievements.md#0x075f) | S→C | 3 | emulator-verified |
| 0x0823 | [ClientSteamAchievements](families/achievements.md#0x0823) | C→S | 3 | emulator-verified |

<a id="reputation"></a>
## Reputation

Details: [families/reputation.md](families/reputation.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x01a5 | [ServerReputationUpdate](families/reputation.md#0x01a5) | S→C | 2 | emulator-verified |
| 0x0885 | [ServerReputationOverrideRemove](families/reputation.md#0x0885) | S→C | 2 | emulator-verified |
| 0x08d7 | [ServerReputationOverrideAdd](families/reputation.md#0x08d7) | S→C | 3 | emulator-verified |

<a id="groups"></a>
## Groups

Details: [families/groups.md](families/groups.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0405 | [ServerGroupMemberAdd](families/groups.md#0x0405) | S→C | 3 | oracle-verified |
| 0x0406 | [ClientGroupFlagsChanged](families/groups.md#0x0406) | C→S | 2 | emulator-verified |
| 0x0408 | [ClientGroupSetRole](families/groups.md#0x0408) | C→S | 4 | emulator-verified |
| 0x0410 | [ServerGroupFlagsChanged](families/groups.md#0x0410) | S→C | 3 | oracle-verified |
| 0x0416 | [ClientGroupInvite](families/groups.md#0x0416) | C→S | 2 | emulator-verified |
| 0x041a | [ClientGroupInviteResponse](families/groups.md#0x041a) | C→S | 3 | emulator-verified |
| 0x041d | [ServerGroupInviteResult](families/groups.md#0x041d) | S→C | 3 | oracle-verified |
| 0x041f | [ServerGroupInviteReceived](families/groups.md#0x041f) | S→C | 2 | oracle-verified |
| 0x0422 | [ClientGroupRequestJoin](families/groups.md#0x0422) | C→S | 2 | emulator-verified |
| 0x0424 | [ServerGroupRequestJoinResponse](families/groups.md#0x0424) | S→C | 2 | oracle-verified |
| 0x0427 | [ServerGroupJoin](families/groups.md#0x0427) | S→C | 3 | oracle-verified |
| 0x0428 | [ClientGroupKick](families/groups.md#0x0428) | C→S | 2 | emulator-verified |
| 0x042b | [ClientGroupLeave](families/groups.md#0x042b) | C→S | 2 | emulator-verified |
| 0x042d | [ServerGroupLeave](families/groups.md#0x042d) | S→C | 2 | oracle-verified |
| 0x042e | [ClientGroupLootRulesChange](families/groups.md#0x042e) | C→S | 5 | emulator-verified |
| 0x042f | [ServerGroupLootRulesChange](families/groups.md#0x042f) | S→C | 6 | oracle-verified |
| 0x0432 | [ClientGroupMarkUnit](families/groups.md#0x0432) | C→S | 2 | emulator-verified |
| 0x0437 | [ServerGroupMemberFlagsChanged](families/groups.md#0x0437) | S→C | 6 | oracle-verified |
| 0x0443 | [ServerGroupActionResult](families/groups.md#0x0443) | S→C | 4 | oracle-verified |
| 0x0446 | [ClientGroupPromote](families/groups.md#0x0446) | C→S | 2 | emulator-verified |
| 0x0447 | [ServerGroupPromote](families/groups.md#0x0447) | S→C | 4 | oracle-verified |
| 0x044a | [ClientGroupSendReadyCheck](families/groups.md#0x044a) | C→S | 2 | emulator-verified |
| 0x044c | [ServerGroupSendReadyCheck](families/groups.md#0x044c) | S→C | 4 | oracle-verified |
| 0x044f | [ServerGroupReferral](families/groups.md#0x044f) | S→C | 4 | oracle-verified |
| 0x0450 | [ServerGroupRemove](families/groups.md#0x0450) | S→C | 5 | oracle-verified |
| 0x0453 | [ClientGroupRequestJoinResponse](families/groups.md#0x0453) | C→S | 4 | emulator-verified |
| 0x0456 | [ServerGroupRequestJoinResult](families/groups.md#0x0456) | S→C | 4 | oracle-verified |
| 0x045b | [ServerGroupMarkUnit](families/groups.md#0x045b) | S→C | 3 | oracle-verified |
| 0x0462 | [ServerGroupMaxSizeChange](families/groups.md#0x0462) | S→C | 3 | oracle-verified |
| 0x0466 | [ServerGroupMemberStatUpdate](families/groups.md#0x0466) | S→C | 23 | oracle-verified |
| 0x0469 | [ServerGroupPositionUpdate](families/groups.md#0x0469) | S→C | 7 | oracle-verified |
| 0x0936 | [ServerEntityGroupAssociation](families/groups.md#0x0936) | S→C | 2 | oracle-verified |

<a id="chat"></a>
## Chat

Details: [families/chat.md](families/chat.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x01b5 | [ServerChatAction](families/chat.md#0x01b5) | S→C | 5 | emulator-verified |
| 0x01b7 | [ServerChatFlag](families/chat.md#0x01b7) | S→C | 3 | emulator-verified |
| 0x01ba | [ClientChatJoin](families/chat.md#0x01ba) | C→S | 4 | emulator-verified |
| 0x01bb | [ServerChatJoinResult](families/chat.md#0x01bb) | S→C | 3 | emulator-verified |
| 0x01bc | [ServerChatJoin](families/chat.md#0x01bc) | S→C | 6 | emulator-verified |
| 0x01bd | [ClientChatKick](families/chat.md#0x01bd) | C→S | 2 | emulator-verified |
| 0x01be | [ClientChatLeave](families/chat.md#0x01be) | C→S | 1 | emulator-verified |
| 0x01bf | [ServerChatLeave](families/chat.md#0x01bf) | S→C | 3 | emulator-verified |
| 0x01c0 | [ServerChatList](families/chat.md#0x01c0) | S→C | 6 | emulator-verified |
| 0x01c2 | [ServerChatAccept](families/chat.md#0x01c2) | S→C | 8 | oracle-verified |
| 0x01c3 | [ClientChat](families/chat.md#0x01c3) | C→S | 2 | emulator-verified |
| 0x01c6 | [ServerChatNPC](families/chat.md#0x01c6) | S→C | 4 | emulator-verified |
| 0x01c8 | [ServerChat](families/chat.md#0x01c8) | S→C | 12 | oracle-verified |
| 0x01ca | [ServerChatNPCCustom](families/chat.md#0x01ca) | S→C | 4 | emulator-verified |
| 0x01cd | [ClientChatModerator](families/chat.md#0x01cd) | C→S | 3 | emulator-verified |
| 0x01ce | [ClientChatMute](families/chat.md#0x01ce) | C→S | 3 | emulator-verified |
| 0x01cf | [ClientChatOwner](families/chat.md#0x01cf) | C→S | 2 | emulator-verified |
| 0x01d0 | [ClientChatPassword](families/chat.md#0x01d0) | C→S | 2 | emulator-verified |
| 0x01d2 | [ClientChatList](families/chat.md#0x01d2) | C→S | 1 | emulator-verified |
| 0x01d3 | [ServerChatResult](families/chat.md#0x01d3) | S→C | 4 | emulator-verified |
| 0x01d4 | [ClientChatWhisper](families/chat.md#0x01d4) | C→S | 4 | emulator-verified |
| 0x01d9 | [ServerChatWhisperFail](families/chat.md#0x01d9) | S→C | 3 | emulator-verified |
| 0x01da | [ServerChatZoneChange](families/chat.md#0x01da) | S→C | 1 | emulator-verified |
| 0x037e | [ClientEmote](families/chat.md#0x037e) | C→S | 5 | emulator-verified |
| 0x037f | [ServerEmote](families/chat.md#0x037f) | S→C | 6 | oracle-verified |
| 0x0546 | [ClientICCommChannelJoin](families/chat.md#0x0546) | C→S | 3 | emulator-verified |
| 0x0547 | [ServerICCommChannelJoinResult](families/chat.md#0x0547) | S→C | 3 | emulator-verified |
| 0x0548 | [ServerICCommChannelJoin](families/chat.md#0x0548) | S→C | 3 | emulator-verified |
| 0x0549 | [ClientICCommChannelNotJoined](families/chat.md#0x0549) | C→S | 1 | emulator-verified |
| 0x054a | [ServerICCommChannelLeft](families/chat.md#0x054a) | S→C | 1 | emulator-verified |
| 0x054b | [ClientICCommMessage](families/chat.md#0x054b) | C→S | 4 | emulator-verified |
| 0x054c | [ServerICCommMessageResult](families/chat.md#0x054c) | S→C | 3 | emulator-verified |
| 0x054d | [ServerICCommOrderedMessage](families/chat.md#0x054d) | S→C | 3 | emulator-verified |
| 0x054e | [ServerICCommDirectedMessage](families/chat.md#0x054e) | S→C | 3 | emulator-verified |

<a id="friendship"></a>
## Friendship

Details: [families/friendship.md](families/friendship.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00b8 | [ClientFriendshipBlock](families/friendship.md#0x00b8) | C→S | 1 | emulator-verified |
| 0x035e | [ClientQuestSetIgnore](families/friendship.md#0x035e) | C→S | 2 | emulator-verified |
| 0x0397 | [ClientFriendshipAccountAddByEmail](families/friendship.md#0x0397) | C→S | 2 | emulator-verified |
| 0x0398 | [ClientFriendshipAccountUpgradeFromFriend](families/friendship.md#0x0398) | C→S | 2 | emulator-verified |
| 0x0399 | [ServerFriendshipAccountUpdate](families/friendship.md#0x0399) | S→C | 4 | emulator-verified |
| 0x039a | [ServerFriendshipAccountRemovedCharacter](families/friendship.md#0x039a) | S→C | 3 | emulator-verified |
| 0x039b | [ClientFriendshipAccountSetPublicDisplayName](families/friendship.md#0x039b) | C→S | 1 | emulator-verified |
| 0x039c | [ServerFriendshipAccountDisplayNameUpdate](families/friendship.md#0x039c) | S→C | 2 | emulator-verified |
| 0x039d | [ClientFriendshipAccountSetPrivateData](families/friendship.md#0x039d) | C→S | 3 | emulator-verified |
| 0x039e | [ClientFriendshipIgnoreStrangersState](families/friendship.md#0x039e) | C→S | 1 | emulator-verified |
| 0x039f | [ServerFriendshipAccountInviteList](families/friendship.md#0x039f) | S→C | 3 | emulator-verified |
| 0x03a0 | [ServerFriendshipAccountInviteRemove](families/friendship.md#0x03a0) | S→C | 2 | emulator-verified |
| 0x03a1 | [ClientFriendshipAccountInviteResponse](families/friendship.md#0x03a1) | C→S | 2 | emulator-verified |
| 0x03a2 | [ClientFriendshipAccountInviteMarkSeen](families/friendship.md#0x03a2) | C→S | 1 | emulator-verified |
| 0x03a3 | [ServerFriendshipAccountList](families/friendship.md#0x03a3) | S→C | 2 | emulator-verified |
| 0x03a4 | [ServerFriendshipAccountCharacterZoneChanged](families/friendship.md#0x03a4) | S→C | 2 | emulator-verified |
| 0x03a5 | [ServerFriendshipIgnoreStrangersState](families/friendship.md#0x03a5) | S→C | 1 | emulator-verified |
| 0x03a6 | [ServerFriendshipAccountPersonalStatus](families/friendship.md#0x03a6) | S→C | 4 | emulator-verified |
| 0x03a7 | [ClientFriendshipAccountPersonalPresenceChange](families/friendship.md#0x03a7) | C→S | 1 | emulator-verified |
| 0x03aa | [ServerFriendshipAccountPresenceUpdate](families/friendship.md#0x03aa) | S→C | 2 | emulator-verified |
| 0x03ac | [ClientFriendshipAccountSetPublicNote](families/friendship.md#0x03ac) | C→S | 1 | emulator-verified |
| 0x03ad | [ServerFriendshipAccountPublicNote](families/friendship.md#0x03ad) | S→C | 2 | emulator-verified |
| 0x03ae | [ServerFriendshipAccountPrivateNote](families/friendship.md#0x03ae) | S→C | 2 | emulator-verified |
| 0x03af | [ClientFriendshipAccountRemove](families/friendship.md#0x03af) | C→S | 1 | emulator-verified |
| 0x03b0 | [ServerFriendshipAccountRemoved](families/friendship.md#0x03b0) | S→C | 1 | emulator-verified |
| 0x03b1 | [ServerFriendshipAccountLastOnlineUpdate](families/friendship.md#0x03b1) | S→C | 2 | emulator-verified |
| 0x03b2 | [ServerFriendshipAccountCharacterLevelUpdate](families/friendship.md#0x03b2) | S→C | 4 | emulator-verified |
| 0x03b3 | [ClientFriendshipAccountAddByIdentity](families/friendship.md#0x03b3) | C→S | 3 | emulator-verified |
| 0x03b4 | [ClientFriendshipAddByName](families/friendship.md#0x03b4) | C→S | 4 | emulator-verified |
| 0x03b5 | [ServerFriendshipAdd](families/friendship.md#0x03b5) | S→C | 1 | emulator-verified |
| 0x03b7 | [ClientFriendshipSetAutoResponseMessage](families/friendship.md#0x03b7) | C→S | 2 | emulator-verified |
| 0x03ba | [ServerFriendshipInviteList](families/friendship.md#0x03ba) | S→C | 2 | emulator-verified |
| 0x03bb | [ServerFriendshipInviteRemove](families/friendship.md#0x03bb) | S→C | 1 | emulator-verified |
| 0x03bc | [ClientFriendshipInviteResponse](families/friendship.md#0x03bc) | C→S | 2 | emulator-verified |
| 0x03bd | [ClientFriendshipInviteMarkSeen](families/friendship.md#0x03bd) | C→S | 2 | emulator-verified |
| 0x03be | [ServerFriendshipList](families/friendship.md#0x03be) | S→C | 2 | emulator-verified |
| 0x03bf | [ClientFriendshipGetLocations](families/friendship.md#0x03bf) | C→S | 4 | emulator-verified |
| 0x03c0 | [ServerFriendshipLocationUpdate](families/friendship.md#0x03c0) | S→C | 3 | emulator-verified |
| 0x03c1 | [ClientFriendshipRemoveByIdentity](families/friendship.md#0x03c1) | C→S | 2 | emulator-verified |
| 0x03c2 | [ClientFriendshipRemoveByName](families/friendship.md#0x03c2) | C→S | 3 | emulator-verified |
| 0x03c3 | [ServerFriendshipRemove](families/friendship.md#0x03c3) | S→C | 1 | emulator-verified |
| 0x03c4 | [ServerFriendshipResult](families/friendship.md#0x03c4) | S→C | 2 | emulator-verified |
| 0x03c6 | [ServerFriendshipLevelUpdate](families/friendship.md#0x03c6) | S→C | 3 | emulator-verified |
| 0x03c7 | [ClientFriendshipSetNoteByIdentity](families/friendship.md#0x03c7) | C→S | 2 | emulator-verified |
| 0x03c8 | [ClientFriendshipSetNoteByName](families/friendship.md#0x03c8) | C→S | 3 | emulator-verified |
| 0x03c9 | [ServerFriendshipSetNote](families/friendship.md#0x03c9) | S→C | 2 | emulator-verified |
| 0x03ca | [ServerFriendshipLastOnlineUpdate](families/friendship.md#0x03ca) | S→C | 3 | emulator-verified |
| 0x03cb | [ServerFriendshipTypeUpdate](families/friendship.md#0x03cb) | S→C | 2 | emulator-verified |

<a id="guilds"></a>
## Guilds

Details: [families/guilds.md](families/guilds.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x010c | [ClientGuildHolomarkUpdate](families/guilds.md#0x010c) | C→S | 2 | emulator-verified |
| 0x046f | [ServerGuildBankInventoryAdd](families/guilds.md#0x046f) | S→C | 3 | emulator-verified |
| 0x0470 | [ServerGuildBankInventoryRemove](families/guilds.md#0x0470) | S→C | 3 | emulator-verified |
| 0x0471 | [ClientGuildBankTransaction](families/guilds.md#0x0471) | C→S | 2 | emulator-verified |
| 0x0473 | [ClientGuildBankTransaction2](families/guilds.md#0x0473) | C→S | 8 | emulator-verified |
| 0x0476 | [ServerGuildBankInventoryCount](families/guilds.md#0x0476) | S→C | 4 | emulator-verified |
| 0x0477 | [ClientGuildBankTabOpen](families/guilds.md#0x0477) | C→S | 2 | emulator-verified |
| 0x0478 | [ServerGuildBankTabCount](families/guilds.md#0x0478) | S→C | 3 | emulator-verified |
| 0x0479 | [ServerGuildBankTabRename](families/guilds.md#0x0479) | S→C | 3 | emulator-verified |
| 0x047a | [ServerGuildBankTabInventory](families/guilds.md#0x047a) | S→C | 5 | emulator-verified |
| 0x0480 | [ServerGuildClassification](families/guilds.md#0x0480) | S→C | 3 | emulator-verified |
| 0x0481 | [ClientGuildRegister](families/guilds.md#0x0481) | C→S | 2 | emulator-verified |
| 0x0487 | [ServerGuildEventLogChange](families/guilds.md#0x0487) | S→C | 3 | emulator-verified |
| 0x0489 | [ServerGuildEventLog](families/guilds.md#0x0489) | S→C | 5 | emulator-verified |
| 0x048a | [ServerGuildEventLogDeleteEntry](families/guilds.md#0x048a) | S→C | 3 | emulator-verified |
| 0x048b | [ServerGuildFlagsUpdate](families/guilds.md#0x048b) | S→C | 3 | emulator-verified |
| 0x048d | [ServerGuildInfluenceAndMoney](families/guilds.md#0x048d) | S→C | 6 | emulator-verified |
| 0x048f | [ServerGuildInfoMessageUpdate](families/guilds.md#0x048f) | S→C | 3 | emulator-verified |
| 0x0490 | [ClientGuildInviteResponse](families/guilds.md#0x0490) | C→S | 1 | emulator-verified |
| 0x0491 | [ServerGuildInvite](families/guilds.md#0x0491) | S→C | 5 | emulator-verified |
| 0x0493 | [ServerGuildJoin](families/guilds.md#0x0493) | S→C | 4 | emulator-verified |
| 0x0495 | [ServerGuildRemove](families/guilds.md#0x0495) | S→C | 2 | emulator-verified |
| 0x0497 | [ServerGuildInit](families/guilds.md#0x0497) | S→C | 5 | emulator-verified |
| 0x049f | [ServerGuildRecruitmentAvailability](families/guilds.md#0x049f) | S→C | 5 | emulator-verified |
| 0x04a0 | [ServerGuildRoster](families/guilds.md#0x04a0) | S→C | 5 | emulator-verified |
| 0x04a1 | [ServerGuildBankWithdraw](families/guilds.md#0x04a1) | S→C | 3 | emulator-verified |
| 0x04a2 | [ServerGuildMemberRemove](families/guilds.md#0x04a2) | S→C | 6 | emulator-verified |
| 0x04a3 | [ServerGuildMemberChange](families/guilds.md#0x04a3) | S→C | 5 | emulator-verified |
| 0x04a5 | [ServerGuildMotdUpdate](families/guilds.md#0x04a5) | S→C | 3 | emulator-verified |
| 0x04a6 | [ClientGuildStandardModify](families/guilds.md#0x04a6) | C→S | 4 | emulator-verified |
| 0x04a8 | [ClientGuildBankMoneyTransaction](families/guilds.md#0x04a8) | C→S | 2 | emulator-verified |
| 0x04ac | [ServerGuildNameplateChange](families/guilds.md#0x04ac) | S→C | 2 | emulator-verified |
| 0x04ae | [ServerUnitGuildNameplateChanged](families/guilds.md#0x04ae) | S→C | 3 | emulator-verified |
| 0x04af | [ServerGuildRename](families/guilds.md#0x04af) | S→C | 3 | emulator-verified |
| 0x04b1 | [ClientGuildOperation](families/guilds.md#0x04b1) | C→S | 2 | emulator-verified |
| 0x04b2 | [ClientGuildPerkActivate](families/guilds.md#0x04b2) | C→S | 2 | emulator-verified |
| 0x04b3 | [ClientGuildBankTabRename](families/guilds.md#0x04b3) | C→S | 2 | emulator-verified |
| 0x04b6 | [ServerGuildPerkActivated](families/guilds.md#0x04b6) | S→C | 4 | emulator-verified |
| 0x04ba | [ServerGuildPerkDeactivated](families/guilds.md#0x04ba) | S→C | 3 | emulator-verified |
| 0x04bd | [ServerGuildPerkUnlocked](families/guilds.md#0x04bd) | S→C | 3 | emulator-verified |
| 0x04c1 | [ServerGuildPvpStatsUpdate](families/guilds.md#0x04c1) | S→C | 6 | emulator-verified |
| 0x04c3 | [ServerGuildQueueStateChanged](families/guilds.md#0x04c3) | S→C | 3 | emulator-verified |
| 0x04c5 | [ServerGuildRankChange](families/guilds.md#0x04c5) | S→C | 3 | emulator-verified |
| 0x04c9 | [ServerGuildResult](families/guilds.md#0x04c9) | S→C | 5 | emulator-verified |
| 0x04ca | [ServerGuildResult2](families/guilds.md#0x04ca) | S→C | 5 | emulator-verified |
| 0x04cf | [ClientGuildSetStandard](families/guilds.md#0x04cf) | C→S | 4 | emulator-verified |
| 0x04d0 | [ServerGuildStandard](families/guilds.md#0x04d0) | S→C | 3 | emulator-verified |
| 0x04d4 | [ServerUnitMemberOfGuildChange](families/guilds.md#0x04d4) | S→C | 3 | emulator-verified |
| 0x0767 | [ServerRecruitmentGuildsList](families/guilds.md#0x0767) | S→C | 2 | emulator-verified |
| 0x0768 | [ServerRecruitmentGuildDemands](families/guilds.md#0x0768) | S→C | 3 | emulator-verified |
| 0x0769 | [ServerRecruitmentGuildDescription](families/guilds.md#0x0769) | S→C | 3 | emulator-verified |
| 0x076a | [ServerRecruitmentGuildDetails](families/guilds.md#0x076a) | S→C | 7 | emulator-verified |
| 0x076b | [ServerRecruitmentGuildsUpdate](families/guilds.md#0x076b) | S→C | 2 | emulator-verified |
| 0x076c | [ServerRecruitmentGuildMinLevel](families/guilds.md#0x076c) | S→C | 3 | emulator-verified |
| 0x076d | [ServerRecruitmentGuildsRecruiters](families/guilds.md#0x076d) | S→C | 2 | emulator-verified |
| 0x076f | [ClientRecruitmentGuildSubscribe](families/guilds.md#0x076f) | C→S | 1 | emulator-verified |
| 0x0951 | [ServerWarPartyBossTokens](families/guilds.md#0x0951) | S→C | 4 | emulator-verified |
| 0x0956 | [ClientWarPartyBossTokensRequest](families/guilds.md#0x0956) | C→S | 1 | emulator-verified |

<a id="housing"></a>
## Housing

Details: [families/housing.md](families/housing.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00c9 | [ClientHousingResidencePrivacyLevel](families/housing.md#0x00c9) | C→S | 1 | emulator-verified |
| 0x010e | [ServerHousingBasics](families/housing.md#0x010e) | S→C | 3 | emulator-verified |
| 0x024d | [ServerHousingCommunityRename](families/housing.md#0x024d) | S→C | 3 | emulator-verified |
| 0x04dd | [ServerHousingPlacedResidencesList](families/housing.md#0x04dd) | S→C | 2 | emulator-verified |
| 0x04de | [ServerHousingResidenceDecor](families/housing.md#0x04de) | S→C | 3 | emulator-verified |
| 0x04df | [ServerHousingResidences](families/housing.md#0x04df) | S→C | 2 | emulator-verified |
| 0x04e1 | [ServerHousingPlots](families/housing.md#0x04e1) | S→C | 3 | emulator-verified |
| 0x04e6 | [ClientHousingPlaceDecor](families/housing.md#0x04e6) | C→S | 11 | emulator-verified |
| 0x04e7 | [ClientHousingAddItemToCrate](families/housing.md#0x04e7) | C→S | 1 | emulator-verified |
| 0x04ea | [ClientHousingCommunityRemoval](families/housing.md#0x04ea) | C→S | 1 | emulator-verified |
| 0x04ec | [ClientHousingCrateAllDecor](families/housing.md#0x04ec) | C→S | 1 | emulator-verified |
| 0x04f5 | [ClientHousingCommunityDonate](families/housing.md#0x04f5) | C→S | 2 | emulator-verified |
| 0x04fe | [ServerHousingHarvestItemsSentToOwner](families/housing.md#0x04fe) | S→C | 3 | emulator-verified |
| 0x0501 | [ServerHousingDefaultResidenceNameUpdate](families/housing.md#0x0501) | S→C | 1 | emulator-verified |
| 0x0506 | [ServerHousingNeighbourhoods](families/housing.md#0x0506) | S→C | 3 | emulator-verified |
| 0x0507 | [ServerHousingNeighbours](families/housing.md#0x0507) | S→C | 2 | emulator-verified |
| 0x0508 | [ServerHousingVendorList](families/housing.md#0x0508) | S→C | 3 | emulator-verified |
| 0x050a | [ClientHousingRemodel](families/housing.md#0x050a) | C→S | 9 | emulator-verified |
| 0x050b | [ClientHousingDecorUpdate](families/housing.md#0x050b) | C→S | 4 | emulator-verified |
| 0x050d | [ClientHousingChangeInteriorWallpaper](families/housing.md#0x050d) | C→S | 2 | emulator-verified |
| 0x050e | [ClientHousingFlagsUpdate](families/housing.md#0x050e) | C→S | 4 | emulator-verified |
| 0x0510 | [ClientHousingPlugUpdate](families/housing.md#0x0510) | C→S | 7 | emulator-verified |
| 0x0514 | [ServerHousingNeighbourInviteReceived](families/housing.md#0x0514) | S→C | 3 | emulator-verified |
| 0x0515 | [ClientHousingNeighbourEvict](families/housing.md#0x0515) | C→S | 2 | emulator-verified |
| 0x0518 | [ClientHousingNeighbourSetPermission](families/housing.md#0x0518) | C→S | 3 | emulator-verified |
| 0x0519 | [ServerHousingNeighbourUpdate](families/housing.md#0x0519) | S→C | 2 | emulator-verified |
| 0x051f | [ServerHousingCrateAllDecorOnPlot](families/housing.md#0x051f) | S→C | 3 | emulator-verified |
| 0x0525 | [ClientHousingVendorList](families/housing.md#0x0525) | C→S | 2 | emulator-verified |
| 0x0526 | [ServerHousingRandomCommunityList](families/housing.md#0x0526) | S→C | 2 | emulator-verified |
| 0x0527 | [ServerHousingRandomResidenceList](families/housing.md#0x0527) | S→C | 2 | emulator-verified |
| 0x0529 | [ClientHousingRenameProperty](families/housing.md#0x0529) | C→S | 2 | emulator-verified |
| 0x052a | [ClientHousingRequestCommunityPlacedResidencesList](families/housing.md#0x052a) | C→S | 0 | emulator-verified |
| 0x052b | [ClientHousingRequestCommunityPlacement](families/housing.md#0x052b) | C→S | 2 | emulator-verified |
| 0x052c | [ClientHousingRequestRandomCommunityList](families/housing.md#0x052c) | C→S | 0 | emulator-verified |
| 0x052d | [ClientHousingRequestRandomResidenceList](families/housing.md#0x052d) | C→S | 0 | emulator-verified |
| 0x052e | [ClientHousingTakeMeHome](families/housing.md#0x052e) | C→S | 0 | emulator-verified |
| 0x052f | [ClientHousingDoorInteraction](families/housing.md#0x052f) | C→S | 1 | emulator-verified |
| 0x0531 | [ClientHousingVisit](families/housing.md#0x0531) | C→S | 5 | emulator-verified |
| 0x0533 | [ServerHousingOwnership](families/housing.md#0x0533) | S→C | 3 | emulator-verified |
| 0x0536 | [ServerHousingResult](families/housing.md#0x0536) | S→C | 4 | emulator-verified |
| 0x0538 | [ClientHousingCommunityPrivacyLevel](families/housing.md#0x0538) | C→S | 2 | emulator-verified |
| 0x053a | [ServerHousingAttachUnitToDecorItem](families/housing.md#0x053a) | S→C | 4 | emulator-verified |
| 0x053b | [ServerHousingBuildState](families/housing.md#0x053b) | S→C | 5 | emulator-verified |
| 0x053c | [ClientHousingEditMode](families/housing.md#0x053c) | C→S | 2 | emulator-verified |
| 0x0788 | [ClientHousingCommunityRename](families/housing.md#0x0788) | C→S | 3 | emulator-verified |
| 0x0958 | [ServerWarPlotPlugState](families/housing.md#0x0958) | S→C | 5 | emulator-verified |

<a id="mail"></a>
## Mail

Details: [families/mail.md](families/mail.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x011e | [ClientMailDelete](families/mail.md#0x011e) | C→S | 2 | emulator-verified |
| 0x0122 | [ClientMailOpen](families/mail.md#0x0122) | C→S | 2 | emulator-verified |
| 0x0123 | [ClientMailPayCod](families/mail.md#0x0123) | C→S | 2 | emulator-verified |
| 0x0124 | [ClientMailReturn](families/mail.md#0x0124) | C→S | 1 | emulator-verified |
| 0x0125 | [ClientMailTakeAllFromSelection](families/mail.md#0x0125) | C→S | 3 | emulator-verified |
| 0x0126 | [ClientMailTakeAttachment](families/mail.md#0x0126) | C→S | 3 | emulator-verified |
| 0x0127 | [ClientMailTakeCash](families/mail.md#0x0127) | C→S | 2 | emulator-verified |
| 0x0168 | [ClientMailSend](families/mail.md#0x0168) | C→S | 9 | emulator-verified |
| 0x0566 | [ServerMailItemDeprecation](families/mail.md#0x0566) | S→C | 2 | emulator-verified |
| 0x05a2 | [ServerMailResult](families/mail.md#0x05a2) | S→C | 3 | emulator-verified |
| 0x05a3 | [ServerMailAvailable](families/mail.md#0x05a3) | S→C C→S | 3 / 3 | emulator-verified |
| 0x05a7 | [ServerMailUnavailable](families/mail.md#0x05a7) | S→C | 1 | emulator-verified |
| 0x05a8 | [ServerMailTakeAttachment](families/mail.md#0x05a8) | S→C | 3 | emulator-verified |

<a id="trading"></a>
## Trading

Details: [families/trading.md](families/trading.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x018c | [ClientP2PTradingAcceptInvite](families/trading.md#0x018c) | C→S | 0 | emulator-verified |
| 0x018d | [ClientP2PTradingAddItem](families/trading.md#0x018d) | C→S | 1 | emulator-verified |
| 0x018e | [ServerP2PTradeUpdateItem](families/trading.md#0x018e) | S→C C→S | 1 / 1 | emulator-verified |
| 0x018f | [ClientP2PTradingCancelTrade](families/trading.md#0x018f) | C→S | 0 | emulator-verified |
| 0x0190 | [ClientP2PTradingCommit](families/trading.md#0x0190) | C→S | 0 | emulator-verified |
| 0x0191 | [ClientP2PTradingDeclineInvite](families/trading.md#0x0191) | C→S | 0 | emulator-verified |
| 0x0192 | [ClientP2PTradingInitiateTrade](families/trading.md#0x0192) | C→S | 1 | emulator-verified |
| 0x0193 | [ServerP2PTradeInvite](families/trading.md#0x0193) | S→C | 1 | emulator-verified |
| 0x0194 | [ClientP2PTradingRemoveItem](families/trading.md#0x0194) | C→S | 1 | emulator-verified |
| 0x0195 | [ServerP2PTradeItemRemoved](families/trading.md#0x0195) | S→C | 1 | emulator-verified |
| 0x0196 | [ServerP2PTradeResult](families/trading.md#0x0196) | S→C | 2 | emulator-verified |
| 0x0197 | [ClientP2PTradingSetMoney](families/trading.md#0x0197) | C→S | 1 | emulator-verified |
| 0x0198 | [ServerP2PTradeUpdateMoney](families/trading.md#0x0198) | S→C C→S | 2 / 2 | emulator-verified |

<a id="marketplace"></a>
## Marketplace

Details: [families/marketplace.md](families/marketplace.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0093 | [ClientCommodityOrderCancel](families/marketplace.md#0x0093) | C→S | 3 | emulator-verified |
| 0x0094 | [ClientAuctionCancel](families/marketplace.md#0x0094) | C→S | 2 | emulator-verified |
| 0x024a | [ServerCommodityAuctionFilledPartial](families/marketplace.md#0x024a) | S→C | 2 | emulator-verified |
| 0x024b | [ServerCommodityAuctionRemoved](families/marketplace.md#0x024b) | S→C | 2 | emulator-verified |
| 0x024c | [ServerCommodityInfoResults](families/marketplace.md#0x024c) | S→C | 7 | emulator-verified |
| 0x03e6 | [ClientRequestCommodityInfo](families/marketplace.md#0x03e6) | C→S | 1 | emulator-verified |
| 0x03ec | [ClientRequestOwnedCommodityOrders](families/marketplace.md#0x03ec) | C→S | 0 | emulator-verified |
| 0x03ed | [ClientRequestOwnedItemAuctions](families/marketplace.md#0x03ed) | C→S | 0 | emulator-verified |
| 0x055e | [ClientAuctionBuyOrderSubmit](families/marketplace.md#0x055e) | C→S | 3 | emulator-verified |
| 0x055f | [ServerAuctionBidPosted](families/marketplace.md#0x055f) | S→C | 1 | emulator-verified |
| 0x0560 | [ServerAuctionBidResult](families/marketplace.md#0x0560) | S→C | 2 | emulator-verified |
| 0x0561 | [ServerAuctionExpired](families/marketplace.md#0x0561) | S→C | 1 | emulator-verified |
| 0x0562 | [ServerAuctionOutbid](families/marketplace.md#0x0562) | S→C | 1 | emulator-verified |
| 0x0563 | [ServerAuctionSearchResults](families/marketplace.md#0x0563) | S→C | 4 | emulator-verified |
| 0x0564 | [ServerAuctionWon](families/marketplace.md#0x0564) | S→C | 1 | emulator-verified |
| 0x0565 | [ServerAuctionCancelResult](families/marketplace.md#0x0565) | S→C | 2 | emulator-verified |
| 0x0640 | [ServerMarketplaceStatus](families/marketplace.md#0x0640) | S→C | 1 | emulator-verified |
| 0x064c | [ServerOwnedCommodityOrders](families/marketplace.md#0x064c) | S→C | 2 | emulator-verified |
| 0x064d | [ServerOwnedItemAuctions](families/marketplace.md#0x064d) | S→C | 2 | emulator-verified |
| 0x06da | [ClientCommoditySellOrderSubmit](families/marketplace.md#0x06da) | C→S | 1 | emulator-verified |
| 0x06db | [ServerCommodityOrderResult](families/marketplace.md#0x06db) | S→C | 3 | emulator-verified |
| 0x06dc | [ClientAuctionSellOrderSubmit](families/marketplace.md#0x06dc) | C→S | 3 | emulator-verified |
| 0x06dd | [ServerAuctionPostResult](families/marketplace.md#0x06dd) | S→C | 2 | emulator-verified |
| 0x07dc | [ClientAuctionsByFilterRequest](families/marketplace.md#0x07dc) | C→S | 11 | emulator-verified |

<a id="storefront"></a>
## Storefront

Details: [families/storefront.md](families/storefront.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00be | [ClientVendorPurchase](families/storefront.md#0x00be) | C→S | 2 | emulator-verified |
| 0x0828 | [ClientStorefrontPurchaseAccount](families/storefront.md#0x0828) | C→S | 4 | emulator-verified |
| 0x082a | [ClientStorefrontPurchaseCharacter](families/storefront.md#0x082a) | C→S | 1 | emulator-verified |
| 0x082d | [ClientStorefrontRequestCatalog](families/storefront.md#0x082d) | C→S | 1 | emulator-verified |
| 0x0987 | [ServerStoreFinalise](families/storefront.md#0x0987) | S→C | 0 | oracle-verified |
| 0x0988 | [ServerStoreCategories](families/storefront.md#0x0988) | S→C | 5 | oracle-verified |
| 0x098b | [ServerStoreOffers](families/storefront.md#0x098b) | S→C | 2 | oracle-verified |

<a id="account"></a>
## Account

Details: [families/account.md](families/account.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0129 | [ServerUnlockMount](families/account.md#0x0129) | S→C | 1 | oracle-verified |
| 0x0233 | [ClientPendingAccountItemClaim](families/account.md#0x0233) | C→S | 1 | emulator-verified |
| 0x0265 | [ClientCreddExchangeBuyOrderSubmit](families/account.md#0x0265) | C→S | 2 | emulator-verified |
| 0x0267 | [ClientCreddExchangeOrderCancel](families/account.md#0x0267) | C→S | 2 | emulator-verified |
| 0x0269 | [ClientCreddExchangeInfoRequest](families/account.md#0x0269) | C→S | 0 | emulator-verified |
| 0x026a | [ServerCreddExchangeInfo](families/account.md#0x026a) | S→C | 6 | emulator-verified |
| 0x026b | [ClientCreddExchangeSellOrderSubmit](families/account.md#0x026b) | C→S | 3 | emulator-verified |
| 0x03e7 | [ClientCreddHistoryRequest](families/account.md#0x03e7) | C→S | 0 | emulator-verified |
| 0x03f1 | [ClientAccountItemGiftToAccountFriend](families/account.md#0x03f1) | C→S | 4 | emulator-verified |
| 0x03f2 | [ClientAccountItemGiftByIdentity](families/account.md#0x03f2) | C→S | 2 | emulator-verified |
| 0x0400 | [ClientItemGenericUnlock](families/account.md#0x0400) | C→S | 1 | emulator-verified |
| 0x0770 | [ClientCreddRedeem](families/account.md#0x0770) | C→S | 0 | emulator-verified |
| 0x078f | [ClientDailyLoginRewardsRequest](families/account.md#0x078f) | C→S | 0 | emulator-verified |
| 0x079e | [ClientPremiumLockboxKeyRequest](families/account.md#0x079e) | C→S | 0 | emulator-verified |
| 0x07c6 | [ClientAccountItemGiftReturn](families/account.md#0x07c6) | C→S | 1 | emulator-verified |
| 0x0839 | [ClientAccountItemTake](families/account.md#0x0839) | C→S | 1 | emulator-verified |
| 0x0918 | [ServerEntitlement](families/account.md#0x0918) | S→C | 2 | emulator-verified |
| 0x0966 | [ServerAccountCurrencies](families/account.md#0x0966) | S→C | 2 | emulator-verified |
| 0x0967 | [ServerAccountCurrencyGrant](families/account.md#0x0967) | S→C | 4 | emulator-verified |
| 0x0968 | [ServerAccountEntitlements](families/account.md#0x0968) | S→C | 2 | oracle-verified |
| 0x0969 | [ServerAccountItemCooldowns](families/account.md#0x0969) | S→C | 2 | emulator-verified |
| 0x096a | [ServerAccountItemInProgressUpdate](families/account.md#0x096a) | S→C | 2 | emulator-verified |
| 0x096b | [ServerAccountItemsInProgress](families/account.md#0x096b) | S→C | 3 | emulator-verified |
| 0x096c | [ServerAccountItemInProgressRemove](families/account.md#0x096c) | S→C | 2 | emulator-verified |
| 0x096d | [ServerAccountItems](families/account.md#0x096d) | S→C | 2 | emulator-verified |
| 0x096e | [ServerDailyLoginUpdate](families/account.md#0x096e) | S→C | 7 | emulator-verified |
| 0x096f | [ServerOmnibitsWeeklyBonus](families/account.md#0x096f) | S→C | 1 | emulator-verified |
| 0x0970 | [ServerAccountOperationResult](families/account.md#0x0970) | S→C | 2 | emulator-verified |
| 0x0971 | [ServerAccountPrivilegeRestrictionUpdate](families/account.md#0x0971) | S→C | 2 | emulator-verified |
| 0x0973 | [ServerAccountEntitlement](families/account.md#0x0973) | S→C | 2 | emulator-verified |
| 0x0974 | [ServerAccountItemCooldownSet](families/account.md#0x0974) | S→C | 2 | emulator-verified |
| 0x0975 | [ServerAccountItemAdd](families/account.md#0x0975) | S→C | 1 | emulator-verified |
| 0x0976 | [ServerPendingAccountItemAdd](families/account.md#0x0976) | S→C | 1 | emulator-verified |
| 0x0977 | [ServerPendingAccountItemsClear](families/account.md#0x0977) | S→C | 0 | emulator-verified |
| 0x0978 | [ServerCreddOperationHistory](families/account.md#0x0978) | S→C | 2 | emulator-verified |
| 0x0979 | [ServerPendingAccountItemsAdd](families/account.md#0x0979) | S→C | 2 | emulator-verified |
| 0x097b | [ServerCreddRedeemResult](families/account.md#0x097b) | S→C | 1 | emulator-verified |
| 0x097c | [ServerAccountItemRemove](families/account.md#0x097c) | S→C | 1 | emulator-verified |
| 0x097d | [ServerPendingAccountItemRemove](families/account.md#0x097d) | S→C | 2 | emulator-verified |
| 0x097e | [ServerPendingAccountItemGroupRemove](families/account.md#0x097e) | S→C | 2 | emulator-verified |
| 0x097f | [ServerAccountTier](families/account.md#0x097f) | S→C | 1 | oracle-verified |
| 0x0980 | [ServerWalletUpdate](families/account.md#0x0980) | S→C | 1 | emulator-verified |
| 0x0981 | [ServerGenericUnlockAccountList](families/account.md#0x0981) | S→C | 2 | oracle-verified |
| 0x0982 | [ServerGenericUnlockAccount](families/account.md#0x0982) | S→C | 1 | emulator-verified |
| 0x0983 | [ServerGenericUnlockCharacterList](families/account.md#0x0983) | S→C | 2 | emulator-verified |
| 0x0984 | [ServerGenericUnlockCharacterRefresh](families/account.md#0x0984) | S→C | 2 | emulator-verified |
| 0x0985 | [ServerGenericUnlockResult](families/account.md#0x0985) | S→C | 1 | emulator-verified |

<a id="tradeskills"></a>
## Tradeskills

Details: [families/tradeskills.md](families/tradeskills.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x084a | [ClientCraftingAdditive](families/tradeskills.md#0x084a) | C→S | 3 | emulator-verified |
| 0x084c | [ServerProfessionModifiers](families/tradeskills.md#0x084c) | S→C | 2 | emulator-verified |
| 0x084d | [ClientCraftingAbandon](families/tradeskills.md#0x084d) | C→S | 0 | emulator-verified |
| 0x084e | [ClientTradeskillPickTalent](families/tradeskills.md#0x084e) | C→S | 3 | emulator-verified |
| 0x084f | [ClientCraftingComplexCraft](families/tradeskills.md#0x084f) | C→S | 6 | emulator-verified |
| 0x0850 | [ClientCraftingSimpleCraft](families/tradeskills.md#0x0850) | C→S | 3 | emulator-verified |
| 0x0851 | [ClientCraftingCraftItem](families/tradeskills.md#0x0851) | C→S | 2 | emulator-verified |
| 0x0852 | [ClientCraftingCraftItemAutoCraft](families/tradeskills.md#0x0852) | C→S | 4 | emulator-verified |
| 0x0853 | [ServerCraftingFinish](families/tradeskills.md#0x0853) | S→C | 9 | emulator-verified |
| 0x0854 | [ServerCraftingCurrentCraft](families/tradeskills.md#0x0854) | S→C | 13 | emulator-verified |
| 0x0856 | [ServerProfessionsLoad](families/tradeskills.md#0x0856) | S→C | 9 | emulator-verified |
| 0x0857 | [ClientTradeskillLearn](families/tradeskills.md#0x0857) | C→S | 2 | emulator-verified |
| 0x0858 | [ClientTradeskillResetTalents](families/tradeskills.md#0x0858) | C→S | 1 | emulator-verified |
| 0x0859 | [ClientCraftingRuneSlotAdd](families/tradeskills.md#0x0859) | C→S | 3 | emulator-verified |
| 0x085a | [ClientCraftingRuneSlotClear](families/tradeskills.md#0x085a) | C→S | 4 | emulator-verified |
| 0x085b | [ClientCraftingRuneInstall](families/tradeskills.md#0x085b) | C→S | 3 | emulator-verified |
| 0x085c | [ClientCraftingRuneSlotReroll](families/tradeskills.md#0x085c) | C→S | 3 | emulator-verified |
| 0x085d | [ServerTradeskillSigilResult](families/tradeskills.md#0x085d) | S→C | 1 | emulator-verified |
| 0x085e | [ServerSchematicRemoveLearned](families/tradeskills.md#0x085e) | S→C | 2 | emulator-verified |
| 0x085f | [ServerSchematicAddLearned](families/tradeskills.md#0x085f) | S→C | 4 | emulator-verified |
| 0x0860 | [ServerProfessionUpdate](families/tradeskills.md#0x0860) | S→C | 6 | emulator-verified |
| 0x0861 | [ServerTradeskillRelearnCooldown](families/tradeskills.md#0x0861) | S→C | 1 | emulator-verified |

<a id="costumes"></a>
## Costumes

Details: [families/costumes.md](families/costumes.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00d8 | [ServerCostume](families/costumes.md#0x00d8) | S→C | 5 | emulator-verified |
| 0x00d9 | [ServerCostumeList](families/costumes.md#0x00d9) | S→C | 2 | emulator-verified |
| 0x0255 | [ClientCostumeSave](families/costumes.md#0x0255) | C→S | 6 | emulator-verified |
| 0x0256 | [ClientCostumeSet](families/costumes.md#0x0256) | C→S | 1 | emulator-verified |
| 0x0257 | [ServerCostumeSaveResult](families/costumes.md#0x0257) | S→C | 3 | emulator-verified |
| 0x0258 | [ServerCostumeItemUnlockMultiple](families/costumes.md#0x0258) | S→C | 3 | emulator-verified |
| 0x0259 | [ServerCostumeItemUnlock](families/costumes.md#0x0259) | S→C | 2 | emulator-verified |
| 0x025a | [ServerCostumeItemList](families/costumes.md#0x025a) | S→C | 2 | emulator-verified |
| 0x038b | [ClientCostumeItemForget](families/costumes.md#0x038b) | C→S | 1 | emulator-verified |
| 0x090f | [ClientCostumeItemUnlock](families/costumes.md#0x090f) | C→S | 1 | emulator-verified |

<a id="pets"></a>
## Pets

Details: [families/pets.md](families/pets.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0068 | [ServerPetSpawned](families/pets.md#0x0068) | S→C | 1 | emulator-verified |
| 0x012e | [ServerPetCustomisationList](families/pets.md#0x012e) | S→C | 3 | emulator-verified |
| 0x012f | [ServerPetCustomisation](families/pets.md#0x012f) | S→C | 1 | emulator-verified |
| 0x01ae | [ServerUnlockVanityPet](families/pets.md#0x01ae) | S→C | 1 | emulator-verified |
| 0x023b | [ServerPetClearFlair](families/pets.md#0x023b) | S→C | 0 | emulator-verified |
| 0x068b | [ServerPetCustomisationFailed](families/pets.md#0x068b) | S→C | 5 | emulator-verified |
| 0x068d | [ServerUnlockPetFlair](families/pets.md#0x068d) | S→C | 1 | emulator-verified |
| 0x068e | [ClientPetSetStance](families/pets.md#0x068e) | C→S | 2 | emulator-verified |
| 0x068f | [ServerPetStanceChanged](families/pets.md#0x068f) | S→C | 2 | emulator-verified |
| 0x077f | [ServerPetDespawned](families/pets.md#0x077f) | S→C | 1 | emulator-verified |
| 0x07ed | [ClientPetCustomisation](families/pets.md#0x07ed) | C→S | 4 | emulator-verified |
| 0x082f | [ClientSummonVanityPet](families/pets.md#0x082f) | C→S | 1 | emulator-verified |

<a id="matching-pvp"></a>
## Matching & PvP

Details: [families/matching-pvp.md](families/matching-pvp.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00c1 | [ServerDuelCancelWarning](families/matching-pvp.md#0x00c1) | S→C | 0 | emulator-verified |
| 0x00e8 | [ClientDuelAccept](families/matching-pvp.md#0x00e8) | C→S | 0 | emulator-verified |
| 0x00e9 | [ClientDuelDecline](families/matching-pvp.md#0x00e9) | C→S | 0 | emulator-verified |
| 0x00ea | [ClientDuelForfeit](families/matching-pvp.md#0x00ea) | C→S | 0 | emulator-verified |
| 0x00eb | [ServerDuelFailure](families/matching-pvp.md#0x00eb) | S→C | 1 | emulator-verified |
| 0x00ec | [ClientDuelInitate](families/matching-pvp.md#0x00ec) | C→S | 0 | emulator-verified |
| 0x0114 | [ServerDuelLeftArea](families/matching-pvp.md#0x0114) | S→C | 0 | emulator-verified |
| 0x013c | [ServerPveRatingUpdate](families/matching-pvp.md#0x013c) | S→C | 2 | emulator-verified |
| 0x013d | [ServerPvpCooldownClear](families/matching-pvp.md#0x013d) | S→C | 0 | emulator-verified |
| 0x013e | [ServerPvpCooldownUpdate](families/matching-pvp.md#0x013e) | S→C | 1 | emulator-verified |
| 0x0140 | [ServerPvpRatingUpdate](families/matching-pvp.md#0x0140) | S→C | 2 | emulator-verified |
| 0x0170 | [ClientSetIgnoreDuelRequests](families/matching-pvp.md#0x0170) | C→S | 1 | emulator-verified |
| 0x0173 | [ClientPvpToggleFlags](families/matching-pvp.md#0x0173) | C→S | 1 | emulator-verified |
| 0x05b0 | [ServerMatchingManager0x5B0](families/matching-pvp.md#0x05b0) | S→C | 1 | emulator-verified |
| 0x05b2 | [ClientMatchingRoleCheckResponse](families/matching-pvp.md#0x05b2) | C→S | 3 | emulator-verified |
| 0x05b8 | [ServerMatchingEligibilityChanged](families/matching-pvp.md#0x05b8) | S→C | 1 | emulator-verified |
| 0x05bc | [ServerMatchingMatchReadyCancel](families/matching-pvp.md#0x05bc) | S→C | 0 | emulator-verified |
| 0x05be | [ServerMatchingMatchFinished](families/matching-pvp.md#0x05be) | S→C | 0 | emulator-verified |
| 0x05bf | [ServerMatchingMatchEntered](families/matching-pvp.md#0x05bf) | S→C | 1 | emulator-verified |
| 0x05c0 | [ServerMatchingMatchExited](families/matching-pvp.md#0x05c0) | S→C | 0 | emulator-verified |
| 0x05c4 | [ServerMatchingMatchInProgressReady](families/matching-pvp.md#0x05c4) | S→C | 3 | emulator-verified |
| 0x05c6 | [ServerMatchingMatchJoined](families/matching-pvp.md#0x05c6) | S→C | 1 | emulator-verified |
| 0x05c8 | [ClientMatchingMatchReadyResponse](families/matching-pvp.md#0x05c8) | C→S | 1 | emulator-verified |
| 0x05ca | [ServerMatchingMatchReady](families/matching-pvp.md#0x05ca) | S→C | 3 | emulator-verified |
| 0x05cc | [ServerMatchingMatchParticipantCountUpdate](families/matching-pvp.md#0x05cc) | S→C | 1 | emulator-verified |
| 0x05d1 | [ClientMatchingMatchInitiateVoteToKick](families/matching-pvp.md#0x05d1) | C→S | 1 | emulator-verified |
| 0x05d3 | [ClientMatchingMatchInitiateVoteToSurrender](families/matching-pvp.md#0x05d3) | C→S | 0 | emulator-verified |
| 0x05d5 | [ClientMatchingMatchInitiateLookingForReplacements](families/matching-pvp.md#0x05d5) | C→S | 1 | emulator-verified |
| 0x05d9 | [ServerMatchingPenaltyUpdated](families/matching-pvp.md#0x05d9) | S→C | 1 | emulator-verified |
| 0x05da | [ClientMatchingMatchLeave](families/matching-pvp.md#0x05da) | C→S | 0 | emulator-verified |
| 0x05dc | [ServerMatchingMatchLeft](families/matching-pvp.md#0x05dc) | S→C | 1 | emulator-verified |
| 0x05e5 | [ServerMatchingMatchPvpPoolUpdated](families/matching-pvp.md#0x05e5) | S→C | 1 | emulator-verified |
| 0x05e6 | [ServerMatchingPvpInactivityAlert](families/matching-pvp.md#0x05e6) | S→C | 1 | emulator-verified |
| 0x05e7 | [ServerMatchingPvpKillNotification](families/matching-pvp.md#0x05e7) | S→C | 6 | emulator-verified |
| 0x05e8 | [ServerMatchingMatchPvpStateInitial](families/matching-pvp.md#0x05e8) | S→C | 2 | emulator-verified |
| 0x05e9 | [ServerMatchingMatchPvpFinished](families/matching-pvp.md#0x05e9) | S→C | 3 | emulator-verified |
| 0x05ea | [ServerMatchingMatchPvpStateUpdated](families/matching-pvp.md#0x05ea) | S→C | 2 | emulator-verified |
| 0x05ed | [ServerMatchingPvpRatingUpdated](families/matching-pvp.md#0x05ed) | S→C | 5 | emulator-verified |
| 0x05ee | [ServerMatchingPvpTeamInfoUpdate](families/matching-pvp.md#0x05ee) | S→C | 2 | emulator-verified |
| 0x05f1 | [ServerMatchingRoleCheckStarted](families/matching-pvp.md#0x05f1) | S→C | 1 | emulator-verified |
| 0x0600 | [ServerMatchingGroupMemberRoleSelection](families/matching-pvp.md#0x0600) | S→C | 3 | emulator-verified |
| 0x0602 | [ClientMatchingStopLookingForReplacements](families/matching-pvp.md#0x0602) | C→S | 0 | emulator-verified |
| 0x060d | [ServerMatchingMatchVoteKickCancelled](families/matching-pvp.md#0x060d) | S→C | 0 | emulator-verified |
| 0x0612 | [ServerMatchingMatchVoteKickFailed](families/matching-pvp.md#0x0612) | S→C | 0 | emulator-verified |
| 0x0614 | [ServerMatchingMatchVoteKickBegin](families/matching-pvp.md#0x0614) | S→C | 4 | emulator-verified |
| 0x0616 | [ServerMatchingMatchKickCooldownUpdate](families/matching-pvp.md#0x0616) | S→C | 2 | emulator-verified |
| 0x0617 | [ClientMatchingMatchCastVoteKick](families/matching-pvp.md#0x0617) | C→S | 2 | emulator-verified |
| 0x061a | [ServerMatchingMatchVoteKickSucceeded](families/matching-pvp.md#0x061a) | S→C | 0 | emulator-verified |
| 0x061f | [ServerMatchingMatchVoteSurrenderFailed](families/matching-pvp.md#0x061f) | S→C | 0 | emulator-verified |
| 0x0621 | [ServerMatchingMatchVoteSurrenderBegin](families/matching-pvp.md#0x0621) | S→C | 0 | emulator-verified |
| 0x0623 | [ServerMatchingMatchOperationResult](families/matching-pvp.md#0x0623) | S→C | 2 | emulator-verified |
| 0x0624 | [ClientMatchingMatchCastVoteSurrender](families/matching-pvp.md#0x0624) | C→S | 1 | emulator-verified |
| 0x0628 | [ServerMatchingAverageWaitTimeUpdate](families/matching-pvp.md#0x0628) | S→C | 2 | emulator-verified |
| 0x0893 | [ServerDuelCountdown](families/matching-pvp.md#0x0893) | S→C | 2 | emulator-verified |
| 0x0894 | [ServerDuelResult](families/matching-pvp.md#0x0894) | S→C | 3 | emulator-verified |
| 0x0895 | [ServerDuelStart](families/matching-pvp.md#0x0895) | S→C | 2 | emulator-verified |
| 0x0896 | [ServerDuelChallenge](families/matching-pvp.md#0x0896) | S→C | 2 | emulator-verified |
| 0x08bd | [ServerUnitPvpStateChange](families/matching-pvp.md#0x08bd) | S→C | 2 | emulator-verified |
| 0x0954 | [ServerWarPartyMatchResults](families/matching-pvp.md#0x0954) | S→C | 1 | emulator-verified |

<a id="public-events"></a>
## Public Events

Details: [families/public-events.md](families/public-events.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00d6 | [ServerPublicEventEnd](families/public-events.md#0x00d6) | S→C | 13 | emulator-verified |
| 0x0112 | [ServerPublicEventStart](families/public-events.md#0x0112) | S→C | 11 | emulator-verified |
| 0x0113 | [ServerPublicEventLeave](families/public-events.md#0x0113) | S→C | 2 | emulator-verified |
| 0x0130 | [ServerPublicEventStatsUpdate](families/public-events.md#0x0130) | S→C | 5 | emulator-verified |
| 0x0131 | [ServerPublicEventLocationUpdate](families/public-events.md#0x0131) | S→C | 3 | emulator-verified |
| 0x0132 | [ServerPublicEventObjectiveUpdate](families/public-events.md#0x0132) | S→C | 9 | emulator-verified |
| 0x0133 | [ServerPublicEventObjectiveNotificationMode](families/public-events.md#0x0133) | S→C | 2 | emulator-verified |
| 0x0134 | [ServerPublicEventObjectiveStatusUpdate](families/public-events.md#0x0134) | S→C | 2 | emulator-verified |
| 0x0135 | [ServerPublicEventTeamMultiplier](families/public-events.md#0x0135) | S→C | 2 | emulator-verified |
| 0x0136 | [ServerPublicEventTimeUpdate](families/public-events.md#0x0136) | S→C | 3 | emulator-verified |
| 0x0137 | [ServerPublicEventPersonalStatsUpdate](families/public-events.md#0x0137) | S→C | 2 | emulator-verified |
| 0x0138 | [ServerPublicEventMapRegionUpdate](families/public-events.md#0x0138) | S→C | 3 | emulator-verified |
| 0x013a | [ServerPublicEventResetObjectiveState](families/public-events.md#0x013a) | S→C | 2 | emulator-verified |
| 0x013b | [ServerPublicEventPersonalStatUpdate](families/public-events.md#0x013b) | S→C | 3 | emulator-verified |
| 0x06ee | [ClientPublicEventVote](families/public-events.md#0x06ee) | C→S | 4 | emulator-verified |
| 0x06f1 | [ServerPublicEventVoteInitate](families/public-events.md#0x06f1) | S→C | 3 | emulator-verified |
| 0x06f5 | [ServerPublicEventBombDropped](families/public-events.md#0x06f5) | S→C | 2 | emulator-verified |
| 0x06f6 | [ServerPublicEventBombStatus](families/public-events.md#0x06f6) | S→C | 3 | emulator-verified |
| 0x06f9 | [ServerPublicEventObjectiveStart](families/public-events.md#0x06f9) | S→C | 1 | emulator-verified |
| 0x06fa | [ClientPublicEventRequestScoreboard](families/public-events.md#0x06fa) | C→S | 2 | emulator-verified |
| 0x06fd | [ServerPublicEventVoteEnd](families/public-events.md#0x06fd) | S→C | 3 | emulator-verified |
| 0x06fe | [ServerPublicEventDetailedVoteInitiate](families/public-events.md#0x06fe) | S→C | 7 | emulator-verified |
| 0x06ff | [ServerPublicEventVoteTally](families/public-events.md#0x06ff) | S→C | 3 | emulator-verified |
| 0x0700 | [ServerPublicEventTriggerUiUpdates](families/public-events.md#0x0700) | S→C | 2 | emulator-verified |
| 0x0848 | [ServerMapTrackedUnitDisable](families/public-events.md#0x0848) | S→C | 1 | emulator-verified |
| 0x0849 | [ServerMapTrackedUnitUpdate](families/public-events.md#0x0849) | S→C | 5 | emulator-verified |
| 0x08bb | [ServerPublicEventUnitAdd](families/public-events.md#0x08bb) | S→C | 3 | emulator-verified |
| 0x08bc | [ServerPublicEventUnitUpdate](families/public-events.md#0x08bc) | S→C | 3 | emulator-verified |

<a id="instances"></a>
## Instances

Details: [families/instances.md](families/instances.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00d2 | [ClientClosedInstanceSettings](families/instances.md#0x00d2) | C→S | 1 | emulator-verified |
| 0x00d3 | [ServerHideInstanceGameModeDialog](families/instances.md#0x00d3) | S→C | 1 | emulator-verified |
| 0x00f1 | [ServerInstanceSettings](families/instances.md#0x00f1) | S→C | 4 | emulator-verified |
| 0x0153 | [ClientResetSingleInstance](families/instances.md#0x0153) | C→S | 1 | emulator-verified |
| 0x0154 | [ServerInstanceResetFailed](families/instances.md#0x0154) | S→C | 1 | emulator-verified |
| 0x0155 | [ServerInstanceResetResult](families/instances.md#0x0155) | S→C | 2 | emulator-verified |
| 0x0158 | [ServerShowInstanceRestrictedDialog](families/instances.md#0x0158) | S→C | 1 | emulator-verified |
| 0x0163 | [ClientSetInstanceSettings](families/instances.md#0x0163) | C→S | 4 | emulator-verified |
| 0x0164 | [ServerShowInstanceGameModeDialog](families/instances.md#0x0164) | S→C | 11 | emulator-verified |
| 0x0555 | [ServerInstanceBusy](families/instances.md#0x0555) | S→C | 1 | emulator-verified |
| 0x057c | [ClientLeavePendingRemovalInstance](families/instances.md#0x057c) | C→S | 0 | emulator-verified |
| 0x0719 | [ClientRaidInfoRequest](families/instances.md#0x0719) | C→S | 0 | emulator-verified |
| 0x071a | [ServerRaidInfoResponse](families/instances.md#0x071a) | S→C | 2 | emulator-verified |
| 0x07b4 | [ClientResetInstances](families/instances.md#0x07b4) | C→S | 0 | emulator-verified |

<a id="rewards"></a>
## Rewards

Details: [families/rewards.md](families/rewards.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x01ac | [ServerExperienceGained](families/rewards.md#0x01ac) | S→C | 5 | oracle-verified |
| 0x03cd | [ClientFortuneFlipCard](families/rewards.md#0x03cd) | C→S | 1 | emulator-verified |
| 0x03cf | [ServerFortuneCardUpdate](families/rewards.md#0x03cf) | S→C | 3 | emulator-verified |
| 0x03d0 | [ServerFortuneReset](families/rewards.md#0x03d0) | S→C | 1 | emulator-verified |
| 0x03d1 | [ServerFortuneCards](families/rewards.md#0x03d1) | S→C | 6 | emulator-verified |
| 0x03d2 | [ServerFortuneRewards](families/rewards.md#0x03d2) | S→C | 8 | emulator-verified |
| 0x03d3 | [ClientFortuneNotifyStorefront](families/rewards.md#0x03d3) | C→S | 0 | emulator-verified |
| 0x03d4 | [ClientFortuneStart](families/rewards.md#0x03d4) | C→S | 0 | emulator-verified |
| 0x0793 | [ClientFortuneNotifyGame](families/rewards.md#0x0793) | C→S | 0 | emulator-verified |
| 0x07a5 | [ClientReplayLevelRequest](families/rewards.md#0x07a5) | C→S | 1 | emulator-verified |
| 0x07c7 | [ServerRewardRotationLockedRemove](families/rewards.md#0x07c7) | S→C | 1 | emulator-verified |
| 0x07c8 | [ServerRewardRotationLockedList](families/rewards.md#0x07c8) | S→C | 2 | emulator-verified |
| 0x07c9 | [ServerRewardRotationLockedUpdate](families/rewards.md#0x07c9) | S→C | 1 | emulator-verified |
| 0x07ca | [ServerRewardRotations](families/rewards.md#0x07ca) | S→C | 2 | emulator-verified |
| 0x07cb | [ServerRewardRotationLockedAdd](families/rewards.md#0x07cb) | S→C | 1 | emulator-verified |
| 0x07cc | [ClientRewardRotationsRequestUpdate](families/rewards.md#0x07cc) | C→S | 1 | emulator-verified |
| 0x07cd | [ServerRewardTrackAdd](families/rewards.md#0x07cd) | S→C | 7 | emulator-verified |
| 0x07ce | [ClientRewardTrackClaimRewardPoint](families/rewards.md#0x07ce) | C→S | 2 | emulator-verified |
| 0x07cf | [ClientRewardTrackChooseTrack](families/rewards.md#0x07cf) | C→S | 1 | emulator-verified |
| 0x07d0 | [ServerRewardTrackRemove](families/rewards.md#0x07d0) | S→C | 1 | emulator-verified |
| 0x07d3 | [ServerRewardTracksReload](families/rewards.md#0x07d3) | S→C | 2 | emulator-verified |
| 0x07d5 | [ServerRewardTrackUpdate](families/rewards.md#0x07d5) | S→C | 5 | emulator-verified |
| 0x0919 | [ServerCombatReward](families/rewards.md#0x0919) | S→C | 4 | oracle-verified |
| 0x092c | [ServerPremiumRewards](families/rewards.md#0x092c) | S→C | 2 | emulator-verified |

<a id="world-map"></a>
## World & Map

Details: [families/world-map.md](families/world-map.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0061 | [ServerPlayerEnteredWorld](families/world-map.md#0x0061) | S→C | 0 | emulator-verified |
| 0x0091 | [ServerGameCameraRotation](families/world-map.md#0x0091) | S→C | 2 | emulator-verified |
| 0x00ad | [ServerChangeWorld](families/world-map.md#0x00ad) | S→C | 2 | oracle-verified |
| 0x00f2 | [ClientEnteredWorld](families/world-map.md#0x00f2) | C→S | 1 | emulator-verified |
| 0x0109 | [ServerHazardAction](families/world-map.md#0x0109) | S→C | 2 | emulator-verified |
| 0x010a | [ServerHazardList](families/world-map.md#0x010a) | S→C C→S | 2 / 2 | emulator-verified |
| 0x010b | [ServerHazardModifiers](families/world-map.md#0x010b) | S→C C→S | 4 / 4 | emulator-verified |
| 0x0171 | [ServerPhaseVisibilityWorldLocation](families/world-map.md#0x0171) | S→C | 2 | emulator-verified |
| 0x0178 | [Server_0x178_SoundTrigger](families/world-map.md#0x0178) | S→C | 0 | emulator-verified |
| 0x01b4 | [ServerZoneMap](families/world-map.md#0x01b4) | S→C | 3 | emulator-verified |
| 0x063a | [ClientZoneChange](families/world-map.md#0x063a) | S→C C→S | 2 / 2 | emulator-verified |
| 0x0688 | [ServerPendingWorldRemovalCancel](families/world-map.md#0x0688) | S→C | 0 | emulator-verified |
| 0x0689 | [ServerPendingWorldRemoval](families/world-map.md#0x0689) | S→C | 1 | emulator-verified |
| 0x0737 | [ServerGenericMapNode](families/world-map.md#0x0737) | S→C | 2 | emulator-verified |
| 0x0754 | [ClientGenericMapNodeChosen](families/world-map.md#0x0754) | C→S | 1 | emulator-verified |
| 0x0758 | [ServerGenericMapShow](families/world-map.md#0x0758) | S→C | 3 | emulator-verified |
| 0x07e4 | [ServerDestinationArrowClear](families/world-map.md#0x07e4) | S→C | 0 | emulator-verified |
| 0x07e5 | [ServerDestinationArrowSet](families/world-map.md#0x07e5) | S→C | 4 | emulator-verified |
| 0x083c | [ServerLoadingScreen](families/world-map.md#0x083c) | S→C | 0 | emulator-verified |
| 0x0965 | [ServerMapUpdateHexGroup](families/world-map.md#0x0965) | S→C | 4 | emulator-verified |

<a id="cinematics"></a>
## Cinematics

Details: [families/cinematics.md](families/cinematics.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0210 | [ServerCinematicComplete](families/cinematics.md#0x0210) | S→C | 0 | emulator-verified |
| 0x0211 | [ServerCinematicPlatformAdd](families/cinematics.md#0x0211) | S→C | 4 | emulator-verified |
| 0x0212 | [ServerCinematicTransitionPosition](families/cinematics.md#0x0212) | S→C | 4 | emulator-verified |
| 0x0213 | [ServerCinematicCameraAttach](families/cinematics.md#0x0213) | S→C | 5 | emulator-verified |
| 0x0214 | [ServerCinematicCameraPosVel](families/cinematics.md#0x0214) | S→C | 8 | emulator-verified |
| 0x0215 | [ServerCinematicCameraSpline](families/cinematics.md#0x0215) | S→C | 6 | emulator-verified |
| 0x0216 | [ServerCinematicCameraTransition](families/cinematics.md#0x0216) | S→C | 5 | emulator-verified |
| 0x0217 | [ServerCinematicCameraSubject](families/cinematics.md#0x0217) | S→C | 3 | emulator-verified |
| 0x0218 | [ServerCinematicCamera](families/cinematics.md#0x0218) | S→C | 6 | emulator-verified |
| 0x0219 | [ServerCinematicPlayerControl](families/cinematics.md#0x0219) | S→C | 2 | emulator-verified |
| 0x021a | [ServerCinematicFullScreenEffectAdd](families/cinematics.md#0x021a) | S→C | 2 | emulator-verified |
| 0x021b | [ServerCinematicMissileActorAdd](families/cinematics.md#0x021b) | S→C | 5 | emulator-verified |
| 0x021c | [ServerCinematicVisualEffectAdd](families/cinematics.md#0x021c) | S→C | 8 | emulator-verified |
| 0x021d | [ServerCinematicActorRemove](families/cinematics.md#0x021d) | S→C | 2 | emulator-verified |
| 0x021e | [ServerCinematicPlatformDetachActor](families/cinematics.md#0x021e) | S→C | 2 | emulator-verified |
| 0x021f | [ServerCinematicAdvanceToEnding](families/cinematics.md#0x021f) | S→C | 1 | emulator-verified |
| 0x0220 | [ServerCinematicActorVisibility](families/cinematics.md#0x0220) | S→C | 4 | emulator-verified |
| 0x0221 | [ServerCinematicCameraRotation](families/cinematics.md#0x0221) | S→C | 3 | emulator-verified |
| 0x0222 | [ServerCinematicScaleTransition](families/cinematics.md#0x0222) | S→C | 4 | emulator-verified |
| 0x0223 | [ServerCinematicFullScreenEffectRemove](families/cinematics.md#0x0223) | S→C | 2 | emulator-verified |
| 0x0224 | [ServerCinematicMissileActorRemove](families/cinematics.md#0x0224) | S→C | 2 | emulator-verified |
| 0x0225 | [ServerCinematicVisualEffectEnd](families/cinematics.md#0x0225) | S→C | 2 | emulator-verified |
| 0x0226 | [ServerCinematicStartTime](families/cinematics.md#0x0226) | S→C | 1 | emulator-verified |
| 0x0227 | [ServerCinematicFlags](families/cinematics.md#0x0227) | S→C | 2 | emulator-verified |
| 0x0228 | [ServerCinematicActorAdd](families/cinematics.md#0x0228) | S→C | 11 | emulator-verified |
| 0x0229 | [ServerCinematicStoryPanelDialogHide](families/cinematics.md#0x0229) | S→C | 1 | emulator-verified |
| 0x022a | [ServerCinematicText](families/cinematics.md#0x022a) | S→C | 3 | emulator-verified |
| 0x022b | [ServerCinematic022B](families/cinematics.md#0x022b) | S→C | 2 | emulator-verified |
| 0x022c | [ServerCinematicEnd](families/cinematics.md#0x022c) | S→C | 3 | emulator-verified |
| 0x022d | [ServerCinematicWhiteOut](families/cinematics.md#0x022d) | S→C | 0 | emulator-verified |
| 0x022e | [ServerCinematicStart](families/cinematics.md#0x022e) | S→C | 3 | emulator-verified |
| 0x022f | [ServerCinematicActorSpline](families/cinematics.md#0x022f) | S→C | 7 | emulator-verified |
| 0x0230 | [ServerCinematicActorAngle](families/cinematics.md#0x0230) | S→C | 3 | emulator-verified |
| 0x0231 | [ServerCinematicActorMode](families/cinematics.md#0x0231) | S→C | 3 | emulator-verified |
| 0x0232 | [ServerCinematicNotify](families/cinematics.md#0x0232) | S→C | 4 | emulator-verified |
| 0x071d | [ClientCinematicCameraSubjectPosVel](families/cinematics.md#0x071d) | C→S | 6 | emulator-verified |
| 0x071e | [ClientCinematicCameraSubjectSpline](families/cinematics.md#0x071e) | C→S | 3 | emulator-verified |
| 0x071f | [ClientCinematicCameraSubjectUnit](families/cinematics.md#0x071f) | C→S | 1 | emulator-verified |
| 0x0720 | [ClientCinematicState](families/cinematics.md#0x0720) | C→S | 2 | emulator-verified |
| 0x0721 | [ClientCinematicWhiteOutFinished](families/cinematics.md#0x0721) | C→S | 0 | emulator-verified |

<a id="social-info"></a>
## Social & Info

Details: [families/social-info.md](families/social-info.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0106 | [ServerGenericError](families/social-info.md#0x0106) | S→C | 1 | oracle-verified |
| 0x0366 | [ServerDisabledGameplaySystems](families/social-info.md#0x0366) | S→C | 3 | emulator-verified |
| 0x04da | [ServerHealthyGamingUpdate](families/social-info.md#0x04da) | S→C | 5 | emulator-verified |
| 0x0579 | [ServerLeaderboardPve](families/social-info.md#0x0579) | S→C | 6 | emulator-verified |
| 0x057a | [ServerLeaderboardPvp](families/social-info.md#0x057a) | S→C | 4 | emulator-verified |
| 0x0597 | [ClientPlayerInfoRequest](families/social-info.md#0x0597) | C→S | 2 | emulator-verified |
| 0x0598 | [ServerPlayerInfoBasicResponse](families/social-info.md#0x0598) | S→C | 6 | emulator-verified |
| 0x0599 | [ServerPlayerInfoFullResponse](families/social-info.md#0x0599) | S→C | 7 | emulator-verified |
| 0x059c | [ClientRealmInfoRequest](families/social-info.md#0x059c) | C→S | 1 | emulator-verified |
| 0x059d | [ServerRealmInfoResponse](families/social-info.md#0x059d) | S→C | 2 | emulator-verified |
| 0x0642 | [ServerPrerequisiteFailure](families/social-info.md#0x0642) | S→C | 3 | emulator-verified |
| 0x0799 | [ClientLeaderboardPvpRequest](families/social-info.md#0x0799) | C→S | 1 | emulator-verified |
| 0x079a | [ClientLeaderboardPveRequest](families/social-info.md#0x079a) | C→S | 3 | emulator-verified |
| 0x0845 | [ServerTimeOfDay](families/social-info.md#0x0845) | S→C | 3 | emulator-verified |
| 0x0959 | [ClientWhoRequest](families/social-info.md#0x0959) | C→S | 4 | emulator-verified |
| 0x095a | [ServerWhoResponse](families/social-info.md#0x095a) | S→C | 3 | emulator-verified |

<a id="options-ui"></a>
## Options & UI

Details: [families/options-ui.md](families/options-ui.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x00d5 | [ClientCombatOptions](families/options-ui.md#0x00d5) | C→S | 3 | emulator-verified |
| 0x012b | [ClientOptions](families/options-ui.md#0x012b) | C→S | 2 | emulator-verified |
| 0x0177 | [ClientToggleWeapons](families/options-ui.md#0x0177) | C→S | 1 | emulator-verified |
| 0x0248 | [ClientCombatLogDisableOthers](families/options-ui.md#0x0248) | C→S | 1 | emulator-verified |
| 0x0249 | [ClientCombatLogDisables](families/options-ui.md#0x0249) | C→S | 1 | emulator-verified |
| 0x03e0 | [ClientCheat](families/options-ui.md#0x03e0) | C→S | 1 | emulator-verified |
| 0x0552 | [ClientInspectPlayerRequest](families/options-ui.md#0x0552) | C→S | 1 | emulator-verified |
| 0x0553 | [ServerInspectPlayerResponse](families/options-ui.md#0x0553) | S→C | 3 | emulator-verified |
| 0x056f | [BiInputKeySet](families/options-ui.md#0x056f) | S→C C→S | 3 / 3 | emulator-verified |
| 0x0570 | [ClientRequestInputKeySet](families/options-ui.md#0x0570) | C→S | 1 | emulator-verified |
| 0x0571 | [ClientSetInputKeySet](families/options-ui.md#0x0571) | C→S | 1 | emulator-verified |
| 0x0693 | [ClientPlayedRequest](families/options-ui.md#0x0693) | C→S | 0 | emulator-verified |
| 0x0694 | [ServerPlayedResponse](families/options-ui.md#0x0694) | S→C | 4 | emulator-verified |
| 0x071b | [ClientRandomRollRequest](families/options-ui.md#0x071b) | C→S | 4 | emulator-verified |
| 0x071c | [ServerRandomRollResponse](families/options-ui.md#0x071c) | S→C C→S | 5 / 4 | emulator-verified |

<a id="support"></a>
## Support

Details: [families/support.md](families/support.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x033e | [ServerCustomerSurveyRequest](families/support.md#0x033e) | S→C | 2 | emulator-verified |
| 0x033f | [ClientCustomerSurveySubmit](families/support.md#0x033f) | C→S | 4 | emulator-verified |
| 0x06c5 | [ClientIncidentReport](families/support.md#0x06c5) | C→S | 7 | emulator-verified |
| 0x06d1 | [ClientSupportTicket](families/support.md#0x06d1) | C→S | 8 | emulator-verified |
| 0x0830 | [ClientReportBug](families/support.md#0x0830) | C→S | 4 | emulator-verified |
| 0x0831 | [ClientStuck](families/support.md#0x0831) | C→S | 2 | emulator-verified |
| 0x0833 | [ClientSuggest](families/support.md#0x0833) | C→S | 1 | emulator-verified |
| 0x0972 | [ServerSupportTicketResult](families/support.md#0x0972) | S→C | 1 | emulator-verified |

<a id="miscellaneous"></a>
## Miscellaneous

Details: [families/miscellaneous.md](families/miscellaneous.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0635 | [Server0635](families/miscellaneous.md#0x0635) | S→C C→S | 1 / 1 | emulator-verified |
| 0x081a | [Server081A](families/miscellaneous.md#0x081a) | S→C C→S | 5 / 5 | emulator-verified |
| 0x081b | [Server081B](families/miscellaneous.md#0x081b) | S→C C→S | 5 / 7 | emulator-verified |
| 0x081c | [Server081C](families/miscellaneous.md#0x081c) | S→C C→S | 1 / 1 | emulator-verified |
| 0x089b | [Server089B](families/miscellaneous.md#0x089b) | S→C | 4 | emulator-verified |

<a id="unidentified"></a>
## Unidentified

Details: [families/unidentified.md](families/unidentified.md)

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0015 | [Unknown_0x0015](families/unidentified.md#0x0015) | S→C | 2 | emulator-verified |
| 0x003d | [Unknown_0x003d](families/unidentified.md#0x003d) | S→C C→S | 4 / 4 | emulator-verified |
| 0x0072 | [Unknown_0x0072](families/unidentified.md#0x0072) | C→S | 3 | emulator-verified |
| 0x0073 | [Unknown_0x0073](families/unidentified.md#0x0073) | C→S | 2 | emulator-verified |
| 0x007e | [Unknown_0x007e](families/unidentified.md#0x007e) | S→C | 2 | emulator-verified |
| 0x00b0 | [Unknown_0x00b0](families/unidentified.md#0x00b0) | S→C | 1 | emulator-verified |
| 0x00b6 | [Unknown_0x00b6](families/unidentified.md#0x00b6) | C→S | 2 | emulator-verified |
| 0x00b7 | [Unknown_0x00b7](families/unidentified.md#0x00b7) | S→C | 0 | emulator-verified |
| 0x00b9 | [Unknown_0x00b9](families/unidentified.md#0x00b9) | C→S | 1 | emulator-verified |
| 0x00c8 | [Unknown_0x00c8](families/unidentified.md#0x00c8) | C→S | 1 | emulator-verified |
| 0x00ca | [Unknown_0x00ca](families/unidentified.md#0x00ca) | S→C | 2 | emulator-verified |
| 0x00cb | [Unknown_0x00cb](families/unidentified.md#0x00cb) | S→C | 0 | emulator-verified |
| 0x00cc | [Unknown_0x00cc](families/unidentified.md#0x00cc) | S→C | 1 | emulator-verified |
| 0x00cd | [Unknown_0x00cd](families/unidentified.md#0x00cd) | S→C | 1 | emulator-verified |
| 0x00ce | [Unknown_0x00ce](families/unidentified.md#0x00ce) | S→C | 1 | emulator-verified |
| 0x00d1 | [Unknown_0x00d1](families/unidentified.md#0x00d1) | S→C | 0 | emulator-verified |
| 0x00d7 | [Unknown_0x00d7](families/unidentified.md#0x00d7) | C→S | 3 | emulator-verified |
| 0x00da | [Unknown_0x00da](families/unidentified.md#0x00da) | C→S | 2 | emulator-verified |
| 0x00df | [Unknown_0x00df](families/unidentified.md#0x00df) | S→C | 0 | emulator-verified |
| 0x00ed | [Unknown_0x00ed](families/unidentified.md#0x00ed) | C→S | 3 | emulator-verified |
| 0x00ee | [Unknown_0x00ee](families/unidentified.md#0x00ee) | S→C | 0 | emulator-verified |
| 0x00fb | [Unknown_0x00fb](families/unidentified.md#0x00fb) | C→S | 1 | emulator-verified |
| 0x00fc | [Unknown_0x00fc](families/unidentified.md#0x00fc) | C→S | 4 | emulator-verified |
| 0x00fd | [Unknown_0x00fd](families/unidentified.md#0x00fd) | C→S | 0 | emulator-verified |
| 0x00ff | [Unknown_0x00ff](families/unidentified.md#0x00ff) | C→S | 2 | emulator-verified |
| 0x0101 | [Unknown_0x0101](families/unidentified.md#0x0101) | S→C | 0 | emulator-verified |
| 0x010d | [Unknown_0x010d](families/unidentified.md#0x010d) | S→C | 0 | emulator-verified |
| 0x010f | [Unknown_0x010f](families/unidentified.md#0x010f) | S→C | 25 | emulator-verified |
| 0x0110 | [Unknown_0x0110](families/unidentified.md#0x0110) | S→C | 4 | emulator-verified |
| 0x011b | [Unknown_0x011b](families/unidentified.md#0x011b) | C→S | 0 | emulator-verified |
| 0x011d | [Unknown_0x011d](families/unidentified.md#0x011d) | C→S | 1 | emulator-verified |
| 0x012d | [Unknown_0x012d](families/unidentified.md#0x012d) | C→S | 1 | emulator-verified |
| 0x0139 | [Unknown_0x0139](families/unidentified.md#0x0139) | S→C | 3 | emulator-verified |
| 0x0142 | [Unknown_0x0142](families/unidentified.md#0x0142) | C→S | 3 | emulator-verified |
| 0x014c | [Unknown_0x014c](families/unidentified.md#0x014c) | C→S | 3 | emulator-verified |
| 0x014d | [Unknown_0x014d](families/unidentified.md#0x014d) | S→C | 0 | emulator-verified |
| 0x0157 | [Unknown_0x0157](families/unidentified.md#0x0157) | S→C | 2 | emulator-verified |
| 0x0160 | [Unknown_0x0160](families/unidentified.md#0x0160) | S→C | 0 | emulator-verified |
| 0x0167 | [Unknown_0x0167](families/unidentified.md#0x0167) | C→S | 0 | emulator-verified |
| 0x016b | [Unknown_0x016b](families/unidentified.md#0x016b) | S→C | 5 | emulator-verified |
| 0x016d | [Unknown_0x016d](families/unidentified.md#0x016d) | S→C | 1 | emulator-verified |
| 0x016e | [Unknown_0x016e](families/unidentified.md#0x016e) | S→C | 1 | emulator-verified |
| 0x0181 | [Unknown_0x0181](families/unidentified.md#0x0181) | S→C | 1 | emulator-verified |
| 0x0183 | [Unknown_0x0183](families/unidentified.md#0x0183) | S→C | 2 | emulator-verified |
| 0x0186 | [Unknown_0x0186](families/unidentified.md#0x0186) | S→C | 1 | emulator-verified |
| 0x0187 | [Unknown_0x0187](families/unidentified.md#0x0187) | S→C | 0 | emulator-verified |
| 0x019a | [Unknown_0x019a](families/unidentified.md#0x019a) | S→C | 2 | emulator-verified |
| 0x019c | [Unknown_0x019c](families/unidentified.md#0x019c) | S→C | 2 | emulator-verified |
| 0x01a4 | [Unknown_0x01a4](families/unidentified.md#0x01a4) | S→C | 5 | emulator-verified |
| 0x01a6 | [Unknown_0x01a6](families/unidentified.md#0x01a6) | S→C | 1 | emulator-verified |
| 0x01a7 | [Unknown_0x01a7](families/unidentified.md#0x01a7) | S→C | 2 | emulator-verified |
| 0x01a8 | [Unknown_0x01a8](families/unidentified.md#0x01a8) | S→C | 2 | emulator-verified |
| 0x01a9 | [Unknown_0x01a9](families/unidentified.md#0x01a9) | S→C | 2 | emulator-verified |
| 0x01b0 | [Unknown_0x01b0](families/unidentified.md#0x01b0) | C→S | 3 | emulator-verified |
| 0x01b2 | [Unknown_0x01b2](families/unidentified.md#0x01b2) | S→C | 2 | emulator-verified |
| 0x01b6 | [Unknown_0x01b6](families/unidentified.md#0x01b6) | S→C C→S | 2 / 2 | emulator-verified |
| 0x01b8 | [Unknown_0x01b8](families/unidentified.md#0x01b8) | S→C C→S | 4 / 4 | emulator-verified |
| 0x01c1 | [Unknown_0x01c1](families/unidentified.md#0x01c1) | S→C C→S | 5 / 5 | emulator-verified |
| 0x01c4 | [Unknown_0x01c4](families/unidentified.md#0x01c4) | S→C C→S | 4 / 4 | emulator-verified |
| 0x01ef | [Unknown_0x01ef](families/unidentified.md#0x01ef) | S→C | 2 | emulator-verified |
| 0x0253 | [Unknown_0x0253](families/unidentified.md#0x0253) | C→S | 2 | emulator-verified |
| 0x0347 | [Unknown_0x0347](families/unidentified.md#0x0347) | S→C | 2 | emulator-verified |
| 0x0348 | [Unknown_0x0348](families/unidentified.md#0x0348) | S→C | 6 | emulator-verified |
| 0x0349 | [Unknown_0x0349](families/unidentified.md#0x0349) | S→C | 0 | emulator-verified |
| 0x034a | [Unknown_0x034a](families/unidentified.md#0x034a) | S→C | 1 | emulator-verified |
| 0x034b | [Unknown_0x034b](families/unidentified.md#0x034b) | S→C | 0 | emulator-verified |
| 0x034c | [Unknown_0x034c](families/unidentified.md#0x034c) | S→C | 4 | emulator-verified |
| 0x034d | [Unknown_0x034d](families/unidentified.md#0x034d) | S→C | 5 | emulator-verified |
| 0x034e | [Unknown_0x034e](families/unidentified.md#0x034e) | S→C | 7 | emulator-verified |
| 0x034f | [Unknown_0x034f](families/unidentified.md#0x034f) | S→C | 2 | emulator-verified |
| 0x0350 | [Unknown_0x0350](families/unidentified.md#0x0350) | S→C | 1 | emulator-verified |
| 0x0351 | [Unknown_0x0351](families/unidentified.md#0x0351) | S→C | 4 | emulator-verified |
| 0x036f | [Unknown_0x036f](families/unidentified.md#0x036f) | S→C | 2 | emulator-verified |
| 0x038f | [Unknown_0x038f](families/unidentified.md#0x038f) | S→C C→S | 2 / 2 | emulator-verified |
| 0x03e8 | [Unknown_0x03e8](families/unidentified.md#0x03e8) | C→S | 0 | emulator-verified |
| 0x03ef | [Unknown_0x03ef](families/unidentified.md#0x03ef) | S→C | 3 | emulator-verified |
| 0x03f0 | [Unknown_0x03f0](families/unidentified.md#0x03f0) | C→S | 0 | emulator-verified |
| 0x0411 | [Unknown_0x0411](families/unidentified.md#0x0411) | C→S | 1 | emulator-verified |
| 0x0412 | [Unknown_0x0412](families/unidentified.md#0x0412) | C→S | 2 | emulator-verified |
| 0x0414 | [Unknown_0x0414](families/unidentified.md#0x0414) | S→C | 3 | emulator-verified |
| 0x042a | [Unknown_0x042a](families/unidentified.md#0x042a) | S→C | 3 | emulator-verified |
| 0x0431 | [Unknown_0x0431](families/unidentified.md#0x0431) | S→C | 2 | emulator-verified |
| 0x0436 | [Unknown_0x0436](families/unidentified.md#0x0436) | S→C | 5 | emulator-verified |
| 0x0438 | [Unknown_0x0438](families/unidentified.md#0x0438) | S→C | 5 | emulator-verified |
| 0x0439 | [Unknown_0x0439](families/unidentified.md#0x0439) | C→S | 2 | emulator-verified |
| 0x043a | [Unknown_0x043a](families/unidentified.md#0x043a) | S→C | 2 | emulator-verified |
| 0x043b | [Unknown_0x043b](families/unidentified.md#0x043b) | C→S | 1 | emulator-verified |
| 0x043e | [Unknown_0x043e](families/unidentified.md#0x043e) | C→S | 2 | emulator-verified |
| 0x0441 | [Unknown_0x0441](families/unidentified.md#0x0441) | S→C | 6 | emulator-verified |
| 0x0459 | [Unknown_0x0459](families/unidentified.md#0x0459) | C→S | 4 | emulator-verified |
| 0x045a | [Unknown_0x045a](families/unidentified.md#0x045a) | S→C | 3 | emulator-verified |
| 0x045c | [Unknown_0x045c](families/unidentified.md#0x045c) | C→S | 3 | emulator-verified |
| 0x0460 | [Unknown_0x0460](families/unidentified.md#0x0460) | C→S | 4 | emulator-verified |
| 0x0461 | [Unknown_0x0461](families/unidentified.md#0x0461) | S→C | 4 | emulator-verified |
| 0x0463 | [Unknown_0x0463](families/unidentified.md#0x0463) | C→S | 2 | emulator-verified |
| 0x0468 | [Unknown_0x0468](families/unidentified.md#0x0468) | S→C | 5 | emulator-verified |
| 0x04ed | [Unknown_0x04ed](families/unidentified.md#0x04ed) | C→S | 2 | emulator-verified |
| 0x0504 | [Unknown_0x0504](families/unidentified.md#0x0504) | C→S | 2 | emulator-verified |
| 0x0512 | [Unknown_0x0512](families/unidentified.md#0x0512) | C→S | 2 | emulator-verified |
| 0x0513 | [Unknown_0x0513](families/unidentified.md#0x0513) | C→S | 1 | emulator-verified |
| 0x0516 | [Unknown_0x0516](families/unidentified.md#0x0516) | S→C | 2 | emulator-verified |
| 0x0522 | [Unknown_0x0522](families/unidentified.md#0x0522) | C→S | 1 | emulator-verified |
| 0x0523 | [Unknown_0x0523](families/unidentified.md#0x0523) | C→S | 1 | emulator-verified |
| 0x0550 | [Unknown_0x0550](families/unidentified.md#0x0550) | S→C C→S | 1 / 1 | emulator-verified |
| 0x0554 | [Unknown_0x0554](families/unidentified.md#0x0554) | S→C | 1 | emulator-verified |
| 0x0567 | [Unknown_0x0567](families/unidentified.md#0x0567) | S→C | 2 | emulator-verified |
| 0x056b | [Unknown_0x056b](families/unidentified.md#0x056b) | S→C | 4 | emulator-verified |
| 0x056c | [Unknown_0x056c](families/unidentified.md#0x056c) | S→C | 6 | emulator-verified |
| 0x056d | [Unknown_0x056d](families/unidentified.md#0x056d) | S→C | 4 | emulator-verified |
| 0x056e | [Unknown_0x056e](families/unidentified.md#0x056e) | C→S | 0 | emulator-verified |
| 0x057b | [Unknown_0x057b](families/unidentified.md#0x057b) | C→S | 0 | emulator-verified |
| 0x058c | [Unknown_0x058c](families/unidentified.md#0x058c) | S→C | 1 | emulator-verified |
| 0x059f | [Unknown_0x059f](families/unidentified.md#0x059f) | C→S | 1 | emulator-verified |
| 0x05a0 | [Unknown_0x05a0](families/unidentified.md#0x05a0) | S→C | 2 | emulator-verified |
| 0x05a1 | [Unknown_0x05a1](families/unidentified.md#0x05a1) | S→C | 2 | emulator-verified |
| 0x05cf | [Unknown_0x05cf](families/unidentified.md#0x05cf) | S→C | 1 | emulator-verified |
| 0x062a | [Unknown_0x062a](families/unidentified.md#0x062a) | S→C C→S | 1 / 1 | emulator-verified |
| 0x0634 | [Unknown_0x0634](families/unidentified.md#0x0634) | S→C C→S | 1 / 1 | emulator-verified |
| 0x063e | [Unknown_0x063e](families/unidentified.md#0x063e) | S→C C→S | 1 / 1 | emulator-verified |
| 0x063f | [Unknown_0x063f](families/unidentified.md#0x063f) | S→C | 1 | emulator-verified |
| 0x0687 | [Unknown_0x0687](families/unidentified.md#0x0687) | S→C | 0 | emulator-verified |
| 0x068a | [Unknown_0x068a](families/unidentified.md#0x068a) | C→S | 2 | emulator-verified |
| 0x06de | [Unknown_0x06de](families/unidentified.md#0x06de) | S→C | 1 | emulator-verified |
| 0x06df | [Unknown_0x06df](families/unidentified.md#0x06df) | S→C | 4 | emulator-verified |
| 0x06e7 | [Unknown_0x06e7](families/unidentified.md#0x06e7) | C→S | 1 | emulator-verified |
| 0x06f7 | [Unknown_0x06f7](families/unidentified.md#0x06f7) | S→C | 2 | emulator-verified |
| 0x06fb | [Unknown_0x06fb](families/unidentified.md#0x06fb) | S→C | 2 | emulator-verified |
| 0x0701 | [Unknown_0x0701](families/unidentified.md#0x0701) | C→S | 2 | emulator-verified |
| 0x0718 | [Unknown_0x0718](families/unidentified.md#0x0718) | S→C | 5 | emulator-verified |
| 0x074a | [Unknown_0x074a](families/unidentified.md#0x074a) | S→C | 6 | emulator-verified |
| 0x0760 | [Unknown_0x0760](families/unidentified.md#0x0760) | S→C C→S | 14 / 14 | emulator-verified |
| 0x0762 | [Unknown_0x0762](families/unidentified.md#0x0762) | S→C C→S | 3 / 3 | emulator-verified |
| 0x076e | [Unknown_0x076e](families/unidentified.md#0x076e) | C→S | 1 | emulator-verified |
| 0x0775 | [Unknown_0x0775](families/unidentified.md#0x0775) | S→C | 2 | hand-documented |
| 0x078c | [Unknown_0x078c](families/unidentified.md#0x078c) | S→C | 4 | emulator-verified |
| 0x0795 | [Unknown_0x0795](families/unidentified.md#0x0795) | C→S | 5 | emulator-verified |
| 0x07b6 | [Unknown_0x07b6](families/unidentified.md#0x07b6) | C→S | 6 | emulator-verified |
| 0x07db | [Unknown_0x07db](families/unidentified.md#0x07db) | S→C | 1 | emulator-verified |
| 0x07e3 | [Unknown_0x07e3](families/unidentified.md#0x07e3) | S→C C→S | 1 / 1 | emulator-verified |
| 0x081d | [Unknown_0x081d](families/unidentified.md#0x081d) | S→C C→S | 1 / 1 | emulator-verified |
| 0x0825 | [Unknown_0x0825](families/unidentified.md#0x0825) | C→S | 5 | emulator-verified |
| 0x082c | [Unknown_0x082c](families/unidentified.md#0x082c) | C→S | 6 | emulator-verified |
| 0x082e | [Unknown_0x082e](families/unidentified.md#0x082e) | C→S | 0 | emulator-verified |
| 0x083a | [Unknown_0x083a](families/unidentified.md#0x083a) | S→C | 0 | emulator-verified |
| 0x0846 | [Unknown_0x0846](families/unidentified.md#0x0846) | S→C | 1 | emulator-verified |
| 0x084b | [Unknown_0x084b](families/unidentified.md#0x084b) | S→C | 6 | emulator-verified |
| 0x0855 | [Unknown_0x0855](families/unidentified.md#0x0855) | S→C | 3 | emulator-verified |
| 0x0865 | [Unknown_0x0865](families/unidentified.md#0x0865) | C→S | 1 | emulator-verified |
| 0x0879 | [Unknown_0x0879](families/unidentified.md#0x0879) | S→C | 2 | emulator-verified |
| 0x0889 | [Unknown_0x0889](families/unidentified.md#0x0889) | S→C | 3 | emulator-verified |
| 0x088a | [Unknown_0x088a](families/unidentified.md#0x088a) | S→C | 2 | emulator-verified |
| 0x0892 | [Unknown_0x0892](families/unidentified.md#0x0892) | S→C | 1 | emulator-verified |
| 0x0897 | [Unknown_0x0897](families/unidentified.md#0x0897) | S→C | 2 | emulator-verified |
| 0x08a0 | [Unknown_0x08a0](families/unidentified.md#0x08a0) | S→C | 14 | emulator-verified |
| 0x08a4 | [Unknown_0x08a4](families/unidentified.md#0x08a4) | S→C | 2 | emulator-verified |
| 0x08a8 | [Unknown_0x08a8](families/unidentified.md#0x08a8) | S→C | 5 | emulator-verified |
| 0x08ac | [Unknown_0x08ac](families/unidentified.md#0x08ac) | S→C | 2 | emulator-verified |
| 0x08cc | [Unknown_0x08cc](families/unidentified.md#0x08cc) | S→C | 2 | emulator-verified |
| 0x08d3 | [Unknown_0x08d3](families/unidentified.md#0x08d3) | S→C | 2 | emulator-verified |
| 0x08f4 | [Unknown_0x08f4](families/unidentified.md#0x08f4) | S→C | 3 | emulator-verified |
| 0x08f5 | [Unknown_0x08f5](families/unidentified.md#0x08f5) | S→C | 2 | emulator-verified |
| 0x08f6 | [Unknown_0x08f6](families/unidentified.md#0x08f6) | S→C | 2 | emulator-verified |
| 0x0902 | [Unknown_0x0902](families/unidentified.md#0x0902) | S→C | 1 | emulator-verified |
| 0x0928 | [Unknown_0x0928](families/unidentified.md#0x0928) | S→C C→S | 2 / 2 | emulator-verified |
| 0x0932 | [Unknown_0x0932](families/unidentified.md#0x0932) | S→C | 2 | emulator-verified |
| 0x0939 | [Unknown_0x0939](families/unidentified.md#0x0939) | S→C | 4 | emulator-verified |
| 0x093d | [Unknown_0x093d](families/unidentified.md#0x093d) | S→C | 4 | emulator-verified |
| 0x093e | [Unknown_0x093e](families/unidentified.md#0x093e) | S→C | 3 | emulator-verified |
| 0x093f | [Unknown_0x093f](families/unidentified.md#0x093f) | S→C | 2 | emulator-verified |
| 0x0940 | [Unknown_0x0940](families/unidentified.md#0x0940) | S→C | 2 | emulator-verified |
| 0x0942 | [Unknown_0x0942](families/unidentified.md#0x0942) | C→S | 1 | emulator-verified |
| 0x097a | [Unknown_0x097a](families/unidentified.md#0x097a) | S→C | 2 | emulator-verified |
| 0x0986 | [Unknown_0x0986](families/unidentified.md#0x0986) | S→C | 1 | emulator-verified |
| 0x0989 | [Unknown_0x0989](families/unidentified.md#0x0989) | S→C | 0 | emulator-verified |
| 0x098a | [Unknown_0x098a](families/unidentified.md#0x098a) | S→C | 1 | emulator-verified |
| 0x098c | [Unknown_0x098c](families/unidentified.md#0x098c) | S→C | 2 | emulator-verified |
| 0x098d | [Unknown_0x098d](families/unidentified.md#0x098d) | S→C | 2 | emulator-verified |
| 0x098e | [Unknown_0x098e](families/unidentified.md#0x098e) | S→C | 2 | emulator-verified |
| 0x098f | [Unknown_0x098f](families/unidentified.md#0x098f) | S→C | 5 | emulator-verified |
| 0x0990 | [Unknown_0x0990](families/unidentified.md#0x0990) | S→C | 2 | emulator-verified |
| 0x0991 | [Unknown_0x0991](families/unidentified.md#0x0991) | S→C | 14 | emulator-verified |
| 0x10000 | [Unknown_0x10000](families/unidentified.md#0x10000) | S→C | 0 | emulator-verified |
| 0x10100 | [Unknown_0x10100](families/unidentified.md#0x10100) | S→C | 0 | emulator-verified |
| 0x10101 | [Unknown_0x10101](families/unidentified.md#0x10101) | S→C | 2 | emulator-verified |
| 0x10102 | [Unknown_0x10102](families/unidentified.md#0x10102) | S→C | 8 | emulator-verified |
| 0x10103 | [Unknown_0x10103](families/unidentified.md#0x10103) | S→C | 8 | emulator-verified |
| 0x10201 | [Unknown_0x10201](families/unidentified.md#0x10201) | S→C | 4 | emulator-verified |
| 0x10202 | [Unknown_0x10202](families/unidentified.md#0x10202) | S→C | 5 | emulator-verified |
| 0x10302 | [Unknown_0x10302](families/unidentified.md#0x10302) | S→C | 9 | emulator-verified |
| 0x10303 | [Unknown_0x10303](families/unidentified.md#0x10303) | S→C | 9 | emulator-verified |
| 0x10402 | [Unknown_0x10402](families/unidentified.md#0x10402) | S→C | 6 | emulator-verified |
| 0x10403 | [Unknown_0x10403](families/unidentified.md#0x10403) | S→C | 11 | emulator-verified |
| 0x30101 | [Unknown_0x30101](families/unidentified.md#0x30101) | S→C | 0 | not parsed |
| 0x30201 | [Unknown_0x30201](families/unidentified.md#0x30201) | S→C | 0 | not parsed |

## NexusForever-only opcodes

Opcodes defined by NexusForever that this client build does not register. No client layout exists for them, so there is nothing here to compare NexusForever's model with.

| ID | Name | NexusForever model |
|---|---|---|
| 0x0511 | ClientHousingNeighbourInviteResponse | Source/NexusForever.Network.World/Message/Model/Housing/ClientHousingNeighbourInviteResponse.cs |
| 0x776e | ClientRecruitmentGuildGetDetailedGuildInfo | Source/NexusForever.Network.World/Message/Model/Guild/ClientRecruitmentGuildGetDetailedGuildInfo.cs |

