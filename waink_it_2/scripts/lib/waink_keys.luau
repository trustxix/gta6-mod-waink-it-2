-- WAiNK IT 2.0 without a controller. This file belongs in scripts/lib. Added in the trustxix fork (2.0.29-tx.1).
--
-- The scanner's buttons by way of the game's own actions, so that a keyboard and a mouse do as well, on whatever keys the player has set.
--   UP          INPUT_PHONE, which opens WAiNK while it is held
--   RB          every action the game has on that button on foot and in the phone: which of them WAiNK reads is not known
--   A, X, Y, B  the actions the lines at the bottom right are made of: the key a line shows is the key that works
-- now and edge hold the controller's buttons and these together. The game is only asked while the scanner, a camera or a job waits for an answer.

local Any = { version = 1, now = {}, edge = {} }

local LIST = {
	UP = { 0x4CF871D0 },
	RB = {
		0x7E29E406, 0x110AD1D2, 0x17BEC168, 0x91E9231C, 0x84B63514, 0xE4530F9E, 0xDE794E3E, 0x31219490, 0xB3F388BC, 0x8CF90A9D, 0x1ECA87D4, 0x970EED9E, 0x2B3CB3D5,
		0x36423803, 0x06052D11, 0x16F0C00F, 0x0EA7F792, 0x2BECBDEC, 0xDB8D69B8, 0x1F6D95E5, 0x7358E790, 0xBDB8D6F3, 0x5422A26E, 0x8BB791AC, 0xB3FAEC5A,
	},
	A = { 0x5181713D }, X = { 0xE3BF959B }, Y = { 0xD51B784F }, B = { 0x3B24C470, 0x308588E6, 0x156F7119 },
}
-- Keys that count by themselves: Q is what the PC layout has on RB, BACKSPACE on BACK.
local KEYS = { RB = "Q", B = "BACKSPACE" }
-- As the phone comes up it takes its keys over: one that was held then stays held until it is let go.
local STAY = { UP = { "UP", "MMB" } }
local PAD = { UP = "DPAD_UP" }
local PICK = { A = "1", X = "2", Y = "3" }

local kit, S, ctl, KEY = nil, nil, nil, nil
local last, at, turn, told, hinted = {}, {}, 0, 0, false

local function pressed(action)
	local ok, down = kit.call("PAD::IS_CONTROL_PRESSED", "i32,u32->b", 0, action)
	return ok and down == true
end

local function asked(b)
	if last[b] ~= nil and pressed(last[b]) then return true end
	local list = LIST[b]
	for i, action in ipairs(list) do -- the long list in four parts, one a tick
		if (#list <= 4 or i % 4 == turn) and action ~= last[b] and pressed(action) then
			last[b] = action
			if told < 12 then
				told = told + 1
				kit.log(b .. " comes by the game's action " .. string.format("0x%08X", action))
			end
			return true
		end
	end
	return false
end

-- Every tick, once the controller has been read.
Any.tick = function()
	Any.edge, turn = {}, (turn + 1) % 4
	local waits = S.waink == true or S.mode ~= nil or S.job ~= nil
	for b in pairs(LIST) do
		local pad = PAD[b] or b
		local down = ctl.now[pad] == true and not ctl.mute[pad]
		if not down and (waits or b == "UP") then
			down = asked(b) or KEYS[b] ~= nil and vise.input.is_down(KEYS[b]) == true
			if not down and Any.now[b] and STAY[b] ~= nil then
				for _, key in ipairs(STAY[b]) do down = down or vise.input.is_down(key) == true end
			end
		end
		-- One press can come by two ways, a tick or two apart.
		if down and not Any.now[b] and (b == "UP" or b == "RB" or S.clock - (at[b] or -9) > 0.25) then Any.edge[b] = true end
		if down then at[b] = S.clock end
		Any.now[b] = down
	end
end

-- Whether a line was picked just now: with its button, the key it shows, or its number. line: whether the game says that it was pressed.
Any.picked = function(b, line)
	if Any.edge[b] or vise.input.just_pressed(PICK[b]) then return true end
	if S.clock - (at[b] or -9) < 0.25 or not line(b) then return false end
	at[b] = S.clock
	return true
end

-- A keyboard has no sticks to try: said once, which keys look around.
Any.hint = function(mode)
	if hinted or ctl.pad then return end
	hinted = true
	local text = KEY.look_up .. " " .. KEY.look_left .. " " .. KEY.look_down .. " " .. KEY.look_right .. ": look around. "
	if mode == "cctv" then
		text = text .. KEY.fwd .. " " .. KEY.back .. ": zoom. "
	elseif mode == "drive" then
		text = text .. KEY.fwd .. " " .. KEY.left .. " " .. KEY.back .. " " .. KEY.right .. ": drive. "
	end
	pcall(vise.gameui.notice, "tip", "WAiNK IT", text .. "Backspace: leave.", nil, 8)
end

-- given: S, ctl, KEY, call and log of the mod.
Any.start = function(given)
	kit, S, ctl, KEY = given, given.S, given.ctl, given.KEY
	S.hint = Any.hint -- a camera is opened further up in the script than ctl is known
end

return Any
