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
---@return integer
local function generate_hash(input)
	local number = 0

	local sum = md5.sum

	while true do
		local hash = sum(input .. number)
		if hash:sub(1, 2) == "\0\0" and hash:byte(3) < 16 then
			return number
		end
		number = number + 1
		if number % 10000 == 0 then
			print(number)
		end
	end
end

if testing then
	for input, output in pairs(examples) do
		local result = generate_hash(input)
		print(string.format("Result: %i, Expected: %i\n", result, output))
	end
end

local input = "bgvyzdsv"
print("Now testing with: " .. input)
print("Part 1:", generate_hash(input))
