local function find_coords(location, instructions)
    local instruction = instructions[location]
    if instruction.type == "at" then
        return {x = instruction.x, y = instruction.y}
    end
    if instruction.type == "from" then
        local coords = find_coords(instruction.l, instructions)
        return {x = coords.x + instruction.x, y = coords.y + instruction.y}
    end
    if instruction.type == "between" then
        local coords1 = find_coords(instruction.l1, instructions)
        local coords2 = find_coords(instruction.l2, instructions)
        return {x = math.floor((coords1.x + coords2.x) / 2), y = math.floor((coords1.y + coords2.y) / 2)}
    end
end

local function part1(input)
    local instructions = {}
    for line in input:gmatch("([^\n]+)") do
        local location, instruction = line:match("(.+) is (.+)")
        local x, y = instruction:match("at ([+-]?%d+),([+-]?%d+)")
        if x and y then
            instructions[location] = {type = "at", x = tonumber(x), y = tonumber(y)}
        end
        local x, y, l = instruction:match("([+-]?%d+),([+-]?%d+) from (.+)")
        if x and y and l then
            instructions[location] = {type = "from", x = tonumber(x), y = tonumber(y), l = l}
        end
        local l1, l2 = instruction:match("between (.+) and (.+)")
        if l1 and l2 then
            instructions[location] = {type = "between", l1 = l1, l2 = l2}
        end
    end
    local coords = find_coords("SHOVEL", instructions)
    return coords.x .. "," .. coords.y
end

local function part2(input)
    return -1
end

local file = io.open("input.txt", "r")
local input = file:read("*a")
file:close()

print("Part 1 Answer: " .. part1(input))
print("Part 2 Answer: " .. part2(input))