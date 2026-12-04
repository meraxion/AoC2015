--[[
--- Day 6: Probably a Fire Hazard ---

Because your neighbors keep defeating you in the holiday house decorating contest year after year, you've decided to deploy one million lights in a 1000x1000 grid.

Furthermore, because you've been especially nice this year, Santa has mailed you instructions on how to display the ideal lighting configuration.

Lights in your grid are numbered from 0 to 999 in each direction; the lights at each corner are at 0,0, 0,999, 999,999, and 999,0. The instructions include whether to turn on, turn off, or toggle various inclusive ranges given as coordinate pairs. Each coordinate pair represents opposite corners of a rectangle, inclusive; a coordinate pair like 0,0 through 2,2 therefore refers to 9 lights in a 3x3 square. The lights all start turned off.

To defeat your neighbors this year, all you have to do is set up your lights by doing the instructions Santa sent you in order.

After following the instructions, how many lights are lit?]]

N = 1000
M = 1000

local testing = true

local examples = {}
examples["turn on 0,0 through 999,999"] = 1000 * 1000
examples["toggle 0,0 through 999,0"] = 1000
examples["toggle 0,0 through 0,999"] = 1000
examples["toggle 0,0 through 999, 999"] = 1000 * 1000
examples["toggle 0,0 through 0,0"] = 1
examples["turn off 499,499 through 500, 500"] = 0

---comment
---@param mt table
---@param x1 integer
---@param y1 integer
---@param x2 integer
---@param y2 integer
---@return table
local function turn_on_lights(mt, x1, y1, x2, y2)
	for i = x1, x2 do
		for j = y1, y2 do
			mt[i * M + j] = 1
		end
	end
	return mt
end

---comment
---@param mt table
---@param x1 integer
---@param y1 integer
---@param x2 integer
---@param y2 integer
---@return table
local function toggle_lights(mt, x1, y1, x2, y2)
	for i = x1, x2 do
		for j = y1, y2 do
			if mt[i * M + j] then
				mt[i * M + j] = 1 - mt[i * M + j]
			else
				mt[i * M + j] = 1
			end
		end
	end
	return mt
end

---comment
---@param mt table
---@param x1 integer
---@param y1 integer
---@param x2 integer
---@param y2 integer
---@return table
local function turn_off_lights(mt, x1, y1, x2, y2)
	for i = x1, x2 do
		for j = y1, y2 do
			mt[i * M + j] = 0
		end
	end
	return mt
end

---comment
---@param str string
---@return function
---@return integer
---@return integer
---@return integer
---@return integer
local function parse_string(str)
	local coords = {}
	local fn = nil

	if string.find(str, "turn on") then
		fn = turn_on_lights
	elseif string.find(str, "turn off") then
		fn = turn_off_lights
	elseif string.find(str, "toggle") then
		fn = toggle_lights
	end

	for _str in string.gmatch(str, "%d+") do
		table.insert(coords, _str)
	end
	return fn, coords[1], coords[2], coords[3], coords[4]
end

local function count_lights(mt, str)
	local fn, x1, y1, x2, y2 = parse_string(str)
	-- print(string.format("x1: %d, y1: %d, x2: %d, y2: %d\n", x1, y1, x2, y2))
	mt = fn(mt, x1, y1, x2, y2)
	local n = 0

	for i, entry in pairs(mt) do
		n = n + entry
	end

	return n
end

print(turn_on_lights)
print(turn_off_lights)
print(toggle_lights)

if testing then
	for input, output in pairs(examples) do
		local mt = {}
		local result = count_lights(mt, input)
		print(string.format("Input: %s, Result: %s, Expected: %s\n", input, result, output))
	end
end

io.input("2015/day6/day6.txt")
local mt = {}
for line in io.lines() do
	count_lights(mt, line)
end
local n = 0
for i, entry in pairs(mt) do
	n = n + entry
end
print(n)
