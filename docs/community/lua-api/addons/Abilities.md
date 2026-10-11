# Abilities

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Ability builder (LAS): pick 8 abilities plus gadget and path slot, set ability tiers, switch specs, and host the AMP page.

*Files:* `AbilitiesBuilder.lua`, `AbilitiesBuilder.xml`, `toc.xml` · 1078 lines of Lua

## Server-driven state it needs

- AbilityBook ability info and tiers, GameLib.GetAbilityPoints/GetTotalAbilityPoints, ActionSetLib.GetCurrentActionSet, AbilityBook.GetNumUnlockedSpecs, AMP power
- Events: AbilityBookChange, SpecChanged, ActionSetError, CharacterEldanAugmentationsUpdated, LevelUpUnlock_* (LAS slots, tier points, AMPs)

## Notable logic

- Tier changes are cached (AbilityBook.UpdateSpellTier). Save sends ActionSetLib.RequestActionSetChanges(arSpellIds) with 12 slots (index 9 gadget, index 10 path ability); the message is inferred as NF ClientRequestActionSetChanges, which also carries AMPs.
- RequestActionSetChanges returns synchronously; InCombat or RestrictedInPVP and other non-Ok results show errors without closing.
- AbilityBook.CommitEldanAugmentationSpec() is commented out, so AMP changes ride on the action-set save (inferred). Closing without saving calls ClearCachedLASUpdates and ClearCachedEldanAugmentationSpec.
- Opened by NPC interaction 0x2a Trainer (ToggleAbilitiesWindow, per trace).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AbilityAMPs_ToggleDirtyBit](../events/A.md#ev-abilityamps-toggledirtybit) | addon (Lua generic event) |  |
| [AbilityBookChange](../events/A.md#ev-abilitybookchange) | traced (direct) | ServerActionSetClearCache, ServerAbilityPoints, ServerSpellUpdate |
| [ActionSetError](../events/A.md#ev-actionseterror) | traced (direct) | ServerActionSet |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [CharacterEldanAugmentationsUpdated](../events/C.md#ev-charactereldanaugmentationsupdated) | traced (direct) | ServerAmpPowerUpdate, ServerAmpList, Msg_0x6DF |
| [CharacterUnlockedInlaidEldanAugmentation](../events/C.md#ev-characterunlockedinlaideldanaugmentation) | traced (direct) | Msg_0x19C |
| [DragDropSysEnd](../events/D.md#ev-dragdropsysend) | unknown |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [KeyBindingKeyChanged](../events/K.md#ev-keybindingkeychanged) | client-internal |  |
| [LevelUpUnlock_AMPPoint](../events/L.md#ev-levelupunlock-amppoint) | unknown |  |
| [LevelUpUnlock_AMPSystem](../events/L.md#ev-levelupunlock-ampsystem) | unknown |  |
| [LevelUpUnlock_AbilityTier2](../events/L.md#ev-levelupunlock-abilitytier2) | unknown |  |
| [LevelUpUnlock_AbilityTier3](../events/L.md#ev-levelupunlock-abilitytier3) | unknown |  |
| [LevelUpUnlock_AbilityTier4](../events/L.md#ev-levelupunlock-abilitytier4) | unknown |  |
| [LevelUpUnlock_AbilityTier5](../events/L.md#ev-levelupunlock-abilitytier5) | unknown |  |
| [LevelUpUnlock_AbilityTier6](../events/L.md#ev-levelupunlock-abilitytier6) | unknown |  |
| [LevelUpUnlock_AbilityTier7](../events/L.md#ev-levelupunlock-abilitytier7) | unknown |  |
| [LevelUpUnlock_AbilityTier8](../events/L.md#ev-levelupunlock-abilitytier8) | unknown |  |
| [LevelUpUnlock_Class_Ability](../events/L.md#ev-levelupunlock-class-ability) | unknown |  |
| [LevelUpUnlock_LASSlot2](../events/L.md#ev-levelupunlock-lasslot2) | unknown |  |
| [LevelUpUnlock_LASSlot3](../events/L.md#ev-levelupunlock-lasslot3) | unknown |  |
| [LevelUpUnlock_LASSlot4](../events/L.md#ev-levelupunlock-lasslot4) | unknown |  |
| [LevelUpUnlock_LASSlot5](../events/L.md#ev-levelupunlock-lasslot5) | unknown |  |
| [LevelUpUnlock_LASSlot6](../events/L.md#ev-levelupunlock-lasslot6) | unknown |  |
| [LevelUpUnlock_LASSlot7](../events/L.md#ev-levelupunlock-lasslot7) | unknown |  |
| [LevelUpUnlock_LASSlot8](../events/L.md#ev-levelupunlock-lasslot8) | unknown |  |
| [LevelUpUnlock_NewTierPoint](../events/L.md#ev-levelupunlock-newtierpoint) | unknown |  |
| [LevelUpUnlock_TierPointSystem](../events/L.md#ev-levelupunlock-tierpointsystem) | unknown |  |
| [PathAbilityUpdated](../events/P.md#ev-pathabilityupdated) | addon (Lua generic event) |  |
| [PlayerChanged](../events/P.md#ev-playerchanged) | traced (direct) | ServerPlayerChanged |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [PlayerEnteredWorld](../events/P.md#ev-playerenteredworld) | traced (direct) | ServerPlayerEnteredWorld |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [SpecChanged](../events/S.md#ev-specchanged) | traced (direct) | ServerSpecChanged |
| [ToggleAbilitiesWindow](../events/T.md#ev-toggleabilitieswindow) | client (NPC interaction) | NPC interaction: Trainer open |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[AbilityWindowHasBeenToggled](../events/A.md#ev-abilitywindowhasbeentoggled), [GenericEvent_CloseEldanAugmentation](../events/G.md#ev-genericevent-closeeldanaugmentation), [GenericEvent_OpenEldanAugmentation](../events/G.md#ev-genericevent-openeldanaugmentation), [GenericEvent_ResetCachedAMPs](../events/G.md#ev-genericevent-resetcachedamps), [InterfaceMenuList_AlertAddOn](../events/I.md#ev-interfacemenulist-alertaddon), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [ToggleBlockBarsVisibility](../events/T.md#ev-toggleblockbarsvisibility), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AbilityBook](../libraries/AbilityBook.md) | [CheckSpellActivateRequirements](../libraries/AbilityBook.md#fn-checkspellactivaterequirements) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [ClearCachedEldanAugmentationSpec](../libraries/AbilityBook.md#fn-clearcachedeldanaugmentationspec) | 2 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [ClearCachedLASUpdates](../libraries/AbilityBook.md#fn-clearcachedlasupdates) | 2 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetAbilitiesList](../libraries/AbilityBook.md#fn-getabilitieslist) | 3 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetAbilityInfo](../libraries/AbilityBook.md#fn-getabilityinfo) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetAvailablePower](../libraries/AbilityBook.md#fn-getavailablepower) | 2 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetCurrentSpec](../libraries/AbilityBook.md#fn-getcurrentspec) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetNumUnlockedSpecs](../libraries/AbilityBook.md#fn-getnumunlockedspecs) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetTotalPower](../libraries/AbilityBook.md#fn-gettotalpower) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [NextSpec](../libraries/AbilityBook.md#fn-nextspec) | 1 | ClientSetSpec |
| [AbilityBook](../libraries/AbilityBook.md) | [PrevSpec](../libraries/AbilityBook.md#fn-prevspec) | 1 | ClientSetSpec |
| [AbilityBook](../libraries/AbilityBook.md) | [UpdateSpellTier](../libraries/AbilityBook.md#fn-updatespelltier) | 4 |  |
| [AbilityItemWindow](../libraries/AbilityItemWindow.md) | [GetAbilityId](../libraries/AbilityItemWindow.md#m-getabilityid) | 12 |  |
| [AbilityItemWindow](../libraries/AbilityItemWindow.md) | [GetAbilityTierId](../libraries/AbilityItemWindow.md#m-getabilitytierid) | 3 |  |
| [AbilityItemWindow](../libraries/AbilityItemWindow.md) | [SetAbilityId](../libraries/AbilityItemWindow.md#m-setabilityid) | 13 |  |
| [ActionSetLib](../libraries/ActionSetLib.md) | [GetCurrentActionSet](../libraries/ActionSetLib.md#fn-getcurrentactionset) | 1 |  |
| [ActionSetLib](../libraries/ActionSetLib.md) | [IsSlotUnlocked](../libraries/ActionSetLib.md#fn-isslotunlocked) | 1 |  |
| [ActionSetLib](../libraries/ActionSetLib.md) | [RequestActionSetChanges](../libraries/ActionSetLib.md#fn-requestactionsetchanges) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 29 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 39 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 9 |  |
| [GameLib](../libraries/GameLib.md) | [GetAbilityPoints](../libraries/GameLib.md#fn-getabilitypoints) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBindings](../libraries/GameLib.md#fn-getkeybindings) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetLevelUpUnlock](../libraries/GameLib.md#fn-getlevelupunlock) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 7 |  |
| [GameLib](../libraries/GameLib.md) | [GetSpell](../libraries/GameLib.md#fn-getspell) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTotalAbilityPoints](../libraries/GameLib.md#fn-gettotalabilitypoints) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 13 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 6 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 7 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetLevel](../libraries/Unit.md#m-getlevel) | 3 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 3 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 119 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 13 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 9 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 1 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 4 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 7 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 14 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 11 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 13 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 5 |  |
| [Window](../libraries/Window.md) | [SetTooltipForm](../libraries/Window.md#m-settooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 21 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (14), `ButtonCheck` (9), `GenerateTooltip` (9), `MouseEnter` (5), `MouseExit` (5), `ButtonUncheck` (4), `MouseButtonDown` (2), `WindowClosed` (1), `DragDropTargetNotify` (1), `QueryDragDrop` (1), `DragDrop` (1)
