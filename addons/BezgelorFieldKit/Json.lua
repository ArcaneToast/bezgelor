-----------------------------------------------------------------------------------------------
-- Bezgelor Field Kit: a small JSON encoder and decoder (Lua 5.1, no dependencies).
--
-- Encoding: nil is null, a table with keys 1..n (and nothing else) is an array, any other table
-- an object (an empty table is an object). The text is plain ASCII: control characters and every
-- character beyond ASCII are written as \u escapes (a byte that is not UTF-8 becomes U+FFFD), so
-- what the client sends always passes its text check. Decoding: objects and arrays become tables,
-- null becomes nil, \u escapes become UTF-8.
-----------------------------------------------------------------------------------------------

local FK = FieldKitCore
local Json = {}
FK.Json = Json

local escapes = {
	['"'] = '\\"', ["\\"] = "\\\\", ["\b"] = "\\b", ["\f"] = "\\f",
	["\n"] = "\\n", ["\r"] = "\\r", ["\t"] = "\\t",
}

local function unicodeEscape(code)
	if code < 0x10000 then
		return string.format("\\u%04x", code)
	end
	code = code - 0x10000
	return string.format("\\u%04x\\u%04x", 0xD800 + math.floor(code / 0x400), 0xDC00 + code % 0x400)
end

-- One UTF-8 sequence (a lead byte and its continuation bytes) as a \u escape.
local function escapeUtf8(seq)
	local b1 = seq:byte(1)
	local n = #seq
	local code
	if n == 2 and b1 >= 0xC2 and b1 <= 0xDF then
		code = (b1 - 0xC0) * 0x40 + (seq:byte(2) - 0x80)
	elseif n == 3 and b1 >= 0xE0 and b1 <= 0xEF then
		code = (b1 - 0xE0) * 0x1000 + (seq:byte(2) - 0x80) * 0x40 + (seq:byte(3) - 0x80)
		if code < 0x800 or (code >= 0xD800 and code <= 0xDFFF) then
			code = nil
		end
	elseif n == 4 and b1 >= 0xF0 and b1 <= 0xF4 then
		code = (b1 - 0xF0) * 0x40000 + (seq:byte(2) - 0x80) * 0x1000 + (seq:byte(3) - 0x80) * 0x40 + (seq:byte(4) - 0x80)
		if code < 0x10000 or code > 0x10FFFF then
			code = nil
		end
	end
	if not code then
		-- Not UTF-8: one replacement character per byte.
		return string.rep("\\ufffd", n)
	end
	return unicodeEscape(code)
end

local function encodeString(s)
	s = s:gsub('[%c"\\]', function(c)
		return escapes[c] or string.format("\\u%04x", c:byte())
	end)
	-- A lead byte with its continuation bytes, then any stray continuation byte.
	s = s:gsub("[\192-\255][\128-\191]*", escapeUtf8)
	s = s:gsub("[\128-\191]", "\\ufffd")
	return '"' .. s .. '"'
end

local function isArray(t)
	local n = 0
	for k in pairs(t) do
		if type(k) ~= "number" or k < 1 or math.floor(k) ~= k then
			return false
		end
		n = n + 1
	end
	return n > 0 and n == #t
end

local encodeValue

local function encodeTable(t, depth)
	if depth > 32 then
		error("Json.Encode: nested too deep")
	end
	local parts = {}
	if isArray(t) then
		for i = 1, #t do
			parts[i] = encodeValue(t[i], depth + 1)
		end
		return "[" .. table.concat(parts, ",") .. "]"
	end
	local keys = {}
	for k in pairs(t) do
		keys[#keys + 1] = tostring(k)
	end
	table.sort(keys)
	for _, k in ipairs(keys) do
		local v = t[k]
		if v == nil then
			v = t[tonumber(k)]
		end
		parts[#parts + 1] = encodeString(k) .. ":" .. encodeValue(v, depth + 1)
	end
	return "{" .. table.concat(parts, ",") .. "}"
end

encodeValue = function(v, depth)
	local kind = type(v)
	if kind == "nil" then
		return "null"
	elseif kind == "boolean" then
		return v and "true" or "false"
	elseif kind == "number" then
		if v ~= v or v == math.huge or v == -math.huge then
			return "null"
		elseif math.floor(v) == v and math.abs(v) < 2 ^ 53 then
			return string.format("%d", v)
		end
		return string.format("%.14g", v)
	elseif kind == "string" then
		return encodeString(v)
	elseif kind == "table" then
		return encodeTable(v, depth)
	end
	error("Json.Encode: cannot encode a " .. kind)
end

function Json.Encode(value)
	return encodeValue(value, 0)
end

-- Decoding ---------------------------------------------------------------------------------------

local function decodeError(str, pos, what)
	error(string.format("Json.Decode: %s at character %d", what, pos), 0)
end

local function skip(str, pos)
	return str:find("[^ \t\r\n]", pos) or #str + 1
end

local function utf8(code)
	if code < 0x80 then
		return string.char(code)
	elseif code < 0x800 then
		return string.char(0xC0 + math.floor(code / 0x40), 0x80 + code % 0x40)
	elseif code < 0x10000 then
		return string.char(0xE0 + math.floor(code / 0x1000), 0x80 + math.floor(code / 0x40) % 0x40, 0x80 + code % 0x40)
	end
	return string.char(0xF0 + math.floor(code / 0x40000), 0x80 + math.floor(code / 0x1000) % 0x40,
		0x80 + math.floor(code / 0x40) % 0x40, 0x80 + code % 0x40)
end

local unescapes = { b = "\b", f = "\f", n = "\n", r = "\r", t = "\t", ['"'] = '"', ["\\"] = "\\", ["/"] = "/" }

local function decodeString(str, pos)
	-- pos is at the opening quote
	local out = {}
	local i = pos + 1
	while true do
		local c = str:sub(i, i)
		if c == "" then
			decodeError(str, pos, "unterminated string")
		elseif c == '"' then
			return table.concat(out), i + 1
		elseif c == "\\" then
			local e = str:sub(i + 1, i + 1)
			if e == "u" then
				local hex = str:sub(i + 2, i + 5)
				local code = tonumber(hex, 16)
				if not code or #hex < 4 then
					decodeError(str, i, "bad \\u escape")
				end
				i = i + 6
				if code >= 0xD800 and code <= 0xDBFF and str:sub(i, i + 1) == "\\u" then
					local low = tonumber(str:sub(i + 2, i + 5), 16)
					if low and low >= 0xDC00 and low <= 0xDFFF then
						code = 0x10000 + (code - 0xD800) * 0x400 + (low - 0xDC00)
						i = i + 6
					end
				end
				out[#out + 1] = utf8(code)
			elseif unescapes[e] then
				out[#out + 1] = unescapes[e]
				i = i + 2
			else
				decodeError(str, i, "bad escape")
			end
		else
			local j = str:find('["\\]', i) or #str + 1
			out[#out + 1] = str:sub(i, j - 1)
			i = j
		end
	end
end

local decodeValue

local function decodeArray(str, pos, depth)
	local out = {}
	pos = skip(str, pos + 1)
	if str:sub(pos, pos) == "]" then
		return out, pos + 1
	end
	local n = 0
	while true do
		local value
		value, pos = decodeValue(str, pos, depth + 1)
		n = n + 1
		out[n] = value
		pos = skip(str, pos)
		local c = str:sub(pos, pos)
		if c == "]" then
			return out, pos + 1
		elseif c ~= "," then
			decodeError(str, pos, "expected , or ]")
		end
		pos = skip(str, pos + 1)
	end
end

local function decodeObject(str, pos, depth)
	local out = {}
	pos = skip(str, pos + 1)
	if str:sub(pos, pos) == "}" then
		return out, pos + 1
	end
	while true do
		if str:sub(pos, pos) ~= '"' then
			decodeError(str, pos, "expected a key")
		end
		local key
		key, pos = decodeString(str, pos)
		pos = skip(str, pos)
		if str:sub(pos, pos) ~= ":" then
			decodeError(str, pos, "expected :")
		end
		local value
		value, pos = decodeValue(str, skip(str, pos + 1), depth + 1)
		out[key] = value
		pos = skip(str, pos)
		local c = str:sub(pos, pos)
		if c == "}" then
			return out, pos + 1
		elseif c ~= "," then
			decodeError(str, pos, "expected , or }")
		end
		pos = skip(str, pos + 1)
	end
end

decodeValue = function(str, pos, depth)
	if depth > 32 then
		decodeError(str, pos, "nested too deep")
	end
	pos = skip(str, pos)
	local c = str:sub(pos, pos)
	if c == "{" then
		return decodeObject(str, pos, depth)
	elseif c == "[" then
		return decodeArray(str, pos, depth)
	elseif c == '"' then
		return decodeString(str, pos)
	elseif str:sub(pos, pos + 3) == "true" then
		return true, pos + 4
	elseif str:sub(pos, pos + 4) == "false" then
		return false, pos + 5
	elseif str:sub(pos, pos + 3) == "null" then
		return nil, pos + 4
	end
	local number = str:match("^-?%d+%.?%d*[eE]?[-+]?%d*", pos)
	if number and number ~= "" and tonumber(number) then
		return tonumber(number), pos + #number
	end
	decodeError(str, pos, "unexpected character")
end

-- Returns the value, or nil and an error message.
function Json.Decode(str)
	if type(str) ~= "string" then
		return nil, "Json.Decode: not a string"
	end
	local ok, value, pos = pcall(decodeValue, str, 1, 0)
	if not ok then
		return nil, value
	end
	if skip(str, pos) <= #str then
		return nil, "Json.Decode: text after the value"
	end
	return value
end
