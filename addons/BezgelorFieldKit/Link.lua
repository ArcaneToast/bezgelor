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
	return self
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

-- Called once the character is in the world, and again by Retry.
function Link:Start()
	if not self.timer then
		self.timer = ApolloTimer.Create(1.0, true, "OnTick", self)
	end
	self.attempts = 0
	self:Join()
end

function Link:Retry()
	self.channel = nil
	self:SetState("connecting")
	self:Start()
end

function Link:Join()
	self.attempts = self.attempts + 1
	self.joinDeadline = FK.Now() + Config.JoinTimeout * 1000
	self:SetState("connecting")

	local global = 1
	if ICCommLib.CodeEnumICCommChannelType and ICCommLib.CodeEnumICCommChannelType.Global then
		global = ICCommLib.CodeEnumICCommChannelType.Global
	end

	local bOk, channel = pcall(ICCommLib.JoinChannel, Config.ChannelName, global)
	self.channel = bOk and channel or nil
	if not self.channel then
		self:SetState("offline", "The game would not open the channel.")
		return
	end
	self.channel:SetJoinResultFunction("OnJoinResult", self)
	self.channel:SetReceivedMessageFunction("OnMessage", self)
end

function Link:OnJoinResult(channel, eResult)
	local join = 5
	if ICCommLib.CodeEnumICCommJoinResult and ICCommLib.CodeEnumICCommJoinResult.Join then
		join = ICCommLib.CodeEnumICCommJoinResult.Join
	end
	if eResult ~= join then
		self.joinDeadline = nil
		self:SetState("offline", "This server does not offer the Field Kit.")
		return
	end
	self.joinDeadline = nil
	self:SendHello()
end

function Link:SendHello()
	self:Request("hello", { addon = Config.DisplayName, version = Config.Version, protocols = Config.Protocols }, function(reply)
		if reply.ok then
			self.hello = reply.data or {}
			self:SetState("online", self.hello.character)
		elseif reply.error and reply.error.code == "unsupported_version" then
			self:SetState("outdated", "This server speaks another version of the Field Kit. Update the addon.")
		else
			self:SetState("offline", reply.error and reply.error.message)
		end
	end, Config.RequestTimeout, true)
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
	local sent = self.channel:SendMessage(text)
	if not sent or sent == 0 then
		self.pending[id] = nil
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

	if self.joinDeadline and now > self.joinDeadline then
		self.joinDeadline = nil
		if self.attempts < Config.JoinAttempts then
			self:Join()
		else
			self:SetState("offline", "The server did not answer. Bug reports go through the game's own report instead.")
		end
	end

	for id, entry in pairs(self.pending) do
		if now > entry.deadline then
			self.pending[id] = nil
			entry.callback({ ok = false, error = { code = "timeout", message = "The server did not answer in time." } })
		end
	end
end
