-----------------------------------------------------------------------------------------------
-- Bezgelor Field Kit: the News tab.
--
-- Two parts, both from the server's `news` request (BezgelorWorld.BugReport.News, also `/c news`),
-- the release notes first:
--   * the latest release notes, in plain language, newest first;
--   * the fixes you helped with: your bug reports whose fix is in the server now. Works now
--     confirms it (bug.confirm); Still broken reopens it with your words (bug.reopen), the same
--     requests and the same two presses as the retest queue in My reports (Retest.lua).
-----------------------------------------------------------------------------------------------

require "Apollo"

local FK = FieldKitCore
local FieldKit = FK.Addon


-- A release note's text: at most kNoteLines lines of the body font (CRB_InterfaceSmall, the
-- note row's NoteBody), word-wrapped to the list's width less the inset. A longer note is cut
-- after the last line that fits, with "...", and its whole text is the body's tooltip.
local kNoteLines = 3
local kNoteInset = 24
local kNoteFallbackWidth = 420

function FK.NoteTextWidth(strText)
	return Apollo.GetTextWidth("CRB_InterfaceSmall", strText)
end

-- Wraps strText into lines at most nWidth pixels wide (fnWidth(text) measures one). At most nLines
-- are kept; a cut text ends with "..." on its last line. Returns the lines and whether it was cut.
function FK.WrapLines(strText, nWidth, nLines, fnWidth)
	local tLines, strCurrent = {}, ""
	for strWord in string.gmatch(strText or "", "%S+") do
		local strTry = strCurrent == "" and strWord or (strCurrent .. " " .. strWord)
		if fnWidth(strTry) <= nWidth or strCurrent == "" then
			strCurrent = strTry
		else
			tLines[#tLines + 1] = strCurrent
			strCurrent = strWord
		end
	end
	if strCurrent ~= "" then
		tLines[#tLines + 1] = strCurrent
	end
	if #tLines <= nLines then
		return tLines, false
	end
	local tKept = {}
	for i = 1, nLines do
		tKept[i] = tLines[i]
	end
	local strLast = tKept[nLines]
	-- Drop whole characters (UTF-8 continuation bytes are not a character's start) until "..." fits.
	while strLast ~= "" and fnWidth(strLast .. "...") > nWidth do
		strLast = strLast:gsub("[\128-\191]*.$", "")
	end
	tKept[nLines] = strLast .. "..."
	return tKept, true
end

-- Returns the text to show, one line per "\n", and whether it was cut (FK.WrapLines).
function FK.ClipText(strText, nWidth, nLines, fnWidth)
	local tKept, bCut = FK.WrapLines(strText, nWidth, nLines, fnWidth)
	return table.concat(tKept, "\n"), bCut
end

function FieldKit:NewsInit()
	self.strNewsMessage = nil
end

-- Ask the server again and draw the page (on opening the tab, and after a fix is answered).
function FieldKit:NewsOpen()
	self:NewsSetHint()
	self:RequestLoading(self.wndNews:FindChild("NewsLoading"), nil, "news", {}, function(tReply)
		self:NewsDraw(tReply)
	end)
end

-- The page's first line is the last answer ("Thank you!", or why the news could not load) and
-- only while there is one. Without it the page starts at its top: the loading line and the list
-- sit where the message line would have been (NewsHint 0-30, NewsLoading 34-56, NewsList from 60 in
-- FieldKit.xml; here 4-26 and from 30).
local knNewsTop, knNewsTopWithHint = 4, 34

function FieldKit:NewsSetHint(strText)
	local strShown = strText or self.strNewsMessage
	local wndHint = self.wndNews:FindChild("NewsHint")
	wndHint:SetText(strShown or "")
	wndHint:Show(strShown ~= nil)

	local nTop = strShown and knNewsTopWithHint or knNewsTop
	local wndLoading = self.wndNews:FindChild("NewsLoading")
	local nLeft, _, nRight = wndLoading:GetAnchorOffsets()
	wndLoading:SetAnchorOffsets(nLeft, nTop, nRight, nTop + 22)
	local wndList = self.wndNews:FindChild("NewsList")
	local nListLeft, _, nListRight, nListBottom = wndList:GetAnchorOffsets()
	wndList:SetAnchorOffsets(nListLeft, nTop + 26, nListRight, nListBottom)
end

-- A fix row's lines, top to bottom (NewsFixRow in FieldKit.xml): the words, the two answers, the
-- note box (shown only while Still broken is being answered).
local function newsRowLines(wndRow)
	return {
		{ wnds = { wndRow:FindChild("NewsFixHead") } },
		{ wnds = { wndRow:FindChild("WorksBtn"), wndRow:FindChild("BrokenBtn") } },
		{ wnds = { wndRow:FindChild("NoteBox") } },
	}
end

-- The page: the release notes first, then the fixes you helped with.
function FieldKit:NewsDraw(tReply)
	local wndList = self.wndNews:FindChild("NewsList")
	wndList:DestroyChildren()
	if not tReply or not tReply.ok then
		self:NewsSetHint((tReply and tReply.error and tReply.error.message) or "The news could not be loaded. Try the tab again in a moment.")
		return
	end
	self:NewsSetHint()
	local tData = tReply.data or {}

	self:NewsAddHeading("Release notes")
	local nWidth = wndList:GetWidth() or 0
	if nWidth <= 0 then
		nWidth = kNoteFallbackWidth
	end
	for _, tNote in ipairs(tData.notes or {}) do
		local wndRow = Apollo.LoadForm(self.xmlDoc, "NewsNoteRow", wndList, self)
		local strHead = tNote.date and (tNote.date .. "  " .. (tNote.title or "")) or (tNote.title or "")
		wndRow:FindChild("NoteHead"):SetText(strHead)
		-- A note longer than the row's lines is cut with "..."; its whole text is the tooltip.
		local strFull = tNote.body or ""
		local strShown, bCut = FK.ClipText(strFull, nWidth - kNoteInset, kNoteLines, FK.NoteTextWidth)
		local wndBody = wndRow:FindChild("NoteBody")
		wndBody:SetText(strShown)
		wndBody:SetTooltip(bCut and strFull or "")
	end
	if #(tData.notes or {}) == 0 then
		self:NewsAddLine("No release notes yet.")
	end

	self:NewsAddHeading("Fixes you helped with")
	local nChecks = 0
	for _, tFix in ipairs(tData.fixes or {}) do
		local wndRow = Apollo.LoadForm(self.xmlDoc, "NewsFixRow", wndList, self)
		FK.FillReportRow(wndRow, wndRow:FindChild("NewsFixHead"), tFix, FK.RowTextWidth(wndList))
		local bCheck = tFix.state == "check"
		for _, strName in ipairs({ "WorksBtn", "BrokenBtn" }) do
			local wndBtn = wndRow:FindChild(strName)
			wndBtn:SetData(tFix)
			wndBtn:Show(bCheck)
		end
		wndRow:FindChild("NoteBox"):Show(false)
		FK.LayoutRow(wndRow, newsRowLines(wndRow))
		if bCheck then
			nChecks = nChecks + 1
		end
	end
	if #(tData.fixes or {}) == 0 then
		self:NewsAddLine("None are waiting. A problem you reported appears here once its fix is in the server.")
	end
	self:RetestSetWaiting(nChecks)
	wndList:ArrangeChildrenVert(0)
end

function FieldKit:NewsAddHeading(strText)
	local wndRow = Apollo.LoadForm(self.xmlDoc, "NewsHeading", self.wndNews:FindChild("NewsList"), self)
	wndRow:SetText(strText)
end

function FieldKit:NewsAddLine(strText)
	local wndRow = Apollo.LoadForm(self.xmlDoc, "NewsLine", self.wndNews:FindChild("NewsList"), self)
	wndRow:SetText(strText)
end

-- Works now: the fix is confirmed; the list is drawn again from the server.
function FieldKit:OnNewsWorks(wndHandler, wndControl)
	local tFix = wndControl:GetData() or {}
	wndControl:Enable(false)
	self:RequestLoading(self.wndNews:FindChild("NewsLoading"), "Saving your answer", "bug.confirm", { report_id = tFix.report_id }, function(tReply)
		if tReply.ok then
			self.strNewsMessage = (tReply.lines and tReply.lines[1]) or "Thank you!"
		else
			self.strNewsMessage = (tReply.error and tReply.error.message) or "That could not be saved."
			wndControl:Enable(true)
		end
		self:NewsOpen()
	end)
end

-- Still broken: the first press opens the box for your words, the second sends them.
function FieldKit:OnNewsBroken(wndHandler, wndControl)
	local tFix = wndControl:GetData() or {}
	local wndNote = wndControl:GetParent():FindChild("NoteBox")
	if not wndNote:IsShown() then
		wndNote:Show(true)
		FK.LayoutRow(wndControl:GetParent(), newsRowLines(wndControl:GetParent()))
		wndNote:SetFocus()
		wndControl:SetText("Send")
		return
	end
	local strNote = wndNote:GetText() or ""
	if not strNote:match("%S") then
		self:NewsSetHint("Please add a few words about what still happens.")
		return
	end
	wndControl:Enable(false)
	self:RequestLoading(self.wndNews:FindChild("NewsLoading"), "Saving your answer", "bug.reopen", { report_id = tFix.report_id, note = strNote }, function(tReply)
		if tReply.ok then
			self.strNewsMessage = (tReply.lines and tReply.lines[1]) or "Reopened. Thank you."
		else
			self.strNewsMessage = (tReply.error and tReply.error.message) or "That could not be saved."
			wndControl:Enable(true)
		end
		self:NewsOpen()
	end)
end
