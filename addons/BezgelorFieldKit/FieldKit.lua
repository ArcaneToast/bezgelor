-----------------------------------------------------------------------------------------------
-- Bezgelor Field Kit: the window, its two pages, and how it is opened.
--
-- Opened from the Interface Menu, with /fk (or /fieldkit), and with Ctrl+Shift+F. The Tester page
-- (Tester.lua) is shown to accounts the server lets run tester commands; the bug wizard
-- (Wizard.lua) to everyone. Everything the window does can also be typed as a /c command.
-----------------------------------------------------------------------------------------------

require "Window"
require "GameLib"
require "Apollo"

local FK = FieldKitCore
local Config = FK.Config
local FieldKit = FK.Addon

local kcrGood = "ff7fffb9"
local kcrBad = "ffff6a6a"
local kcrInfo = "ff9fe2ff"
local kcrPlain = "ffd7d7d7"

local kStatusText = {
	connecting = "Connecting to the server...",
	online = "Connected",
	offline = "Not connected",
	outdated = "Needs an update",
}

function FieldKit:new(o)
	o = o or {}
	setmetatable(o, self)
	o.tRecent = {}
	o.strHotkey = Config.DefaultHotkey
	return o
end

function FieldKit:Init()
	Apollo.RegisterAddon(self, false, "", {})
end

-- The text of a ListItem (it sits in the item's Label, inset from the button's edge).
function FK.SetItemText(wndItem, strText)
	wndItem:FindChild("Label"):SetText(strText)
end

-- Escape text for AML (MLWindow:SetAML).
function FK.Escape(str)
	str = tostring(str or "")
	return (str:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

-----------------------------------------------------------------------------------------------
-- Loading
-----------------------------------------------------------------------------------------------

function FieldKit:OnLoad()
	-- Heard from the start: the client fires CharacterCreated when ServerPlayerCreate arrives,
	-- which can be before our form has loaded (OnDocLoaded), and only once.
	Apollo.RegisterEventHandler("CharacterCreated", "OnCharacterCreated", self)
	-- Our own sprites (the badge) before the form that names them.
	self.bSprites = pcall(Apollo.LoadSprites, "FieldKitSprites.xml")
	self.xmlDoc = XmlDoc.CreateFromFile("FieldKit.xml")
	self.xmlDoc:RegisterCallback("OnDocLoaded", self)
end

function FieldKit:OnDocLoaded()
	if self.xmlDoc == nil or not self.xmlDoc:IsLoaded() then
		return
	end

	self.wndMain = Apollo.LoadForm(self.xmlDoc, "FieldKitForm", nil, self)
	self.wndMain:Show(false, true)
	self.wndMain:FindChild("Title"):SetText(Config.DisplayName)
	if self.tLocation then
		self.wndMain:MoveToLocation(WindowLocation.new(self.tLocation))
	end

	self.wndTester = self.wndMain:FindChild("TesterPage")
	self.wndBug = self.wndMain:FindChild("BugPage")
	self.wndQuests = self.wndMain:FindChild("QuestsPage")

	for _, strCommand in ipairs(Config.SlashCommands) do
		Apollo.RegisterSlashCommand(strCommand, "OnSlashCommand", self)
	end

	Apollo.RegisterEventHandler("FieldKit_ToggleWindow", "OnToggle", self)
	Apollo.RegisterEventHandler("InterfaceMenuListHasLoaded", "OnInterfaceMenuListHasLoaded", self)
	Apollo.RegisterEventHandler("SystemKeyDown", "OnSystemKeyDown", self)
	Apollo.RegisterEventHandler("GameClickUnit", "OnGameClickUnit", self)
	Apollo.RegisterEventHandler("WindowManagementReady", "OnWindowManagementReady", self)
	-- The quest log changes: known issues are asked for again (Tracker.lua).
	Apollo.RegisterEventHandler("QuestInit", "OnQuestLogChanged", self)
	Apollo.RegisterEventHandler("QuestStateChanged", "OnQuestLogChanged", self)
	Apollo.RegisterEventHandler("QuestTrackedChanged", "OnQuestLogChanged", self)
	-- The objective tracker hands addons the window for their section.
	Apollo.RegisterEventHandler("ObjectiveTrackerLoaded", "OnObjectiveTrackerLoaded", self)
	self:OnInterfaceMenuListHasLoaded()

	self.link = FK.Link.New(self)
	self:RetestInit()
	self:TesterInit()
	self:WizardInit()
	self:QuestsInit()
	self:TrackerInit()
	self:BadgeInit()
	self:ShowPage("bug")
	self:OnLinkStatus("connecting")
	self:LinkStartWhenReady()
end

-- Is the character in the world, so the channel can be joined? GameLib.IsCharacterLoaded() turns
-- true only when loading has finished (0x1406f6800: the connection state is 0x7f), seconds after
-- CharacterCreated; the shipped XPBar takes a player unit as the sign instead.
function FieldKit:IsCharacterReady()
	if self.bCharacterCreated then
		return true
	end
	if GameLib.IsCharacterLoaded and GameLib.IsCharacterLoaded() then
		return true
	end
	return GameLib.GetPlayerUnit ~= nil and GameLib.GetPlayerUnit() ~= nil
end

-- Start the link once the character is in: now, or on a one-second check until it is (so a
-- CharacterCreated that came before we were listening cannot leave the link unstarted).
function FieldKit:LinkStartWhenReady()
	if self.bLinkStarted or not self.link then
		return
	end
	if self:IsCharacterReady() then
		self.bLinkStarted = true
		if self.timerLinkWait then
			self.timerLinkWait:Stop()
			self.timerLinkWait = nil
		end
		self.link:Start()
	elseif not self.timerLinkWait then
		self.link:Note("Waiting for the character to enter the world.")
		self.timerLinkWait = ApolloTimer.Create(1.0, true, "OnLinkWaitTick", self)
	end
end

function FieldKit:OnLinkWaitTick()
	self:LinkStartWhenReady()
end

function FieldKit:OnCharacterCreated()
	self.bCharacterCreated = true
	if not self.link then
		return -- before OnDocLoaded: it starts the link
	end
	if not self.bLinkStarted then
		self:LinkStartWhenReady()
	elseif not self.link:IsOnline() then
		self.link:Start()
	end
	-- The stock tracker and menus may have loaded after us.
	self:TrackerHook()
end

function FieldKit:OnInterfaceMenuListHasLoaded()
	Event_FireGenericEvent("InterfaceMenuList_NewAddOn", Config.DisplayName, { "FieldKit_ToggleWindow", "", Config.MenuIcon })
end

function FieldKit:OnWindowManagementReady()
	Event_FireGenericEvent("WindowManagementRegister", { strName = Config.DisplayName })
	Event_FireGenericEvent("WindowManagementAdd", { wnd = self.wndMain, strName = Config.DisplayName })
end

-----------------------------------------------------------------------------------------------
-- Saved settings: recent setups per character, the window's place and the hotkey per account.
-- Nothing of this goes to the server.
-----------------------------------------------------------------------------------------------

function FieldKit:OnSave(eLevel)
	if eLevel == GameLib.CodeEnumAddonSaveLevel.Character then
		return { tRecent = self.tRecent, nVersion = 1 }
	elseif eLevel == GameLib.CodeEnumAddonSaveLevel.Account then
		local tLocation = self.wndMain and self.wndMain:GetLocation():ToTable() or self.tLocation
		return { tLocation = tLocation, strHotkey = self.strHotkey, nVersion = 1 }
	end
end

function FieldKit:OnRestore(eLevel, tData)
	if type(tData) ~= "table" then
		return
	end
	if eLevel == GameLib.CodeEnumAddonSaveLevel.Character and type(tData.tRecent) == "table" then
		self.tRecent = tData.tRecent
		if self.wndTester then
			self:TesterDrawRecent()
		end
	elseif eLevel == GameLib.CodeEnumAddonSaveLevel.Account then
		self.tLocation = tData.tLocation
		if self.wndMain and self.tLocation then
			self.wndMain:MoveToLocation(WindowLocation.new(self.tLocation))
		end
		if type(tData.strHotkey) == "string" and #tData.strHotkey == 1 then
			self.strHotkey = tData.strHotkey
		end
	end
end

-----------------------------------------------------------------------------------------------
-- Opening and closing
-----------------------------------------------------------------------------------------------

-- /fk opens the window; /fk bug the bug wizard; /fk test the tester page; /fk quests the Quests
-- page; /fk why asks about your target; /fk key <letter> sets the hotkey; /fk retry reconnects.
function FieldKit:OnSlashCommand(strCommand, strArgs)
	local strWord, strRest = (strArgs or ""):match("^%s*(%S*)%s*(.-)%s*$")
	strWord = (strWord or ""):lower()

	if strWord == "bug" then
		self:Open("bug")
	elseif strWord == "quests" or strWord == "quest" then
		self:Open("quests")
	elseif strWord == "why" then
		self:QuestsWhyTarget()
	elseif strWord == "test" or strWord == "tester" then
		self:Open("tester")
	elseif strWord == "retry" then
		self.link:Retry()
		self:Open()
	elseif strWord == "key" and strRest and #strRest == 1 and strRest:match("%a") then
		self.strHotkey = strRest:upper()
		self:Open()
		self:AddResult("info", "The Field Kit now opens with Ctrl+Shift+" .. self.strHotkey .. ".")
	else
		self:Toggle()
	end
end

function FieldKit:OnSystemKeyDown(nKey)
	if Apollo.IsControlKeyDown() and Apollo.IsShiftKeyDown() and nKey == string.byte(self.strHotkey) then
		self:Toggle()
	end
end

function FieldKit:OnToggle()
	self:Toggle()
end

function FieldKit:Toggle()
	if self.wndMain:IsShown() then
		self.wndMain:Close()
	else
		self:Open()
	end
end

function FieldKit:Open(strPage)
	self:LinkStartWhenReady()
	if strPage then
		self:ShowPage(strPage)
	elseif not self.bPageChosen then
		-- Until the player picks a tab, testers start on the tester page, players on the wizard.
		self:ShowPage(self:IsTester() and "tester" or "bug")
	end
	local bWasShown = self.wndMain:IsShown()
	self.wndMain:Invoke()
	self.wndMain:ToFront()
	if not bWasShown then
		self:BadgeStamp()
	end
end

function FieldKit:OnClose()
	self.wndMain:Close()
end

function FieldKit:OnWindowClosed()
	self:WizardStopPicking()
end

-- Does the server let this account run tester commands?
function FieldKit:IsTester()
	local tHello = self.link and self.link:Hello()
	return tHello ~= nil and tHello.gm == true
end

function FieldKit:ShowPage(strPage)
	if strPage == "tester" and not self:IsTester() then
		strPage = "bug"
	end
	self.strPage = strPage
	self.wndTester:Show(strPage == "tester")
	self.wndQuests:Show(strPage == "quests")
	self.wndBug:Show(strPage == "bug")
	self.wndMain:FindChild("TabTester"):SetCheck(strPage == "tester")
	self.wndMain:FindChild("TabQuests"):SetCheck(strPage == "quests")
	self.wndMain:FindChild("TabBug"):SetCheck(strPage == "bug")
	if strPage == "quests" then
		self:QuestsDrawList()
	end
end

-- The tabs side by side: Tester (testers only), Quests, Report a bug.
function FieldKit:LayoutTabs(bTester)
	local tTabs = bTester and { "TabTester", "TabQuests", "TabBug" } or { "TabQuests", "TabBug" }
	local nCount = #tTabs
	for i, strName in ipairs(tTabs) do
		local wndTab = self.wndMain:FindChild(strName)
		wndTab:SetAnchorPoints((i - 1) / nCount, 0, i / nCount, 0)
		wndTab:SetAnchorOffsets(i == 1 and 24 or 0, 60, i == nCount and -24 or 0, 96)
	end
	self.wndMain:FindChild("TabTester"):Show(bTester)
end

function FieldKit:OnTabTester()
	self.bPageChosen = true
	self:ShowPage("tester")
end

function FieldKit:OnTabBug()
	self.bPageChosen = true
	self:ShowPage("bug")
end

-----------------------------------------------------------------------------------------------
-- The link to the server
-----------------------------------------------------------------------------------------------

function FieldKit:OnLinkStatus(strState, strDetail)
	if not self.wndMain then
		return
	end
	local wndFooter = self.wndMain:FindChild("Footer")
	local strText = kStatusText[strState] or strState
	if strState == "online" and strDetail then
		strText = strText .. " as " .. strDetail
	elseif strDetail then
		strText = strText .. ": " .. strDetail
	end
	wndFooter:FindChild("StatusText"):SetText(strText)
	wndFooter:FindChild("StatusText"):SetTextColor(strState == "online" and kcrGood or (strState == "connecting" and kcrInfo or kcrBad))
	wndFooter:FindChild("RetryBtn"):Show(strState == "offline" or strState == "outdated")

	local bTester = self:IsTester()
	self:LayoutTabs(bTester)
	if not bTester and self.strPage == "tester" then
		self:ShowPage("bug")
	end
	self:TesterOnStatus(strState)
	self:WizardOnStatus(strState)
	self:QuestsOnStatus(strState)
	if strState == "online" then
		self:TrackerHook()
		self:TrackerRefreshKnown()
	end
end

function FieldKit:OnRetry()
	self.link:Retry()
end

-- The link's last step under the status, all of them in its tooltip (Link:Note).
function FieldKit:OnLinkNote(strText, tNotes)
	if not self.wndMain then
		return
	end
	local wndDetail = self.wndMain:FindChild("Footer"):FindChild("DetailText")
	wndDetail:SetText(strText)
	wndDetail:SetTooltip(table.concat(tNotes, "\n"))
end

function FieldKit:OnLinkPush(strEvent, tData)
	if strEvent == "setup.step" then
		self:TesterOnSetupStep(tData)
	elseif strEvent == "bug.status" then
		self:WizardOnStatusPush(tData)
		if not self.wndMain:IsShown() then
			Event_FireGenericEvent("InterfaceMenuList_AlertAddOn", Config.DisplayName, { true, "A bug report you sent has news.", 1 })
		end
	end
end

-----------------------------------------------------------------------------------------------
-- The results area (tester page): the server's answers, newest last.
-----------------------------------------------------------------------------------------------

-- strKind: "good", "bad", "info" or "plain".
function FieldKit:AddResult(strKind, strText)
	local wndList = self.wndMain:FindChild("Results")
	if not wndList then
		return
	end
	local crText = (strKind == "good" and kcrGood) or (strKind == "bad" and kcrBad) or (strKind == "info" and kcrInfo) or kcrPlain
	local wndLine = Apollo.LoadForm(self.xmlDoc, "ResultLine", wndList, self)
	wndLine:SetAML(string.format('<P Font="CRB_InterfaceSmall" TextColor="%s">%s</P>', crText, FK.Escape(strText)))
	wndLine:SetHeightToContentHeight()

	local tChildren = wndList:GetChildren()
	while #tChildren > Config.MaxResultLines do
		tChildren[1]:Destroy()
		table.remove(tChildren, 1)
	end
	wndList:ArrangeChildrenVert(0)
	wndList:SetVScrollPos(wndList:GetVScrollRange())
end

-- Show a reply: its lines in green, or its error in red.
function FieldKit:AddReply(tReply, strWhat)
	if tReply.ok then
		local tLines = tReply.lines or {}
		if #tLines == 0 then
			self:AddResult("good", (strWhat or "Done") .. ".")
		end
		for _, strLine in ipairs(tLines) do
			self:AddResult("good", strLine)
		end
	else
		local tError = tReply.error or {}
		local tLines = tError.lines
		if type(tLines) == "table" and #tLines > 0 then
			for _, strLine in ipairs(tLines) do
				self:AddResult("bad", strLine)
			end
		else
			self:AddResult("bad", (strWhat and (strWhat .. ": ") or "") .. (tError.message or "That did not work."))
		end
	end
end

function FieldKit:OnClearResults()
	self.wndMain:FindChild("Results"):DestroyChildren()
end

-----------------------------------------------------------------------------------------------
-- The badge: our logo slapped on the window's top-left corner (FieldKitSprites.xml). It lets
-- every click through (IgnoreMouse), so the title bar and the tabs under it work as before. On
-- opening it lands like a stamp (from 115% and see-through to its place); under the mouse it
-- wobbles once. Without our sprites it is simply hidden.
-----------------------------------------------------------------------------------------------

local knStampSteps = 7
local knStampScale = 0.15

function FieldKit:BadgeInit()
	self.wndBadge = self.wndMain:FindChild("Badge")
	local bLoaded = self.bSprites and (not Apollo.IsSpriteLoaded or Apollo.IsSpriteLoaded("BezgelorFieldKit_Logo"))
	self.wndBadge:Show(bLoaded and true or false)
	if not bLoaded then
		return
	end
	local l, t, r, b = self.wndBadge:GetAnchorOffsets()
	self.tBadgeHome = { l = l, t = t, r = r, b = b }
	self.bWobbleSprite = not Apollo.IsSpriteLoaded or Apollo.IsSpriteLoaded("BezgelorFieldKit_LogoWobble")
end

-- The badge at `fScale` of its size about its own middle.
function FieldKit:BadgeScale(fScale)
	local h = self.tBadgeHome
	local cx, cy = (h.l + h.r) / 2, (h.t + h.b) / 2
	local hw, hh = (h.r - h.l) / 2 * fScale, (h.b - h.t) / 2 * fScale
	self.wndBadge:SetAnchorOffsets(math.floor(cx - hw), math.floor(cy - hh), math.floor(cx + hw), math.floor(cy + hh))
end

function FieldKit:BadgeStamp()
	if not self.tBadgeHome or not self.wndBadge:IsShown() then
		return
	end
	self.nStampStep = 0
	self:BadgeScale(1 + knStampScale)
	self.wndBadge:SetOpacity(0, 0)
	self.wndBadge:SetOpacity(1, 6)
	self.timerStamp = ApolloTimer.Create(0.03, true, "OnBadgeStampTick", self)
	if not self.timerHover then
		self.timerHover = ApolloTimer.Create(0.1, true, "OnBadgeHoverTick", self)
	end
end

function FieldKit:OnBadgeStampTick()
	self.nStampStep = (self.nStampStep or 0) + 1
	local f = math.min(self.nStampStep / knStampSteps, 1)
	-- Ease out: quick at first, settling into place.
	self:BadgeScale(1 + knStampScale * (1 - f) * (1 - f))
	if f >= 1 and self.timerStamp then
		self.timerStamp:Stop()
		self.timerStamp = nil
	end
end

-- The badge ignores the mouse, so hovering is read from the mouse position over its square.
function FieldKit:OnBadgeHoverTick()
	if not self.wndMain:IsShown() or not self.bWobbleSprite then
		return
	end
	local tMouse = self.wndBadge:GetMouse()
	local h = self.tBadgeHome
	local bOver = tMouse ~= nil and tMouse.x >= 0 and tMouse.y >= 0 and tMouse.x <= (h.r - h.l) and tMouse.y <= (h.b - h.t)
	if bOver and not self.bBadgeOver then
		self.wndBadge:SetSprite("BezgelorFieldKit_LogoWobble")
		self.timerWobble = ApolloTimer.Create(0.45, false, "OnBadgeWobbleDone", self)
	end
	self.bBadgeOver = bOver
end

function FieldKit:OnBadgeWobbleDone()
	self.timerWobble = nil
	self.wndBadge:SetSprite("BezgelorFieldKit_Logo")
end

-----------------------------------------------------------------------------------------------
-- The one instance
-----------------------------------------------------------------------------------------------

local FieldKitInst = FieldKit:new()
FieldKitInst:Init()
