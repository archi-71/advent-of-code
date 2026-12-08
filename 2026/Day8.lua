local function solve(input, start_offset)
    local function find_char(index, seed)
        if index <= string.len(seed) then
            return seed:sub(index, index)
        end
        local step = (math.sqrt(8 * (index - string.len(seed)) + 1) - 1) / 2
        local new_index = math.ceil((math.ceil(step) - step) * math.ceil(step)) + math.ceil(step)
        return find_char(new_index, seed)
    end
    local seed = input:match("Seed: (%a+)")
    local start = input:match("Password start: (%d+)") + start_offset
    local length = input:match("Password length: (%d+)")
    local password = ""
    for i = start, start + length - 1 do
        password = password .. find_char(i, seed)
    end
    return password
end

local function part1(input)
    return solve(input, 0)
end

local function part2(input)
    return solve(input, 100000000000000)
end

local file = io.open("input.txt", "r")
local input = file:read("*a")
file:close()

print("Part 1 Answer: " .. part1(input))
print("Part 2 Answer: " .. part2(input))