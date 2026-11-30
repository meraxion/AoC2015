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

--[[--- Part Two ---

The next year, to speed up the process, Santa creates a robot version of himself, Robo-Santa, to deliver presents with him.

Santa and Robo-Santa start at the same location (delivering two presents to the same starting house), then take turns moving based on instructions from the elf, who is eggnoggedly reading from the same script as the previous year.
  
  This year, how many houses receive at least one present?]]

---comment
---@param line string
---@return table<table<integer>, integer>, integer
local function process_string_v2(line)
	local locations = {}
	local player = {}
	player[1] = {}
	player[2] = {}
	-- we start at position (0,0):
	for i = 1, 2 do
		player[i].x = 0
		player[i].y = 0
	end
	locations[player[1].x] = {}
	locations[player[1].x][player[1].y] = 2
	local current_player = 1
	local unique_locations = 0
	-- record the first position before moving anywhere
	unique_locations = unique_locations + 1

	for letter in string.gmatch(line, ".") do
		if letter == "^" then
			player[current_player].y = player[current_player].y + 1
		elseif letter == "v" then
			player[current_player].y = player[current_player].y - 1
		elseif letter == "<" then
			player[current_player].x = player[current_player].x - 1
		elseif letter == ">" then
			player[current_player].x = player[current_player].x + 1
		end

		-- now we have a new position
		-- so we check to see if we have been at this position yet ...
		if not locations[player[current_player].x] then
			locations[player[current_player].x] = {}
		end
		if not locations[player[current_player].x][player[current_player].y] then
			locations[player[current_player].x][player[current_player].y] = 1
			unique_locations = unique_locations + 1
		else
			locations[player[current_player].x][player[current_player].y] = locations[player[current_player].x][player[current_player].y]
				+ 1
		end
		current_player = 3 - current_player
	end
	return locations, unique_locations
end

local robo_examples = {}
robo_examples["^v"] = 3
robo_examples["^>v<"] = 3
robo_examples["^v^v^v^v^v"] = 11
if testing then
	print("testing")
	for input, output in pairs(robo_examples) do
		print(input)
		local locs, uniques = process_string_v2(input)
		print(string.format("Result: %i, Expected: %i\n", uniques, output))
	end
end

io.input("2015/day3/day3.txt")
local text2 = io.read()
local locs, uniques = process_string_v2(text2)
print(string.format("Number of unique locations: %d", uniques))
