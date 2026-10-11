# CustomerSurveyTypeLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `svy`

Surveys that are sent out to players during betas and on the PTR. These are disabled in the live game.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 2 | 12 | 0 | 0 | 13 | 2 |

## Functions

[GetObjectId](#fn-getobjectid) · [GetSurveyId](#fn-getsurveyid)

## Methods

[isCustomerSurvey](#m-iscustomersurvey) · [GetTitle](#m-gettitle) · [GetSurveyType](#m-getsurveytype) · [GetQuestions](#m-getquestions) · [GetResults](#m-getresults) · [GetComment](#m-getcomment) · [SetResults](#m-setresults) · [SetComment](#m-setcomment) · [SendResult](#m-sendresult) · [Cancel](#m-cancel) · [__eq](#m-eq) · [SetResults](#m-setresults)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-getobjectid"></a>
### GetObjectId

`CustomerSurveyTypeLib.GetObjectId()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getsurveyid"></a>
### GetSurveyId

`CustomerSurveyTypeLib.GetSurveyId()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-iscustomersurvey"></a>
### isCustomerSurvey

`CustomerSurveyTypeLib:isCustomerSurvey() → Boolean`

*Docs flags:* NotStandard

Checks if this variable is a CustomerSurvey.

**Returns** *Boolean* — Whether this is a CustomerSurvey or not.

*Developer note (from the docs):* This is a method. If it wasn't a CustomerSurvey, it wouldn't be able to call this.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettitle"></a>
### GetTitle

`CustomerSurveyTypeLib:GetTitle() → String`

Gets the survey's title.

**Returns** *String* — The survey's title.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsurveytype"></a>
### GetSurveyType

`CustomerSurveyTypeLib:GetSurveyType() → CustomerSurveyLib.CodeEnumSurveyType`

Gets the survey's type.

**Returns** *CustomerSurveyLib.CodeEnumSurveyType* — The survey's type.

*Remarks:* The survey's type corresponds with what triggered it.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getquestions"></a>
### GetQuestions

`CustomerSurveyTypeLib:GetQuestions(nIndex) → String[]`

Gets the text for the questions on the survey.

| Parameter | Type | Description |
|---|---|---|
| `nIndex` | Integer | If this is passed in, the function will return a single string for the question at this index. |

**Returns** *String[]* — An array of all of the survey's questions. If nIndex was set, this will be a single string and not an array.

*Used by shipped addons:* 3 call sites in 2 addons: [CustomerSurvey](../addons/CustomerSurvey.md) (2), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-getresults"></a>
### GetResults

`CustomerSurveyTypeLib:GetResults(nIndex) → Integer[]`

Gets a list of the player's responses to the survey.

| Parameter | Type | Description |
|---|---|---|
| `nIndex` | Integer | If this is passed in, the function will only return the result for the question at this index. |

**Returns** *Integer[]* — An array of integers with the player's responses to the survey. If nIndex was set, then this will be a single integer instead of an array.

*Used by shipped addons:* 1 call site in 1 addon: [CustomerSurvey](../addons/CustomerSurvey.md) (1).

<a id="m-getcomment"></a>
### GetComment

`CustomerSurveyTypeLib:GetComment() → String`

*Docs flags:* Incomplete

Gets the text from the Comment section of the survey.

**Returns** *String* — The text that is in the Comment section of the survey.

*Used by shipped addons:* 1 call site in 1 addon: [CustomerSurvey](../addons/CustomerSurvey.md) (1).

<a id="m-setresults"></a>
### SetResults

`CustomerSurveyTypeLib:SetResults(arResponses)`

Sets a result for each question in the survey.

| Parameter | Type | Description |
|---|---|---|
| `arResponses` | Integer[] | An array that contains responses for each of the survey's questions. |

*Developer note (from the docs):* This is returning 1 for some reason. It probably shouldn't be.

*Used by shipped addons:* 2 call sites in 2 addons: [CustomerSurvey](../addons/CustomerSurvey.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-setcomment"></a>
### SetComment

`CustomerSurveyTypeLib:SetComment(strComment)`

Sets the survey's comment section.

| Parameter | Type | Description |
|---|---|---|
| `strComment` | String | The text that will become the survey's comment. |

*Developer note (from the docs):* This is returning 1 when it probably shouldn't be.

*Used by shipped addons:* 2 call sites in 2 addons: [CustomerSurvey](../addons/CustomerSurvey.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-sendresult"></a>
### SendResult

`CustomerSurveyTypeLib:SendResult() → Boolean`

Attempts to send the CustomerSurvey to Carbine.

**Returns** *Boolean* — Whether the CustomerSurvey was successfully sent or not.

*Client binary trace:* sends `ClientCustomerSurveySubmit` (0x33F).

*Used by shipped addons:* 2 call sites in 2 addons: [CustomerSurvey](../addons/CustomerSurvey.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-cancel"></a>
### Cancel

`CustomerSurveyTypeLib:Cancel()`

Cancels the current survey. If the survey stopped the player from leaving the game, they will now be able to leave.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`CustomerSurveyTypeLib:__eq(svyCompare) → Boolean`

*Docs flags:* Deprecated

Determines if two CustomerSurveys are the same.

| Parameter | Type | Description |
|---|---|---|
| `svyCompare` | CustomerSurveyTypeLib | The CustomerSurvey that is being compared to the one that called this function. |

**Returns** *Boolean* — Whether the two CustomerSurveys are the same or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setresults"></a>
### SetResults

`CustomerSurveyTypeLib:SetResults(nQuestion, nResponse)`

*Docs flags:* Deprecated

Sets the result for a specific question in the survey.

| Parameter | Type | Description |
|---|---|---|
| `nQuestion` | Integer | The index for the question that the response belongs to. |
| `nResponse` | Integer | The index of the response. |

*Developer note (from the docs):* This returns 1 and it probably shouldn't.

*Used by shipped addons:* 2 call sites in 2 addons: [CustomerSurvey](../addons/CustomerSurvey.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for CustomerSurveyTypeLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetObjectId`](#fn-getobjectid), [`GetSurveyId`](#fn-getsurveyid)
