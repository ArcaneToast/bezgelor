# AbilityAMPs

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

AMP (Eldan Augmentation) page inside the ability builder: pick AMPs by category, see power budget, and reset single AMPs or categories for credits.

*Files:* `AbilityAMPs.lua`, `AbilityAMPs.xml`, `toc.xml` · 799 lines of Lua

## Server-driven state it needs

- AbilityBook.GetEldanAugmentationData(GetCurrentSpec()) (eEldanAvailability, bIsCached, dependencies), GetTotalPower, GetAvailablePower, GetAvailableLockedInPower, GetEldanAugmentationRespecCost(type, id), credits
- Events: CharacterEldanAugmentationsUpdated, CharacterUnlockedInlaidEldanAugmentation, LevelUpUnlock_AMPPoint, PlayerLevelChange

## Notable logic

- Selecting an AMP calls AbilityBook.UpdateEldanAugmentationSpec(id) and caches it locally. Errors report 'at max power' or 'not enough power'.
- Reset calls AbilityBook.RespecEldanAugmentations(CodeEnumAMPRespecType.Single|Section, id), or no args for full. The confirm is enabled only if credits >= respec cost. It sends ClientRespecAmps (traced); the reply ServerAmpRespecResult fires CharacterEldanAugmentationsReset per trace.
- Fires AbilityAMPs_ToggleDirtyBit so the builder warns on close when cached AMPs exist.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CharacterEldanAugmentationsUpdated](../events/C.md#ev-charactereldanaugmentationsupdated) | traced (direct) | ServerAmpPowerUpdate, ServerAmpList, Msg_0x6DF |
| [CharacterUnlockedInlaidEldanAugmentation](../events/C.md#ev-characterunlockedinlaideldanaugmentation) | traced (direct) | Msg_0x19C |
| [GenericEvent_CloseEldanAugmentation](../events/G.md#ev-genericevent-closeeldanaugmentation) | addon (Lua generic event) |  |
| [GenericEvent_OpenEldanAugmentation](../events/G.md#ev-genericevent-openeldanaugmentation) | addon (Lua generic event) |  |
| [LevelUpUnlock_AMPPoint](../events/L.md#ev-levelupunlock-amppoint) | unknown |  |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PlayerResurrected](../events/P.md#ev-playerresurrected) | addon (Lua generic event) |  |
| [ShowResurrectDialog](../events/S.md#ev-showresurrectdialog) | traced (indirect) | ServerResurrectionShow |

## Events it fires (Event_FireGenericEvent)

[AbilityAMPs_ToggleDirtyBit](../events/A.md#ev-abilityamps-toggledirtybit), [CharacterUnlockedInlaidEldanAugmentation](../events/C.md#ev-characterunlockedinlaideldanaugmentation)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AbilityBook](../libraries/AbilityBook.md) | [ClearCachedEldanAugmentationSpec](../libraries/AbilityBook.md#fn-clearcachedeldanaugmentationspec) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetAvailableLockedInPower](../libraries/AbilityBook.md#fn-getavailablelockedinpower) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetAvailablePower](../libraries/AbilityBook.md#fn-getavailablepower) | 2 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetCurrentSpec](../libraries/AbilityBook.md#fn-getcurrentspec) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetEldanAugmentationData](../libraries/AbilityBook.md#fn-geteldanaugmentationdata) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetEldanAugmentationRespecCost](../libraries/AbilityBook.md#fn-geteldanaugmentationrespeccost) | 5 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetTotalPower](../libraries/AbilityBook.md#fn-gettotalpower) | 2 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [RespecEldanAugmentations](../libraries/AbilityBook.md#fn-respeceldanaugmentations) | 4 | ClientRespecAmps |
| [AbilityBook](../libraries/AbilityBook.md) | [UpdateEldanAugmentationSpec](../libraries/AbilityBook.md#fn-updateeldanaugmentationspec) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 33 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 9 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 4 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 3 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 9 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 1 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [Unit](../libraries/Unit.md) | [IsDead](../libraries/Unit.md#m-isdead) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 1 |  |
| [Window](../libraries/Window.md) | [AddPixie](../libraries/Window.md#m-addpixie) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 5 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 6 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 69 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 7 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 2 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetPos](../libraries/Window.md#m-getpos) | 2 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 10 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [LoadTooltipForm](../libraries/Window.md#m-loadtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 9 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 5 |  |
| [Window](../libraries/Window.md) | [SetFont](../libraries/Window.md#m-setfont) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 13 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 3 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 17 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (22), `WindowClosed` (3), `MouseButtonUp` (2), `GenerateTooltip` (1)
