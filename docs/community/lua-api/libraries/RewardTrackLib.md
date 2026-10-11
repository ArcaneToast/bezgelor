# RewardTrackLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 4 | 0 | 0 | 3 | 8 | 3 |

## Functions

[GetAllRewardTracks](#fn-getallrewardtracks) · [GetActiveRewardTracks](#fn-getactiverewardtracks) · [GetActiveRewardTrackByType](#fn-getactiverewardtrackbytype) · [ChooseRewardTrack](#fn-chooserewardtrack)

## Related global events

The client documents most events in a single global namespace. These are associated with RewardTrackLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [DailyLoginUpdate](../events/D.md#ev-dailyloginupdate) |  | traced (indirect) | ServerDailyLoginUpdate |
| [OpenDailyLogin](../events/O.md#ev-opendailylogin) | *(not in the client docs)* | addon (Lua generic event) |  |
| [RewardRotationsUpdated](../events/R.md#ev-rewardrotationsupdated) | *(not in the client docs)* | traced (direct) | ServerRewardRotations |
| [RewardTrackActive](../events/R.md#ev-rewardtrackactive) |  | traced (direct) | ServerRewardTrackUpdate |
| [RewardTrackUpdated](../events/R.md#ev-rewardtrackupdated) |  | traced (indirect) | ServerRewardTrackUpdate |
| [RewardTracksLoaded](../events/R.md#ev-rewardtracksloaded) |  | traced (direct) | ServerRewardTracksReload |

## Function reference

<a id="fn-getallrewardtracks"></a>
### GetAllRewardTracks

`RewardTrackLib.GetAllRewardTracks()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getactiverewardtracks"></a>
### GetActiveRewardTracks

`RewardTrackLib.GetActiveRewardTracks()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [Challenges](../addons/Challenges.md) (1).

<a id="fn-getactiverewardtrackbytype"></a>
### GetActiveRewardTrackByType

`RewardTrackLib.GetActiveRewardTrackByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 7 call sites in 2 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5), [Contracts](../addons/Contracts.md) (2).

<a id="fn-chooserewardtrack"></a>
### ChooseRewardTrack

`RewardTrackLib.ChooseRewardTrack()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Enumerations

- **RewardTrackLib.CodeEnumInputAction**: `Nothing`, `Options`, `CharacterPanel`, `Inventory`, `QuestLog`, `Communicator`, `Escape`, `Shift`, `Control`, `Select`, `MouseInteract`, `Interact`, `HostileInteract`, `TargetSelf`, `TargetParty1`, `TargetParty2`, `TargetParty3`, `TargetParty4`, `TargetNextEnemy`, `TargetPreviousEnemy`, `TargetNextFriend`, `TargetPreviousFriend`, `AssistTarget`, `MoveForward`, `MoveBackward`, `StrafeLeft`, `StrafeRight`, `TurnLeft`, `TurnRight`, `PitchUp`, `PitchDown`, `MouseTurn`, `SprintModifier`, `VacuumLoot`, `PathAction`, `Jump`, `Dismount`, `ToggleSit`, `ToggleWalk`, `ToggleAutoRun`, `CameraUp`, `CameraDown`, `CameraLeft`, `CameraRight`, `CameraIn`, `CameraOut`, `MouseLook`, `CastObjectiveAbility`, `LimitedActionSet1`, `LimitedActionSet2`, `LimitedActionSet3`, `LimitedActionSet4`, `LimitedActionSet5`, `LimitedActionSet6`, `LimitedActionSet7`, `LimitedActionSet8`, `CastGadgetAbility`, `CastPathAbility`, `ActionBar0_Unused1`, `ActionBar0_Unused2`, `ActionBar1_Slot1`, `ActionBar1_Slot2`, `ActionBar1_Slot3`, `ActionBar1_Slot4`, `ActionBar1_Slot5`, `ActionBar1_Slot6`, `ActionBar1_Slot7`, `ActionBar1_Slot8`, `ActionBar1_Slot9`, `ActionBar1_Slot10`, `ActionBar1_Slot11`, `ActionBar1_Slot12`, `ActionBar2_Slot1`, `ActionBar2_Slot2`, `ActionBar2_Slot3`, `ActionBar2_Slot4`, `ActionBar2_Slot5`, `ActionBar2_Slot6`, `ActionBar2_Slot7`, `ActionBar2_Slot8`, `ActionBar2_Slot9`, `ActionBar2_Slot10`, `ActionBar2_Slot11`, `ActionBar2_Slot12`, `ActionBar3_Slot1`, `ActionBar3_Slot2`, `ActionBar3_Slot3`, `ActionBar3_Slot4`, `ActionBar3_Slot5`, `ActionBar3_Slot6`, `ActionBar3_Slot7`, `ActionBar3_Slot8`, `ActionBar3_Slot9`, `ActionBar3_Slot10`, `ActionBar3_Slot11`, `ActionBar3_Slot12`, `Unused1`, `Unused2`, `Unused3`, `Unused4`, `Unused5`, `Unused6`, `SetStance1`, `SetStance2`, `SetStance3`, `Unused7`, `Unused20`, `Unused11`, `ToggleInterface`, `ToggleFramerate`, `Unused21`, `Unused23`, `Unused22`, `WorldMap`, `LimitedActionSetBuilder`, `Unused8`, `Unused9`, `ExplicitMouseLook`, `ToggleWeapons`, `LeftMouseHold`, `RightMouseHold`, `CenterMouseHold`, `CastInnateAbility`, `MarkingMenuLeftClick`, `MarkingMenuLeftHold`, `MarkingMenuRightClick`, `MarkingMenuRightHold`, `HUDShowQuests`, `ToggleCameraAngle`, `ToggleScannerBot`, `Codex`, `PathAction2`, `FloatingActionBar_Slot1`, `FloatingActionBar_Slot2`, `FloatingActionBar_Slot3`, `FloatingActionBar_Slot4`, `FloatingActionBar_Slot5`, `FloatingActionBar_Slot6`, `ScaleRampedMotion`, `ScaleRampedRotation`, `BrakeRampedMotion`, `BrakeRampedRotation`, `MoveDown`, `GroupFinder`, `CastMiscSpell`, `SetTargetMark1`, `SetTargetMark2`, `SetTargetMark3`, `SetTargetMark4`, `SetTargetMark5`, `SetTargetMark6`, `SetTargetMark7`, `SetTargetMark8`, `DashForward`, `DashBackward`, `DashLeft`, `DashRight`, `Unused12`, `Unused13`, `ChatReply`, `ChatReWhisper`, `Unused14`, `Unused15`, `Unused16`, `Unused17`, `Unused18`, `Unused19`, `TargetNearestEnemy`, `TargetNearestFriend`, `Achievements`, `AuctionListings`, `Challenges`, `Unused10`, `FriendsList`, `Lore`, `Mail`, `Path`, `Social`, `Tradeskills`, `DirectionalDash`, `PrimaryPetActionBar_Slot1`, `PrimaryPetActionBar_Slot2`, `PrimaryPetActionBar_Slot3`, `PrimaryPetActionBar_Slot4`, `PrimaryPetActionBar_Slot5`, `PrimaryPetActionBar_Slot6`, `GhostModeMap`, `Mount`, `UsePotion`, `Guild`, `StunBreakoutUp`, `StunBreakoutDown`, `StunBreakoutLeft`, `StunBreakoutRight`, `ExplicitMouseLookHold`, `Store`, `AccountInventory`, `CreddExchange`, `Collectibles`, `Contracts`, `HoloWardrobe`, `LevelUpUnlocks`, `Who`, `NonCombatAbilities`, `Macros`, `Reputation`
- **RewardTrackLib.CodeEnumRewardTrackType**: `ContractPvP`, `ContractPvE`, `Loyalty`, `Challenge`
- **RewardTrackLib.RewardTrackType**: `Contract_Pvp`, `Contract_Pve`, `Loyalty`, `Challenge`
