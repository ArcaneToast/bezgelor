-----------------------------------------------------------------------------------------------
-- Headless tests of the Bezgelor Field Kit addon, with stand-ins for the client's Lua API.
--
--   lua5.1 addons/test/field_kit_test.lua [addon folder]
--
-- The client is not here, so its API is faked just enough to run the addon's own logic: the
-- JSON code, the channel (join, hello, requests, replies, pushes, timeouts, offline), the tester
-- page's quest setup and quick actions, the bug wizard from area to report number, and the
-- fallback to GameLib.ReportBug. Windows are stubs that remember what was set on them. What this
-- cannot show is how the window looks or whether the client calls back as assumed; that is the
-- owner's in-game checklist (docs/design/field-kit.md).
-----------------------------------------------------------------------------------------------

local root = arg and arg[1] or "addons/BezgelorFieldKit"
local failures, passed = 0, 0

local function check(cond, what)
	if cond then
		passed = passed + 1
	else
		failures = failures + 1
		io.stderr:write("FAIL: " .. what .. "\n" .. debug.traceback() .. "\n")
	end
end

-----------------------------------------------------------------------------------------------
-- Stand-ins for the client
-----------------------------------------------------------------------------------------------

local env -- per test: what the fakes recorded

local Wnd = {}
Wnd.__index = Wnd

local function newWnd(name, parent)
	return setmetatable({ name = name, parent = parent, children = {}, kids = {}, text = "", shown = true,
		checked = false, enabled = true }, Wnd)
end

function Wnd:FindChild(name)
	if not self.kids[name] then
		self.kids[name] = newWnd(name, self)
	end
	return self.kids[name]
end
function Wnd:SetText(t) self.text = t end
function Wnd:GetText() return self.text end
function Wnd:SetAML(t) self.text = t end
function Wnd:Show(b) self.shown = b and true or false end
function Wnd:IsShown() return self.shown end
function Wnd:Invoke() self.shown = true end
function Wnd:Close() self.shown = false end
function Wnd:ToFront() end
function Wnd:SetCheck(b) self.checked = b and true or false end
function Wnd:IsChecked() return self.checked end
function Wnd:Enable(b) self.enabled = b and true or false end
function Wnd:IsEnabled() return self.enabled end
function Wnd:SetData(d) self.data = d end
function Wnd:GetData() return self.data end
function Wnd:GetParent() return self.parent end
function Wnd:GetChildren() local t = {} for i, c in ipairs(self.children) do t[i] = c end return t end
function Wnd:DestroyChildren() self.children = {} end
function Wnd:Destroy()
	if self.parent then
		for i, c in ipairs(self.parent.children) do
			if c == self then table.remove(self.parent.children, i) break end
		end
	end
end
function Wnd:ArrangeChildrenVert() end
function Wnd:SetHeightToContentHeight() end
function Wnd:SetVScrollPos() end
function Wnd:GetVScrollRange() return 0 end
function Wnd:SetTextColor(c) self.color = c end
function Wnd:SetMaxTextLength(n) self.maxLength = n end
function Wnd:SetFocus() end
function Wnd:MoveToLocation(l) self.location = l end
function Wnd:GetLocation() return { ToTable = function() return { x = 1 } end } end

local function install()
	env = { sent = {}, events = {}, reports = {}, now = 1000, timers = {}, handlers = {}, slash = {} }

	_G.FieldKitCore = nil
	_G.require = function() end
	_G.os.time = function() return math.floor(env.now / 1000) end

	_G.Apollo = {
		GetTickCount = function() return env.now end,
		RegisterAddon = function(addon) env.addon = addon end,
		RegisterSlashCommand = function(cmd, fn, obj) env.slash[cmd] = fn end,
		RegisterEventHandler = function(ev, fn, obj) env.handlers[ev] = fn end,
		LoadForm = function(doc, name, parent, handler)
			local w = newWnd(name, parent)
			if parent then table.insert(parent.children, w) end
			return w
		end,
		IsControlKeyDown = function() return env.ctrl end,
		IsShiftKeyDown = function() return env.shift end,
		StringLength = function(s) return #s end,
	}
	_G.XmlDoc = {
		CreateFromFile = function(file)
			return {
				RegisterCallback = function(self, fn, obj) env.docLoaded = function() obj[fn](obj) end end,
				IsLoaded = function() return true end,
			}
		end,
	}
	_G.ApolloTimer = {
		Create = function(sec, rep, fn, obj)
			local t = { fn = fn, obj = obj }
			table.insert(env.timers, t)
			return t
		end,
	}
	_G.WindowLocation = { new = function(t) return t end }
	_G.Event_FireGenericEvent = function(name, ...) table.insert(env.events, { name = name, args = { ... } }) end
	_G.GameLib = {
		CodeEnumAddonSaveLevel = { Character = 3, Account = 2 },
		IsCharacterLoaded = function() return true end,
		GetTargetUnit = function() return env.target end,
		ReportBug = function(sub, unit, quest, text)
			table.insert(env.reports, { sub = sub, unit = unit, quest = quest, text = text })
		end,
	}
	_G.Quest = { QuestState_Unknown = 0 }
	_G.QuestLib = {
		GetAllEpisodes = function()
			local quests = env.log or {}
			return { { GetVisibleQuests = function() return quests end } }
		end,
	}

	-- The ICComm channel: records what the addon sends; the test answers as the server.
	_G.ICCommLib = {
		CodeEnumICCommChannelType = { Global = 1 },
		CodeEnumICCommJoinResult = { Join = 5, BadName = 4 },
		JoinChannel = function(name, eType)
			local channel = { name = name, type = eType, nextId = 0 }
			function channel:SetJoinResultFunction(fn, obj) self.joinFn, self.obj = fn, obj end
			function channel:SetReceivedMessageFunction(fn, obj) self.recvFn = fn end
			function channel:SendMessage(text)
				if env.refuseSend then return 0 end
				self.nextId = self.nextId + 1
				table.insert(env.sent, text)
				return self.nextId
			end
			env.channel = channel
			env.joins = (env.joins or 0) + 1
			return channel
		end,
	}
end

local function quest(id, title, tracked)
	return {
		GetId = function() return id end,
		GetTitle = function() return title end,
		GetConLevel = function() return 3 end,
		IsTracked = function() return tracked end,
		GetState = function() return 1 end,
	}
end

local function unit(id, name)
	return { GetId = function() return id end, GetName = function() return name end, IsValid = function() return true end }
end

local function load()
	install()
	local toc = assert(io.open(root .. "/toc.xml")):read("*a")
	for script in toc:gmatch('<Script Name="([^"]+)"') do
		local chunk = assert(loadfile(root .. "/" .. script))
		chunk()
	end
	local addon = env.addon
	addon:OnLoad()
	env.docLoaded()
	return addon
end

local Json -- set after the first load

-- The last request the addon sent, decoded.
local function lastRequest()
	return Json.Decode(env.sent[#env.sent])
end

-- Answer as the server: the reply to the last request, or a push.
local function serverSays(message)
	local ch = env.channel
	ch.obj[ch.recvFn](ch.obj, ch, Json.Encode(message), "Bezgelor")
end

local function reply(data, lines)
	serverSays({ v = 1, re = lastRequest().id, ok = true, data = data or {}, lines = lines or {} })
end

local function tick(ms)
	env.now = env.now + (ms or 1000)
	for _, t in ipairs(env.timers) do
		t.obj[t.fn](t.obj)
	end
end

local function connect(addon, gm)
	local ch = env.channel
	ch.obj[ch.joinFn](ch.obj, ch, 5)
	local hello = lastRequest()
	check(hello.op == "hello" and hello.v == 1, "hello is the first request")
	reply({ gm = gm, protocol = 1, character = "Tester",
		ops = { ["quest.setup"] = gm, ["quest.info"] = gm, why = true, ["bug.submit"] = true, ["bug.context"] = true,
			["bug.status"] = true, ["tp.next"] = gm, ["tp.npc"] = gm, ["target.kill"] = false, ["death.revive"] = gm,
			["character.level"] = gm },
		bug = { areas = { { id = "quest", label = "Quest" }, { id = "npc", label = "NPC" }, { id = "other", label = "Other" } },
			issues = { { id = "didnt_count", label = "An objective didn't count" } }, max_description = 500 } })
end

local function results(addon)
	local t = {}
	for _, w in ipairs(addon.wndMain:FindChild("Results").children) do t[#t + 1] = w.text end
	return table.concat(t, "\n")
end

-----------------------------------------------------------------------------------------------
-- Tests
-----------------------------------------------------------------------------------------------

local tests = {}

tests["json: round trip, escapes, unicode, numbers"] = function()
	local value = { a = 1, b = { 1, 2, 3 }, s = 'q"uo\\te\n\tline', u = "Größe – ok", f = 1.5, t = true, n = -42 }
	local text = Json.Encode(value)
	local back = Json.Decode(text)
	check(back.a == 1 and back.b[3] == 3 and back.s == value.s and back.u == value.u, "round trip")
	check(back.f == 1.5 and back.t == true and back.n == -42, "numbers and booleans")
	check(Json.Decode('"\\u00e9\\ud83d\\ude00"') == "é😀", "\\u escapes and surrogate pairs")
	local ascii = Json.Encode({ s = "Größe – ok 😀" })
	check(not ascii:find("[\128-\255]"), "what the addon sends is plain ASCII")
	check(Json.Decode(ascii).s == "Größe – ok 😀", "and decodes to the same text")
	check(Json.Decode(Json.Encode("a\255b")) == "a\239\191\189b", "a byte that is not UTF-8 becomes U+FFFD")
	check(Json.Decode('{"re":null,"x":[]}').re == nil, "null is nil")
	check(Json.Encode({}) == "{}" and Json.Encode({ 1, 2 }) == "[1,2]", "empty table and arrays")
	local bad, err = Json.Decode("{oops")
	check(bad == nil and err ~= nil, "malformed text is an error, not a crash")
	check(Json.Decode("[1] x") == nil, "trailing text is refused")
end

tests["link: joins the channel, says hello, goes online; a player sees only the bug page"] = function()
	local addon = load()
	check(env.channel.name == "BezgelorFieldKit" and env.channel.type == 1, "joins BezgelorFieldKit as a Global channel")
	check(addon.link.state == "connecting", "connecting until the server answers")
	connect(addon, false)
	check(addon.link:IsOnline(), "online after the hello")
	check(not addon:IsTester(), "a player is not a tester")
	check(addon.wndMain:FindChild("TabTester").shown == false, "the tester tab is hidden for a player")
	addon:Open("tester")
	check(addon.strPage == "bug", "a player cannot open the tester page")
	check(addon.wndMain:FindChild("Footer"):FindChild("StatusText").text:find("Connected as Tester"), "the footer says connected")
end

tests["link: a request with no answer times out; the server never answering is offline"] = function()
	local addon = load()
	connect(addon, true)
	local got
	addon.link:Request("why", { about = "x" }, function(r) got = r end)
	tick(5000)
	check(got == nil, "still waiting after 5 s")
	tick(10000)
	check(got and got.ok == false and got.error.code == "timeout", "times out")

	local addon2 = load()
	for _ = 1, 30 do tick(1000) end
	check(env.joins == 3, "tries to join three times")
	check(addon2.link.state == "offline", "then gives up: offline")
	check(addon2.wndMain:FindChild("Footer"):FindChild("RetryBtn").shown, "and offers Retry")
	local refused
	addon2.link:Request("quest.info", {}, function(r) refused = r end)
	check(refused.error.code == "offline", "requests are refused at once while offline")
end

tests["link: an older server (another protocol) is outdated"] = function()
	local addon = load()
	local ch = env.channel
	ch.obj[ch.joinFn](ch.obj, ch, 5)
	serverSays({ v = 1, re = lastRequest().id, ok = false, error = { code = "unsupported_version", supported = { 2 } } })
	check(addon.link.state == "outdated", "outdated")
end

tests["link: a server without the channel answers BadName: offline at once"] = function()
	local addon = load()
	local ch = env.channel
	ch.obj[ch.joinFn](ch.obj, ch, 4)
	check(addon.link.state == "offline", "offline on BadName")
end

tests["tester: quest setup sends the plan, shows each step and remembers it"] = function()
	local addon = load()
	connect(addon, true)
	check(addon:IsTester(), "a GM is a tester")
	addon:Open()
	check(addon.strPage == "tester", "a tester opens on the tester page")

	local page = addon.wndTester
	page:FindChild("QuestId"):SetText("3480")
	addon:OnLookupQuest()
	local info = lastRequest()
	check(info.op == "quest.info" and info.args.quest_id == 3480, "look up asks quest.info")
	reply({ id = 3480, title = "Reporting for Duty", level = 3, min_level = 2, zone = "Northern Wilds", givers = { "Durek" }, state = "not in the quest log" })
	check(page:FindChild("QuestCardText").text:find("Reporting for Duty"), "the card shows the title")
	check(page:FindChild("LevelValue").text == "2", "the level box gets the quest's minimum")

	page:FindChild("StepReset"):SetCheck(true)
	page:FindChild("StepLevel"):SetCheck(true)
	page:FindChild("LevelValue"):SetText("")
	page:FindChild("StepAdd"):SetCheck(true)
	page:FindChild("TravelNone"):SetCheck(false)
	page:FindChild("TravelGiver"):SetCheck(true)
	addon:OnRunSetup()
	local req = lastRequest()
	check(req.op == "quest.setup", "runs quest.setup")
	check(req.args.quest_id == 3480 and req.args.reset == true and req.args.add == true and req.args.prep == false, "the steps")
	check(req.args.level == "min" and req.args.travel == "giver", "level min, travel to the giver")
	check(not page:FindChild("RunBtn").enabled, "Set it up waits for the answer")

	serverSays({ v = 1, push = "setup.step", data = { step = "reset", label = "Reset", status = "done", lines = { "Took it out." } } })
	serverSays({ v = 1, push = "setup.step", data = { step = "add", label = "Add", status = "done", lines = { "Gave you it." } } })
	reply({ quest_id = 3480, steps = {} }, { "Took it out.", "Gave you it." })
	local text = results(addon)
	check(text:find("Reset: Took it out.") and text:find("Add: Gave you it.") and text:find("Ready: quest 3480"), "results show each step and the end")
	check(text:find("/c quest setup 3480 reset level add go", 1, true), "results show the typed equivalent")
	check(page:FindChild("RunBtn").enabled, "Set it up is back")

	local saved = addon:OnSave(GameLib.CodeEnumAddonSaveLevel.Character)
	check(#saved.tRecent == 1 and saved.tRecent[1].quest_id == 3480 and saved.tRecent[1].title == "Reporting for Duty", "the setup is remembered in the client")
	check(#page:FindChild("RecentList").children == 1, "and listed")
end

tests["tester: nothing ticked, or no quest, is caught before sending"] = function()
	local addon = load()
	connect(addon, true)
	local before = #env.sent
	addon:OnRunSetup()
	addon.wndTester:FindChild("QuestId"):SetText("12")
	addon:OnRunSetup()
	check(#env.sent == before, "nothing sent")
	check(results(addon):find("Type a quest id first") and results(addon):find("Tick at least one step"), "says why")
end

tests["tester: quick actions send their requests; refusals show in red"] = function()
	local addon = load()
	connect(addon, true)
	env.target = unit(77, "Moodie Yeti")
	addon:OnQuickWhy()
	check(lastRequest().op == "why" and lastRequest().args.about == "Moodie Yeti", "why about the target")
	serverSays({ v = 1, re = lastRequest().id, ok = false, error = { code = "forbidden", message = "You don't have permission", permission = "x" } })
	check(results(addon):find("You don't have permission"), "a refusal is shown")
	addon.wndTester:FindChild("NpcId"):SetText("1234")
	addon:OnQuickNpc()
	check(lastRequest().op == "tp.npc" and lastRequest().args.creature_id == 1234, "go to npc")
	addon.wndTester:FindChild("QuickLevel"):SetText("12")
	addon:OnQuickLevel()
	check(lastRequest().op == "character.level" and lastRequest().args.level == 12, "set level")
	addon:OnQuickRevive()
	check(lastRequest().op == "death.revive", "revive")
	check(not addon.wndTester:FindChild("KillBtn").enabled, "kill target is off when the server says so")
end

tests["wizard: a quest report from area to report number"] = function()
	local addon = load()
	env.log = { quest(3480, "Reporting for Duty", true), quest(12, "Other Quest", false) }
	connect(addon, false)
	addon:Open("bug")
	local page = addon.wndBug
	check(page:FindChild("AreaStep").shown and not page:FindChild("NextBtn").enabled, "starts at the area, Next off")

	local area = page:FindChild("AreaList").children[1]
	addon:OnListItem(area, area)
	check(addon.tBug.area == "quest" and page:FindChild("NextBtn").enabled, "picking an area enables Next")
	addon:OnWizardNext()
	check(page:FindChild("DetailStep").shown, "quest: the details step")
	check(addon.tBug.quest and addon.tBug.quest.id == 3480, "the tracked quest is picked for you")
	check(lastRequest().op == "bug.context", "asks the server what /c bug would offer")
	reply({ quests = { { id = 999, title = "Server Quest" } }, abilities = {} })

	local issue
	for _, w in ipairs(page:FindChild("DetailList").children) do
		local d = w:GetData()
		if d and d.kind == "issue" then issue = w end
	end
	addon:OnListItem(issue, issue)
	check(addon.tBug.issue == "didnt_count", "the problem")
	addon:OnWizardNext()
	check(page:FindChild("DescribeStep").shown, "describe")
	page:FindChild("Description"):SetText("The crates did not count.")
	addon:OnDescriptionChanged()
	check(page:FindChild("CharCount").text == "25 / 500", "the counter")
	addon:OnWizardNext()
	check(page:FindChild("ReviewStep").shown and page:FindChild("ReviewText").text:find("Reporting for Duty"), "review shows the quest")
	check(page:FindChild("NextBtn").text == "Send", "the last button sends")
	addon:OnWizardNext()

	local req = lastRequest()
	check(req.op == "bug.submit", "sends bug.submit")
	check(req.args.area == "quest" and req.args.issue == "didnt_count" and req.args.quest_id == 3480, "with the details")
	check(req.args.description == "The crates did not count." and req.args.unit_id == nil, "and the words, no creature")
	reply({ report_id = 41, status = "received" })
	check(page:FindChild("DoneStep").shown and page:FindChild("DoneText").text:find("number 41"), "the report number")

	serverSays({ v = 1, push = "bug.status", data = { report_id = 41, status = "fixed", status_text = "fixed" } })
	check(#page:FindChild("ReportList").children == 1, "a status push shows on the done page")
end

tests["wizard: a creature report takes the target, or the next unit clicked"] = function()
	local addon = load()
	connect(addon, false)
	env.target = unit(5001, "Grumpy Boulderback")
	addon.tBug.area = "npc"
	addon:OnWizardNext()
	check(addon.tBug.unit.id == 5001, "the target is taken")
	addon:OnPickInWorld()
	check(addon.bPicking, "picking")
	addon:OnGameClickUnit(unit(6002, "Clicked One"))
	check(addon.tBug.unit.id == 6002 and not addon.bPicking, "the clicked unit")
	addon:OnGameClickUnit(unit(7003, "Later Click"))
	check(addon.tBug.unit.id == 6002, "later clicks are ignored")
	addon:OnWizardNext()
	addon.wndBug:FindChild("Description"):SetText("It walks through walls.")
	addon:OnWizardNext()
	addon:OnWizardNext()
	check(lastRequest().args.unit_id == 6002, "unit_id sent")
end

tests["wizard: rate limited keeps the report on the review page"] = function()
	local addon = load()
	connect(addon, false)
	addon.tBug.area = "other"
	addon:OnWizardNext()
	addon.wndBug:FindChild("Description"):SetText("x")
	addon:OnWizardNext()
	addon:OnWizardNext()
	serverSays({ v = 1, re = lastRequest().id, ok = false, error = { code = "rate_limited", message = "Please wait a little.", retry_after = 7 } })
	check(addon.wndBug:FindChild("ReviewStep").shown, "still on review")
	check(addon.wndBug:FindChild("ReviewText").text:find("in 7 seconds"), "says when")
end

tests["wizard: offline, the report goes through GameLib.ReportBug"] = function()
	local addon = load()
	for _ = 1, 30 do tick(1000) end
	check(addon.link.state == "offline", "offline")
	check(addon.wndBug:FindChild("OfflineNote").shown, "the wizard says so")
	env.log = { quest(3480, "Reporting for Duty", true) }
	addon.tBug.area = "quest"
	addon:OnWizardNext()
	addon.tBug.issue = "didnt_count"
	addon:OnWizardNext()
	addon.wndBug:FindChild("Description"):SetText("Broken.")
	addon:OnWizardNext()
	addon:OnWizardNext()
	local r = env.reports[1]
	check(r and r.sub == 23 and r.quest == 3480, "the client's report, quest subcategory and the quest")
	check(r.text:find("^Broken%.") and r.text:find("objective"), "the words, with the problem")
	check(addon.wndBug:FindChild("DoneStep").shown, "done")
end

tests["opening: slash commands, the hotkey and the Interface Menu"] = function()
	local addon = load()
	check(env.slash.fk == "OnSlashCommand" and env.slash.fieldkit == "OnSlashCommand", "/fk and /fieldkit")
	local menu
	for _, e in ipairs(env.events) do if e.name == "InterfaceMenuList_NewAddOn" then menu = e end end
	check(menu and menu.args[1] == "Bezgelor Field Kit" and menu.args[2][1] == "FieldKit_ToggleWindow", "an Interface Menu entry")
	addon:OnSlashCommand("fk", "")
	check(addon.wndMain.shown, "/fk opens")
	addon:OnSlashCommand("fk", "")
	check(not addon.wndMain.shown, "/fk again closes")
	addon:OnSlashCommand("fk", "key g")
	check(addon.strHotkey == "G", "/fk key g")
	addon.wndMain:Close()
	env.ctrl, env.shift = true, true
	addon:OnSystemKeyDown(string.byte("G"))
	check(addon.wndMain.shown, "Ctrl+Shift+G opens")
	env.ctrl = false
	addon:OnSystemKeyDown(string.byte("G"))
	check(addon.wndMain.shown, "G alone does nothing")
	local saved = addon:OnSave(GameLib.CodeEnumAddonSaveLevel.Account)
	check(saved.strHotkey == "G", "the hotkey is saved")
end

-----------------------------------------------------------------------------------------------

load()
Json = FieldKitCore.Json

local names = {}
for name in pairs(tests) do names[#names + 1] = name end
table.sort(names)
for _, name in ipairs(names) do
	local ok, err = pcall(tests[name])
	if not ok then
		failures = failures + 1
		io.stderr:write("ERROR in " .. name .. ": " .. tostring(err) .. "\n")
	end
end

print(string.format("%d checks passed, %d failed (%d tests)", passed, failures, #names))
os.exit(failures == 0 and 0 or 1)
