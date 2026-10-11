# Hazards

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Environmental hazard meters (radiation, heat, toxicity and similar) and the breath meter.

*Files:* `Hazards.xml`, `hazards.lua`, `toc.xml` · 231 lines of Lua

## Server-driven state it needs

- HazardEnabled(idHazard, strDisplayTxt), HazardUpdated, HazardRemoved(idHazard); NexusForever's counterparts are ServerHazardList and related packets
- HazardsLib.GetHazardActiveList with eHazardType, fMeterValue, fMaxValue and thresholds
- BreathChanged(nBreath) and Breath_FlashEvent

## Notable logic

- Meters are cleared on ChangeWorld

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [BreathChanged](../events/B.md#ev-breathchanged) | client-internal |  |
| [Breath_FlashEvent](../events/B.md#ev-breath-flashevent) | traced (direct) | ServerPlayerHealthUpdate |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [HazardEnabled](../events/H.md#ev-hazardenabled) | traced (direct) | ServerHazardAction |
| [HazardRemoved](../events/H.md#ev-hazardremoved) | traced (direct) | ServerHazardAction, ServerChangeWorld |
| [HazardUpdated](../events/H.md#ev-hazardupdated) | unknown |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [HazardsLib](../libraries/HazardsLib.md) | [GetHazardActiveList](../libraries/HazardsLib.md#fn-gethazardactivelist) | 2 |  |
| [HazardsLib](../libraries/HazardsLib.md) | [GetHazardDisplayString](../libraries/HazardsLib.md#fn-gethazarddisplaystring) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFillSprite](../libraries/ProgressBar.md#m-setfillsprite) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetGlowSprite](../libraries/ProgressBar.md#m-setglowsprite) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 6 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
