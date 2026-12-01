if arg[2] == "debug" then
	require("lldebugger").start()
end

local md5 = require("2015.day4.md5")

--[[Santa needs help mining some AdventCoins (very similar to bitcoins) to use as gifts for all the economically forward-thinking little girls and boys.

To do this, he needs to find MD5 hashes which, in hexadecimal, start with at least five zeroes. The input to the MD5 hash is some secret key (your puzzle input, given below) followed by a number in decimal. To mine AdventCoins, you must find Santa the lowest positive number (no leading zeroes: 1, 2, 3, ...) that produces such a hash.]]

local testing = true
local examples = {}
examples["abcdef"] = "609043"
examples["pqrstuv"] = "1048970"

---Using the input 'input' generate md5 hashes until finding a hash which has '00000' as its first five symbols.
---@param input string
---@param seed integer
---@param target function
---@return integer
local function generate_hash(seed, input, target)
	-- for part 2, start from the part 1 answer
	local number = seed

	local sum = md5.sumhexa

	while true do
		local hash = sum(input .. number)
		if target(hash) then
			print(hash)
			return number
		end
		number = number + 1
		if number % 10000 == 0 then
			print(number)
		end
	end
end

---comment
---@param hash string
---@return boolean
local function p1check(hash)
	return string.match(hash, "^00000")
end

if testing then
	for input, output in pairs(examples) do
		local result = generate_hash(0, input, p1check)
		print(string.format("Result: %i, Expected: %i\n", result, output))
	end
end

local input = "bgvyzdsv"
print("Now testing with: " .. input)
local p1result = generate_hash(0, input, p1check)
print("Part 1:", p1result)

---comment
---@param hash string
---@return boolean
local function p2check(hash)
	return string.match(hash, "^000000")
end

local p2result = generate_hash(p1result, input, p2check)
print("Part 2: ", p2result)

--
-- 000001
-- 0000
-- 1111
-- 0000001
-- 16 = 10000
-- 15 = 01111
