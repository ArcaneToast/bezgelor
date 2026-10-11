# LoreWindow

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Lore window with per-zone datacubes, tales and journals and their completion counts; also hosts the Galactic Archive.

*Files:* `LoreWindow.lua`, `LoreWindow.xml`, `toc.xml` · 696 lines of Lua

## Server-driven state it needs

- DatacubeUpdated(id, bIsVolume), DatacubePlaybackEnded, GalacticArchiveArticleAdded
- DatacubeLib.GetZonesWithDatacubes/Tales/Journals, Get*ForZone and GetTotal*ForZone

## Notable logic

- /compactlore switches to the compact layout; it plays datacube voice-over with DatacubeLib.PlayDatacubeSound

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [DatacubePlaybackEnded](../events/D.md#ev-datacubeplaybackended) | unknown |  |
| [DatacubeUpdated](../events/D.md#ev-datacubeupdated) | traced (direct) | Msg_0x0DF, ServerDatacubeUpdateList, ServerDatacubeUpdate |
| [GalacticArchiveArticleAdded](../events/G.md#ev-galacticarchivearticleadded) | traced (indirect) | ServerGalacticArchiveUpdate |
| [GenericEvent_StopPlayingDatacube](../events/G.md#ev-genericevent-stopplayingdatacube) | addon (Lua generic event) |  |
| [HudAlert_ToggleLoreWindow](../events/H.md#ev-hudalert-togglelorewindow) | addon (Lua generic event) |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [InterfaceMenu_ToggleLoreWindow](../events/I.md#ev-interfacemenu-togglelorewindow) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_CloseGAReader](../events/G.md#ev-genericevent-closegareader), [GenericEvent_Collections_StopDatacube](../events/G.md#ev-genericevent-collections-stopdatacube), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [LoreWindowHasBeenClosed](../events/L.md#ev-lorewindowhasbeenclosed), [LoreWindowHasBeenToggled](../events/L.md#ev-lorewindowhasbeentoggled), [ToggleGalacticArchiveWindow](../events/T.md#ev-togglegalacticarchivewindow), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 107 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 4 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 3 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 9 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 2 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetDatacubesForVolume](../libraries/DatacubeLib.md#fn-getdatacubesforvolume) | 1 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetDatacubesForZone](../libraries/DatacubeLib.md#fn-getdatacubesforzone) | 3 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetJournalsForZone](../libraries/DatacubeLib.md#fn-getjournalsforzone) | 3 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetLastUpdatedDatacube](../libraries/DatacubeLib.md#fn-getlastupdateddatacube) | 2 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetTalesForZone](../libraries/DatacubeLib.md#fn-gettalesforzone) | 3 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetTotalDatacubesForZone](../libraries/DatacubeLib.md#fn-gettotaldatacubesforzone) | 2 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetTotalJournalsForZone](../libraries/DatacubeLib.md#fn-gettotaljournalsforzone) | 2 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetTotalTalesForZone](../libraries/DatacubeLib.md#fn-gettotaltalesforzone) | 2 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetZonesWithDatacubes](../libraries/DatacubeLib.md#fn-getzoneswithdatacubes) | 2 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetZonesWithJournals](../libraries/DatacubeLib.md#fn-getzoneswithjournals) | 2 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetZonesWithTales](../libraries/DatacubeLib.md#fn-getzoneswithtales) | 2 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [PlayDatacubeSound](../libraries/DatacubeLib.md#fn-playdatacubesound) | 1 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [StopDatacubeSound](../libraries/DatacubeLib.md#fn-stopdatacubesound) | 2 |  |
| [GalacticArchiveArticle](../libraries/GalacticArchiveArticle.md) | [GetArticles](../libraries/GalacticArchiveArticle.md#fn-getarticles) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsInWorldZone](../libraries/GameLib.md#fn-isinworldzone) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 11 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 6 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 3 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsInPvpGame](../libraries/MatchingGameLib.md#fn-isinpvpgame) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 5 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 5 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 5 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 5 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 88 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 4 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 13 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 4 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 11 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 16 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 14 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 10 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (8), `ButtonUncheck` (6), `ButtonSignal` (4), `WindowClosed` (2)
