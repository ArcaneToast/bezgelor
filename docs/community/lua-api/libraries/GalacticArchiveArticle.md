# GalacticArchiveArticle

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `art`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 4 | 18 | 0 | 0 | 11 | 2 |

## Functions

[is](#fn-is) · [GetArticles](#fn-getarticles) · [GetAllCategories](#fn-getallcategories) · [GetZonesWithArticles](#fn-getzoneswitharticles)

## Methods

[GetTitle](#m-gettitle) · [GetText](#m-gettext) · [GetLinkName](#m-getlinkname) · [GetEntries](#m-getentries) · [GetIcon](#m-geticon) · [GetCreaturePortrait](#m-getcreatureportrait) · [GetWorldZone](#m-getworldzone) · [IsComplete](#m-iscomplete) · [GetCategories](#m-getcategories) · [GetHeaderIcon](#m-getheadericon) · [GetHeaderCreature](#m-getheadercreature) · [IsViewed](#m-isviewed) · [SetViewed](#m-setviewed) · [GetLinks](#m-getlinks) · [GetCompletionTitle](#m-getcompletiontitle) · [GetChatLinkString](#m-getchatlinkstring) · [__eq](#m-eq) · [__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-is"></a>
### is

`GalacticArchiveArticle.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getarticles"></a>
### GetArticles

`GalacticArchiveArticle.GetArticles()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 2 addons: [GalacticArchive](../addons/GalacticArchive.md) (3), [LoreWindow](../addons/LoreWindow.md) (1).

<a id="fn-getallcategories"></a>
### GetAllCategories

`GalacticArchiveArticle.GetAllCategories()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [GalacticArchive](../addons/GalacticArchive.md) (2).

<a id="fn-getzoneswitharticles"></a>
### GetZonesWithArticles

`GalacticArchiveArticle.GetZonesWithArticles()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-gettitle"></a>
### GetTitle

`GalacticArchiveArticle:GetTitle()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettext"></a>
### GetText

`GalacticArchiveArticle:GetText()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlinkname"></a>
### GetLinkName

`GalacticArchiveArticle:GetLinkName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getentries"></a>
### GetEntries

`GalacticArchiveArticle:GetEntries()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [GalacticArchive](../addons/GalacticArchive.md) (3).

<a id="m-geticon"></a>
### GetIcon

`GalacticArchiveArticle:GetIcon()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcreatureportrait"></a>
### GetCreaturePortrait

`GalacticArchiveArticle:GetCreaturePortrait()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getworldzone"></a>
### GetWorldZone

`GalacticArchiveArticle:GetWorldZone()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-iscomplete"></a>
### IsComplete

`GalacticArchiveArticle:IsComplete()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcategories"></a>
### GetCategories

`GalacticArchiveArticle:GetCategories()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getheadericon"></a>
### GetHeaderIcon

`GalacticArchiveArticle:GetHeaderIcon()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getheadercreature"></a>
### GetHeaderCreature

`GalacticArchiveArticle:GetHeaderCreature()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isviewed"></a>
### IsViewed

`GalacticArchiveArticle:IsViewed()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setviewed"></a>
### SetViewed

`GalacticArchiveArticle:SetViewed()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGalacticArchiveViewed` (0x105).

*Used by shipped addons:* 1 call site in 1 addon: [GalacticArchive](../addons/GalacticArchive.md) (1).

<a id="m-getlinks"></a>
### GetLinks

`GalacticArchiveArticle:GetLinks()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [GalacticArchive](../addons/GalacticArchive.md) (1).

<a id="m-getcompletiontitle"></a>
### GetCompletionTitle

`GalacticArchiveArticle:GetCompletionTitle()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getchatlinkstring"></a>
### GetChatLinkString

`GalacticArchiveArticle:GetChatLinkString()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`GalacticArchiveArticle:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`GalacticArchiveArticle:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Constants

`ArchiveEntryHeaderEnum_TextWithPortrait`, `LinkQueryType_All`, `LinkQueryType_Parents`, `LinkQueryType_Children`, `ArchiveEntryEnum_Text`, `ArchiveEntryEnum_TextAboveArt`, `ArchiveEntryEnum_TextBelowArt`, `ArchiveEntryEnum_EldanArchive`, `ArchiveEntryHeaderEnum_Text`, `ArchiveEntryHeaderEnum_TextWithIcon`
