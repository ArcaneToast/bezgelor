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
	self.outbox = {}
	self.handed = {}
	self.pace = { waiting = 0, history = {} }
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
	self.pace.watchUntil = nil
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
	self.helloId = self:Request("hello", { addon = Config.ShortName, version = Config.Version, protocols = Config.Protocols }, function(reply)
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

-----------------------------------------------------------------------------------------------
-- Sending: the game's upload budget (docs/design/field-kit.md, docs/research/2026-10-22-addon-channel.md,
-- addendum 4). The client queues what channel:SendMessage is given and releases it, in order,
-- while the channel type's upload bucket is above 0: capacity 100, 100 more each second, a message
-- costs its length in bytes, an overdraft costs double, and a message the bucket will not release
-- blocks all behind it. So the addon keeps its own outbox and hands the client a message only
-- when the bucket can pay for it; nothing then waits where the addon cannot see it.
-----------------------------------------------------------------------------------------------

local knBucketCapacity = 100 -- the client's Global upload bucket (GameFormula row 1058)
local knBucketRate = 100 -- bytes per second
local knMessageCap = 96 -- a message of up to this many bytes needs its whole length available
local knBackgroundLevel = 90 -- a background message goes only when the bucket is nearly full
local knRecentWindow = 250 -- ms: the client flushes once per world update, so a balance read is stale this long
local knReadEvery = 200 -- ms: how long one read of the balance is reused
local knQueueLimit = 45 -- seconds a message may wait in the outbox before it fails
local knSlowAfter = 3000 -- ms: the head has waited long enough to say so
local knSlowNoteEvery = 10000
local knWatchFor = 60000 -- ms after the first hello: the balance is logged once a second
local knHistory = 10

local function UploadType()
	if type(ICCommLib) == "table" and type(ICCommLib.CodeEnumICCommChannelType) == "table"
		and ICCommLib.CodeEnumICCommChannelType.Global then
		return ICCommLib.CodeEnumICCommChannelType.Global
	end
	return 1
end

-- The local model of the client's bucket, for a game that does not answer GetUploadCapacityByType.
function Link:ModelBalance(now)
	local model = self.model
	if not model then
		model = { tokens = knBucketCapacity, at = now }
		self.model = model
	end
	if now > model.at then
		model.tokens = math.min(knBucketCapacity, model.tokens + (now - model.at) * knBucketRate / 1000)
		model.at = now
	end
	return model.tokens
end

-- How many bytes the client would send now. The client's own balance when it answers (read at most
-- every knReadEvery ms, never per frame, unless bFresh), less what was handed over in the last
-- knRecentWindow ms (the client has not flushed those yet, or the read is older than they are);
-- else the local model, which charges as it hands over.
function Link:Budget(now, bFresh)
	local pace = self.pace
	if not bFresh and pace.readAt and now - pace.readAt < knReadEvery and pace.source == "client" then
		-- reuse the last read
	else
		local nBalance
		if type(ICCommLib) == "table" and type(ICCommLib.GetUploadCapacityByType) == "function" then
			local bOk, value = pcall(ICCommLib.GetUploadCapacityByType, UploadType())
			if bOk and type(value) == "number" then
				nBalance = value
			end
		end
		if nBalance then
			pace.source = "client"
			pace.balance = nBalance
			pace.readAt = now
			pace.lastCapacityAt = now
			self.model = nil
		else
			pace.source = "model"
			pace.balance = nil
		end
	end

	local nBudget
	if pace.source == "client" then
		local nRecent = 0
		local tKeep = {}
		for _, h in ipairs(self.handed) do
			if now - h.at < knRecentWindow then
				tKeep[#tKeep + 1] = h
				nRecent = nRecent + h.bytes
			end
		end
		self.handed = tKeep
		nBudget = pace.balance - nRecent
	else
		nBudget = self:ModelBalance(now)
		pace.lastCapacityAt = now
	end
	pace.capacity = nBudget
	return nBudget
end

-- What the client's bucket charges for a message that goes: its length, twice if it overdraws.
function Link:Charge(now, nBytes)
	if self.pace.source == "model" then
		local model = self.model
		model.tokens = model.tokens - nBytes
		if model.tokens < 0 then
			model.tokens = model.tokens - nBytes
		end
	else
		self.handed[#self.handed + 1] = { at = now, bytes = nBytes }
	end
end

-- The next message to hand over: the first ordinary one, else (only then) the first background one.
local function NextOut(outbox)
	for i, entry in ipairs(outbox) do
		if not entry.background then
			return i, entry
		end
	end
	if outbox[1] then
		return 1, outbox[1]
	end
end

-- The bytes the bucket must hold before a waiting message goes (see Pump).
local function Need(entry)
	local nNeed = math.min(#entry.text, knMessageCap)
	if entry.background then
		nNeed = math.max(nNeed, knBackgroundLevel)
	end
	return nNeed
end

-- Hand the client every waiting message the bucket can pay for, in order. Called by Request (so an
-- idle link sends at once) and by the one-second tick; it reads the balance only when something waits.
function Link:Pump()
	if self.pumping then
		return
	end
	self.pumping = true
	local pace = self.pace
	local now = FK.Now()
	while self.channel and #self.outbox > 0 do
		local i, entry = NextOut(self.outbox)
		local nNeed = Need(entry)
		local nBudget = self:Budget(now)
		if nBudget < nNeed then
			break
		end
		table.remove(self.outbox, i)
		local pending = self.pending[entry.id]
		local bCalled, sent = self:ChannelCall("SendMessage", entry.text)
		if not bCalled or not sent or sent == 0 then
			self.pending[entry.id] = nil
			self:Note("The game did not send " .. entry.op .. (bCalled and "." or " (the channel object failed)."))
			if pending then
				pending.failed = true
				pending.callback({ ok = false, error = { code = "not_sent", message = "The game did not send it; try again." } })
			end
		else
			self:Charge(now, #entry.text)
			if pending then
				pending.deadline = now + pending.timeout * 1000
			end
			if entry.op == "hello" and not pace.watchUntil then
				pace.watchUntil = now + knWatchFor
			end
		end
	end
	self.pumping = false

	-- What the pacer shows: how many wait and since when; one note when the head waits long.
	pace.waiting = #self.outbox
	local _, head = NextOut(self.outbox)
	if head then
		pace.since = head.queuedAt
		-- How many bytes the head is short of the bucket (negative capacity counts): the wait, in
		-- seconds, is this over the refill rate (the loading line says it).
		pace.debt = math.max(0, Need(head) - (pace.capacity or 0))
		if now - head.queuedAt > knSlowAfter and (not pace.slowNoteAt or now - pace.slowNoteAt >= knSlowNoteEvery) then
			pace.slowNoteAt = now
			self:Note(string.format("Waiting %d s to send %s (%d bytes): the budget is %d bytes.",
				math.floor((now - head.queuedAt) / 1000), head.op, #head.text, math.floor(pace.capacity or 0)))
		end
	else
		pace.since = nil
		pace.debt = 0
	end
end

-- Send a request. callback(reply) gets the server's reply: { ok = true, data = ..., lines = ... }
-- or { ok = false, error = { code = ..., message = ... } }, also for a timeout or when offline.
-- timeoutSeconds counts from the moment the text is handed to the game; before that the request
-- waits in the outbox for the send budget, for at most knQueueLimit seconds. options.background:
-- goes only when nothing else waits and the budget is nearly full (an error report must not delay a click).
function Link:Request(op, args, callback, timeoutSeconds, bHello, options)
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
	local now = FK.Now()

	local entry = { id = id, op = op, text = text, queuedAt = now, background = options ~= nil and options.background == true }
	local pending = {
		op = op,
		callback = callback,
		timeout = timeoutSeconds or Config.RequestTimeout,
		queueDeadline = now + knQueueLimit * 1000,
	}
	self.pending[id] = pending
	table.insert(self.outbox, entry)
	self:Pump()
	if pending.failed then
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
		for pendingId, entry in pairs(self.pending) do
			if entry.deadline and (not oldest or pendingId < oldest) then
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

	-- The send budget: log it once a second for the first minute, then hand over what it allows.
	local pace = self.pace
	if pace.watchUntil and now <= pace.watchUntil then
		local nBalance = self:Budget(now, true)
		table.insert(pace.history, math.floor(nBalance))
		while #pace.history > knHistory do
			table.remove(pace.history, 1)
		end
	end
	self:Pump()

	-- The requests past their time, collected first: a callback may send a new request, and a
	-- table must not gain keys while pairs walks it. One handed to the game has its deadline; one
	-- still in the outbox has the (longer) queue limit.
	local tExpired = {}
	for id, entry in pairs(self.pending) do
		if (entry.deadline and now > entry.deadline) or (not entry.deadline and now > entry.queueDeadline) then
			tExpired[#tExpired + 1] = id
		end
	end
	table.sort(tExpired)
	for _, id in ipairs(tExpired) do
		local entry = self.pending[id]
		if entry then
			self.pending[id] = nil
			for i, queued in ipairs(self.outbox) do
				if queued.id == id then
					table.remove(self.outbox, i)
					break
				end
			end
			entry.callback({ ok = false, error = { code = "timeout", message = "The server did not answer in time." } })
		end
	end
	pace.waiting = #self.outbox
	if self.owner and self.owner.OnLinkPace then
		self.owner:OnLinkPace(pace)
	end
end
