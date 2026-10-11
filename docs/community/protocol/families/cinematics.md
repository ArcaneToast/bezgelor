# Cinematics

[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · [Layout notes](../layout-notes.md)

40 messages. Field tables list fields in wire order; see the [README](../README.md#reading-the-tables) for notation.

| ID | Name | Dir | Items | Confidence |
|---|---|---|---|---|
| 0x0210 | [ServerCinematicComplete](#0x0210) | S→C | 0 | emulator-verified |
| 0x0211 | [ServerCinematicPlatformAdd](#0x0211) | S→C | 4 | emulator-verified |
| 0x0212 | [ServerCinematicTransitionPosition](#0x0212) | S→C | 4 | emulator-verified |
| 0x0213 | [ServerCinematicCameraAttach](#0x0213) | S→C | 5 | emulator-verified |
| 0x0214 | [ServerCinematicCameraPosVel](#0x0214) | S→C | 8 | emulator-verified |
| 0x0215 | [ServerCinematicCameraSpline](#0x0215) | S→C | 6 | emulator-verified |
| 0x0216 | [ServerCinematicCameraTransition](#0x0216) | S→C | 5 | emulator-verified |
| 0x0217 | [ServerCinematicCameraSubject](#0x0217) | S→C | 3 | emulator-verified |
| 0x0218 | [ServerCinematicCamera](#0x0218) | S→C | 6 | emulator-verified |
| 0x0219 | [ServerCinematicPlayerControl](#0x0219) | S→C | 2 | emulator-verified |
| 0x021a | [ServerCinematicFullScreenEffectAdd](#0x021a) | S→C | 2 | emulator-verified |
| 0x021b | [ServerCinematicMissileActorAdd](#0x021b) | S→C | 5 | emulator-verified |
| 0x021c | [ServerCinematicVisualEffectAdd](#0x021c) | S→C | 8 | emulator-verified |
| 0x021d | [ServerCinematicActorRemove](#0x021d) | S→C | 2 | emulator-verified |
| 0x021e | [ServerCinematicPlatformDetachActor](#0x021e) | S→C | 2 | emulator-verified |
| 0x021f | [ServerCinematicAdvanceToEnding](#0x021f) | S→C | 1 | emulator-verified |
| 0x0220 | [ServerCinematicActorVisibility](#0x0220) | S→C | 4 | emulator-verified |
| 0x0221 | [ServerCinematicCameraRotation](#0x0221) | S→C | 3 | emulator-verified |
| 0x0222 | [ServerCinematicScaleTransition](#0x0222) | S→C | 4 | emulator-verified |
| 0x0223 | [ServerCinematicFullScreenEffectRemove](#0x0223) | S→C | 2 | emulator-verified |
| 0x0224 | [ServerCinematicMissileActorRemove](#0x0224) | S→C | 2 | emulator-verified |
| 0x0225 | [ServerCinematicVisualEffectEnd](#0x0225) | S→C | 2 | emulator-verified |
| 0x0226 | [ServerCinematicStartTime](#0x0226) | S→C | 1 | emulator-verified |
| 0x0227 | [ServerCinematicFlags](#0x0227) | S→C | 2 | emulator-verified |
| 0x0228 | [ServerCinematicActorAdd](#0x0228) | S→C | 11 | emulator-verified |
| 0x0229 | [ServerCinematicStoryPanelDialogHide](#0x0229) | S→C | 1 | emulator-verified |
| 0x022a | [ServerCinematicText](#0x022a) | S→C | 3 | emulator-verified |
| 0x022b | [ServerCinematic022B](#0x022b) | S→C | 2 | emulator-verified |
| 0x022c | [ServerCinematicEnd](#0x022c) | S→C | 3 | emulator-verified |
| 0x022d | [ServerCinematicWhiteOut](#0x022d) | S→C | 0 | emulator-verified |
| 0x022e | [ServerCinematicStart](#0x022e) | S→C | 3 | emulator-verified |
| 0x022f | [ServerCinematicActorSpline](#0x022f) | S→C | 7 | emulator-verified |
| 0x0230 | [ServerCinematicActorAngle](#0x0230) | S→C | 3 | emulator-verified |
| 0x0231 | [ServerCinematicActorMode](#0x0231) | S→C | 3 | emulator-verified |
| 0x0232 | [ServerCinematicNotify](#0x0232) | S→C | 4 | emulator-verified |
| 0x071d | [ClientCinematicCameraSubjectPosVel](#0x071d) | C→S | 6 | emulator-verified |
| 0x071e | [ClientCinematicCameraSubjectSpline](#0x071e) | C→S | 3 | emulator-verified |
| 0x071f | [ClientCinematicCameraSubjectUnit](#0x071f) | C→S | 1 | emulator-verified |
| 0x0720 | [ClientCinematicState](#0x0720) | C→S | 2 | emulator-verified |
| 0x0721 | [ClientCinematicWhiteOutFinished](#0x0721) | C→S | 0 | emulator-verified |

<a id="0x0210"></a>
### 0x0210 ServerCinematicComplete

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x0211"></a>
### 0x0211 ServerCinematicPlatformAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | ActorUnitId | uint | 32 |  |
| 2 | PlatformUnitId | uint | 32 |  |
| 3 | AttachmentId | uint | 32 |  |

Fixed size: 128 bits (16 bytes after padding).

<a id="0x0212"></a>
### 0x0212 ServerCinematicTransitionPosition

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | VectorX | float | 32 |  |
| 2 | VectorY | float | 32 |  |
| 3 | VectorZ | float | 32 |  |

Fixed size: 128 bits (16 bytes after padding).

<a id="0x0213"></a>
### 0x0213 ServerCinematicCameraAttach

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | AttachType | uint | 32 |  |
| 1 | AttachId | uint | 32 |  |
| 2 | Delay | uint | 32 |  |
| 3 | ParentUnitId | uint | 32 |  |
| 4 | UseRotation | uint | 1 |  |

Fixed size: 129 bits (17 bytes after padding).

<a id="0x0214"></a>
### 0x0214 ServerCinematicCameraPosVel

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | VectorX | float | 32 |  |
| 2 | VectorY | float | 32 |  |
| 3 | VectorZ | float | 32 |  |
| 4 | VelocityX | float | 32 |  |
| 5 | VelocityY | float | 32 |  |
| 6 | VelocityZ | float | 32 |  |
| 7 | Target | uint | 1 |  |

Fixed size: 225 bits (29 bytes after padding).

<a id="0x0215"></a>
### 0x0215 ServerCinematicCameraSpline

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | SplineId | uint | 32 |  |
| 2 | SplineMode | uint | 32 |  |
| 3 | Speed | float | 32 |  |
| 4 | Target | uint | 1 |  |
| 5 | UseRotation | uint | 1 |  |

Fixed size: 130 bits (17 bytes after padding).

<a id="0x0216"></a>
### 0x0216 ServerCinematicCameraTransition

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | Type | uint | 32 |  |
| 2 | DurationStart | uint | 16 |  |
| 3 | DurationMid | uint | 16 |  |
| 4 | DurationEnd | uint | 16 |  |

Fixed size: 112 bits (14 bytes after padding).

<a id="0x0217"></a>
### 0x0217 ServerCinematicCameraSubject

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |
| 2 | Target | uint | 1 |  |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x0218"></a>
### 0x0218 ServerCinematicCamera

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | Flags | uint | 32 |  |
| 2 | EndTransition | uint | 32 |  |
| 3 | TranDurationStart | uint | 16 |  |
| 4 | TranDurationMid | uint | 16 |  |
| 5 | TranDurationEnd | uint | 16 |  |

Fixed size: 144 bits (18 bytes after padding).

<a id="0x0219"></a>
### 0x0219 ServerCinematicPlayerControl

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | Allow | uint | 1 |  |

Fixed size: 33 bits (5 bytes after padding).

<a id="0x021a"></a>
### 0x021a ServerCinematicFullScreenEffectAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | FullScreenEffectId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x021b"></a>
### 0x021b ServerCinematicMissileActorAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | MissileActorUnitId | uint | 32 |  |
| 2 | FromUnitId | uint | 32 |  |
| 3 | ToUnitId | uint | 32 |  |
| 4 | Spell4ClientMissileId | uint | 32 |  |

Fixed size: 160 bits (20 bytes after padding).

<a id="0x021c"></a>
### 0x021c ServerCinematicVisualEffectAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | VisualEffectUniqueId | uint | 32 |  |
| 2 | VisualEffectId | uint | 17 |  |
| 3 | UnitId | uint | 32 |  |
| 4 | VectorX | float | 32 |  |
| 5 | VectorY | float | 32 |  |
| 6 | VectorZ | float | 32 |  |
| 7 | RemoveOnCameraEnd | uint | 1 |  |

Fixed size: 210 bits (27 bytes after padding).

<a id="0x021d"></a>
### 0x021d ServerCinematicActorRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x021e"></a>
### 0x021e ServerCinematicPlatformDetachActor

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x021f"></a>
### 0x021f ServerCinematicAdvanceToEnding

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Unused | uint | 8 |  |

Fixed size: 8 bits (1 bytes after padding).

<a id="0x0220"></a>
### 0x0220 ServerCinematicActorVisibility

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |
| 2 | Hide | uint | 1 |  |
| 3 | AffectOnlyPlayers | uint | 1 |  |

Fixed size: 66 bits (9 bytes after padding).

<a id="0x0221"></a>
### 0x0221 ServerCinematicCameraRotation

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | Yaw | float | 32 |  |
| 2 | Pitch | float | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x0222"></a>
### 0x0222 ServerCinematicScaleTransition

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Type | uint | 32 |  |
| 1 | DurationStart | uint | 16 |  |
| 2 | DurationMid | uint | 16 |  |
| 3 | DurationEnd | uint | 16 |  |

Fixed size: 80 bits (10 bytes after padding).

<a id="0x0223"></a>
### 0x0223 ServerCinematicFullScreenEffectRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | FullScreenEffectId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0224"></a>
### 0x0224 ServerCinematicMissileActorRemove

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | MissileActorUnitId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0225"></a>
### 0x0225 ServerCinematicVisualEffectEnd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | VisualEffectUniqueId | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0226"></a>
### 0x0226 ServerCinematicStartTime

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SequenceOffset | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0227"></a>
### 0x0227 ServerCinematicFlags

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | Flags | uint | 32 |  |

Fixed size: 64 bits (8 bytes after padding).

<a id="0x0228"></a>
### 0x0228 ServerCinematicActorAdd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | CreateFlags | uint | 16 |  |
| 2 | TextureLevelOfDetailBias | uint | 16 |  |
| 3 | UnitId | uint | 32 |  |
| 4 | Creature2Id | uint | 32 |  |
| 5 | MovementMode | uint | 32 |  |
| 6 | VectorX | float | 32 |  |
| 7 | VectorY | float | 32 |  |
| 8 | VectorZ | float | 32 |  |
| 9 | ActivePropId | uint | 64 |  |
| 10 | WorldSocketId | uint | 32 |  |

Fixed size: 352 bits (44 bytes after padding).

<a id="0x0229"></a>
### 0x0229 ServerCinematicStoryPanelDialogHide

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x022a"></a>
### 0x022a ServerCinematicText

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | LocalizedTextId | uint | 21 |  |
| 2 | Unused | uint | 1 |  |

Fixed size: 54 bits (7 bytes after padding).

<a id="0x022b"></a>
### 0x022b ServerCinematic022B

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | Unknown1 | uint | 1 |  |

Fixed size: 33 bits (5 bytes after padding).

<a id="0x022c"></a>
### 0x022c ServerCinematicEnd

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SetGameCamera | uint | 1 |  |
| 1 | Yaw | float | 32 |  |
| 2 | Pitch | float | 32 |  |

Fixed size: 65 bits (9 bytes after padding).

<a id="0x022d"></a>
### 0x022d ServerCinematicWhiteOut

**Direction:** server → client · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

<a id="0x022e"></a>
### 0x022e ServerCinematicStart

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | Show | uint | 1 |  |
| 2 | Animate | uint | 1 |  |

Fixed size: 34 bits (5 bytes after padding).

<a id="0x022f"></a>
### 0x022f ServerCinematicActorSpline

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |
| 2 | SplineId | uint | 32 |  |
| 3 | SplineSpeed | float | 32 |  |
| 4 | SplineMode | uint | 32 |  |
| 5 | UseRotation | uint | 1 |  |
| 6 | Strafe | uint | 1 |  |

Fixed size: 162 bits (21 bytes after padding).

<a id="0x0230"></a>
### 0x0230 ServerCinematicActorAngle

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |
| 2 | Angle | float | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x0231"></a>
### 0x0231 ServerCinematicActorMode

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Delay | uint | 32 |  |
| 1 | UnitId | uint | 32 |  |
| 2 | Mode | uint | 32 | **NF model: 64 bits** (implicit default) |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x0232"></a>
### 0x0232 ServerCinematicNotify

**Direction:** server → client · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Flags | uint | 16 |  |
| 1 | CancelMode | uint | 16 |  |
| 2 | Delay | uint | 32 |  |
| 3 | CinematicId | uint | 14 |  |

Fixed size: 78 bits (10 bytes after padding).

<a id="0x071d"></a>
### 0x071d ClientCinematicCameraSubjectPosVel

**Direction:** client → server · **Confidence:** emulator-verified

> NexusForever's `ClientCinematicCameraSubjectPosVel` could only be partly read by the generator; names are taken where fields line up exactly.

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | Field0 | float | 32 |  |
| 1 | Field1 | float | 32 |  |
| 2 | Field2 | float | 32 |  |
| 3 | VelocityX | float | 32 |  |
| 4 | VelocityY | float | 32 |  |
| 5 | VelocityZ | float | 32 |  |

Fixed size: 192 bits (24 bytes after padding).

<a id="0x071e"></a>
### 0x071e ClientCinematicCameraSubjectSpline

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | SplineId | uint | 32 |  |
| 1 | SplineMode | uint | 32 |  |
| 2 | Speed | float | 32 |  |

Fixed size: 96 bits (12 bytes after padding).

<a id="0x071f"></a>
### 0x071f ClientCinematicCameraSubjectUnit

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | UnitId | uint | 32 |  |

Fixed size: 32 bits (4 bytes after padding).

<a id="0x0720"></a>
### 0x0720 ClientCinematicState

**Direction:** client → server · **Confidence:** emulator-verified

| # | Name | Type | Bits | Notes |
|---|---|---|---|---|
| 0 | State | uint | 8 |  |
| 1 | NotifyOfCancelledCameraAction | bool | 1 | client writes (value != 0) |

Fixed size: 9 bits (2 bytes after padding).

<a id="0x0721"></a>
### 0x0721 ClientCinematicWhiteOutFinished

**Direction:** client → server · **Confidence:** emulator-verified

*No payload: the message is just its opcode.*

Fixed size: 0 bits (0 bytes after padding).

