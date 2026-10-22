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

	for _, strCommand in ipairs(Config.SlashCommands) do
		Apollo.RegisterSlashCommand(strCommand, "OnSlashCommand", self)
	end

	Apollo.RegisterEventHandler("FieldKit_ToggleWindow", "OnToggle", self)
	Apollo.RegisterEventHandler("InterfaceMenuListHasLoaded", "OnInterfaceMenuListHasLoaded", self)
	Apollo.RegisterEventHandler("SystemKeyDown", "OnSystemKeyDown", self)
	Apollo.RegisterEventHandler("GameClickUnit", "OnGameClickUnit", self)
	Apollo.RegisterEventHandler("CharacterCreated", "OnCharacterCreated", self)
	Apollo.RegisterEventHandler("WindowManagementReady", "OnWindowManagementReady", self)
	self:OnInterfaceMenuListHasLoaded()

	self.link = FK.Link.New(self)
	self:TesterInit()
	self:WizardInit()
	self:ShowPage("bug")
	self:OnLinkStatus("connecting")

	if GameLib.IsCharacterLoaded() then
		self.link:Start()
	end
end

function FieldKit:OnCharacterCreated()
	if self.link and not self.link:IsOnline() then
		self.link:Start()
	end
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

-- /fk opens the window; /fk bug the bug wizard; /fk test the tester page; /fk key <letter> sets
-- the hotkey; /fk retry reconnects.
function FieldKit:OnSlashCommand(strCommand, strArgs)
	local strWord, strRest = (strArgs or ""):match("^%s*(%S*)%s*(.-)%s*$")
	strWord = (strWord or ""):lower()

	if strWord == "bug" then
		self:Open("bug")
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
	local tHello = self.link and self.link:Hello()
	return tHello ~= nil and tHello.gm == true
end

function FieldKit:ShowPage(strPage)
	if strPage == "tester" and not self:IsTester() then
		strPage = "bug"
	end
	self.strPage = strPage
	self.wndTester:Show(strPage == "tester")
	self.wndBug:Show(strPage == "bug")
	self.wndMain:FindChild("TabTester"):SetCheck(strPage == "tester")
	self.wndMain:FindChild("TabBug"):SetCheck(strPage == "bug")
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
	self.wndMain:FindChild("TabTester"):Show(bTester)
	if not bTester and self.strPage == "tester" then
		self:ShowPage("bug")
	end
	self:TesterOnStatus(strState)
	self:WizardOnStatus(strState)
end

function FieldKit:OnRetry()
	self.link:Retry()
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
-- The one instance
-----------------------------------------------------------------------------------------------

local FieldKitInst = FieldKit:new()
FieldKitInst:Init()
