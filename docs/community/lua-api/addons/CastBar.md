# CastBar

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Player cast bar, including tiered charge-up/press-and-hold/rapid-tap threshold spells.

*Files:* `CastBar.lua`, `CastBar.xml`, `toc.xml` · 326 lines of Lua

## Server-driven state it needs

- StartSpellThreshold(idSpell, nMaxThresholds, eCastMethod), UpdateSpellThreshold(idSpell, nNewThreshold), ClearSpellThreshold(idSpell); NexusForever's counterparts are ServerSpellThresholdStart, ServerSpellThresholdUpdate and ServerSpellThresholdClear
- Normal casts are polled from the unit: ShouldShowCastBar, GetCastBarType, GetCastDuration, GetCastElapsed, GetCastName

## Notable logic

- A StartSpellThreshold for the spell already being tracked is ignored, so tier changes must use UpdateSpellThreshold
- Threshold fill progress comes from GameLib.GetSpellThresholdTimePrcntDone(idSpell), polled each frame

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ClearSpellThreshold](../events/C.md#ev-clearspellthreshold) | traced (indirect) | ServerChangeWorld, ServerSpellThresholdClear |
| [StartSpellThreshold](../events/S.md#ev-startspellthreshold) | inferred from naming | ServerSpellThresholdStart |
| [UpdateSpellThreshold](../events/U.md#ev-updatespellthreshold) | inferred from naming | ServerSpellThresholdUpdate |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [SetGlobalAnchor](../libraries/Apollo.md#fn-setglobalanchor) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetSpell](../libraries/GameLib.md#fn-getspell) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetSpellThresholdTimePrcntDone](../libraries/GameLib.md#fn-getspellthresholdtimeprcntdone) | 3 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFillSprite](../libraries/ProgressBar.md#m-setfillsprite) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFullSprite](../libraries/ProgressBar.md#m-setfullsprite) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetGlowSprite](../libraries/ProgressBar.md#m-setglowsprite) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 5 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 6 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetTickLocations](../libraries/ProgressBar.md#m-setticklocations) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetBuffTooltipForm](../libraries/Tooltip.md#fn-getbufftooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCastBarType](../libraries/Unit.md#m-getcastbartype) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCastDuration](../libraries/Unit.md#m-getcastduration) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCastElapsed](../libraries/Unit.md#m-getcastelapsed) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCastName](../libraries/Unit.md#m-getcastname) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetHealth](../libraries/Unit.md#m-gethealth) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetMaxHealth](../libraries/Unit.md#m-getmaxhealth) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetShieldCapacity](../libraries/Unit.md#m-getshieldcapacity) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetShieldCapacityMax](../libraries/Unit.md#m-getshieldcapacitymax) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetTarget](../libraries/Unit.md#m-gettarget) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 2 |  |
| [Unit](../libraries/Unit.md) | [ShouldShowCastBar](../libraries/Unit.md#m-shouldshowcastbar) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 28 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 12 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 5 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 20 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
