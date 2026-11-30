if arg[2] == "debug" then
	require("lldebugger").start()
end

--[[--- Day 3: Perfectly Spherical Houses in a Vacuum ---

Santa is delivering presents to an infinite two-dimensional grid of houses.

He begins by delivering a present to the house at his starting location, and then an elf at the North Pole calls him via radio and tells him where to move next. Moves are always exactly one house to the north (^), south (v), east (>), or west (<). After each move, he delivers another present to the house at his new location.

However, the elf back at the north pole has had a little too much eggnog, and so his directions are a little off, and Santa ends up visiting some houses more than once. How many houses receive at least one present?]]

local testing = true
---@type table<string, integer>
local examples = {}
examples[">"] = 2
examples["^>v<"] = 4
examples["^v^v^v^v^v"] = 2

---comment
---@param line string
---@return table<table<integer>, integer>, integer
local function process_string(line)
	-- we start at position (0,0):
	local position = {}
	position.x = 0
	position.y = 0
	local unique_locations = 0
	local locations = {}
	-- record the first position before moving anywhere
	locations[position.x] = {}
	locations[position.x][position.y] = 1
	unique_locations = unique_locations + 1

	for letter in string.gmatch(line, ".") do
		if letter == "^" then
			position.y = position.y + 1
		elseif letter == "v" then
			position.y = position.y - 1
		elseif letter == "<" then
			position.x = position.x - 1
		elseif letter == ">" then
			position.x = position.x + 1
		end

		-- now we have a new position
		-- so we check to see if we have been at this position yet ...
		if not locations[position.x] then
			locations[position.x] = {}
		end
		if not locations[position.x][position.y] then
			locations[position.x][position.y] = 1
			unique_locations = unique_locations + 1
		else
			locations[position.x][position.y] = locations[position.x][position.y] + 1
		end
	end
	return locations, unique_locations
end

if testing then
	for input, output in pairs(examples) do
		local locations, unique_locations = process_string(input)
		print(string.format("Result: %i, Expected: %i\n", unique_locations, output))
	end
end

io.input("2015/day3/day3.txt")
local text = io.read()
local locs, uniques = process_string(text)
print(string.format("Number of unique locations: %d", uniques))
