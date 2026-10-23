-----------------------------------------------------------------------------------------------
-- Bezgelor Field Kit: the Settings tab, and the Welcome window.
--
-- Settings are the add-on's own, saved on this client for the account (OnSave/OnRestore at the
-- account level, so every character of it shares them); nothing is sent to the server. A setting
-- is one entry in FK.Settings.Items, so the next one needs no code here beyond its entry and,
-- when it acts on the client, its check.
--
-- Welcome window (the first setting): the client's WelcomeWindow add-on opens its login splash
-- when a character is created. Its own handler is wrapped on the instance (as the quest tracker
-- hooks are, Tracker.lua): the splash opens when the setting says so, and is closed again when it
-- was already open (CharacterCreated can come before this add-on has loaded). Nothing is hooked
-- when WelcomeWindow is absent or its handler is not a function; a hook another add-on has since
-- replaced is left alone.
-----------------------------------------------------------------------------------------------

require "Apollo"

local FK = FieldKitCore
local FieldKit = FK.Addon

FK.Settings = {
	Items = {
		{
			name = "welcome",
			title = "Welcome window",
			help = "The splash that opens when you enter the world.",
			default = "daily",
			choices = {
				{ value = "always", label = "Always", tip = "Open the Welcome window every time a character is created." },
				{ value = "daily", label = "Only when a daily reward is waiting",
					tip = "Open it only when a daily login reward is waiting to be claimed. The default." },
				{ value = "never", label = "Never", tip = "Do not open the Welcome window. Its tabs stay available from the client's own menu." },
			},
		},
	},
}

-- The value a setting has when nothing is saved, and whether a value is one of its choices.
function FK.Settings.Item(strName)
	for _, tItem in ipairs(FK.Settings.Items) do
		if tItem.name == strName then return tItem end
	end
end

function FK.Settings.Default(strName)
	local tItem = FK.Settings.Item(strName)
	return tItem and tItem.default
end

function FK.Settings.IsChoice(strName, value)
	local tItem = FK.Settings.Item(strName)
	if not tItem then return false end
	for _, tChoice in ipairs(tItem.choices) do
		if tChoice.value == value then return true end
	end
	return false
end

function FieldKit:SettingGet(strName)
	local value = self.tSettings and self.tSettings[strName]
	if value == nil then
		return FK.Settings.Default(strName)
	end
	return value
end

-- Returns true when the value was one of the setting's choices and is kept.
function FieldKit:SettingSet(strName, value)
	if not FK.Settings.IsChoice(strName, value) then
		return false
	end
	self.tSettings = self.tSettings or {}
	self.tSettings[strName] = value
	return true
end

-- Saved values from the account's data: only known settings with one of their choices.
function FieldKit:SettingsRestore(tSaved)
	if type(tSaved) ~= "table" then return end
	for _, tItem in ipairs(FK.Settings.Items) do
		if FK.Settings.IsChoice(tItem.name, tSaved[tItem.name]) then
			self:SettingSet(tItem.name, tSaved[tItem.name])
		end
	end
end

function FieldKit:SettingsSave()
	local tSaved = {}
	for _, tItem in ipairs(FK.Settings.Items) do
		tSaved[tItem.name] = self:SettingGet(tItem.name)
	end
	return tSaved
end

-----------------------------------------------------------------------------------------------
-- The Settings page: one row per setting, its choices as radio-style check buttons
-----------------------------------------------------------------------------------------------

function FieldKit:SettingsInit()
	self:SettingsDraw()
end

function FieldKit:SettingsDraw()
	local wndList = self.wndSettings:FindChild("SettingsList")
	wndList:DestroyChildren()
	for _, tItem in ipairs(FK.Settings.Items) do
		local wndRow = Apollo.LoadForm(self.xmlDoc, "SettingRow", wndList, self)
		wndRow:FindChild("SettingTitle"):SetText(tItem.title)
		wndRow:FindChild("SettingHelp"):SetText(tItem.help)
		local strNow = self:SettingGet(tItem.name)
		for i = 1, 3 do
			local wndChoice = wndRow:FindChild("Choice" .. i)
			local tChoice = tItem.choices[i]
			wndChoice:Show(tChoice ~= nil)
			if tChoice then
				wndChoice:SetText(tChoice.label)
				wndChoice:SetTooltip(tChoice.tip)
				wndChoice:SetCheck(tChoice.value == strNow)
				wndChoice:SetData({ name = tItem.name, value = tChoice.value })
			end
		end
	end
	wndList:ArrangeChildrenVert(0)
end

-- A choice was picked. The choices of a setting are one radio group (FieldKit.xml, RadioGroup
-- "FieldKitSetting"), so the client unchecks the others itself; the page is drawn again anyway,
-- so exactly the saved choice is checked. A refused value redraws too, which undoes the click's
-- own check. Then whatever the setting acts on is applied now.
function FieldKit:OnSettingChoice(wndHandler, wndControl)
	local tData = wndControl:GetData() or {}
	local bKept = self:SettingSet(tData.name, tData.value)
	self:SettingsDraw()
	if not bKept then
		return
	end
	if tData.name == "welcome" then
		self:WelcomeHook()
		self:WelcomeApply()
	end
end

-----------------------------------------------------------------------------------------------
-- The Welcome window
-----------------------------------------------------------------------------------------------

local kstrWelcomeAddon = "WelcomeWindow"

-- Whether the Welcome window should be open now, by the setting. "daily" asks the account's
-- daily login rewards (AccountItemLib.GetDailyLoginRewardsAvailable, the call WelcomeWindow's own
-- Overview uses). It fails open: only a definite 0 suppresses the window. A missing call, an
-- error, or anything that is not a number (the reward data not loaded yet) leaves Carbine's
-- behaviour alone.
function FieldKit:WelcomeWanted()
	local strMode = self:SettingGet("welcome")
	if strMode == "always" then
		return true
	end
	if strMode ~= "daily" then
		return false
	end
	if type(AccountItemLib) ~= "table" or type(AccountItemLib.GetDailyLoginRewardsAvailable) ~= "function" then
		return true
	end
	local bOk, nAvailable = pcall(function()
		return AccountItemLib.GetDailyLoginRewardsAvailable()
	end)
	if not bOk or type(nAvailable) ~= "number" then
		return true
	end
	return nAvailable ~= 0
end

-- The client's DailyLoginUpdate (ServerDailyLoginUpdate, docs/community/lua-api/events/D.md; the
-- reward data arriving after login). Only closes the window when the account's rewards are now a
-- definite 0 while it is open; it never opens anything (that is Carbine's to do).
function FieldKit:OnDailyLoginUpdate()
	if self:SettingGet("welcome") ~= "daily" then
		return
	end
	if self.tWelcomeAddon and type(AccountItemLib) == "table" and type(AccountItemLib.GetDailyLoginRewardsAvailable) == "function" then
		local bOk, nAvailable = pcall(function()
			return AccountItemLib.GetDailyLoginRewardsAvailable()
		end)
		if bOk and type(nAvailable) == "number" and nAvailable == 0 then
			self:WelcomeApply()
		end
	end
end

-- Hook WelcomeWindow's CharacterCreated handler once, if the add-on and the handler are there.
-- Returns true when our wrapper is in place.
function FieldKit:WelcomeHook()
	local addon = Apollo.GetAddon(kstrWelcomeAddon)
	if type(addon) ~= "table" or type(addon.OnCharacterCreated) ~= "function" then
		return false
	end
	if self.tWelcomeWrapper and addon.OnCharacterCreated == self.tWelcomeWrapper then
		return true
	end
	if self.tWelcomeWrapper then
		return false -- replaced by someone since: not ours any more
	end
	local fnOriginal = addon.OnCharacterCreated
	local me = self
	local function wrapper(welcomeSelf, ...)
		-- Our part is guarded (Errors.lua): an error in it must not reach the client's handler.
		local bWanted = true
		FK.Errors.Call("WelcomeWindow setting", function() bWanted = me:WelcomeWanted() end)
		if bWanted then
			return fnOriginal(welcomeSelf, ...)
		end
		return nil
	end
	addon.OnCharacterCreated = wrapper
	self.tWelcomeWrapper = wrapper
	self.tWelcomeAddon = addon
	return true
end

-- The Welcome window is open when the setting says it should not be: close it. Also used when the
-- setting changes. The window's form is WelcomeWindow's `wndMain` (the add-on's own name for it).
function FieldKit:WelcomeApply()
	if self:WelcomeWanted() then
		return
	end
	local addon = self.tWelcomeAddon
	local wnd = type(addon) == "table" and addon.wndMain or nil
	if wnd and type(wnd.IsShown) == "function" and wnd:IsShown() then
		pcall(function() wnd:Close() end)
	end
end
