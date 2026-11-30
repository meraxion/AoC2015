--[[Santa is trying to deliver presents in a large apartment building, but he can't find the right floor - the directions he got are a little confusing. He starts on the ground floor (floor 0) and then follows the instructions one character at a time.
An opening parenthesis, (, means he should go up one floor, and a closing parenthesis, ), means he should go down one floor.
The apartment building is very tall, and the basement is very deep; he will never find the top or bottom floors.
--]]

if arg[2] == "debug" then
	require("lldebugger").start()
end

local testing = false
local final = false

---@type table<string, integer>
local examples = {}
examples["(())"] = 0
examples["()()"] = 0
examples["((("] = 3
examples["(()(()("] = 3
examples["())"] = -1
examples["))("] = -1
examples[")))"] = -3
examples[")())())"] = -3

---@param input string
---@return integer
local function process_input(input)
	local count = 0
	for letter in string.gmatch(input, ".") do
		if letter == "(" then
			count = count + 1
		elseif letter == ")" then
			count = count - 1
		end
	end
	return count
end

-- ---@param input string
-- ---@param output integer
-- ---@return boolean
-- local function check_input(input, output)
-- 	return process_input(input) == output
-- end

if testing then
	for input, output in pairs(examples) do
		local result = process_input(input)
		print(string.format("Result: %i, Expected: %i\n", result, output))
	end
end

io.input("2015/day1/day1.txt")
local text = io.read()

print(process_input(text))
