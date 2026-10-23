-----------------------------------------------------------------------------------------------
-- Bezgelor Field Kit: the private line to the server (docs/design/field-kit.md).
--
-- The addon joins an ICComm channel (ICCommLib.JoinChannel); the server answers with a channel of
-- this player's own, and from then on each request is one JSON message and each answer comes
-- back to OnMessage only. Nothing goes through chat. The server can also push updates (a bug
-- report's new status). When the server does not open the channel (it is down, or older than the
-- Field Kit), the link says so and the bug wizard falls back to the client's own bug report.
--
-- States: "connecting", "online", "offline" (no answer), "outdated" (no protocol in common).
-----------------------------------------------------------------------------------------------

-- The game gives the channel object its methods only once the ICComm module is loaded: the
-- object ICCommLib.JoinChannel returns takes the metatable "Game.ICComm", and that is made by the
-- module's opener, registered as package.preload["ICComm"] (0x14050a3c0, opener 0x1406a4500).
-- Without the require, the join is sent but every call on the object fails with "attempt to index
-- ... (a userdata value)" (the owner's reports from 1.1.0 on; docs/research/2026-10-22-addon-channel.md).
local bModule, strModuleError = pcall(require, "ICComm")

local FK = FieldKitCore
local Json = FK.Json
local Config = FK.Config

local Link = {}
Link.__index = Link
FK.Link = Link

-- owner gets OnLinkStatus(state, detail) and OnLinkPush(event, data) calls.
function Link.New(owner)
	local self = setmetatable({}, Link)
	self.owner = owner
	self.state = "connecting"
	self.nextId = 1
	self.pending = {}
	self.attempts = 0
	self.hello = nil
	self.notes = {}
	self.startedAt = FK.Now()
	return self
end

-- Whose functions the client calls for the link: its timer, the channel's join result and its
-- messages. The client runs a callback only for a table it can trace to a loaded addon (the ICComm
-- setters, 0x1406a4280, and ApolloTimer.Create, 0x1401335b0, look the addon up by the table,
-- 0x14013a580): the addon's own table, given to Apollo.RegisterAddon, is the one every shipped
-- addon uses, so the callbacks are the owner's (OnLinkTick, OnLinkJoinResult, OnLinkMessage),
-- which hand them to the link. (The link's own table was dropped by the client; linked to the
-- addon with Apollo.LinkAddon, it still brought no hello in the owner's test.)
function Link:Handler(strOwnerFunction, strOwnFunction)
	if self.owner and type(self.owner[strOwnerFunction]) == "function" then
		return strOwnerFunction, self.owner
	end
	return strOwnFunction, self
end

-- What the link did, step by step, for the footer's details line and its tooltip: the join, its
-- result, the hello and its answer. Kept in the addon only (the last few), never sent.
local knNotes = 8

function Link:Note(text)
	local entry = string.format("%.1fs %s", (FK.Now() - self.startedAt) / 1000, text)
	table.insert(self.notes, entry)
	while #self.notes > knNotes do
		table.remove(self.notes, 1)
	end
	if self.owner and self.owner.OnLinkNote then
		self.owner:OnLinkNote(text, self.notes)
	end
end

function Link:Notes()
	return self.notes
end

function Link:IsOnline()
	return self.state == "online"
end

-- What the server offered in its hello: gm, ops, bug areas and issues. Nil until online.
function Link:Hello()
	return self.hello
end

-- May this player use op? (The server checks again; this only decides what to show.)
function Link:Allows(op)
	return self.hello ~= nil and self.hello.ops ~= nil and self.hello.ops[op] == true
end

function Link:SetState(state, detail)
	if self.state ~= state or detail then
		self.state = state
		if self.owner and self.owner.OnLinkStatus then
			self.owner:OnLinkStatus(state, detail)
		end
	end
end

-- The one timer of the link: made the first time it is needed, then reused. Stop stops it.
function Link:EnsureTimer()
	if self.timer then
		return
	end
	local strFunction, tHandler = self:Handler("OnLinkTick", "OnTick")
	self.timer = ApolloTimer.Create(1.0, true, strFunction, tHandler)
end

-- Stops the timer and forgets it (a link that is replaced must not leave its timer running).
function Link:Stop()
	if self.timer then
		self.timer:Stop()
		self.timer = nil
	end
end

-- Called once the character is in the world, and again by CharacterCreated. The link starts once
-- per session: a later call joins again only when the link is truly offline (through Rejoin, so
-- within the attempts limit). While a join is pending, or the link is online, a call changes
-- nothing: no second JoinChannel, no second timer.
function Link:Start()
	self:EnsureTimer()
	if self.started then
		if self.state == "offline" then
			self.attempts = 0
			self:Rejoin("the link was offline")
		end
		return
	end
	self.started = true
	self.attempts = 0
	self:Join()
end

-- The footer's Retry, shown only when the link is offline or outdated: join again from the start.
function Link:Retry()
	self:EnsureTimer()
	self.started = true
	self.channel = nil
	self.channelDead = nil
	self.attempts = 0
	self:SetState("connecting")
	self:Join()
end

-- The client's ICCommLib.JoinChannel (0x140764050) sends ClientICCommChannelJoin only the first
-- time a name and type are joined in a session (0x140631010 keeps the channel and returns it
-- again without sending), so after a /reloadui, or on a retry, the channel may already be open:
-- channel:IsReady() says so (the flag ServerICCommChannelJoin sets), and the hello goes at once.
function Link:Join()
	self.attempts = self.attempts + 1
	self.joinDeadline = FK.Now() + Config.JoinTimeout * 1000
	self:SetState("connecting")

	if type(ICCommLib) ~= "table" or type(ICCommLib.JoinChannel) ~= "function" then
		self.joinDeadline = nil
		self:Note("This game has no ICCommLib.JoinChannel.")
		self:SetState("offline", "The game would not open the channel.")
		return
	end

	local global = 1
	if ICCommLib.CodeEnumICCommChannelType and ICCommLib.CodeEnumICCommChannelType.Global then
		global = ICCommLib.CodeEnumICCommChannelType.Global
	end

	if not bModule then
		self:Note("The ICComm module did not load: " .. tostring(strModuleError))
	end
	self:Note(string.format("Joining channel %s (type %s), attempt %d of %d.", Config.ChannelName, tostring(global),
		self.attempts, Config.JoinAttempts))
	local bOk, channel = pcall(ICCommLib.JoinChannel, Config.ChannelName, global)
	if not bOk then
		self.channel = nil
		self.joinDeadline = nil
		self:Note("JoinChannel failed: " .. tostring(channel))
		self:SetState("offline", "The game would not open the channel.")
		return
	end
	self.channel = channel
	if not self.channel then
		self.joinDeadline = nil
		self:Note("JoinChannel returned no channel.")
		self:SetState("offline", "The game would not open the channel.")
		return
	end
	self:ChannelCall("SetJoinResultFunction", self:Handler("OnLinkJoinResult", "OnJoinResult"))
	self:ChannelCall("SetReceivedMessageFunction", self:Handler("OnLinkMessage", "OnMessage"))
	if not self.channel then
		-- The object was dead already; OnTick joins again on its next tick.
		self:Note("The channel object failed: " .. tostring(self.channelDead))
		return
	end

	local bReady = self:ChannelReady()
	if not self.channel then
		self:Note("The channel object failed: " .. tostring(self.channelDead))
		return
	end
	if bReady then
		self:Note("The channel was already open; saying hello.")
		self.joinDeadline = nil
		self:SendHello()
	else
		self:Note(string.format("Join sent; waiting %d s for the server.", Config.JoinTimeout))
	end
end

-- Every call on the channel object goes through here. The object is a client userdata, and the
-- client can invalidate it: the owner's report was "attempt to index field 'channel' (a userdata
-- value)" at this file's ChannelReady, the second after the join. A call that raises (or a method
-- the object no longer has, which calls nil) drops the object and says why in channelDead; OnTick
-- then joins again, within the attempts limit. Returns ok, result; nothing is raised.
function Link:ChannelCall(strMethod, ...)
	local channel = self.channel
	if channel == nil then
		return false
	end
	local bOk, result = pcall(function(...)
		return channel[strMethod](channel, ...)
	end, ...)
	if not bOk then
		self.channel = nil
		self.channelDead = strMethod .. ": " .. tostring(result)
		return false
	end
	return true, result
end

function Link:ChannelReady()
	local bOk, bReady = self:ChannelCall("IsReady")
	return bOk and bReady == true
end

-- The channel object was found dead: join again. JoinChannel gives back the channel the server
-- already opened (with a new object), so the ready flag stands and the hello can go at once. The
-- attempts limit still applies; a link that was online starts its count again.
function Link:Rejoin(strReason)
	local strWhy = strReason or self.channelDead or "the channel object is gone"
	self.channelDead = nil
	self.channel = nil
	self.joinDeadline = nil
	if self.state == "online" then
		self.attempts = 0
	end
	if self.attempts >= Config.JoinAttempts then
		self:Note(strReason and ("No attempts left: " .. strReason .. ".") or ("The channel object is gone (" .. strWhy .. "); no attempts left."))
		self:SetState("offline", "The server did not answer. Bug reports go through the game's own report instead.")
		return
	end
	self:Note(strReason and ("Joining again: " .. strReason .. ".") or ("The channel object is gone (" .. strWhy .. "); joining again."))
	self:Join()
end

function Link:OnJoinResult(channel, eResult)
	local join = 5
	local strName
	if ICCommLib.CodeEnumICCommJoinResult then
		join = ICCommLib.CodeEnumICCommJoinResult.Join or join
		for strKey, nValue in pairs(ICCommLib.CodeEnumICCommJoinResult) do
			if nValue == eResult then
				strName = strKey
			end
		end
	end
	self:Note(string.format("Join result %s (%s).", tostring(eResult), strName or "?"))
	if eResult ~= join then
		self.joinDeadline = nil
		self:SetState("offline", "This server does not offer the Field Kit.")
		return
	end
	if self.helloId or self.state == "online" then
		return -- the hello is already on its way or answered (the channel was found ready first)
	end
	self.joinDeadline = nil
	self:SendHello()
end

function Link:SendHello()
	self.helloId = self:Request("hello", { addon = Config.DisplayName, version = Config.Version, protocols = Config.Protocols }, function(reply)
		self.helloId = nil
		if reply.ok then
			self.hello = reply.data or {}
			self:Note("The server answered the hello.")
			self:SetState("online", self.hello.character)
		elseif reply.error and reply.error.code == "unsupported_version" then
			self:Note("The server speaks another protocol version.")
			self:SetState("outdated", "This server speaks another version of the Field Kit. Update the addon.")
		else
			self:Note("Hello refused: " .. tostring(reply.error and (reply.error.code or reply.error.message)))
			self:SetState("offline", reply.error and reply.error.message)
		end
	end, Config.RequestTimeout, true)
	if self.helloId then
		self:Note("Hello sent.")
	end
end

-- Send a request. callback(reply) gets the server's reply: { ok = true, data = ..., lines = ... }
-- or { ok = false, error = { code = ..., message = ... } }, also for a timeout or when offline.
function Link:Request(op, args, callback, timeoutSeconds, bHello)
	callback = callback or function() end
	if not bHello and self.state ~= "online" then
		callback({ ok = false, error = { code = "offline", message = "The server is not connected." } })
		return nil
	end
	if not self.channel then
		callback({ ok = false, error = { code = "offline", message = "No channel." } })
		return nil
	end

	local id = self.nextId
	self.nextId = self.nextId + 1
	local text = Json.Encode({ v = Config.Protocols[1], id = id, op = op, args = args or {} })

	self.pending[id] = {
		op = op,
		callback = callback,
		deadline = FK.Now() + (timeoutSeconds or Config.RequestTimeout) * 1000,
	}
	local bCalled, sent = self:ChannelCall("SendMessage", text)
	if not bCalled or not sent or sent == 0 then
		self.pending[id] = nil
		self:Note("The game did not send " .. op .. (bCalled and "." or " (the channel object failed)."))
		callback({ ok = false, error = { code = "not_sent", message = "The game did not send it; try again." } })
		return nil
	end
	return id
end

function Link:OnMessage(channel, strMessage, strSender)
	local message = Json.Decode(strMessage)
	if type(message) ~= "table" then
		return
	end

	if message.push then
		if self.owner and self.owner.OnLinkPush then
			self.owner:OnLinkPush(message.push, message.data or {})
		end
		return
	end

	local id = message.re
	local entry = id and self.pending[id]
	if entry then
		self.pending[id] = nil
		entry.callback(message)
	elseif id == nil and message.ok == false and message.error then
		-- The server could not read a request at all; tell the oldest one waiting.
		local oldest
		for pendingId in pairs(self.pending) do
			if not oldest or pendingId < oldest then
				oldest = pendingId
			end
		end
		if oldest then
			local waiting = self.pending[oldest]
			self.pending[oldest] = nil
			waiting.callback(message)
		end
	end
end

function Link:OnTick()
	local now = FK.Now()

	-- A channel object found dead on an earlier call: drop it and join again (within the attempts).
	if self.channelDead then
		self:Rejoin()
	end

	-- The server opened the channel but no join result reached us: go on with the hello.
	if self.joinDeadline and self:ChannelReady() then
		self:Note("The channel is open (no join result came); saying hello.")
		self.joinDeadline = nil
		self:SendHello()
	end

	if self.joinDeadline and now > self.joinDeadline then
		self.joinDeadline = nil
		self:Note(string.format("No answer to the join in %d s.", Config.JoinTimeout))
		if self.attempts < Config.JoinAttempts then
			self:Join()
		else
			self:SetState("offline", "The server did not answer. Bug reports go through the game's own report instead.")
		end
	end

	-- The requests past their time, collected first: a callback may send a new request, and a
	-- table must not gain keys while pairs walks it.
	local tExpired = {}
	for id, entry in pairs(self.pending) do
		if now > entry.deadline then
			tExpired[#tExpired + 1] = id
		end
	end
	table.sort(tExpired)
	for _, id in ipairs(tExpired) do
		local entry = self.pending[id]
		if entry then
			self.pending[id] = nil
			entry.callback({ ok = false, error = { code = "timeout", message = "The server did not answer in time." } })
		end
	end
end
