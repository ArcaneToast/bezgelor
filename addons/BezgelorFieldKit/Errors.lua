-----------------------------------------------------------------------------------------------
-- Bezgelor Field Kit: errors are caught, shown and reported, never swallowed.
--
-- Every function the client calls (timers, the ICComm channel's callbacks, events, window events,
-- slash commands, our hooks in the stock menus) runs through Errors.Call. An error there would
-- otherwise reach the client, whose dialog says only that an error happened in the addon, and
-- leave the addon half done. Caught here, it is:
--
--   * shown on the window's status line and in its tooltip ("Field Kit error: <message> at
--     <file:line>"), and printed to the Debug chat channel;
--   * sent to the server as a client.error request (it lands in bug_reports with the addon's
--     version, the stack and the step) when the channel is online;
--   * otherwise kept, the last five, in the addon's saved settings and sent after the next
--     hello the server answers.
--
-- The stack comes from debug.traceback. The client opens Lua's debug library with the others
-- (its library table at 0x140b50620: base, package, table, io, os, string, bit32, math, debug);
-- should it be missing, the report says so and carries no stack.
-----------------------------------------------------------------------------------------------

local FK = FieldKitCore
local Errors = {}
FK.Errors = Errors

local knKeep = 5 -- errors kept for the next hello
local knMessage = 300 -- characters of a message sent
local knStack = 1500 -- characters of a stack sent
local knStep = 80

Errors.tSaved = {} -- not yet sent: saved with the account's settings (OnSave)
Errors.tSeen = {} -- message and place -> the error's record, this session
Errors.strStep = nil -- what the addon was doing: the name of the call that is running
Errors.fnShow = nil -- set by the addon: show an error on the window
Errors.fnSend = nil -- set by the addon: send a record now, if online (returns true if it went)

local function pack(...)
	return { n = select("#", ...), ... }
end

local function cut(str, n)
	str = tostring(str or "")
	if #str > n then
		return str:sub(1, n - 3) .. "..."
	end
	return str
end

-- "Link.lua:123" from the file and line a Lua error message starts with (the chunk name may be a
-- path, or [string "..."]), and the message without them.
function Errors.Split(strError)
	local strFile, strLine, strRest = strError:match('^(.-):(%d+): (.*)$')
	if not strFile then
		return nil, strError
	end
	strFile = strFile:gsub('^%[string "(.*)"%]$', "%1")
	strFile = strFile:match("([^/\\]+)$") or strFile
	return strFile .. ":" .. strLine, strRest
end

local function traceback()
	if type(debug) ~= "table" or type(debug.traceback) ~= "function" then
		return nil
	end
	local strTrace = debug.traceback("", 3)
	if type(strTrace) == "string" then
		return (strTrace:gsub("^\n", ""))
	end
	return nil
end

-- The place of the function that raised a non-string error, when the debug library is there.
local function placeOf(nLevel)
	if type(debug) ~= "table" or type(debug.getinfo) ~= "function" then
		return nil
	end
	for nAt = nLevel, nLevel + 2 do -- past error() itself, a C function with no line
		local tInfo = debug.getinfo(nAt, "Sl")
		if type(tInfo) == "table" and tInfo.short_src and tInfo.currentline and tInfo.currentline > 0 then
			return (tInfo.short_src:match("([^/\\]+)$") or tInfo.short_src) .. ":" .. tInfo.currentline
		end
	end
	return nil
end

-- xpcall's handler: runs where the error was raised, so the stack is still there.
local function handler(err)
	local strWhere, strMessage
	if type(err) == "string" then
		strWhere, strMessage = Errors.Split(err)
	else
		strMessage = "a " .. type(err) .. " was raised: " .. tostring(err)
		strWhere = placeOf(3)
	end
	return { message = strMessage, where = strWhere, stack = traceback() }
end

-- Never let the reporting itself raise: what fails here is printed, then dropped.
local function safely(fn, ...)
	local bOk, strError = pcall(fn, ...)
	if not bOk and type(Print) == "function" then
		pcall(Print, "Bezgelor Field Kit: could not report an error: " .. tostring(strError))
	end
end

-- The record of an error (the same message at the same place counts up instead of piling up).
function Errors.Record(tCaught, strStep)
	local strKey = tostring(tCaught.where) .. "|" .. tostring(tCaught.message)
	local tRecord = Errors.tSeen[strKey]
	if tRecord then
		tRecord.count = tRecord.count + 1
		return tRecord, false
	end
	tRecord = {
		message = cut(tCaught.message, knMessage),
		where = tCaught.where,
		stack = tCaught.stack and cut(tCaught.stack, knStack) or nil,
		step = cut(strStep or "?", knStep),
		version = FK.Config.Version,
		debug = tCaught.stack ~= nil,
		count = 1,
		at = os.time(),
	}
	Errors.tSeen[strKey] = tRecord
	return tRecord, true
end

-- The short line for the status line.
function Errors.Line(tRecord)
	local strLine = "Field Kit error: " .. tRecord.message
	if tRecord.where then
		strLine = strLine .. " at " .. tRecord.where
	end
	return strLine
end

local function keep(tRecord)
	for _, t in ipairs(Errors.tSaved) do
		if t == tRecord then
			return
		end
	end
	table.insert(Errors.tSaved, tRecord)
	while #Errors.tSaved > knKeep do
		table.remove(Errors.tSaved, 1)
	end
end

-- An error caught (or reported by the addon itself): show it, then send it or keep it.
function Errors.Report(tCaught, strStep)
	if Errors.bReporting then
		return -- an error while reporting one: the first is enough
	end
	Errors.bReporting = true
	local tRecord, bNew = Errors.Record(tCaught, strStep)
	Errors.tLast = tRecord
	if type(Print) == "function" and bNew then
		safely(Print, "Bezgelor Field Kit: " .. Errors.Line(tRecord) .. " (" .. tRecord.step .. ")")
	end
	if Errors.fnShow then
		safely(Errors.fnShow, tRecord)
	end
	if bNew then
		keep(tRecord)
		if Errors.fnSend then
			safely(Errors.fnSend, tRecord)
		end
	end
	Errors.bReporting = false
end

-- The record went to the server and was filed: it need not be kept.
function Errors.Sent(tRecord)
	for i, t in ipairs(Errors.tSaved) do
		if t == tRecord then
			table.remove(Errors.tSaved, i)
			return
		end
	end
end

-- Run fn(...) as the step strStep; an error is reported and the call returns nothing.
function Errors.Call(strStep, fn, ...)
	local tArgs = pack(...)
	local strOuter = Errors.strStep
	Errors.strStep = strStep
	local tResult = pack(xpcall(function()
		return fn(unpack(tArgs, 1, tArgs.n))
	end, handler))
	Errors.strStep = strOuter
	if tResult[1] then
		return unpack(tResult, 2, tResult.n)
	end
	local tCaught = tResult[2]
	if type(tCaught) ~= "table" then
		tCaught = { message = tostring(tCaught) }
	end
	Errors.Report(tCaught, strStep)
end

-- fn wrapped so every call of it runs through Errors.Call.
function Errors.Guard(strStep, fn)
	return function(...)
		return Errors.Call(strStep, fn, ...)
	end
end

-- Wrap every method of t whose name starts with "On" (the names the client calls: events,
-- timers, window events, slash commands, the channel's callbacks).
function Errors.GuardHandlers(t, strPrefix)
	local tNames = {}
	for strName, fn in pairs(t) do
		if type(fn) == "function" and strName:match("^On") then
			tNames[#tNames + 1] = strName
		end
	end
	for _, strName in ipairs(tNames) do
		t[strName] = Errors.Guard((strPrefix or "") .. strName, t[strName])
	end
end

-- The errors to keep in the saved settings, and back from them.
function Errors.Save()
	local tOut = {}
	for i, t in ipairs(Errors.tSaved) do
		tOut[i] = t
	end
	return tOut
end

function Errors.Restore(tSaved)
	if type(tSaved) ~= "table" then
		return
	end
	for _, t in ipairs(tSaved) do
		if type(t) == "table" and type(t.message) == "string" then
			t.count = tonumber(t.count) or 1
			t.restored = true
			t.sending, t.sent = nil, nil -- saved while its request was out: send it again
			keep(t)
		end
	end
end
