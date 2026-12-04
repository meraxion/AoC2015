--[[
--- Part Two ---

Realizing the error of his ways, Santa has switched to a better model of determining whether a string is naughty or nice. None of the old rules apply, as they are all clearly ridiculous.

Now, a nice string is one with all of the following properties:

    It contains a pair of any two letters that appears at least twice in the string without overlapping, like xyxy (xy) or aabcdefgaa (aa), but not like aaa (aa, but it overlaps).
    It contains at least one letter which repeats with exactly one letter between them, like xyx, abcdefeghi (efe), or even aaa.
]]

local testing = true
local examples = {
	qjhvhtzxzqqjkmpb = true,
	xxyxx = true,
	uurcxstgmygtbstg = false,
	ieodomkazucvgmuy = false,
}

---comment
---@param str string
---@return boolean
local function check_string(str)
	local pairs = {}
	local double_skip = false
	local two_pairs = false

	local prev_letter = nil
	local prev2_letter = nil

	for letter in string.gmatch(str, ".") do
		if prev_letter then
			local pair = prev_letter .. letter
			if prev2_letter and (letter == prev2_letter) and (letter == prev_letter) then -- do nothing
			elseif pairs[pair] then
				pairs[pair] = pairs[pair] + 1
				two_pairs = true
			else
				pairs[pair] = 1
			end
		end

		if (letter == prev2_letter) and not (letter == prev_letter) then
			double_skip = true
		end
		-- print("Letter: " .. letter .. "\n")
		-- print(string.format("Previous Letter: %s\n", prev_letter))
		-- print(string.format("2-Previous letter: %s\n", prev2_letter))
		prev2_letter = prev_letter
		prev_letter = letter
	end
	return two_pairs and double_skip
end

if testing then
	for input, output in pairs(examples) do
		local result = check_string(input)
		print(string.format("Input: %s, Result: %s, Expected: %s\n", input, result, output))
	end
end

local number_nice = 0
io.input("2015/day5/day5.txt")
for line in io.lines() do
	if check_string(line) then
		number_nice = number_nice + 1
	end
end

print(number_nice)
