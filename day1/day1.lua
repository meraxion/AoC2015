--[[Santa is trying to deliver presents in a large apartment building, but he can't find the right floor - the directions he got are a little confusing. He starts on the ground floor (floor 0) and then follows the instructions one character at a time.
An opening parenthesis, (, means he should go up one floor, and a closing parenthesis, ), means he should go down one floor.
The apartment building is very tall, and the basement is very deep; he will never find the top or bottom floors.
--]]

if arg[2] == "debug" then
	require("lldebugger").start()
end

local testing = true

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
---@return integer, integer
local function process_input(input)
	local count = 0
	local triggered = false
	local position = 0
	local first_basement_position = 0
	for letter in string.gmatch(input, ".") do
		if letter == "(" then
			count = count + 1
			position = position + 1
		elseif letter == ")" then
			count = count - 1
			position = position + 1

			if count < 0 and not triggered then
				first_basement_position = position
				triggered = true
			end
		end
	end
	return count, first_basement_position
end

if testing then
	for input, output in pairs(examples) do
		local result, _ = process_input(input)
		print(string.format("Result: %i, Expected: %i\n", result, output))
	end
end

io.input("2015/day1/day1.txt")
local text = io.read()
print(process_input(text))

--[[--- Part Two ---

Now, given the same instructions, find the position of the first character that causes him to enter the basement (floor -1). The first character in the instructions has position 1, the second character has position 2, and so on.

For example:
    ) causes him to enter the basement at character position 1.
    ()()) causes him to enter the basement at character position 5.
What is the position of the character that causes Santa to first enter the basement?
]]

-- I will just modify the same function a little bit to see if I can make this work
