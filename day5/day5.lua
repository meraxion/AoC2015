--[[--- Day 5: Doesn't He Have Intern-Elves For This? ---

Santa needs help figuring out which strings in his text file are naughty or nice.

A nice string is one with all of the following properties:

    It contains at least three vowels (aeiou only), like aei, xazegov, or aeiouaeiouaeiou.
    It contains at least one letter that appears twice in a row, like xx, abcdde (dd), or aabbccdd (aa, bb, cc, or dd).
    It does not contain the strings ab, cd, pq, or xy, even if they are part of one of the other requirements.
]]
local testing = false

local examples = {
	ugknbfddgicrmopn = true,
	aaa = true,
	jchzalrnumimnmhp = false,
	haegwjzuvuyypxyu = false,
	dvszwmarrgswjxmb = false,
}

local vowels = { "a", "e", "i", "o", "u" }

---comment
---@param letter string
---@return boolean
local function is_vowel(letter)
	for i, vowel in ipairs(vowels) do
		if letter == vowel then
			return true
		end
	end

	return false
end

---comment
---@param str string
---@return boolean
local function check_string(str)
	local vowel_count = 0
	local double_letter = false
	local specific_strings = false

	local previous_letter = nil

	for letter in string.gmatch(str, ".") do
		if is_vowel(letter) then
			vowel_count = vowel_count + 1
		end
		if double_letter == false then
			if letter == previous_letter then
				double_letter = true
			end
		end
		if previous_letter then
			local double = previous_letter .. letter
			if double == "ab" or double == "cd" or double == "pq" or double == "xy" then
				specific_strings = true
			end
		end
		previous_letter = letter
	end

	return (vowel_count >= 3) and double_letter and not specific_strings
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
