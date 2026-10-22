-----------------------------------------------------------------------------------------------
-- Bezgelor Field Kit: entries in the game's own quest tracker and target menu.
--
-- Carbine's QuestTracker addon draws the quests on screen; nothing of it is replaced or copied.
-- What the shipped addons offer, and what this uses (docs/design/field-kit.md, "The quest
-- tracker"), least fragile first:
--
--   * The tracker's right-click menu on a quest (QuestTracker:ShowQuestRightClick(queQuest), which
--     builds the menu afresh each time): after it runs, our own small form is added at the
--     bottom of that menu: "Why isn't this working?", "Report a problem", one "Why?" per step
--     (objectives have no menu of their own), and the quest's known issue when there is one.
--   * The objective tracker's own way for addons to add a section (the ObjectiveTracker_NewAddOn
--     event, used by the shipped contract, event and challenge trackers): a "Known issues"
--     section with the known issues of the quests you track, shown only when there are any.
--   * The target's right-click menu (ContextMenuPlayer, which the target frame opens for any
--     unit): one entry, "Why isn't this working?".
--
-- Each hook is optional: when an addon is missing or replaced, or a method is not what we
-- expect, nothing is hooked and the same entries stay on the Field Kit's Quests page.
-----------------------------------------------------------------------------------------------

require "Window"
require "GameLib"
require "QuestLib"

local FK = FieldKitCore
local FieldKit = FK.Addon

-- The stock addons and windows this hooks into (names from the shipped addons).
local ktStock = {
	QuestTracker = "QuestTracker",
	ContextMenu = "ContextMenuPlayer",
	ButtonList = "ButtonList",
}
local kstrMenuKey = "BezgelorFieldKitWhy"
local kstrSectionSort = "004BezgelorFieldKitKnown"
local knItemHeight = 30
local knMaxSteps = 6

function FieldKit:TrackerInit()
	self.tKnown = {} -- quest id -> { issues }
	self:TrackerHook()
end

-- Hook what is there (called at load and again when the character is in the world, since the
-- stock addons may load after us). Each hook is made once.
function FieldKit:TrackerHook()
	if not self.bQuestMenuHooked then
		self.bQuestMenuHooked = self:TrackerHookQuestMenu()
	end
	if not self.bTargetMenuHooked then
		self.bTargetMenuHooked = self:TrackerHookTargetMenu()
	end
	if not self.bSectionAsked then
		self.bSectionAsked = true
		Event_FireGenericEvent("ObjectiveTracker_RequestParent")
	end
end

-----------------------------------------------------------------------------------------------
-- The quest's right-click menu
-----------------------------------------------------------------------------------------------

function FieldKit:TrackerHookQuestMenu()
	local tracker = Apollo.GetAddon(ktStock.QuestTracker)
	if type(tracker) ~= "table" or type(tracker.ShowQuestRightClick) ~= "function" then
		return false
	end
	local fnOriginal = tracker.ShowQuestRightClick
	local addon = self
	tracker.ShowQuestRightClick = function(trackerSelf, queQuest, ...)
		local tResult = { fnOriginal(trackerSelf, queQuest, ...) }
		local bOk, strError = pcall(addon.TrackerExtendMenu, addon, trackerSelf, queQuest)
		if not bOk then
			addon.strTrackerError = tostring(strError)
		end
		return unpack(tResult)
	end
	return true
end

-- The entries of our part of the menu for a quest.
function FieldKit:TrackerMenuEntries(queQuest)
	local nQuestId = queQuest:GetId()
	local strTitle = queQuest:GetTitle()
	local tEntries = {
		{ text = "Why isn't this working?", action = "why", quest_id = nQuestId, title = strTitle },
		{ text = "Report a problem", action = "report", quest_id = nQuestId, title = strTitle },
	}
	local bOk, tObjectives = pcall(queQuest.GetVisibleObjectiveData, queQuest)
	if bOk and type(tObjectives) == "table" then
		for _, tObjective in ipairs(tObjectives) do
			if #tEntries >= 2 + knMaxSteps then
				break
			end
			local bDone = (tObjective.nCompleted or 0) >= (tObjective.nNeeded or 1)
			if not bDone and tObjective.nIndex then
				local strText = tostring(tObjective.strDescription or ""):gsub("<[^>]*>", "")
				if #strText > 34 then
					strText = strText:sub(1, 33) .. "..."
				end
				tEntries[#tEntries + 1] = { text = "Why? " .. strText, action = "why", quest_id = nQuestId, title = strTitle, index = tObjective.nIndex }
			end
		end
	end
	for _, tIssue in ipairs(self.tKnown[nQuestId] or {}) do
		tEntries[#tEntries + 1] = { text = "Known issue: " .. (tIssue.summary or ""), action = "known", quest_id = nQuestId, title = strTitle }
		break
	end
	return tEntries
end

function FieldKit:TrackerExtendMenu(trackerSelf, queQuest)
	local wndMenu = trackerSelf.wndQuestRightClick
	if not wndMenu or not queQuest then
		return
	end
	local tEntries = self:TrackerMenuEntries(queQuest)
	local nExtra = 10 + #tEntries * knItemHeight

	-- The menu grows by our part; our part sits at its bottom.
	local nLeft, nTop, nRight, nBottom = wndMenu:GetAnchorOffsets()
	wndMenu:SetAnchorOffsets(nLeft, nTop, nRight, nBottom + nExtra)
	local wndExtra = Apollo.LoadForm(self.xmlDoc, "TrackerMenuExtra", wndMenu, self)
	local l, t, r, b = wndExtra:GetAnchorOffsets()
	wndExtra:SetAnchorOffsets(l, -nExtra - 14, r, b)
	local wndList = wndExtra:FindChild("ExtraList")
	for _, tEntry in ipairs(tEntries) do
		local wndItem = Apollo.LoadForm(self.xmlDoc, "TrackerMenuItem", wndList, self)
		wndItem:SetText("  " .. tEntry.text)
		tEntry.tracker = trackerSelf
		wndItem:SetData(tEntry)
	end
	wndList:ArrangeChildrenVert(0)
end

function FieldKit:OnTrackerMenuItem(wndHandler, wndControl)
	local tEntry = wndControl:GetData()
	if type(tEntry) ~= "table" then
		return
	end
	-- Close the tracker's menu as its own buttons do.
	if tEntry.tracker and type(tEntry.tracker.OnQuestTrackerRightClickClose) == "function" then
		pcall(tEntry.tracker.OnQuestTrackerRightClickClose, tEntry.tracker)
	end
	if tEntry.action == "report" then
		self:WizardFromQuest(tEntry.quest_id, tEntry.title, tEntry.index, nil)
	else
		self:QuestsAsk(tEntry.quest_id, tEntry.title, tEntry.index)
	end
end

-----------------------------------------------------------------------------------------------
-- The target's right-click menu
-----------------------------------------------------------------------------------------------

function FieldKit:TrackerHookTargetMenu()
	local menu = Apollo.GetAddon(ktStock.ContextMenu)
	if type(menu) ~= "table" or type(menu.RedrawAll) ~= "function" or type(menu.ProcessContextClick) ~= "function"
		or type(menu.HelperBuildRegularButton) ~= "function" or type(menu.ResizeAndRedraw) ~= "function" then
		return false
	end
	local addon = self
	local fnRedraw, fnClick = menu.RedrawAll, menu.ProcessContextClick

	menu.RedrawAll = function(menuSelf, ...)
		local tResult = { fnRedraw(menuSelf, ...) }
		pcall(addon.TrackerExtendTargetMenu, addon, menuSelf)
		return unpack(tResult)
	end
	menu.ProcessContextClick = function(menuSelf, eButtonType, ...)
		if eButtonType == kstrMenuKey then
			addon:QuestsWhyTarget()
			return
		end
		return fnClick(menuSelf, eButtonType, ...)
	end
	return true
end

-- Only for a creature or an object (not another player), and only once the menu is built.
function FieldKit:TrackerExtendTargetMenu(menuSelf)
	local unit = menuSelf.unitTarget
	if not unit or not menuSelf.wndMain or (unit.IsACharacter and unit:IsACharacter()) then
		return
	end
	local wndButtonList = menuSelf.wndMain:FindChild(ktStock.ButtonList)
	if not wndButtonList then
		return
	end
	menuSelf:HelperBuildRegularButton(wndButtonList, kstrMenuKey, "Why isn't this working?")
	menuSelf:ResizeAndRedraw()
end

-----------------------------------------------------------------------------------------------
-- Known issues: a cache per quest, the tracker section
-----------------------------------------------------------------------------------------------

function FieldKit:TrackerKnownCount(nQuestId)
	return #(self.tKnown[nQuestId] or {})
end

-- Remember the server's answer for the quests asked about (none known clears them).
function FieldKit:TrackerRememberKnown(tQuestIds, tIssues)
	for _, nId in ipairs(tQuestIds) do
		self.tKnown[nId] = {}
	end
	for _, tIssue in ipairs(tIssues or {}) do
		local tList = self.tKnown[tIssue.quest_id] or {}
		tList[#tList + 1] = tIssue
		self.tKnown[tIssue.quest_id] = tList
	end
	self:TrackerDrawSection()
end

-- Ask for the known issues of the quests in the log (on connect, and when the log changes).
function FieldKit:TrackerRefreshKnown()
	if not self.link:IsOnline() then
		return
	end
	local tIds = {}
	for _, tQuest in ipairs(self:TesterQuestsInLog()) do
		tIds[#tIds + 1] = tQuest.id
	end
	tIds = FK.Take(tIds, 40)
	if #tIds == 0 then
		return
	end
	self.link:Request("known.quests", { quest_ids = tIds }, function(tReply)
		if tReply.ok then
			self:TrackerRememberKnown(tIds, tReply.data and tReply.data.issues)
		end
	end)
end

-- The objective tracker hands addons the window their section goes in.
function FieldKit:OnObjectiveTrackerLoaded(wndForm)
	if not wndForm or self.wndSection then
		return
	end
	self.wndSection = Apollo.LoadForm(self.xmlDoc, "TrackerKnownSection", wndForm, self)
	self.wndSection:SetData(kstrSectionSort)
	self.wndSection:Show(false)
	Event_FireGenericEvent("ObjectiveTracker_NewAddOn", {
		strAddon = FK.Config.DisplayName,
		strIcon = "",
		strDefaultSort = kstrSectionSort,
		bNoBtn = true,
		bShow = false,
	})
	self:TrackerDrawSection()
end

-- The section lists the known issues of the tracked quests; it shows only when there are any.
function FieldKit:TrackerDrawSection()
	if not self.wndSection then
		return
	end
	local wndLines = self.wndSection:FindChild("SectionLines")
	wndLines:DestroyChildren()
	local nLines = 0
	for _, tQuest in ipairs(self:TesterQuestsInLog()) do
		if tQuest.tracked then
			for _, tIssue in ipairs(self.tKnown[tQuest.id] or {}) do
				local wndLine = Apollo.LoadForm(self.xmlDoc, "ResultLine", wndLines, self)
				local strText = (tQuest.title or "?") .. ": " .. (tIssue.summary or "")
				if tIssue.workaround then
					strText = strText .. " " .. tIssue.workaround
				end
				wndLine:SetAML(string.format('<P Font="CRB_InterfaceSmall" TextColor="ffffb35c">%s</P>', FK.Escape(strText)))
				wndLine:SetHeightToContentHeight()
				nLines = nLines + 1
			end
		end
	end
	-- ArrangeChildrenVert returns the height of what it arranged (as the shipped action bar uses it).
	local nHeight = wndLines:ArrangeChildrenVert(0)
	if type(nHeight) ~= "number" then
		nHeight = nLines * 18
	end
	local l, t, r = self.wndSection:GetAnchorOffsets()
	self.wndSection:SetAnchorOffsets(l, t, r, t + 28 + nHeight)
	self.wndSection:Show(nLines > 0)
	Event_FireGenericEvent("ObjectiveTracker_UpdateAddOn", {
		strAddon = FK.Config.DisplayName,
		strText = tostring(nLines),
		bShow = nLines > 0,
	})
end

-- The quest log changed: ask again, at most every few seconds (a burst of changes asks once,
-- when it is over).
function FieldKit:OnQuestLogChanged()
	local nNow = FK.Now()
	if self.nKnownAskedAt and nNow - self.nKnownAskedAt < 3000 then
		if not self.timerKnown then
			self.timerKnown = ApolloTimer.Create(3.0, false, "OnQuestLogSettled", self)
		end
		return
	end
	self.nKnownAskedAt = nNow
	self:TrackerRefreshKnown()
	if self.wndQuests and self.wndQuests:IsShown() then
		self:QuestsDrawList()
	end
end

function FieldKit:OnQuestLogSettled()
	self.timerKnown = nil
	self.nKnownAskedAt = nil
	self:OnQuestLogChanged()
end
