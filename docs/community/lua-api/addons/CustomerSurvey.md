# CustomerSurvey

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Pop-up player satisfaction surveys (for example after a dungeon or event).

*Files:* `CustomerSurvey.lua`, `CustomerSurvey.xml`, `toc.xml` · 210 lines of Lua

## Server-driven state it needs

- NewCustomerSurveyRequest; CustomerSurveyLib.GetPending(idx) and GetPendingCount

## Notable logic

- The alert is held back while in combat; answers are sent with survey:SendResult()

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [NewCustomerSurveyRequest](../events/N.md#ev-newcustomersurveyrequest) | traced (direct) | ServerCustomerSurveyRequest |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 2 |  |
| [CustomerSurveyLib](../libraries/CustomerSurveyLib.md) | [GetPending](../libraries/CustomerSurveyLib.md#fn-getpending) | 2 |  |
| [CustomerSurveyLib](../libraries/CustomerSurveyLib.md) | [GetPendingCount](../libraries/CustomerSurveyLib.md#fn-getpendingcount) | 1 |  |
| [CustomerSurveyTypeLib](../libraries/CustomerSurveyTypeLib.md) | [GetComment](../libraries/CustomerSurveyTypeLib.md#m-getcomment) | 1 |  |
| [CustomerSurveyTypeLib](../libraries/CustomerSurveyTypeLib.md) | [GetQuestions](../libraries/CustomerSurveyTypeLib.md#m-getquestions) | 2 |  |
| [CustomerSurveyTypeLib](../libraries/CustomerSurveyTypeLib.md) | [GetResults](../libraries/CustomerSurveyTypeLib.md#m-getresults) | 1 |  |
| [CustomerSurveyTypeLib](../libraries/CustomerSurveyTypeLib.md) | [SendResult](../libraries/CustomerSurveyTypeLib.md#m-sendresult) | 1 | ClientCustomerSurveySubmit |
| [CustomerSurveyTypeLib](../libraries/CustomerSurveyTypeLib.md) | [SetComment](../libraries/CustomerSurveyTypeLib.md#m-setcomment) | 1 |  |
| [CustomerSurveyTypeLib](../libraries/CustomerSurveyTypeLib.md) | [SetResults](../libraries/CustomerSurveyTypeLib.md#m-setresults) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 24 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetRadioSel](../libraries/Window.md#m-getradiosel) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 5 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetRadioSel](../libraries/Window.md#m-setradiosel) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 1 |  |

## Window events used in its forms

`ButtonCheck` (5), `ButtonSignal` (3), `ButtonDown` (1), `MouseEnter` (1), `MouseExit` (1)
