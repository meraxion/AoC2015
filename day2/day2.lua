--[[--- Day 2: I Was Told There Would Be No Math ---

The elves are running low on wrapping paper, and so they need to submit an order for more. They have a list of the dimensions (length l, width w, and height h) of each present, and only want to order exactly as much as they need.

Fortunately, every present is a box (a perfect right rectangular prism), which makes calculating the required wrapping paper for each gift a little easier: find the surface area of the box, which is 2*l*w + 2*w*h + 2*h*l. The elves also need a little extra paper for each present: the area of the smallest side.]]
if arg[2] == "debug" then
	require("lldebugger").start()
end

local testing = true

local examples = {
	{
		input = { 2, 3, 4 },
		output = 58,
	},
	{
		input = { 1, 1, 10 },
		output = 43,
	},
}

---Calculates the wrapping required for the box, based on its dimensions
---@param l number
---@param w number
---@param h number
---@return number
local function calculate_wrapping(l, w, h)
	local sides = {}
	table.insert(sides, l * w)
	table.insert(sides, l * h)
	table.insert(sides, w * h)
	table.sort(sides)
	return 2 * l * w + 2 * w * h + 2 * h * l + sides[1]
end

if testing then
	for i, example in ipairs(examples) do
		local result = calculate_wrapping(table.unpack(example.input))
		print(string.format("Result: %i, Expected: %i\n", result, example.output))
	end
end

---returns the wrapping from the line.
---@param line string
---@return [integer, integer, integer]
local function process_line(line)
	local numbers = {}
	for letter in string.gmatch(line, "%d+") do
		table.insert(numbers, letter)
	end
	return numbers
end

---Calculates the required wrapping paper for the whole bunch of packages from the file.
---@return integer
local function process_gifts()
	local total = 0
	for line in io.lines("2015/day2/day2.txt") do
		local numbers = process_line(line)
		local square_footage = calculate_wrapping(table.unpack(numbers))
		total = total + square_footage
	end
	return total
end

print(process_gifts())
