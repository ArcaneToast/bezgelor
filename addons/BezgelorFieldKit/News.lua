-----------------------------------------------------------------------------------------------
-- Bezgelor Field Kit: the News tab.
--
-- The latest release notes, in plain language, newest first, from the server's `news` request
-- (BezgelorWorld.BugReport.News, also `/c news`). The fixes a player helped with are not here: they
-- are checked in My reports (Retest.lua).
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

-- A release note's body (NewsNoteRow). A shipped entry comes with its parts (tNote.server and
-- tNote.field_kit, lists of items, and tNote.field_kit_version): each part is a sub-heading ("Server",
-- "Field Kit 1.1.9") and its items, one paragraph each, all shown, the window sized to them. A note
-- from the older notices has only its body text: clipped to kNoteLines as before, the whole text in the
-- tooltip when it is cut. Either way the body is sized to its content (FK.SetRowAML).
local function noteItemsAML(strHeading, tItems)
	local tParts = { string.format('<P Font="CRB_InterfaceSmall_B" TextColor="ffffffff">%s</P>', FK.Escape(strHeading)) }
	for _, strItem in ipairs(tItems) do
		tParts[#tParts + 1] = string.format('<P Font="CRB_InterfaceSmall" TextColor="ffd7d7d7">%s</P>', FK.Escape("- " .. strItem))
	end
	return table.concat(tParts), #tParts
end

function FK.SetNoteBody(wndBody, tNote, nWidth)
	local tServer, tFieldKit = tNote.server or {}, tNote.field_kit or {}
	if #tServer > 0 or #tFieldKit > 0 then
		local tAML, nLines = {}, 0
		if #tServer > 0 then
			local strAML, nParas = noteItemsAML("Server", tServer)
			tAML[#tAML + 1], nLines = strAML, nLines + nParas
		end
		if #tFieldKit > 0 then
			local strHead = tNote.field_kit_version and ("Field Kit " .. tNote.field_kit_version) or "Field Kit"
			local strAML, nParas = noteItemsAML(strHead, tFieldKit)
			tAML[#tAML + 1], nLines = strAML, nLines + nParas
		end
		wndBody:SetTooltip("")
		FK.SetRowAML(wndBody, table.concat(tAML), nLines)
		return false
	end
	local strFull = tNote.body or ""
	local tKept, bCut = FK.WrapLines(strFull, nWidth, kNoteLines, FK.NoteTextWidth)
	FK.SetRowText(wndBody, tKept)
	wndBody:SetTooltip(bCut and strFull or "")
	return bCut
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

-- The page: the release notes.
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
		local wndHead, wndBody = wndRow:FindChild("NoteHead"), wndRow:FindChild("NoteBody")
		wndHead:SetText(strHead)
		FK.SetNoteBody(wndBody, tNote, nWidth - kNoteInset)
		FK.LayoutRow(wndRow, { { wnds = { wndHead } }, { wnds = { wndBody } } })
	end
	if #(tData.notes or {}) == 0 then
		self:NewsAddLine("No release notes yet.")
	end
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
