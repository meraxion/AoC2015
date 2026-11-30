--[[--- Day 2: I Was Told There Would Be No Math ---

The elves are running low on wrapping paper, and so they need to submit an order for more. They have a list of the dimensions (length l, width w, and height h) of each present, and only want to order exactly as much as they need.

Fortunately, every present is a box (a perfect right rectangular prism), which makes calculating the required wrapping paper for each gift a little easier: find the surface area of the box, which is 2*l*w + 2*w*h + 2*h*l. The elves also need a little extra paper for each present: the area of the smallest side.]]
if arg[2] == "debug" then
	require("lldebugger").start()
end
local testing = true

local wrapping_examples = {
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
	for i, example in ipairs(wrapping_examples) do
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

--[[--- Part Two ---
The elves are also running low on ribbon. Ribbon is all the same width, so they only have to worry about the length they need to order, which they would again like to be exact.
The ribbon required to wrap a present is the shortest distance around its sides, or the smallest perimeter of any one face. Each present also requires a bow made out of ribbon as well; the feet of ribbon required for the perfect bow is equal to the cubic feet of volume of the present. Don't ask how they tie the bow, though; they'll never tell.]]

local ribbon_examples = {
	{
		input = { 2, 3, 4 },
		output = 34,
	},
	{
		input = { 1, 1, 10 },
		output = 14,
	},
}

---Calculates the wrapping required for the box, based on its dimensions
---@param l number
---@param w number
---@param h number
---@return number
local function calculate_ribbon(l, w, h)
	local perimeters = {}
	table.insert(perimeters, 2 * l + 2 * w)
	table.insert(perimeters, 2 * l + 2 * h)
	table.insert(perimeters, 2 * w + 2 * h)
	table.sort(perimeters)

	local volume = l * w * h
	return perimeters[1] + volume
end

if testing then
	for i, example in ipairs(ribbon_examples) do
		local result = calculate_ribbon(table.unpack(example.input))
		print(string.format("Result: %i, Expected: %i\n", result, example.output))
	end
end

---Calculates the required wrapping paper and ribbon for the whole bunch of packages from the file.
---@return integer, integer
local function process_gifts()
	local wrapping = 0
	local ribbon = 0
	for line in io.lines("2015/day2/day2.txt") do
		local numbers = process_line(line)
		local gift_wrapping = calculate_wrapping(table.unpack(numbers))
		local gift_ribbon = calculate_ribbon(table.unpack(numbers))
		wrapping = wrapping + gift_wrapping
		ribbon = ribbon + gift_ribbon
	end
	return wrapping, ribbon
end

local wrapping, ribbon = process_gifts()
print(string.format("Wrapping: %d, Ribbon: %d", wrapping, ribbon))
