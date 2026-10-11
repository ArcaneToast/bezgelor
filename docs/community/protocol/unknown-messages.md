# Unnamed messages

[README](README.md) · [Index](index.md)

194 message ids are registered by the client but are not yet named in NexusForever. Their layouts below come from the client exactly like the named ones (same confidence rules). The hints are circumstantial: neighbouring named ids (WildStar ids are loosely grouped by feature), named messages that share the very same client (de)serializer (so they have an identical wire layout, which says nothing about meaning), whether the client's game-message dispatcher handles the id, and printable strings referenced by the dispatcher case or the functions it calls directly (often UI event names).

<a id="0x0015"></a>
## 0x0015 Unknown_0x0015

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0003 ServerHello … 0x0036 ServerMaxCharacterLevelAchieved
- Same client (de)serializer as: ServerMatchingAverageWaitTimeUpdate
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0015)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 5 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x003d"></a>
## 0x003d Unknown_0x003d

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x0036 ServerMaxCharacterLevelAchieved … 0x0061 ServerPlayerEnteredWorld
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x003d)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | wstring | 1+7/15+16·n |  |
| 3 | Field3 | uint | 64 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | wstring | 1+7/15+16·n |  |
| 3 | Field3 | uint | 64 |  |

<a id="0x0072"></a>
## 0x0072 Unknown_0x0072

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0070 ServerClientEntityUpdateInterval … 0x0076 ServerAuthEncrypted
- Family page: [Unidentified](families/unidentified.md#0x0072)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | bytes | 8·n | length = `Field0` × 4 bytes |
| 2 | Field2 | bytes | 8·n | length = `Field0` bytes |

<a id="0x0073"></a>
## 0x0073 Unknown_0x0073

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0070 ServerClientEntityUpdateInterval … 0x0076 ServerAuthEncrypted
- Same client (de)serializer as: ClientActivateUnitCast, ClientCastBindPointSpell, ClientGroupMarkUnit, ClientOptions, ClientTradeskillLearn, ClientVendorPurchase
- Family page: [Unidentified](families/unidentified.md#0x0073)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x007e"></a>
## 0x007e Unknown_0x007e

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0076 ServerAuthEncrypted … 0x0091 ServerGameCameraRotation
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ItemModified`
- Family page: [Unidentified](families/unidentified.md#0x007e)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_1400a0960 | [Struct_1400a0960](structs.md#s2c-struct-1400a0960) | var |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x00b0"></a>
## 0x00b0 Unknown_0x00b0

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x00af ServerAchievementUpdate … 0x00b1 ClientRequestActionSetChanges
- Same client (de)serializer as: ServerSpellThresholdCancel, ServerUnlockMount, ServerUnlockVanityPet
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `Created `, `GenericFloater`
- Family page: [Unidentified](families/unidentified.md#0x00b0)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 18 |  |

<a id="0x00b6"></a>
## 0x00b6 Unknown_0x00b6

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x00b5 ClientLootAssignMaster … 0x00b8 ClientFriendshipBlock
- Same client (de)serializer as: ClientCreddExchangeBuyOrderSubmit, ClientFriendshipAccountInviteResponse, ClientGroupLeave
- Family page: [Unidentified](families/unidentified.md#0x00b6)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | bool | 1 | client writes (value != 0) |

<a id="0x00b7"></a>
## 0x00b7 Unknown_0x00b7

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x00b5 ClientLootAssignMaster … 0x00b8 ClientFriendshipBlock
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x00b7)

*No payload: the message is just its opcode.*

<a id="0x00b9"></a>
## 0x00b9 Unknown_0x00b9

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x00b8 ClientFriendshipBlock … 0x00ba ServerBuybackItemUpdated
- Same client (de)serializer as: ClientActivateUnit, ClientBuybackItemFromVendor, ClientCancelEffect, ClientCinematicCameraSubjectUnit, ClientClosedInstanceSettings, ClientCombatLogDisableOthers and 16 more
- Family page: [Unidentified](families/unidentified.md#0x00b9)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x00c8"></a>
## 0x00c8 Unknown_0x00c8

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x00c7 ServerChallengeUpdate … 0x00c9 ClientHousingResidencePrivacyLevel
- Same client (de)serializer as: ClientMatchingQueueLeave, ClientMatchingQueueLeaveAsGroup
- Family page: [Unidentified](families/unidentified.md#0x00c8)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 5 |  |

<a id="0x00ca"></a>
## 0x00ca Unknown_0x00ca

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x00c9 ClientHousingResidencePrivacyLevel … 0x00d2 ClientClosedInstanceSettings
- Same client (de)serializer as: ServerItemError
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x00ca)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x00cb"></a>
## 0x00cb Unknown_0x00cb

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x00c9 ClientHousingResidencePrivacyLevel … 0x00d2 ClientClosedInstanceSettings
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x00cb)

*No payload: the message is just its opcode.*

<a id="0x00cc"></a>
## 0x00cc Unknown_0x00cc

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x00c9 ClientHousingResidencePrivacyLevel … 0x00d2 ClientClosedInstanceSettings
- Same client (de)serializer as: ServerChatZoneChange, ServerPublicEventObjectiveStart
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x00cc)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 15 |  |

<a id="0x00cd"></a>
## 0x00cd Unknown_0x00cd

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x00c9 ClientHousingResidencePrivacyLevel … 0x00d2 ClientClosedInstanceSettings
- Same client (de)serializer as: ServerChatZoneChange, ServerPublicEventObjectiveStart
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x00cd)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 15 |  |

<a id="0x00ce"></a>
## 0x00ce Unknown_0x00ce

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x00c9 ClientHousingResidencePrivacyLevel … 0x00d2 ClientClosedInstanceSettings
- Same client (de)serializer as: ServerGenericFloaterString
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x00ce)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |

<a id="0x00d1"></a>
## 0x00d1 Unknown_0x00d1

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x00c9 ClientHousingResidencePrivacyLevel … 0x00d2 ClientClosedInstanceSettings
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x00d1)

*No payload: the message is just its opcode.*

<a id="0x00d7"></a>
## 0x00d7 Unknown_0x00d7

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x00d6 ServerPublicEventEnd … 0x00d8 ServerCostume
- Family page: [Unidentified](families/unidentified.md#0x00d7)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 64 |  |

<a id="0x00da"></a>
## 0x00da Unknown_0x00da

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x00d9 ServerCostumeList … 0x00dc ServerCharacterCreate
- Same client (de)serializer as: ClientActivateUnitCast, ClientCastBindPointSpell, ClientGroupMarkUnit, ClientOptions, ClientTradeskillLearn, ClientVendorPurchase
- Family page: [Unidentified](families/unidentified.md#0x00da)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x00df"></a>
## 0x00df Unknown_0x00df

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x00de ClientDash … 0x00e0 ServerDatacubeUpdateList
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `DatacubeUpdated`
- Family page: [Unidentified](families/unidentified.md#0x00df)

*No payload: the message is just its opcode.*

<a id="0x00ed"></a>
## 0x00ed Unknown_0x00ed

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x00ec ClientDuelInitate … 0x00f0 ClientPathScientistDismissScanbot
- Family page: [Unidentified](families/unidentified.md#0x00ed)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | bytes | 96 | length = 12 bytes |
| 2 | Entries | array | var | count = 3 |
| 2.0 | &emsp;↳ Field2_0 | bool | 1 | client writes (value != 0) |

<a id="0x00ee"></a>
## 0x00ee Unknown_0x00ee

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x00ec ClientDuelInitate … 0x00f0 ClientPathScientistDismissScanbot
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ElderPointsLimitReached`
- Family page: [Unidentified](families/unidentified.md#0x00ee)

*No payload: the message is just its opcode.*

<a id="0x00fb"></a>
## 0x00fb Unknown_0x00fb

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x00fa ServerPathExplorerPowerMapWaiting … 0x00fe ServerCharacterFlagsUpdated
- Family page: [Unidentified](families/unidentified.md#0x00fb)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |

<a id="0x00fc"></a>
## 0x00fc Unknown_0x00fc

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x00fa ServerPathExplorerPowerMapWaiting … 0x00fe ServerCharacterFlagsUpdated
- Family page: [Unidentified](families/unidentified.md#0x00fc)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | bool | 1 | client writes (value != 0) |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |

<a id="0x00fd"></a>
## 0x00fd Unknown_0x00fd

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x00fa ServerPathExplorerPowerMapWaiting … 0x00fe ServerCharacterFlagsUpdated
- Same client (de)serializer as: ClientCharacterList, ClientCinematicWhiteOutFinished, ClientCraftingAbandon, ClientCreddExchangeInfoRequest, ClientCreddHistoryRequest, ClientCreddRedeem and 40 more
- Family page: [Unidentified](families/unidentified.md#0x00fd)

*No payload: the message is just its opcode.*

<a id="0x00ff"></a>
## 0x00ff Unknown_0x00ff

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x00fe ServerCharacterFlagsUpdated … 0x0100 ServerResurrectionState
- Family page: [Unidentified](families/unidentified.md#0x00ff)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | bytes | 8·n | length = `Field0` × 4 bytes |

<a id="0x0101"></a>
## 0x0101 Unknown_0x0101

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0100 ServerResurrectionState … 0x0102 ServerGalacticArchiveRefresh
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ForceResurrect`
- Family page: [Unidentified](families/unidentified.md#0x0101)

*No payload: the message is just its opcode.*

<a id="0x010d"></a>
## 0x010d Unknown_0x010d

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x010c ClientGuildHolomarkUpdate … 0x010e ServerHousingBasics
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x010d)

*No payload: the message is just its opcode.*

<a id="0x010f"></a>
## 0x010f Unknown_0x010f

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x010e ServerHousingBasics … 0x0111 ServerItemAdd
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x010f)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |
| 2 | Field2 | uint | 2 |  |
| 3 | Field3 | uint | 5 |  |
| 4 | Field4 | uint | 5 |  |
| 5 | Field5 | uint | 32 |  |
| 6 | Field6 | uint | 32 |  |
| 7 | Field7 | uint | 32 |  |
| 8 | Entries | array | var | count = `Field7` |
| 8.0 | &emsp;↳ ItemVisual | [ItemVisual](structs.md#s2c-itemvisual) | 68 |  |
| 9 | Field9 | uint | 32 |  |
| 10 | Entries2 | array | var | count = `Field9` |
| 10.0 | &emsp;↳ ItemVisual | [ItemVisual](structs.md#s2c-itemvisual) | 68 |  |
| 11 | Field11 | uint | 15 |  |
| 12 | Field12 | uint | 15 |  |
| 13 | Field13 | uint | 14 |  |
| 14 | WorldLocation | [WorldLocation](structs.md#s2c-worldlocation) | 160 |  |
| 15 | Field15 | uint | 3 |  |
| 16 | Field16 | uint | 1 |  |
| 17 | Field17 | uint | 1 |  |
| 18 | Field18 | uint | 32 |  |
| 19 | Field19 | uint | 4 |  |
| 20 | Field20 | bytes | 8·n | length = `Field19` × 4 bytes |
| 21 | Field21 | bytes | 8·n | length = `Field19` × 4 bytes |
| 22 | Field22 | uint | 32 |  |
| 23 | Field23 | bytes | 8·n | length = `Field22` × 4 bytes |
| 24 | Field24 | float | 32 |  |

<a id="0x0110"></a>
## 0x0110 Unknown_0x0110

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x010e ServerHousingBasics … 0x0111 ServerItemAdd
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0110)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 18 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 8 |  |

<a id="0x011b"></a>
## 0x011b Unknown_0x011b

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0117 ServerCharacterList … 0x011c ServerLootBindOnPickup
- Same client (de)serializer as: ClientCharacterList, ClientCinematicWhiteOutFinished, ClientCraftingAbandon, ClientCreddExchangeInfoRequest, ClientCreddHistoryRequest, ClientCreddRedeem and 40 more
- Family page: [Unidentified](families/unidentified.md#0x011b)

*No payload: the message is just its opcode.*

<a id="0x011d"></a>
## 0x011d Unknown_0x011d

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x011c ServerLootBindOnPickup … 0x011e ClientMailDelete
- Same client (de)serializer as: ClientActivateUnit, ClientBuybackItemFromVendor, ClientCancelEffect, ClientCinematicCameraSubjectUnit, ClientClosedInstanceSettings, ClientCombatLogDisableOthers and 16 more
- Family page: [Unidentified](families/unidentified.md#0x011d)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x012d"></a>
## 0x012d Unknown_0x012d

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x012c ServerQuestObjectiveWorldLocation … 0x012e ServerPetCustomisationList
- Same client (de)serializer as: ClientAccountItemGiftReturn, ClientCheat, ClientFriendshipAccountSetPublicDisplayName, ClientFriendshipAccountSetPublicNote, ClientPendingAccountItemClaim, ClientSuggest
- Family page: [Unidentified](families/unidentified.md#0x012d)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |

<a id="0x0139"></a>
## 0x0139 Unknown_0x0139

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0138 ServerPublicEventMapRegionUpdate … 0x013a ServerPublicEventResetObjectiveState
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0139)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 5 |  |
| 2 | Field2 | bytes | 8·n | length = `Field1` × 4 bytes |

<a id="0x0142"></a>
## 0x0142 Unknown_0x0142

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0141 ClientRapidTransport … 0x0143 ServerSpell0x143
- Family page: [Unidentified](families/unidentified.md#0x0142)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 14 |  |
| 2 | Field2 | bool | 1 | client writes (value != 0) |

<a id="0x014c"></a>
## 0x014c Unknown_0x014c

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x014b ServerCharacterRenameResult … 0x014e ClientEntityInteractChair
- Same client (de)serializer as: ClientAuctionSellOrderSubmit
- Family page: [Unidentified](families/unidentified.md#0x014c)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 64 |  |
| 2 | Field2 | uint | 64 |  |

<a id="0x014d"></a>
## 0x014d Unknown_0x014d

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x014b ServerCharacterRenameResult … 0x014e ClientEntityInteractChair
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `RepairItemCompleted`
- Family page: [Unidentified](families/unidentified.md#0x014d)

*No payload: the message is just its opcode.*

<a id="0x0157"></a>
## 0x0157 Unknown_0x0157

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0155 ServerInstanceResetResult … 0x0158 ServerShowInstanceRestrictedDialog
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0157)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 4 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x0160"></a>
## 0x0160 Unknown_0x0160

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x015f ClientPathScientistDismissScanbotPathAction … 0x0162 ServerCharacterSelectFail
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ScriptResurrect`
- Family page: [Unidentified](families/unidentified.md#0x0160)

*No payload: the message is just its opcode.*

<a id="0x0167"></a>
## 0x0167 Unknown_0x0167

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0166 ClientSellItemToVendor … 0x0168 ClientMailSend
- Same client (de)serializer as: ClientCharacterList, ClientCinematicWhiteOutFinished, ClientCraftingAbandon, ClientCreddExchangeInfoRequest, ClientCreddHistoryRequest, ClientCreddRedeem and 40 more
- Family page: [Unidentified](families/unidentified.md#0x0167)

*No payload: the message is just its opcode.*

<a id="0x016b"></a>
## 0x016b Unknown_0x016b

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x016a ClientNonSpellActionSetChanges … 0x016c ServerShowActionBar
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ShowActionBarShortcut`
- Family page: [Unidentified](families/unidentified.md#0x016b)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 4 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 4 |  |
| 3 | Field3 | bytes | 8·n | length = `Field2` × 4 bytes |
| 4 | Field4 | bytes | 8·n | length = `Field2` × 4 bytes |

<a id="0x016d"></a>
## 0x016d Unknown_0x016d

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x016c ServerShowActionBar … 0x016f ClientSetStance
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x016d)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 16 |  |

<a id="0x016e"></a>
## 0x016e Unknown_0x016e

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x016c ServerShowActionBar … 0x016f ClientSetStance
- Same client (de)serializer as: Server0635, Server081C, ServerAnnounceCommandOnCooldown, ServerAttributePoints, ServerAuthAccepted, ServerBuybackItemRemoved and 34 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x016e)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x0181"></a>
## 0x0181 Unknown_0x0181

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0180 ClientPathScientistRequestScanbot … 0x0182 ClientItemMove
- Same client (de)serializer as: Server0635, Server081C, ServerAnnounceCommandOnCooldown, ServerAttributePoints, ServerAuthAccepted, ServerBuybackItemRemoved and 34 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0181)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x0183"></a>
## 0x0183 Unknown_0x0183

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0182 ClientItemMove … 0x0184 ClientItemMoveFromSupplySatchel
- Same client (de)serializer as: ServerCinematic022B, ServerCinematicPlayerControl, ServerDialogStart, ServerEntityDestroy, ServerPublicEventBombDropped, ServerPublicEventTriggerUiUpdates and 2 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0183)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 1 |  |

<a id="0x0186"></a>
## 0x0186 Unknown_0x0186

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0185 ClientEntitySelect … 0x0188 ServerFlightPathUpdate
- Same client (de)serializer as: ServerChallengeShareTimeout, ServerGenericUnlockAccount, ServerMatchingMatchJoined, ServerPathExplorerPowerMapEntered, ServerPathExplorerPowerMapExited, ServerPathExplorerPowerMapFailed and 7 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `FlightPathUpdate`
- Family page: [Unidentified](families/unidentified.md#0x0186)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |

<a id="0x0187"></a>
## 0x0187 Unknown_0x0187

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0185 ClientEntitySelect … 0x0188 ServerFlightPathUpdate
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `DatacubeUpdated`
- Family page: [Unidentified](families/unidentified.md#0x0187)

*No payload: the message is just its opcode.*

<a id="0x019a"></a>
## 0x019a Unknown_0x019a

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0199 ServerSupplySatchelUpdate … 0x019b ServerPlayerChanged
- Same client (de)serializer as: ServerCharacterDeleteResult, ServerMatchingMatchKickCooldownUpdate, ServerMatchingMatchOperationResult
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x019a)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 6 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x019c"></a>
## 0x019c Unknown_0x019c

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x019b ServerPlayerChanged … 0x019d ServerActionSet
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `CharacterUnlockedInlaidEldanAugmentation`
- Family page: [Unidentified](families/unidentified.md#0x019c)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 7 |  |
| 1 | Field1 | bytes | 8·n | length = `Field0` × 2 bytes |

<a id="0x01a4"></a>
## 0x01a4 Unknown_0x01a4

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x01a3 ServerAmpList … 0x01a5 ServerReputationUpdate
- Same client (de)serializer as: ServerCinematicMissileActorAdd, ServerExperienceGained
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ElderPointsGained`
- Family page: [Unidentified](families/unidentified.md#0x01a4)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 32 |  |

<a id="0x01a6"></a>
## 0x01a6 Unknown_0x01a6

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x01a5 ServerReputationUpdate … 0x01aa ServerPathUpdateXP
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `UpdateGearScore`
- Family page: [Unidentified](families/unidentified.md#0x01a6)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |

<a id="0x01a7"></a>
## 0x01a7 Unknown_0x01a7

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x01a5 ServerReputationUpdate … 0x01aa ServerPathUpdateXP
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ItemDurabilityUpdate`
- Family page: [Unidentified](families/unidentified.md#0x01a7)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | float | 32 |  |

<a id="0x01a8"></a>
## 0x01a8 Unknown_0x01a8

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x01a5 ServerReputationUpdate … 0x01aa ServerPathUpdateXP
- Same client (de)serializer as: ServerItemError
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x01a8)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x01a9"></a>
## 0x01a9 Unknown_0x01a9

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x01a5 ServerReputationUpdate … 0x01aa ServerPathUpdateXP
- Same client (de)serializer as: ServerReputationUpdate
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x01a9)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | float | 32 |  |

<a id="0x01b0"></a>
## 0x01b0 Unknown_0x01b0

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x01af ClientVehicleDisembark … 0x01b3 ServerResurrectionShow
- Family page: [Unidentified](families/unidentified.md#0x01b0)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 2 |  |
| 2 | Field2 | uint | 3 |  |

<a id="0x01b2"></a>
## 0x01b2 Unknown_0x01b2

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x01af ClientVehicleDisembark … 0x01b3 ServerResurrectionShow
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x01b2)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Entries | array | var | count = `Field0` |
| 1.0 | &emsp;↳ Field1_0 | uint | 15 |  |
| 1.1 | &emsp;↳ Field1_1 | uint | 16 |  |

<a id="0x01b6"></a>
## 0x01b6 Unknown_0x01b6

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x01b5 ServerChatAction … 0x01b7 ServerChatFlag
- Same client (de)serializer as: ServerGuildNameplateChange, ServerGuildRemove
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x01b6)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 64 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 64 |  |

<a id="0x01b8"></a>
## 0x01b8 Unknown_0x01b8

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x01b7 ServerChatFlag … 0x01ba ClientChatJoin
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x01b8)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 4 |  |
| 1 | Field1 | uint | 16 |  |
| 2 | Field2 | uint | 16 |  |
| 3 | Variant | union | var | selected by `Field0` |

Cases of `Variant` (selected by `Field0`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0, 2, 3 | [Struct_1400853f0](structs.md#s2c-struct-1400853f0) | 1 |
| 1, 7, 11 | [Struct_14007ab50](structs.md#s2c-struct-14007ab50) | 32 |
| 4 | [Struct_140080d30](structs.md#s2c-struct-140080d30) | 18 |
| 5 | [Struct_14007c3a0](structs.md#s2c-struct-14007c3a0) | 15 |
| 6 | [ChatFormatArchiveArticle](structs.md#s2c-chatformatarchivearticle) | 14 |
| 8 | [Struct_140085790](structs.md#s2c-struct-140085790) | var |
| 9 | [ChatFormatItemGuid](structs.md#s2c-chatformatitemguid) | 64 |
| 10 | [ChatFormatNavPoint](structs.md#s2c-chatformatnavpoint) | 78 |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 4 |  |
| 1 | Field1 | uint | 16 |  |
| 2 | Field2 | uint | 16 |  |
| 3 | Variant | union | var | selected by `Field0` |

Cases of `Variant` (selected by `Field0`):

| Value(s) | Structure | Bits |
|---|---|---|
| 0, 2, 3 | [Struct_140085340](structs.md#c2s-struct-140085340) | 1 |
| 1, 7, 11 | [Struct_14007d010](structs.md#c2s-struct-14007d010) | 32 |
| 4 | [Struct_140085420](structs.md#c2s-struct-140085420) | 18 |
| 5 | [WhoParameterZone](structs.md#c2s-whoparameterzone) | 15 |
| 6 | [Struct_14007a610](structs.md#c2s-struct-14007a610) | 14 |
| 8 | [Struct_140085510](structs.md#c2s-struct-140085510) | var |
| 9 | [BuyoutMaxAuctionFilter](structs.md#c2s-buyoutmaxauctionfilter) | 64 |
| 10 | [Struct_140085970](structs.md#c2s-struct-140085970) | 78 |

<a id="0x01c1"></a>
## 0x01c1 Unknown_0x01c1

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x01c0 ServerChatList … 0x01c2 ServerChatAccept
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x01c1)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |
| 1 | Field1 | uint | 5 |  |
| 2 | Entries | array | var | count = `Field1` |
| 2.0 | &emsp;↳ ChatFormat | [ChatFormat](structs.md#s2c-chatformat) | var |  |
| 3 | Field3 | uint | 1 |  |
| 4 | Field4 | uint | 16 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |
| 1 | Field1 | uint | 5 |  |
| 2 | Entries | array | var | count = `Field1` |
| 2.0 | &emsp;↳ Struct_140085af0 | [Struct_140085af0](structs.md#c2s-struct-140085af0) | var |  |
| 3 | Field3 | bool | 1 | client writes (value != 0) |
| 4 | Field4 | uint | 16 |  |

<a id="0x01c4"></a>
## 0x01c4 Unknown_0x01c4

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x01c3 ClientChat … 0x01c6 ServerChatNPC
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x01c4)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |
| 1 | Field1 | uint | 5 |  |
| 2 | Entries | array | var | count = `Field1` |
| 2.0 | &emsp;↳ ChatFormat | [ChatFormat](structs.md#s2c-chatformat) | var |  |
| 3 | Field3 | uint | 16 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |
| 1 | Field1 | uint | 5 |  |
| 2 | Entries | array | var | count = `Field1` |
| 2.0 | &emsp;↳ Struct_140085af0 | [Struct_140085af0](structs.md#c2s-struct-140085af0) | var |  |
| 3 | Field3 | uint | 16 |  |

<a id="0x01ef"></a>
## 0x01ef Unknown_0x01ef

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x01da ServerChatZoneChange … 0x0210 ServerCinematicComplete
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x01ef)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 8 |  |
| 1 | Entries | array | var | count = `Field0` |
| 1.0 | &emsp;↳ Struct_1400a06d0 | [Struct_1400a06d0](structs.md#s2c-struct-1400a06d0) | var |  |

<a id="0x0253"></a>
## 0x0253 Unknown_0x0253

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0252 ServerQuestContractGoodQualityChanged … 0x0255 ClientCostumeSave
- Same client (de)serializer as: ClientFriendshipAccountAddByEmail, ClientFriendshipSetAutoResponseMessage, ClientGroupInvite, ClientGroupRequestJoin
- Family page: [Unidentified](families/unidentified.md#0x0253)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |

<a id="0x0347"></a>
## 0x0347 Unknown_0x0347

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Same client (de)serializer as: ServerFriendshipAccountDisplayNameUpdate, ServerFriendshipAccountPublicNote
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0347)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |

<a id="0x0348"></a>
## 0x0348 Unknown_0x0348

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0348)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 4 | Vector32 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 5 | Vector33 | [Vector3](structs.md#s2c-vector3) | 96 |  |

<a id="0x0349"></a>
## 0x0349 Unknown_0x0349

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0349)

*No payload: the message is just its opcode.*

<a id="0x034a"></a>
## 0x034a Unknown_0x034a

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Same client (de)serializer as: Server0635, Server081C, ServerAnnounceCommandOnCooldown, ServerAttributePoints, ServerAuthAccepted, ServerBuybackItemRemoved and 34 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x034a)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x034b"></a>
## 0x034b Unknown_0x034b

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x034b)

*No payload: the message is just its opcode.*

<a id="0x034c"></a>
## 0x034c Unknown_0x034c

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x034c)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 5 |  |
| 1 | Struct_14008f650 | [Struct_14008f650](structs.md#s2c-struct-14008f650) | 128 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |

<a id="0x034d"></a>
## 0x034d Unknown_0x034d

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x034d)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Struct_14008f650 | [Struct_14008f650](structs.md#s2c-struct-14008f650) | 128 |  |
| 1 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 2 | Vector32 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 3 | Vector33 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 4 | Vector34 | [Vector3](structs.md#s2c-vector3) | 96 |  |

<a id="0x034e"></a>
## 0x034e Unknown_0x034e

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ppa(us)`, `max(us)`, `avg(us)`, `calls`, `tot(ms)`, `TOTAL`
- Family page: [Unidentified](families/unidentified.md#0x034e)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | uint | 32 |  |
| 6 | Entries | array | var | count = `Field5` |
| 6.0 | &emsp;↳ Struct_1400a41d0 | [Struct_1400a41d0](structs.md#s2c-struct-1400a41d0) | var |  |

<a id="0x034f"></a>
## 0x034f Unknown_0x034f

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x034f)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 2 |  |

<a id="0x0350"></a>
## 0x0350 Unknown_0x0350

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Same client (de)serializer as: Server0635, Server081C, ServerAnnounceCommandOnCooldown, ServerAttributePoints, ServerAuthAccepted, ServerBuybackItemRemoved and 34 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0350)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x0351"></a>
## 0x0351 Unknown_0x0351

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x033f ClientCustomerSurveySubmit … 0x0352 ClientCharacterDelete
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0351)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 2 | Vector32 | [Vector3](structs.md#s2c-vector3) | 96 |  |
| 3 | Field3 | float | 32 |  |

<a id="0x036f"></a>
## 0x036f Unknown_0x036f

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x036a ServerForceKick … 0x037e ClientEmote
- Same client (de)serializer as: ServerCinematic022B, ServerCinematicPlayerControl, ServerDialogStart, ServerEntityDestroy, ServerPublicEventBombDropped, ServerPublicEventTriggerUiUpdates and 2 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x036f)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 1 |  |

<a id="0x038f"></a>
## 0x038f Unknown_0x038f

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x038c ClientPackedWorld … 0x0397 ClientFriendshipAccountAddByEmail
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x038f)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Struct_1400a35a0 | [Struct_1400a35a0](structs.md#s2c-struct-1400a35a0) | 174 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Struct_1400a2a60 | [Struct_1400a2a60](structs.md#c2s-struct-1400a2a60) | 174 |  |

<a id="0x03e8"></a>
## 0x03e8 Unknown_0x03e8

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x03e7 ClientCreddHistoryRequest … 0x03ec ClientRequestOwnedCommodityOrders
- Same client (de)serializer as: ClientCharacterList, ClientCinematicWhiteOutFinished, ClientCraftingAbandon, ClientCreddExchangeInfoRequest, ClientCreddHistoryRequest, ClientCreddRedeem and 40 more
- Family page: [Unidentified](families/unidentified.md#0x03e8)

*No payload: the message is just its opcode.*

<a id="0x03ef"></a>
## 0x03ef Unknown_0x03ef

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x03ee ClientGetRealmTransferDestinations … 0x03f1 ClientAccountItemGiftToAccountFriend
- Same client (de)serializer as: ServerZoneMap
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x03ef)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | bytes | 8·n | length = `Field1` bytes |

<a id="0x03f0"></a>
## 0x03f0 Unknown_0x03f0

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x03ee ClientGetRealmTransferDestinations … 0x03f1 ClientAccountItemGiftToAccountFriend
- Same client (de)serializer as: ClientCharacterList, ClientCinematicWhiteOutFinished, ClientCraftingAbandon, ClientCreddExchangeInfoRequest, ClientCreddHistoryRequest, ClientCreddRedeem and 40 more
- Family page: [Unidentified](families/unidentified.md#0x03f0)

*No payload: the message is just its opcode.*

<a id="0x0411"></a>
## 0x0411 Unknown_0x0411

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0410 ServerGroupFlagsChanged … 0x0416 ClientGroupInvite
- Same client (de)serializer as: ClientAccountItemTake, ClientCharacterDelete, ClientCharacterSelect, ClientFriendshipAccountInviteMarkSeen, ClientFriendshipAccountRemove, ClientHousingAddItemToCrate and 6 more
- Family page: [Unidentified](families/unidentified.md#0x0411)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |

<a id="0x0412"></a>
## 0x0412 Unknown_0x0412

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0410 ServerGroupFlagsChanged … 0x0416 ClientGroupInvite
- Family page: [Unidentified](families/unidentified.md#0x0412)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 2 |  |

<a id="0x0414"></a>
## 0x0414 Unknown_0x0414

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0410 ServerGroupFlagsChanged … 0x0416 ClientGroupInvite
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0414)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 2 |  |

<a id="0x042a"></a>
## 0x042a Unknown_0x042a

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0428 ClientGroupKick … 0x042b ClientGroupLeave
- Same client (de)serializer as: ServerCinematicCameraSubject, ServerEntityHealthUpdate, ServerPathScientistUnitScanParameters, ServerQueueStatus, ServerUnitSetChair
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `GroupLeaderPhaseChanged`
- Family page: [Unidentified](families/unidentified.md#0x042a)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 1 |  |

<a id="0x0431"></a>
## 0x0431 Unknown_0x0431

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x042f ServerGroupLootRulesChange … 0x0432 ClientGroupMarkUnit
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `Group_SetMark`
- Family page: [Unidentified](families/unidentified.md#0x0431)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | GroupMarkerInfo | [GroupMarkerInfo](structs.md#s2c-groupmarkerinfo) | var |  |

<a id="0x0436"></a>
## 0x0436 Unknown_0x0436

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0432 ClientGroupMarkUnit … 0x0437 ServerGroupMemberFlagsChanged
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `MatchingPenaltyUpdated`
- Family page: [Unidentified](families/unidentified.md#0x0436)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 14 |  |
| 3 | Field3 | uint | 64 |  |
| 4 | Field4 | bytes | 512 | length = 64 bytes |

<a id="0x0438"></a>
## 0x0438 Unknown_0x0438

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0437 ServerGroupMemberFlagsChanged … 0x0443 ServerGroupActionResult
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `Group_MemberOrderChanged`
- Family page: [Unidentified](families/unidentified.md#0x0438)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Entries | array | var | count = `Field2` |
| 3.0 | &emsp;↳ Field3_0 | uint | 14 |  |
| 3.1 | &emsp;↳ Field3_1 | uint | 64 |  |
| 4 | Field4 | bytes | 8·n | length = `Field2` × 4 bytes |

<a id="0x0439"></a>
## 0x0439 Unknown_0x0439

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0437 ServerGroupMemberFlagsChanged … 0x0443 ServerGroupActionResult
- Same client (de)serializer as: ClientGroupKick, ClientGroupPromote
- Family page: [Unidentified](families/unidentified.md#0x0439)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |

<a id="0x043a"></a>
## 0x043a Unknown_0x043a

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0437 ServerGroupMemberFlagsChanged … 0x0443 ServerGroupActionResult
- Same client (de)serializer as: ServerCinematic022B, ServerCinematicPlayerControl, ServerDialogStart, ServerEntityDestroy, ServerPublicEventBombDropped, ServerPublicEventTriggerUiUpdates and 2 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x043a)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 1 |  |

<a id="0x043b"></a>
## 0x043b Unknown_0x043b

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0437 ServerGroupMemberFlagsChanged … 0x0443 ServerGroupActionResult
- Same client (de)serializer as: ClientAccountItemTake, ClientCharacterDelete, ClientCharacterSelect, ClientFriendshipAccountInviteMarkSeen, ClientFriendshipAccountRemove, ClientHousingAddItemToCrate and 6 more
- Family page: [Unidentified](families/unidentified.md#0x043b)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |

<a id="0x043e"></a>
## 0x043e Unknown_0x043e

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0437 ServerGroupMemberFlagsChanged … 0x0443 ServerGroupActionResult
- Same client (de)serializer as: ClientGroupKick, ClientGroupPromote
- Family page: [Unidentified](families/unidentified.md#0x043e)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |

<a id="0x0441"></a>
## 0x0441 Unknown_0x0441

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0437 ServerGroupMemberFlagsChanged … 0x0443 ServerGroupActionResult
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `target`
- Family page: [Unidentified](families/unidentified.md#0x0441)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 14 |  |
| 3 | Field3 | uint | 64 |  |
| 4 | Identity | [Identity](structs.md#s2c-identity) | 78 |  |
| 5 | Field5 | uint | 1 |  |

<a id="0x0459"></a>
## 0x0459 Unknown_0x0459

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0456 ServerGroupRequestJoinResult … 0x045b ServerGroupMarkUnit
- Family page: [Unidentified](families/unidentified.md#0x0459)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |

<a id="0x045a"></a>
## 0x045a Unknown_0x045a

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0456 ServerGroupRequestJoinResult … 0x045b ServerGroupMarkUnit
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ZoneMapPing`
- Family page: [Unidentified](families/unidentified.md#0x045a)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |
| 1 | Field1 | uint | 64 |  |
| 2 | Vector3 | [Vector3](structs.md#s2c-vector3) | 96 |  |

<a id="0x045c"></a>
## 0x045c Unknown_0x045c

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x045b ServerGroupMarkUnit … 0x045e ClientQuestShareResult
- Family page: [Unidentified](families/unidentified.md#0x045c)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |
| 2 | Field2 | uint | 32 |  |

<a id="0x0460"></a>
## 0x0460 Unknown_0x0460

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x045f ClientQuestShare … 0x0462 ServerGroupMaxSizeChange
- Family page: [Unidentified](families/unidentified.md#0x0460)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 15 |  |
| 1 | Field1 | uint | 3 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |

<a id="0x0461"></a>
## 0x0461 Unknown_0x0461

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x045f ClientQuestShare … 0x0462 ServerGroupMaxSizeChange
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `quest`
- Family page: [Unidentified](families/unidentified.md#0x0461)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 15 |  |
| 1 | Field1 | uint | 3 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |

<a id="0x0463"></a>
## 0x0463 Unknown_0x0463

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0462 ServerGroupMaxSizeChange … 0x0466 ServerGroupMemberStatUpdate
- Family page: [Unidentified](families/unidentified.md#0x0463)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Entries | array | var | count = 2 |
| 1.0 | &emsp;↳ Identity | [Identity](structs.md#c2s-identity) | 78 |  |

<a id="0x0468"></a>
## 0x0468 Unknown_0x0468

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0467 ServerGroupUpdatePlayerRealm … 0x0469 ServerGroupPositionUpdate
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0468)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 14 |  |
| 2 | Field2 | uint | 64 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Entries | array | var | count = `Field3` |
| 4.0 | &emsp;↳ UnknownStruct1 | [UnknownStruct1](structs.md#s2c-unknownstruct1) | 31 |  |

<a id="0x04ed"></a>
## 0x04ed Unknown_0x04ed

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x04ec ClientHousingCrateAllDecor … 0x04f5 ClientHousingCommunityDonate
- Family page: [Unidentified](families/unidentified.md#0x04ed)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 2 |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |

<a id="0x0504"></a>
## 0x0504 Unknown_0x0504

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0501 ServerHousingDefaultResidenceNameUpdate … 0x0506 ServerHousingNeighbourhoods
- Same client (de)serializer as: ClientGroupKick, ClientGroupPromote
- Family page: [Unidentified](families/unidentified.md#0x0504)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |

<a id="0x0512"></a>
## 0x0512 Unknown_0x0512

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0510 ClientHousingPlugUpdate … 0x0514 ServerHousingNeighbourInviteReceived
- Same client (de)serializer as: ClientChatKick, ClientChatOwner, ClientChatPassword, ClientFriendshipAccountUpgradeFromFriend, ClientFriendshipSetNoteByIdentity, ClientHousingNeighbourEvict and 1 more
- Family page: [Unidentified](families/unidentified.md#0x0512)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |

<a id="0x0513"></a>
## 0x0513 Unknown_0x0513

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0510 ClientHousingPlugUpdate … 0x0514 ServerHousingNeighbourInviteReceived
- Same client (de)serializer as: ClientCastDefaultAttack, ClientFriendshipBlock, ClientFriendshipIgnoreStrangersState, ClientGetRealmTransferDestinations, ClientGuildInviteResponse, ClientLogoutRequest and 7 more
- Family page: [Unidentified](families/unidentified.md#0x0513)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | bool | 1 | client writes (value != 0) |

<a id="0x0516"></a>
## 0x0516 Unknown_0x0516

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0515 ClientHousingNeighbourEvict … 0x0518 ClientHousingNeighbourSetPermission
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0516)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Neighbour | [Neighbour](structs.md#s2c-neighbour) | 238 |  |
| 1 | Field1 | uint | 7 |  |

<a id="0x0522"></a>
## 0x0522 Unknown_0x0522

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x051f ServerHousingCrateAllDecorOnPlot … 0x0525 ClientHousingVendorList
- Same client (de)serializer as: ClientGalacticArchiveUnlock, ClientGalacticArchiveViewed, ClientGenericMapNodeChosen, ClientPathExplorerPowerMapProgress, ClientPathSoldierImprovementBuild, ClientRealmInfoRequest and 3 more
- Family page: [Unidentified](families/unidentified.md#0x0522)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 14 |  |

<a id="0x0523"></a>
## 0x0523 Unknown_0x0523

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x051f ServerHousingCrateAllDecorOnPlot … 0x0525 ClientHousingVendorList
- Same client (de)serializer as: ClientChatLeave, ClientChatList, ClientHousingCommunityRemoval, ClientHousingCrateAllDecor, ClientHousingDoorInteraction, ClientMatchingMatchInitiateVoteToKick and 1 more
- Family page: [Unidentified](families/unidentified.md#0x0523)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |

<a id="0x0550"></a>
## 0x0550 Unknown_0x0550

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x054e ServerICCommDirectedMessage … 0x0551 ServerSpellList
- Same client (de)serializer as: ClientActivateUnit, ClientBuybackItemFromVendor, ClientCancelEffect, ClientCinematicCameraSubjectUnit, ClientClosedInstanceSettings, ClientCombatLogDisableOthers and 54 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0550)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x0554"></a>
## 0x0554 Unknown_0x0554

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0553 ServerInspectPlayerResponse … 0x0555 ServerInstanceBusy
- Same client (de)serializer as: Server0635, Server081C, ServerAnnounceCommandOnCooldown, ServerAttributePoints, ServerAuthAccepted, ServerBuybackItemRemoved and 34 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0554)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x0567"></a>
## 0x0567 Unknown_0x0567

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0566 ServerMailItemDeprecation … 0x0568 ServerItemSwap
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0567)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 8 |  |

<a id="0x056b"></a>
## 0x056b Unknown_0x056b

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x056a ServerItemError … 0x056f BiInputKeySet
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ItemModified`
- Family page: [Unidentified](families/unidentified.md#0x056b)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 64 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 64 |  |

<a id="0x056c"></a>
## 0x056c Unknown_0x056c

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x056a ServerItemError … 0x056f BiInputKeySet
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x056c)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 64 |  |
| 2 | Field2 | uint | 64 |  |
| 3 | Field3 | uint | 18 |  |
| 4 | Field4 | uint | 3 |  |
| 5 | Field5 | bytes | 8·n | length = `Field4` × 4 bytes |

<a id="0x056d"></a>
## 0x056d Unknown_0x056d

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x056a ServerItemError … 0x056f BiInputKeySet
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `ItemModified`
- Family page: [Unidentified](families/unidentified.md#0x056d)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 4 |  |
| 3 | Field3 | bytes | 8·n | length = `Field2` × 4 bytes |

<a id="0x056e"></a>
## 0x056e Unknown_0x056e

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x056a ServerItemError … 0x056f BiInputKeySet
- Same client (de)serializer as: ClientCharacterList, ClientCinematicWhiteOutFinished, ClientCraftingAbandon, ClientCreddExchangeInfoRequest, ClientCreddHistoryRequest, ClientCreddRedeem and 40 more
- Family page: [Unidentified](families/unidentified.md#0x056e)

*No payload: the message is just its opcode.*

<a id="0x057b"></a>
## 0x057b Unknown_0x057b

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x057a ServerLeaderboardPvp … 0x057c ClientLeavePendingRemovalInstance
- Same client (de)serializer as: ClientCharacterList, ClientCinematicWhiteOutFinished, ClientCraftingAbandon, ClientCreddExchangeInfoRequest, ClientCreddHistoryRequest, ClientCreddRedeem and 40 more
- Family page: [Unidentified](families/unidentified.md#0x057b)

*No payload: the message is just its opcode.*

<a id="0x058c"></a>
## 0x058c Unknown_0x058c

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x057c ClientLeavePendingRemovalInstance … 0x058f ClientHelloRealm
- Same client (de)serializer as: ServerGenericFloaterString
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x058c)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |

<a id="0x059f"></a>
## 0x059f Unknown_0x059f

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x059d ServerRealmInfoResponse … 0x05a2 ServerMailResult
- Family page: [Unidentified](families/unidentified.md#0x059f)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Entries | array | var | count = 4 |
| 0.0 | &emsp;↳ Field0_0 | uint | 9 |  |
| 0.1 | &emsp;↳ Field0_1 | uint | 32 |  |

<a id="0x05a0"></a>
## 0x05a0 Unknown_0x05a0

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x059d ServerRealmInfoResponse … 0x05a2 ServerMailResult
- Same client (de)serializer as: ServerAbilityRemove
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `EldanForgeResult`
- Family page: [Unidentified](families/unidentified.md#0x05a0)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 9 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x05a1"></a>
## 0x05a1 Unknown_0x05a1

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x059d ServerRealmInfoResponse … 0x05a2 ServerMailResult
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `lootItemType,rewardId,expectedItemName,probability`, `[type:%d id:%d]`
- Family page: [Unidentified](families/unidentified.md#0x05a1)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Entries | array | var | count = `Field0` |
| 1.0 | &emsp;↳ Field1_0 | uint | 32 |  |
| 1.1 | &emsp;↳ Field1_1 | uint | 32 |  |
| 1.2 | &emsp;↳ Field1_2 | float | 32 |  |

<a id="0x05cf"></a>
## 0x05cf Unknown_0x05cf

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x05cc ServerMatchingMatchParticipantCountUpdate … 0x05d1 ClientMatchingMatchInitiateVoteToKick
- Same client (de)serializer as: ServerTradeskillSigilResult
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x05cf)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 4 |  |

<a id="0x062a"></a>
## 0x062a Unknown_0x062a

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x0628 ServerMatchingAverageWaitTimeUpdate … 0x0635 Server0635
- Same client (de)serializer as: ClientActivateUnit, ClientBuybackItemFromVendor, ClientCancelEffect, ClientCinematicCameraSubjectUnit, ClientClosedInstanceSettings, ClientCombatLogDisableOthers and 54 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x062a)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x0634"></a>
## 0x0634 Unknown_0x0634

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x0628 ServerMatchingAverageWaitTimeUpdate … 0x0635 Server0635
- Same client (de)serializer as: ClientActivateUnit, ClientBuybackItemFromVendor, ClientCancelEffect, ClientCinematicCameraSubjectUnit, ClientClosedInstanceSettings, ClientCombatLogDisableOthers and 54 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0634)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x063e"></a>
## 0x063e Unknown_0x063e

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x063d ServerAuthDenied … 0x0640 ServerMarketplaceStatus
- Same client (de)serializer as: ClientAccountItemGiftReturn, ClientCheat, ClientFriendshipAccountSetPublicDisplayName, ClientFriendshipAccountSetPublicNote, ClientPendingAccountItemClaim, ClientSuggest and 1 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x063e)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring | 1+7/15+16·n |  |

<a id="0x063f"></a>
## 0x063f Unknown_0x063f

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x063d ServerAuthDenied … 0x0640 ServerMarketplaceStatus
- Same client (de)serializer as: ServerActionSetClearCache, ServerInstanceBusy, ServerMatchingManager0x5B0, ServerMatchingMatchParticipantCountUpdate, ServerMatchingRoleCheckStarted, ServerSpellDisableCooldowns and 1 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x063f)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |

<a id="0x0687"></a>
## 0x0687 Unknown_0x0687

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0681 ServerPathSoldierAddTowerDefense … 0x0688 ServerPendingWorldRemovalCancel
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `PendingWorldRemovalCancel`
- Family page: [Unidentified](families/unidentified.md#0x0687)

*No payload: the message is just its opcode.*

<a id="0x068a"></a>
## 0x068a Unknown_0x068a

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0689 ServerPendingWorldRemoval … 0x068b ServerPetCustomisationFailed
- Same client (de)serializer as: ClientActivateUnitCast, ClientCastBindPointSpell, ClientGroupMarkUnit, ClientOptions, ClientTradeskillLearn, ClientVendorPurchase
- Family page: [Unidentified](families/unidentified.md#0x068a)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x06de"></a>
## 0x06de Unknown_0x06de

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x06dd ServerAuctionPostResult … 0x06e8 ClientPtrCopy
- Same client (de)serializer as: ServerActionSetClearCache, ServerInstanceBusy, ServerMatchingManager0x5B0, ServerMatchingMatchParticipantCountUpdate, ServerMatchingRoleCheckStarted, ServerSpellDisableCooldowns and 1 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x06de)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |

<a id="0x06df"></a>
## 0x06df Unknown_0x06df

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x06dd ServerAuctionPostResult … 0x06e8 ClientPtrCopy
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `CharacterEldanAugmentationsUpdated`, `PrimalMatrixUpdated`
- Family page: [Unidentified](families/unidentified.md#0x06df)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | bytes | 8·n | length = `Field0` × 4 bytes |
| 2 | Field2 | bytes | 8·n | length = `Field0` bytes |
| 3 | Field3 | uint | 32 |  |

<a id="0x06e7"></a>
## 0x06e7 Unknown_0x06e7

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x06dd ServerAuctionPostResult … 0x06e8 ClientPtrCopy
- Same client (de)serializer as: ClientAccountItemTake, ClientCharacterDelete, ClientCharacterSelect, ClientFriendshipAccountInviteMarkSeen, ClientFriendshipAccountRemove, ClientHousingAddItemToCrate and 6 more
- Family page: [Unidentified](families/unidentified.md#0x06e7)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |

<a id="0x06f7"></a>
## 0x06f7 Unknown_0x06f7

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x06f6 ServerPublicEventBombStatus … 0x06f9 ServerPublicEventObjectiveStart
- Same client (de)serializer as: ServerCommunicatorMessage, ServerInstanceResetResult
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x06f7)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 15 |  |
| 1 | Field1 | uint | 1 |  |

<a id="0x06fb"></a>
## 0x06fb Unknown_0x06fb

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x06fa ClientPublicEventRequestScoreboard … 0x06fd ServerPublicEventVoteEnd
- Same client (de)serializer as: ServerAbilityPoints, ServerAccountEntitlement, ServerAccountItemCooldownSet, ServerAccountOperationResult, ServerCinematicActorRemove, ServerCinematicFlags and 18 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x06fb)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x0701"></a>
## 0x0701 Unknown_0x0701

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0700 ServerPublicEventTriggerUiUpdates … 0x0715 ServerQueueFinish
- Family page: [Unidentified](families/unidentified.md#0x0701)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 2 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x0718"></a>
## 0x0718 Unknown_0x0718

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0717 ServerQueueStatus … 0x0719 ClientRaidInfoRequest
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0718)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |
| 1 | Field1 | uint | 15 |  |
| 2 | Field2 | uint | 64 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | uint | 32 |  |

<a id="0x074a"></a>
## 0x074a Unknown_0x074a

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x073a ServerStoryTextCommunicator … 0x0753 ServerStoryTextUnit
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x074a)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | uint | 16 |  |

<a id="0x0760"></a>
## 0x0760 Unknown_0x0760

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x075f ServerRealmFirstAchievement … 0x0761 ServerRealmList
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0760)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 2 |  |
| 5 | Field5 | uint | 3 |  |
| 6 | Field6 | uint | 3 |  |
| 7 | Field7 | uint | 32 |  |
| 8 | Field8 | bytes | 128 | length = 16 bytes |
| 9 | AccountRealmData | [AccountRealmData](structs.md#s2c-accountrealmdata) | var |  |
| 10 | Field10 | uint | 16 |  |
| 11 | Field11 | uint | 16 |  |
| 12 | Field12 | uint | 16 |  |
| 13 | Field13 | uint | 16 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 2 |  |
| 5 | Field5 | uint | 3 |  |
| 6 | Field6 | uint | 3 |  |
| 7 | Field7 | uint | 32 |  |
| 8 | Field8 | bytes | 128 | length = 16 bytes |
| 9 | Struct_1400aba70 | [Struct_1400aba70](structs.md#c2s-struct-1400aba70) | var |  |
| 10 | Field10 | uint | 16 |  |
| 11 | Field11 | uint | 16 |  |
| 12 | Field12 | uint | 16 |  |
| 13 | Field13 | uint | 16 |  |

<a id="0x0762"></a>
## 0x0762 Unknown_0x0762

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x0761 ServerRealmList … 0x0763 ServerRealmMessages
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0762)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 8 |  |
| 2 | Entries | array | var | count = `Field1` |
| 2.0 | &emsp;↳ Field2_0 | wstring | 1+7/15+16·n |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 8 |  |
| 2 | Entries | array | var | count = `Field1` |
| 2.0 | &emsp;↳ Field2_0 | wstring | 1+7/15+16·n |  |

<a id="0x076e"></a>
## 0x076e Unknown_0x076e

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x076d ServerRecruitmentGuildsRecruiters … 0x076f ClientRecruitmentGuildSubscribe
- Same client (de)serializer as: ClientChatLeave, ClientChatList, ClientHousingCommunityRemoval, ClientHousingCrateAllDecor, ClientHousingDoorInteraction, ClientMatchingMatchInitiateVoteToKick and 1 more
- Family page: [Unidentified](families/unidentified.md#0x076e)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Identity | [Identity](structs.md#c2s-identity) | 78 |  |

<a id="0x0775"></a>
## 0x0775 Unknown_0x0775

**Direction:** server → client · **Confidence:** hand-documented

- Neighbours: 0x0770 ClientCreddRedeem … 0x077d ServerMissileActorRemove
- Same client (de)serializer as: ServerAuthEncrypted, ServerRealmEncrypted
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0775)

> Encrypted/opaque wrapper. Byte-aligned: the reader skips to the next byte boundary, peeks a byte-aligned u32 length L without consuming it, then copies L raw bytes (the 4 length bytes included) as the inner buffer. So on the wire: u32 Length (= payload + 4), then Length - 4 payload bytes. If L == 0 the 4 bytes are skipped. Same shape as the client-side ClientEncrypted/ClientPacked wrappers.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| | *(align to byte)* | | 0-7 | skip to the next byte boundary |
| 0 | Length | uint | 32 |  |
| 1 | Data | bytes (aligned) | 8·n | length = `Length` − 4 bytes; byte-aligned copy |

<a id="0x078c"></a>
## 0x078c Unknown_0x078c

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0788 ClientHousingCommunityRename … 0x078e ClientTitleSet
- Same client (de)serializer as: ServerCinematicPlatformAdd, ServerSpellUpdateEffectDuration
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `OptionsScreen`, `FrontEndScreen`, `ExternalTool`
- Family page: [Unidentified](families/unidentified.md#0x078c)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |

<a id="0x0795"></a>
## 0x0795 Unknown_0x0795

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0793 ClientFortuneNotifyGame … 0x0799 ClientLeaderboardPvpRequest
- Family page: [Unidentified](families/unidentified.md#0x0795)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | wstring_z | 16+16·(n+1) | NUL-terminated, count includes the NUL; max 251 chars |
| 1 | Field1 | wstring_z | 16+16·(n+1) | NUL-terminated, count includes the NUL; max 100 chars |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | wstring_z | 16+16·(n+1) | NUL-terminated, count includes the NUL; max 100 chars |
| 4 | HardwareInformation | [HardwareInformation](structs.md#c2s-hardwareinformation) | var |  |

<a id="0x07b6"></a>
## 0x07b6 Unknown_0x07b6

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x07b4 ClientResetInstances … 0x07c6 ClientAccountItemGiftReturn
- Family page: [Unidentified](families/unidentified.md#0x07b6)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Entries | array | var | count = `Field4` |
| 5.0 | &emsp;↳ Struct_14007ff70 | [Struct_14007ff70](structs.md#c2s-struct-14007ff70) | var |  |

<a id="0x07db"></a>
## 0x07db Unknown_0x07db

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x07d5 ServerRewardTrackUpdate … 0x07dc ClientAuctionsByFilterRequest
- Same client (de)serializer as: Server0635, Server081C, ServerAnnounceCommandOnCooldown, ServerAttributePoints, ServerAuthAccepted, ServerBuybackItemRemoved and 34 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x07db)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x07e3"></a>
## 0x07e3 Unknown_0x07e3

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x07e0 ClientCharacterList … 0x07e4 ServerDestinationArrowClear
- Same client (de)serializer as: ClientActivateUnit, ClientBuybackItemFromVendor, ClientCancelEffect, ClientCinematicCameraSubjectUnit, ClientClosedInstanceSettings, ClientCombatLogDisableOthers and 54 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x07e3)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x081d"></a>
## 0x081d Unknown_0x081d

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x081c Server081C … 0x0823 ClientSteamAchievements
- Same client (de)serializer as: ClientActivateUnit, ClientBuybackItemFromVendor, ClientCancelEffect, ClientCinematicCameraSubjectUnit, ClientClosedInstanceSettings, ClientCombatLogDisableOthers and 54 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x081d)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x0825"></a>
## 0x0825 Unknown_0x0825

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0823 ClientSteamAchievements … 0x0828 ClientStorefrontPurchaseAccount
- Family page: [Unidentified](families/unidentified.md#0x0825)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | wstring | 1+7/15+16·n |  |
| 4 | Field4 | wstring | 1+7/15+16·n |  |

<a id="0x082c"></a>
## 0x082c Unknown_0x082c

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x082a ClientStorefrontPurchaseCharacter … 0x082d ClientStorefrontRequestCatalog
- Family page: [Unidentified](families/unidentified.md#0x082c)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 3 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | wstring | 1+7/15+16·n |  |
| 4 | Field4 | uint | 64 |  |
| 5 | Field5 | uint | 32 |  |

<a id="0x082e"></a>
## 0x082e Unknown_0x082e

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x082d ClientStorefrontRequestCatalog … 0x082f ClientSummonVanityPet
- Same client (de)serializer as: ClientCharacterList, ClientCinematicWhiteOutFinished, ClientCraftingAbandon, ClientCreddExchangeInfoRequest, ClientCreddHistoryRequest, ClientCreddRedeem and 40 more
- Family page: [Unidentified](families/unidentified.md#0x082e)

*No payload: the message is just its opcode.*

<a id="0x083a"></a>
## 0x083a Unknown_0x083a

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0839 ClientAccountItemTake … 0x083c ServerLoadingScreen
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x083a)

*No payload: the message is just its opcode.*

<a id="0x0846"></a>
## 0x0846 Unknown_0x0846

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0845 ServerTimeOfDay … 0x0848 ServerMapTrackedUnitDisable
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0846)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |

<a id="0x084b"></a>
## 0x084b Unknown_0x084b

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x084a ClientCraftingAdditive … 0x084c ServerProfessionModifiers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x084b)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | float | 32 |  |
| 5 | Field5 | uint | 32 |  |

<a id="0x0855"></a>
## 0x0855 Unknown_0x0855

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0854 ServerCraftingCurrentCraft … 0x0856 ServerProfessionsLoad
- Same client (de)serializer as: ServerCinematicCameraRotation
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0855)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |

<a id="0x0865"></a>
## 0x0865 Unknown_0x0865

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x0862 ServerTransferDestinationRealmList … 0x086f ServerVehiclePassengerAdd
- Same client (de)serializer as: ClientAccountItemTake, ClientCharacterDelete, ClientCharacterSelect, ClientFriendshipAccountInviteMarkSeen, ClientFriendshipAccountRemove, ClientHousingAddItemToCrate and 6 more
- Family page: [Unidentified](families/unidentified.md#0x0865)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |

<a id="0x0879"></a>
## 0x0879 Unknown_0x0879

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0876 ServerEntityAggroSwitch … 0x087f ServerEntityCCStateSet
- Same client (de)serializer as: ServerAbilityPoints, ServerAccountEntitlement, ServerAccountItemCooldownSet, ServerAccountOperationResult, ServerCinematicActorRemove, ServerCinematicFlags and 18 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0879)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x0889"></a>
## 0x0889 Unknown_0x0889

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0885 ServerReputationOverrideRemove … 0x088c ServerEntityDeathState
- Same client (de)serializer as: ServerCinematicActorMode, ServerEntityTargetUnit, ServerEntityThreatUpdate, ServerSpellEffectExecute, ServerSpellEffectRemove, ServerTimeOfDay
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0889)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |

<a id="0x088a"></a>
## 0x088a Unknown_0x088a

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0885 ServerReputationOverrideRemove … 0x088c ServerEntityDeathState
- Same client (de)serializer as: ServerEntityFaction, ServerPathScientistAddCreatureInfoToCreature, ServerPathScientistAddFieldStudyToCreature, ServerReputationOverrideRemove, ServerTitleSet
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `UnitMiniMapMarkerChanged`
- Family page: [Unidentified](families/unidentified.md#0x088a)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 14 |  |

<a id="0x0892"></a>
## 0x0892 Unknown_0x0892

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x088c ServerEntityDeathState … 0x0893 ServerDuelCountdown
- Same client (de)serializer as: Server0635, Server081C, ServerAnnounceCommandOnCooldown, ServerAttributePoints, ServerAuthAccepted, ServerBuybackItemRemoved and 34 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0892)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x0897"></a>
## 0x0897 Unknown_0x0897

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0896 ServerDuelChallenge … 0x089a ServerUnitEnteredCombat
- Same client (de)serializer as: ServerAbilityPoints, ServerAccountEntitlement, ServerAccountItemCooldownSet, ServerAccountOperationResult, ServerCinematicActorRemove, ServerCinematicFlags and 18 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `UnitEvaded`
- Family page: [Unidentified](families/unidentified.md#0x0897)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x08a0"></a>
## 0x08a0 Unknown_0x08a0

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x089f ServerLootCanLoot … 0x08a1 ServerLootRemove
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x08a0)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 1 |  |
| 5 | Field5 | uint | 1 |  |
| 6 | Field6 | uint | 1 |  |
| 7 | Field7 | uint | 1 |  |
| 8 | Field8 | uint | 32 |  |
| 9 | Field9 | uint | 64 |  |
| 10 | Field10 | uint | 32 |  |
| 11 | Field11 | uint | 32 |  |
| 12 | Field12 | uint | 32 |  |
| 13 | Entries | array | var | count = `Field12` |
| 13.0 | &emsp;↳ Identity | [Identity](structs.md#s2c-identity) | 78 |  |

<a id="0x08a4"></a>
## 0x08a4 Unknown_0x08a4

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x08a3 ServerLootWinner … 0x08a5 ServerLootGrant
- Same client (de)serializer as: ServerAbilityPoints, ServerAccountEntitlement, ServerAccountItemCooldownSet, ServerAccountOperationResult, ServerCinematicActorRemove, ServerCinematicFlags and 18 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x08a4)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x08a8"></a>
## 0x08a8 Unknown_0x08a8

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x08a6 ServerLootNotification … 0x08b2 ServerPathScientistAddCreatureInfoToCreature
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x08a8)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 18 |  |
| 2 | Field2 | uint | 17 |  |
| 3 | Field3 | uint | 1 |  |
| 4 | Field4 | uint | 1 |  |

<a id="0x08ac"></a>
## 0x08ac Unknown_0x08ac

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x08a6 ServerLootNotification … 0x08b2 ServerPathScientistAddCreatureInfoToCreature
- Same client (de)serializer as: ServerCinematic022B, ServerCinematicPlayerControl, ServerDialogStart, ServerEntityDestroy, ServerPublicEventBombDropped, ServerPublicEventTriggerUiUpdates and 2 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `UnitMiniMapMarkerChanged`, `PlayerTitleChange`, `UnitTitleChanged`
- Family page: [Unidentified](families/unidentified.md#0x08ac)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 1 |  |

<a id="0x08cc"></a>
## 0x08cc Unknown_0x08cc

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x08c7 ServerVehiclePassengerRemove … 0x08cf ServerUnitSetChair
- Same client (de)serializer as: ServerFriendshipAccountDisplayNameUpdate, ServerFriendshipAccountPublicNote
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `owner`, `UnitNameChanged`
- Family page: [Unidentified](families/unidentified.md#0x08cc)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |

<a id="0x08d3"></a>
## 0x08d3 Unknown_0x08d3

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x08cf ServerUnitSetChair … 0x08d7 ServerReputationOverrideAdd
- Same client (de)serializer as: ServerEntityFaction, ServerPathScientistAddCreatureInfoToCreature, ServerPathScientistAddFieldStudyToCreature, ServerReputationOverrideRemove, ServerTitleSet
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x08d3)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 14 |  |

<a id="0x08f4"></a>
## 0x08f4 Unknown_0x08f4

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x08d7 ServerReputationOverrideAdd … 0x0905 ServerEntityVisualUpdate
- Same client (de)serializer as: ServerEntityCCStateSet, ServerEntityStatUpdateInteger
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `UnitDestroyed`, `UnitCreated`, `TargetUnitChanged`
- Family page: [Unidentified](families/unidentified.md#0x08f4)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 5 |  |
| 2 | Field2 | uint | 32 |  |

<a id="0x08f5"></a>
## 0x08f5 Unknown_0x08f5

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x08d7 ServerReputationOverrideAdd … 0x0905 ServerEntityVisualUpdate
- Same client (de)serializer as: ServerCinematic022B, ServerCinematicPlayerControl, ServerDialogStart, ServerEntityDestroy, ServerPublicEventBombDropped, ServerPublicEventTriggerUiUpdates and 2 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x08f5)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 1 |  |

<a id="0x08f6"></a>
## 0x08f6 Unknown_0x08f6

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x08d7 ServerReputationOverrideAdd … 0x0905 ServerEntityVisualUpdate
- Same client (de)serializer as: ServerAbilityPoints, ServerAccountEntitlement, ServerAccountItemCooldownSet, ServerAccountOperationResult, ServerCinematicActorRemove, ServerCinematicFlags and 18 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x08f6)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x0902"></a>
## 0x0902 Unknown_0x0902

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x08d7 ServerReputationOverrideAdd … 0x0905 ServerEntityVisualUpdate
- Same client (de)serializer as: Server0635, Server081C, ServerAnnounceCommandOnCooldown, ServerAttributePoints, ServerAuthAccepted, ServerBuybackItemRemoved and 34 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0902)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |

<a id="0x0928"></a>
## 0x0928 Unknown_0x0928

**Direction:** server → client, client → server · **Confidence:** emulator-verified

- Neighbours: 0x091b ServerCooldownList … 0x092c ServerPremiumRewards
- Same client (de)serializer as: ClientPetSetStance, ServerPetStanceChanged
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0928)

**server → client**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 5 |  |

**client → server**

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 5 |  |

<a id="0x0932"></a>
## 0x0932 Unknown_0x0932

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0931 ServerEntityBoneUpdate … 0x0933 ServerItemVisualUpdate
- Same client (de)serializer as: ServerAbilityPoints, ServerAccountEntitlement, ServerAccountItemCooldownSet, ServerAccountOperationResult, ServerCinematicActorRemove, ServerCinematicFlags and 18 more
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x0932)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x0939"></a>
## 0x0939 Unknown_0x0939

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0938 ServerEntityStatUpdateInteger … 0x093a ServerEntityPropertiesUpdate
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `owner`, `UnitNameChanged`, `PlayerTitleChange`, `UnitTitleChanged`
- Family page: [Unidentified](families/unidentified.md#0x0939)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 14 |  |
| 2 | Field2 | uint | 18 |  |
| 3 | Field3 | wstring | 1+7/15+16·n |  |

<a id="0x093d"></a>
## 0x093d Unknown_0x093d

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x093c ServerEntityStandState … 0x0943 ClientItemUse
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x093d)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 5 |  |
| 2 | Field2 | float | 32 |  |
| 3 | Field3 | float | 32 |  |

<a id="0x093e"></a>
## 0x093e Unknown_0x093e

> **Bezgelor:** identified as **ServerUnitTagOwner** — UnitId 32, TagOwnerUnitId 32, GroupTagOwner 64. The client's handler (FUN_14045bcd0, skipped for the local player's unit) stores the unit's tag owner and group tag owner, the fields `Unit:IsTagged`/`Unit:IsTaggedByMe` read (also sent in ServerEntityCreate). See `BezgelorProtocol.Packets.World.ServerUnitTagOwner` (oracle-tested).

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x093c ServerEntityStandState … 0x0943 ClientItemUse
- Dispatched by the client's game-message handler: yes
- Family page: [Unidentified](families/unidentified.md#0x093e)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 64 |  |

<a id="0x093f"></a>
## 0x093f Unknown_0x093f

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x093c ServerEntityStandState … 0x0943 ClientItemUse
- Same client (de)serializer as: ServerAbilityPoints, ServerAccountEntitlement, ServerAccountItemCooldownSet, ServerAccountOperationResult, ServerCinematicActorRemove, ServerCinematicFlags and 18 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `RefreshHealthCeiling`
- Family page: [Unidentified](families/unidentified.md#0x093f)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x0940"></a>
## 0x0940 Unknown_0x0940

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x093c ServerEntityStandState … 0x0943 ClientItemUse
- Same client (de)serializer as: ServerAbilityPoints, ServerAccountEntitlement, ServerAccountItemCooldownSet, ServerAccountOperationResult, ServerCinematicActorRemove, ServerCinematicFlags and 18 more
- Dispatched by the client's game-message handler: yes
- Strings near the handler: `RefreshHealthFloor`
- Family page: [Unidentified](families/unidentified.md#0x0940)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |

<a id="0x0942"></a>
## 0x0942 Unknown_0x0942

**Direction:** client → server · **Confidence:** emulator-verified

- Neighbours: 0x093c ServerEntityStandState … 0x0943 ClientItemUse
- Family page: [Unidentified](families/unidentified.md#0x0942)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 2 |  |

<a id="0x097a"></a>
## 0x097a Unknown_0x097a

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0979 ServerPendingAccountItemsAdd … 0x097b ServerCreddRedeemResult
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x097a)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Entries | array | var | count = `Field0` |
| 1.0 | &emsp;↳ Field1_0 | uint | 64 |  |
| 1.1 | &emsp;↳ Field1_1 | uint | 14 |  |
| 1.2 | &emsp;↳ Field1_2 | uint | 7 |  |

<a id="0x0986"></a>
## 0x0986 Unknown_0x0986

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0985 ServerGenericUnlockResult … 0x0987 ServerStoreFinalise
- Same client (de)serializer as: ServerAccountItemRemove, ServerFriendshipAccountRemoved, ServerFriendshipInviteRemove, ServerFriendshipRemove, ServerICCommChannelLeft, ServerMailUnavailable and 1 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0986)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 64 |  |

<a id="0x0989"></a>
## 0x0989 Unknown_0x0989

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0988 ServerStoreCategories … 0x098b ServerStoreOffers
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0989)

*No payload: the message is just its opcode.*

<a id="0x098a"></a>
## 0x098a Unknown_0x098a

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x0988 ServerStoreCategories … 0x098b ServerStoreOffers
- Same client (de)serializer as: ServerDuelFailure, ServerForceKick, ServerMatchingMatchLeft
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x098a)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 5 |  |

<a id="0x098c"></a>
## 0x098c Unknown_0x098c

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Same client (de)serializer as: ServerLogout
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x098c)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |
| 1 | Field1 | uint | 5 |  |

<a id="0x098d"></a>
## 0x098d Unknown_0x098d

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Same client (de)serializer as: ServerLogout
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x098d)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |
| 1 | Field1 | uint | 5 |  |

<a id="0x098e"></a>
## 0x098e Unknown_0x098e

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x098e)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Entries | array | var | count = `Field0` |
| 1.0 | &emsp;↳ Struct_1400a14c0 | [Struct_1400a14c0](structs.md#s2c-struct-1400a14c0) | var |  |

<a id="0x098f"></a>
## 0x098f Unknown_0x098f

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x098f)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | wstring | 1+7/15+16·n |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | float | 32 |  |
| 4 | Field4 | uint | 32 |  |

<a id="0x0990"></a>
## 0x0990 Unknown_0x0990

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Same client (de)serializer as: ServerLogout
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0990)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |
| 1 | Field1 | uint | 5 |  |

<a id="0x0991"></a>
## 0x0991 Unknown_0x0991

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x0991)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 1 |  |
| 1 | Field1 | uint | 5 |  |
| 2 | Field2 | wstring | 1+7/15+16·n |  |
| 3 | Field3 | wstring | 1+7/15+16·n |  |
| 4 | Field4 | wstring | 1+7/15+16·n |  |
| 5 | Field5 | wstring | 1+7/15+16·n |  |
| 6 | Field6 | wstring | 1+7/15+16·n |  |
| 7 | Field7 | wstring | 1+7/15+16·n |  |
| 8 | Field8 | wstring | 1+7/15+16·n |  |
| 9 | Field9 | wstring | 1+7/15+16·n |  |
| 10 | Field10 | float | 32 |  |
| 11 | Field11 | float | 32 |  |
| 12 | Field12 | float | 32 |  |
| 13 | Field13 | wstring | 1+7/15+16·n |  |

<a id="0x10000"></a>
## 0x10000 Unknown_0x10000

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10000)

*No payload: the message is just its opcode.*

<a id="0x10100"></a>
## 0x10100 Unknown_0x10100

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Same client (de)serializer as: ServerCinematicComplete, ServerCinematicWhiteOut, ServerDestinationArrowClear, ServerDuelCancelWarning, ServerDuelLeftArea, ServerGalacticArchiveRefresh and 24 more
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10100)

*No payload: the message is just its opcode.*

<a id="0x10101"></a>
## 0x10101 Unknown_0x10101

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10101)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | bytes | 128 | length = 16 bytes |
| 1 | Field1 | uint | 16 |  |

<a id="0x10102"></a>
## 0x10102 Unknown_0x10102

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10102)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 16 |  |
| 2 | Field2 | uint | 16 |  |
| 3 | Field3 | bytes | 384 | length = 48 bytes |
| 4 | Field4 | bytes | 264 | length = 33 bytes |
| 5 | Field5 | bytes | 128 | length = 16 bytes |
| 6 | Field6 | bytes | 104 | length = 13 bytes |
| 7 | Field7 | bytes | 72 | length = 9 bytes |

<a id="0x10103"></a>
## 0x10103 Unknown_0x10103

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10103)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 16 |  |
| 1 | Field1 | uint | 16 |  |
| 2 | Field2 | uint | 32 |  |
| 3 | Field3 | uint | 16 |  |
| 4 | Field4 | uint | 16 |  |
| 5 | Field5 | bytes | 256 | length = 32 bytes |
| 6 | Field6 | uint | 32 |  |
| 7 | Field7 | uint | 16 |  |

<a id="0x10201"></a>
## 0x10201 Unknown_0x10201

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10201)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 16 |  |
| 1 | Field1 | uint | 16 |  |
| 2 | Field2 | bytes | 256 | length = 32 bytes |
| 3 | Field3 | uint | 8 |  |

<a id="0x10202"></a>
## 0x10202 Unknown_0x10202

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10202)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | bytes | 384 | length = 48 bytes |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | bytes | 56 | length = 7 bytes |

<a id="0x10302"></a>
## 0x10302 Unknown_0x10302

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10302)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | bytes | 384 | length = 48 bytes |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | bytes | 384 | length = 48 bytes |
| 5 | Field5 | uint | 32 |  |
| 6 | Field6 | uint | 32 |  |
| 7 | Field7 | bytes | 128 | length = 16 bytes |
| 8 | Field8 | bytes | 384 | length = 48 bytes |

<a id="0x10303"></a>
## 0x10303 Unknown_0x10303

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10303)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | bytes | 392 | length = 49 bytes |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | uint | 16 |  |
| 3 | Field3 | uint | 16 |  |
| 4 | Field4 | uint | 32 |  |
| 5 | Field5 | bytes | 264 | length = 33 bytes |
| 6 | Field6 | bytes | 136 | length = 17 bytes |
| 7 | Field7 | uint | 16 |  |
| 8 | Field8 | bytes | 8·n | length = `Field7` bytes |

<a id="0x10402"></a>
## 0x10402 Unknown_0x10402

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10402)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 16 |  |
| 2 | Field2 | uint | 16 |  |
| 3 | Field3 | bytes | 384 | length = 48 bytes |
| 4 | Field4 | bytes | 56 | length = 7 bytes |
| 5 | Field5 | uint | 32 |  |

<a id="0x10403"></a>
## 0x10403 Unknown_0x10403

**Direction:** server → client · **Confidence:** emulator-verified

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x10403)

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | uint | 32 |  |
| 1 | Field1 | uint | 32 |  |
| 2 | Field2 | bytes | 392 | length = 49 bytes |
| 3 | Field3 | uint | 32 |  |
| 4 | Field4 | uint | 16 |  |
| 5 | Field5 | uint | 16 |  |
| 6 | Field6 | uint | 32 |  |
| 7 | Field7 | bytes | 264 | length = 33 bytes |
| 8 | Field8 | bytes | 136 | length = 17 bytes |
| 9 | Field9 | uint | 16 |  |
| 10 | Field10 | bytes | 8·n | length = `Field9` bytes |

<a id="0x30101"></a>
## 0x30101 Unknown_0x30101

**Direction:** server → client · **Confidence:** not parsed

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x30101)

> Not parsed: this id uses a (de)serializer that is not a bit-packed field list (registration flag 3; ids above 0xFFFF). The generator does not interpret it, and no layout is guessed.

<a id="0x30201"></a>
## 0x30201 Unknown_0x30201

**Direction:** server → client · **Confidence:** not parsed

- Neighbours: 0x098b ServerStoreOffers
- Dispatched by the client's game-message handler: no (registered but not handled in the main dispatcher)
- Family page: [Unidentified](families/unidentified.md#0x30201)

> Not parsed: this id uses a (de)serializer that is not a bit-packed field list (registration flag 3; ids above 0xFFFF). The generator does not interpret it, and no layout is guessed.

