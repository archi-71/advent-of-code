local function solve(input, comp)
    local freq = {}
    for k in string.gmatch(input, "([^\n]+)") do
        freq[k] = (freq[k] or 0) + 1
    end
    local sorted = {}
    for k, v in pairs(freq) do
        table.insert(sorted, {key = k, value = v})
    end
    table.sort(sorted, comp)
    return sorted[1].key * sorted[2].key * sorted[3].key
end

local function part1(input)
    return solve(input, function(a, b) return a.value > b.value end)
end

local function part2(input)
    return solve(input, function(a, b) return a.value < b.value end)
end

local file = io.open("input.txt", "r")
local input = file:read("*a")
file:close()

print("Part 1 Answer: " .. part1(input))
print("Part 2 Answer: " .. part2(input))