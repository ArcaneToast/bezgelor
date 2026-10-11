# ActionBarFrame

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Main HUD action bars: the 8-slot LAS bar, utility bars, mount/potion/recall flyouts, the innate ability button and the vehicle/shortcut bar dock.

*Files:* `ActionBarFrame.lua`, `ActionBarFrame.xml`, `toc.xml` · 705 lines of Lua

## Server-driven state it needs

- AbilityBookChange, StanceChanged, PlayerEquippedItemChanged, UpdateInventory, PlayerLevelChange
- ShowActionBarShortcut(eWhichBar, bIsVisible, nNumShortcuts) shows temporary bars; NexusForever's ServerShowActionBar is the counterpart
- Mount list from CollectiblesLib.GetMountList; slot unlocks from ActionSetLib.IsSlotUnlocked

## Notable logic

- Picking a mount or potion calls GameLib.SetShortcutMount / SetShortcutPotion, which persists the choice through the client
- Innate ability choice goes through GameLib.SetCurrentClassInnateAbilityIndex and GetClassInnateAbilitySpells
- ActionBarNonSpellShortcutAddFailed is surfaced as an error when the server rejects a non-spell shortcut

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AbilityBookChange](../events/A.md#ev-abilitybookchange) | traced (direct) | ServerActionSetClearCache, ServerAbilityPoints, ServerSpellUpdate |
| [ActionBarNonSpellShortcutAddFailed](../events/A.md#ev-actionbarnonspellshortcutaddfailed) | client-internal |  |
| [ApplicationWindowSizeChanged](../events/A.md#ev-applicationwindowsizechanged) | unknown |  |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [OptionsUpdated_HUDPreferences](../events/O.md#ev-optionsupdated-hudpreferences) | addon (Lua generic event) |  |
| [Options_UpdateActionBarTooltipLocation](../events/O.md#ev-options-updateactionbartooltiplocation) | addon (Lua generic event) |  |
| [PlayerChanged](../events/P.md#ev-playerchanged) | traced (direct) | ServerPlayerChanged |
| [PlayerEquippedItemChanged](../events/P.md#ev-playerequippeditemchanged) | traced (direct) | ServerItemSwap |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [ResolutionChanged](../events/R.md#ev-resolutionchanged) | client-internal |  |
| [ShowActionBarShortcut](../events/S.md#ev-showactionbarshortcut) | traced (direct) | Msg_0x16B, ServerShowActionBar, ServerChangeWorld |
| [ShowActionBarShortcutDocked](../events/S.md#ev-showactionbarshortcutdocked) | addon (Lua generic event) |  |
| [StanceChanged](../events/S.md#ev-stancechanged) | traced (direct) | ServerStanceChanged |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |

## Events it fires (Event_FireGenericEvent)

[ActionBarLoaded](../events/A.md#ev-actionbarloaded), [ActionBarReady](../events/A.md#ev-actionbarready), [GenericEvent_OpenCollectables](../events/G.md#ev-genericevent-opencollectables), [OptionsUpdated_HUDTriggerTutorial](../events/O.md#ev-optionsupdated-hudtriggertutorial), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [ActionSetLib](../libraries/ActionSetLib.md) | [IsSlotUnlocked](../libraries/ActionSetLib.md#fn-isslotunlocked) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 16 |  |
| [Apollo](../libraries/Apollo.md) | [SetConsoleVariable](../libraries/Apollo.md#fn-setconsolevariable) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 3 |  |
| [CollectiblesLib](../libraries/CollectiblesLib.md) | [GetMountList](../libraries/CollectiblesLib.md#fn-getmountlist) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetClassInnateAbilitySpells](../libraries/GameLib.md#fn-getclassinnateabilityspells) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 7 |  |
| [GameLib](../libraries/GameLib.md) | [IsCharacterLoaded](../libraries/GameLib.md#fn-ischaracterloaded) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [SetCurrentClassInnateAbilityIndex](../libraries/GameLib.md#fn-setcurrentclassinnateabilityindex) | 1 | ClientSetStance |
| [GameLib](../libraries/GameLib.md) | [SetShortcutMount](../libraries/GameLib.md#fn-setshortcutmount) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [SetShortcutPotion](../libraries/GameLib.md#fn-setshortcutpotion) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 7 |  |
| [Item](../libraries/Item.md) | [GetItemCategory](../libraries/Item.md#fn-getitemcategory) | 2 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 9 |  |
| [Item](../libraries/Item.md) | [GetSlot](../libraries/Item.md#fn-getslot) | 1 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 4 |  |
| [ScreenModelActor](../libraries/ScreenModelActor.md) | [IsWeaponEquipped](../libraries/ScreenModelActor.md#m-isweaponequipped) | 3 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 3 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 3 |  |
| [Unit](../libraries/Unit.md) | [GetEquippedItems](../libraries/Unit.md#m-getequippeditems) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetInventoryItems](../libraries/Unit.md#m-getinventoryitems) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetLevel](../libraries/Unit.md#m-getlevel) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 10 |  |
| [Unit](../libraries/Unit.md) | [IsInVehicle](../libraries/Unit.md#m-isinvehicle) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 5 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 5 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 6 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 45 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 3 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 6 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 4 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 3 |  |
| [Window](../libraries/Window.md) | [SetOpacity](../libraries/Window.md#m-setopacity) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 6 |  |
| [Window](../libraries/Window.md) | [SetTooltipType](../libraries/Window.md#m-settooltiptype) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 58 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 3 |  |

## Window events used in its forms

`GenerateTooltip` (13), `ButtonSignal` (4)
