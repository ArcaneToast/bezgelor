# GalacticArchive

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Galactic Archive (lore encyclopedia) browser and article reader.

*Files:* `GalacticArchive.lua`, `GalacticArchive.xml`, `toc.xml` · 797 lines of Lua

## Server-driven state it needs

- GalacticArchiveArticleAdded(art), GalacticArchiveEntryAdded(artParent, entry), GalacticArchiveRefresh
- GalacticArchiveArticle.GetArticles and GetAllCategories; article methods GetTitle, GetText, GetEntries, GetLinks, IsViewed, SetViewed

## Notable logic

- Hosted inside LoreWindow (ToggleGalacticArchiveWindow(wndParent, wndTop)); unlock state comes from the server

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GalacticArchiveArticleAdded](../events/G.md#ev-galacticarchivearticleadded) | traced (indirect) | ServerGalacticArchiveUpdate |
| [GalacticArchiveEntryAdded](../events/G.md#ev-galacticarchiveentryadded) | traced (indirect) | ServerGalacticArchiveUpdate |
| [GalacticArchiveRefresh](../events/G.md#ev-galacticarchiverefresh) | traced (direct) | ServerGalacticArchiveRefresh, ServerChangeWorld, ServerGalacticArchiveUpdate |
| [GenericEvent_CloseGAReader](../events/G.md#ev-genericevent-closegareader) | addon (Lua generic event) |  |
| [GenericEvent_ShowGalacticArchive](../events/G.md#ev-genericevent-showgalacticarchive) | addon (Lua generic event) |  |
| [ToggleGalacticArchiveWindow](../events/T.md#ev-togglegalacticarchivewindow) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ArchiveArticleLink](../events/G.md#ev-genericevent-archivearticlelink)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 30 |  |
| [Apollo](../libraries/Apollo.md) | [IsShiftKeyDown](../libraries/Apollo.md#fn-isshiftkeydown) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 5 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 3 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 11 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 3 |  |
| [GalacticArchiveArticle](../libraries/GalacticArchiveArticle.md) | [GetAllCategories](../libraries/GalacticArchiveArticle.md#fn-getallcategories) | 2 |  |
| [GalacticArchiveArticle](../libraries/GalacticArchiveArticle.md) | [GetArticles](../libraries/GalacticArchiveArticle.md#fn-getarticles) | 3 |  |
| [GalacticArchiveArticle](../libraries/GalacticArchiveArticle.md) | [GetEntries](../libraries/GalacticArchiveArticle.md#m-getentries) | 3 |  |
| [GalacticArchiveArticle](../libraries/GalacticArchiveArticle.md) | [GetLinks](../libraries/GalacticArchiveArticle.md#m-getlinks) | 1 |  |
| [GalacticArchiveArticle](../libraries/GalacticArchiveArticle.md) | [SetViewed](../libraries/GalacticArchiveArticle.md#m-setviewed) | 1 | ClientGalacticArchiveViewed |
| [GalacticArchiveEntry](../libraries/GalacticArchiveEntry.md) | [GetHeaderStyle](../libraries/GalacticArchiveEntry.md#m-getheaderstyle) | 1 |  |
| [GalacticArchiveEntry](../libraries/GalacticArchiveEntry.md) | [GetScientistText](../libraries/GalacticArchiveEntry.md#m-getscientisttext) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetTickCount](../libraries/GameLib.md#fn-gettickcount) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 8 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 6 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 6 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 8 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 84 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 11 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 4 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 7 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 3 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 7 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 10 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 14 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 6 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 4 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 22 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (4), `ButtonUncheck` (3), `ButtonSignal` (3), `EditBoxChanged` (1), `ButtonUp` (1), `MouseEnter` (1), `MouseExit` (1), `MouseButtonDown` (1), `WindowClosed` (1)
