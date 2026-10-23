-----------------------------------------------------------------------------------------------
-- Bezgelor Field Kit: settings shared by every file of the addon.
--
-- The addon's names live here. To rename it, change DisplayName below, the folder name and the
-- Name in toc.xml (the folder and the toc name must match). The channel name is the server's
-- and does not change with the addon's name.
-----------------------------------------------------------------------------------------------

FieldKitCore = FieldKitCore or {}
local FK = FieldKitCore

FK.Config = {
	DisplayName = "Bezgelor Field Kit",
	-- What the hello says (a hello must stay a small message: docs/design/field-kit.md, "Sending").
	ShortName = "FieldKit",
	Version = "1.1.4",

	-- The ICComm channel the server answers on (BezgelorWorld.FieldKit.channel_name/0).
	ChannelName = "BezgelorFieldKit",
	-- The protocol versions this addon speaks, newest first (docs/design/field-kit.md).
	Protocols = { 1 },

	SlashCommands = { "fk", "fieldkit" },
	-- Ctrl+Shift+<this key> opens the window; /fk key <letter> changes it.
	DefaultHotkey = "F",

	-- Seconds: to wait for the channel to open, between join attempts, for a reply.
	JoinTimeout = 8,
	JoinAttempts = 3,
	RequestTimeout = 12,
	SetupTimeout = 45,

	-- How many quest setups the tester panel remembers (saved in your client, never on the server).
	RecentSetups = 6,
	MaxResultLines = 60,

	-- Icon of the Interface Menu entry (a stock sprite).
	MenuIcon = "Icon_Windows32_UI_CRB_InterfaceMenu_SupportTicket",
}

-- The prototype of the addon object: Tester.lua and Wizard.lua add their methods to it, and
-- FieldKit.lua creates the one instance. Window events call methods on it by name.
FK.Addon = FK.Addon or {}
FK.Addon.__index = FK.Addon

-- The client's bug subcategory standing for each area, for the fallback when the server does not
-- answer (GameLib.ReportBug). The server maps them back to the same area
-- (BezgelorWorld.BugReport.Categories).
FK.FallbackSubcategory = {
	quest = 23,
	combat = 8,
	item = 16,
	npc = 14,
	housing = 38,
	crafting = 17,
	pvp_instance = 37,
	other = 37,
}

-- The areas and quest problems a report can name, used until the server's own list arrives
-- (they are the server's, from the hello reply).
FK.DefaultAreas = {
	{ id = "quest", label = "Quest" },
	{ id = "combat", label = "Combat or an ability" },
	{ id = "item", label = "An item or a vendor" },
	{ id = "npc", label = "A character in the world (NPC or creature)" },
	{ id = "housing", label = "Housing" },
	{ id = "crafting", label = "Crafting" },
	{ id = "pvp_instance", label = "PvP or an instance" },
	{ id = "other", label = "Something else" },
}

FK.DefaultIssues = {
	{ id = "didnt_count", label = "An objective didn't count" },
	{ id = "didnt_appear", label = "The quest didn't appear, or I can't get it" },
	{ id = "cant_hand_in", label = "I can't hand it in" },
	{ id = "other", label = "Something else" },
}

-- Milliseconds since some fixed moment, for timeouts.
function FK.Now()
	if Apollo and Apollo.GetTickCount then
		return Apollo.GetTickCount()
	end
	return os.time() * 1000
end

-- A shallow copy of a list, keeping at most n entries.
function FK.Take(list, n)
	local out = {}
	for i = 1, math.min(#list, n) do
		out[i] = list[i]
	end
	return out
end

-- The gap between two list rows (the rows are sized to their content, FK.FitRow).
FK.RowGap = 6

-- Sizes a list row to its content: the bottom edge of its lowest shown control named in tNames,
-- plus the gap. Called when a row is drawn, and when a row's box opens or closes.
function FK.FitRow(wndRow, tNames)
	local nBottom = 0
	for _, strName in ipairs(tNames) do
		local wnd = wndRow:FindChild(strName)
		if wnd and wnd:IsShown() then
			local _, _, _, nChildBottom = wnd:GetAnchorOffsets()
			nBottom = math.max(nBottom, nChildBottom)
		end
	end
	local nLeft, nTop, nRight = wndRow:GetAnchorOffsets()
	wndRow:SetAnchorOffsets(nLeft, nTop, nRight, nTop + nBottom + FK.RowGap)
	local wndList = wndRow:GetParent()
	if wndList then
		wndList:ArrangeChildrenVert(0)
	end
end
