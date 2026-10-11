# PathScientistContent

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Scientist scanbot customization (name, profile, flair) and the experimentation minigame.

*Files:* `PathScientistCustomize.lua`, `PathScientistCustomize.xml`, `PathScientistExperimentation.lua`, `PathScientistExperimentation.xml`, `toc.xml` · 758 lines of Lua

## Server-driven state it needs

- PlayerPathScientistScanBotDeployed/Despawned/Cooldown, ScanBotCooldownComplete
- InvokeScientistExperimentation(pmExperiment) and ScientistExperimentationResult(arResults)
- PetCustomizationUpdated, PetCustomizationFailed, PetFlairUnlocked

## Notable logic

- Scanbot profile and name are set with PlayerPathLib.ScientistSetScanBotProfile and SetScannerName (validated with GameLib.IsTextValid)

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_ToggleScanBotCustomize](../events/G.md#ev-genericevent-togglescanbotcustomize) | addon (Lua generic event) |  |
| [InvokeScientistExperimentation](../events/I.md#ev-invokescientistexperimentation) | client-internal |  |
| [PetCustomizationFailed](../events/P.md#ev-petcustomizationfailed) | traced (direct) | ServerPetCustomisationFailed |
| [PetCustomizationUpdated](../events/P.md#ev-petcustomizationupdated) | traced (direct) | ServerPetCustomisation |
| [PetFlairUnlocked](../events/P.md#ev-petflairunlocked) | client-internal |  |
| [PlayerPathScientistScanBotCooldown](../events/P.md#ev-playerpathscientistscanbotcooldown) | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathScientistScanBotDeployed](../events/P.md#ev-playerpathscientistscanbotdeployed) | traced (direct) | ServerPathScientistScanbotState |
| [PlayerPathScientistScanBotDespawned](../events/P.md#ev-playerpathscientistscanbotdespawned) | traced (direct) | ServerPathScientistScanbotState |
| [ScanBotCooldownComplete](../events/S.md#ev-scanbotcooldowncomplete) | unknown |  |
| [ScientistExperimentationResult](../events/S.md#ev-scientistexperimentationresult) | client-internal |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 8 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 4 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostume](../libraries/CostumeWindow.md#m-setcostume) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelExperimentation](../libraries/Global.md#fn-event-cancelexperimentation) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [PathMission](../libraries/PathMission.md) | [AttemptScientistExperimentation](../libraries/PathMission.md#m-attemptscientistexperimentation) | 1 | ClientPathMissionAttemptScientistExperimentation |
| [PathMission](../libraries/PathMission.md) | [GetScientistExperimentationCurrentPatterns](../libraries/PathMission.md#m-getscientistexperimentationcurrentpatterns) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetScientistExperimentationInfo](../libraries/PathMission.md#m-getscientistexperimentationinfo) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [RefreshScientistExperimentation](../libraries/PathMission.md#m-refreshscientistexperimentation) | 1 |  |
| [PetCustomization](../libraries/PetCustomization.md) | [ClearFlairInSlot](../libraries/PetCustomization.md#m-clearflairinslot) | 2 | ClientPetCustomisation |
| [PetCustomization](../libraries/PetCustomization.md) | [GetSlotsByFlairType](../libraries/PetCustomization.md#m-getslotsbyflairtype) | 2 |  |
| [PetCustomization](../libraries/PetCustomization.md) | [SetFlairInSlot](../libraries/PetCustomization.md#m-setflairinslot) | 1 | ClientPetCustomisation |
| [PetCustomizationLib](../libraries/PetCustomizationLib.md) | [GetUnlockedPetFlairByType](../libraries/PetCustomizationLib.md#fn-getunlockedpetflairbytype) | 2 |  |
| [PetFlair](../libraries/PetFlair.md) | [GetFlairType](../libraries/PetFlair.md#m-getflairtype) | 1 |  |
| [PetFlair](../libraries/PetFlair.md) | [GetIconPath](../libraries/PetFlair.md#m-geticonpath) | 3 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetScannerName](../libraries/PlayerPathLib.md#fn-getscannername) | 3 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ScientistAllGetScanBotProfiles](../libraries/PlayerPathLib.md#fn-scientistallgetscanbotprofiles) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ScientistGetScanBotProfile](../libraries/PlayerPathLib.md#fn-scientistgetscanbotprofile) | 5 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ScientistGetScanBotUnit](../libraries/PlayerPathLib.md#fn-scientistgetscanbotunit) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ScientistHasScanBot](../libraries/PlayerPathLib.md#fn-scientisthasscanbot) | 3 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ScientistSetScanBotProfile](../libraries/PlayerPathLib.md#fn-scientistsetscanbotprofile) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [ScientistToggleScanBot](../libraries/PlayerPathLib.md#fn-scientisttogglescanbot) | 4 | ClientPathScientistRequestScanbot, ClientPathScientistDismissScanbot |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [SetScannerName](../libraries/PlayerPathLib.md#fn-setscannername) | 1 | ClientPathScientistSetScannerName |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [ScientistScanBotProfile](../libraries/ScientistScanBotProfile.md) | [GetCustomization](../libraries/ScientistScanBotProfile.md#m-getcustomization) | 4 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 5 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 5 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 10 |  |
| [Window](../libraries/Window.md) | [EnsureChildVisible](../libraries/Window.md#m-ensurechildvisible) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 171 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 5 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 26 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 3 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 7 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 2 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 8 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 6 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 15 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 11 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 11 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 8 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 33 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 2 |  |

## Window events used in its forms

`ButtonSignal` (13), `ButtonCheck` (5), `ButtonHoldBegin` (2), `ButtonUp` (2), `ButtonUpCancel` (2), `WindowClosed` (2), `EditBoxChanged` (1), `EditBoxChanging` (1), `MouseEnter` (1), `MouseExit` (1), `ButtonUncheck` (1)
