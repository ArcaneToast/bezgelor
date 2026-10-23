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
	-- Our own sprite (the title's logo) before the form that names it.
	self:LoadSprites()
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
	self:LogoInit()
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
	self.wndMain:Invoke()
	self.wndMain:ToFront()
end

function FieldKit:OnClose()
	self.wndMain:Close()
end

function FieldKit:OnWindowClosed()
	self:WizardStopPicking()
end

-- Does the server let this account run tester commands?
function FieldKit:IsTester()
	return self:TesterAccess() == "allowed"
end

-- What the server said about tester commands: "unknown" until it has answered the hello (the tab
-- shows, disabled, saying so), then "allowed" or "denied" (the tab is hidden).
function FieldKit:TesterAccess()
	local tHello = self.link and self.link:Hello()
	if tHello == nil then
		return "unknown"
	end
	return tHello.gm == true and "allowed" or "denied"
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

local kstrTesterWaiting = "Waiting for the server: testers' quest setup appears here once connected."
local kstrTesterTip = "Testers: set a quest up (reset, level, add, go to its giver) and the quick actions"

-- The tabs side by side: Tester, Quests, Report a bug. The Tester tab shows, disabled and saying
-- why, until the server has answered; it stays for testers and goes for everyone else.
function FieldKit:LayoutTabs(strAccess)
	local bTesterTab = strAccess ~= "denied"
	local tTabs = bTesterTab and { "TabTester", "TabQuests", "TabBug" } or { "TabQuests", "TabBug" }
	local nCount = #tTabs
	local wndWait = self.wndMain:FindChild("TabTesterWaiting")
	for i, strName in ipairs(tTabs) do
		local tPoints = { (i - 1) / nCount, 0, i / nCount, 0 }
		local tOffsets = { i == 1 and 24 or 0, 100, i == nCount and -24 or 0, 136 }
		self.wndMain:FindChild(strName):SetAnchorPoints(unpack(tPoints))
		self.wndMain:FindChild(strName):SetAnchorOffsets(unpack(tOffsets))
		if strName == "TabTester" then
			-- Behind the tab: a disabled button may not show its own tooltip.
			wndWait:SetAnchorPoints(unpack(tPoints))
			wndWait:SetAnchorOffsets(unpack(tOffsets))
		end
	end
	local wndTester = self.wndMain:FindChild("TabTester")
	wndTester:Show(bTesterTab)
	wndTester:Enable(strAccess == "allowed")
	wndTester:SetTooltip(strAccess == "allowed" and kstrTesterTip or kstrTesterWaiting)
	wndWait:Show(strAccess == "unknown")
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
	self.strLinkState, self.strLinkDetail = strState, strDetail
	self:DrawStatusLine()
	wndFooter:FindChild("StatusText"):SetTextColor(strState == "online" and kcrGood or (strState == "connecting" and kcrInfo or kcrBad))
	wndFooter:FindChild("RetryBtn"):Show(strState == "offline" or strState == "outdated")

	local bTester = self:IsTester()
	self:LayoutTabs(self:TesterAccess())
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

-- The footer's one status line: the state, and while connecting which attempt it is on. Every
-- step the link took is in its tooltip (Link:Note).
function FieldKit:DrawStatusLine()
	local strState, strDetail = self.strLinkState or "connecting", self.strLinkDetail
	local strText = kStatusText[strState] or strState
	if strState == "online" and strDetail then
		strText = strText .. " as " .. strDetail
	elseif strDetail then
		strText = strText .. ": " .. strDetail
	elseif strState == "connecting" and self.link and (self.link.attempts or 0) > 0 then
		strText = string.format("%s (attempt %d of %d)", strText, self.link.attempts, Config.JoinAttempts)
	end
	self.wndMain:FindChild("Footer"):FindChild("StatusText"):SetText(strText)
end

function FieldKit:OnLinkNote(strText, tNotes)
	if not self.wndMain then
		return
	end
	local wndStatus = self.wndMain:FindChild("Footer"):FindChild("StatusText")
	wndStatus:SetTooltip("What the link did:\n" .. table.concat(tNotes, "\n"))
	self:DrawStatusLine()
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
-- The title: our logo (FieldKitSprites.xml) in place of the words, upright, inside the window.
-- Apollo.DoesSpriteExist looks in this add-on's own sprites (0x14011b020) and says whether the
-- sprite file was read; it does not wait for the texture. (Apollo.IsSpriteLoaded is true only once
-- the texture has finished loading in the background (0x14011aeb0, 0x1400fe1f0), so asked as the
-- form loads it is false: the old corner badge asked it and hid itself.) Without our sprite the
-- title is the words, as before.
-----------------------------------------------------------------------------------------------

local kstrLogoSprite = "BezgelorFieldKit_Logo"

-- Read the sprite file: by its name in our folder, as the shipped NonCombatCastBar does (the client
-- tries the name, then the add-on's folder and the name); failing that, from the Addons folder.
function FieldKit:LoadSprites()
	pcall(Apollo.LoadSprites, "FieldKitSprites.xml")
	if not self:LogoSpriteExists() then
		pcall(Apollo.LoadSprites, "BezgelorFieldKit\\FieldKitSprites.xml")
	end
end

function FieldKit:LogoSpriteExists()
	if type(Apollo.DoesSpriteExist) ~= "function" then
		return false
	end
	local bOk, bExists = pcall(Apollo.DoesSpriteExist, kstrLogoSprite)
	return bOk and bExists == true
end

function FieldKit:LogoInit()
	self.bLogo = self:LogoSpriteExists()
	self.wndMain:FindChild("Logo"):Show(self.bLogo)
	self.wndMain:FindChild("Title"):Show(not self.bLogo)
end

-----------------------------------------------------------------------------------------------
-- The one instance
-----------------------------------------------------------------------------------------------

local FieldKitInst = FieldKit:new()
FieldKitInst:Init()
