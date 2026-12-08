local function parse_line(line)
    local l, x, y = line:match("(%u+) is at ([%+%-]?%d+),([%+%-]?%d+)")
    if l then
        return {c = {[l] = 1}, x = tonumber(x), y = tonumber(y)}
    end
    local l, dx, dy, s = line:match("(%u+) is ([%+%-]?%d+),([%+%-]?%d+) from (%u+)")
    if l then
        return {c = {[l] = 1, [s] = -1}, x = tonumber(dx), y = tonumber(dy)}
    end
    local l, a, b = line:match("(%u+) is between (%u+) and (%u+)")
    if l then
        return {c = {[l] = 2, [a] = -1, [b] = -1}, x = 0, y = 0}
    end
end

local function solve_equations(equations, target)
    local basis = {}
    for _, eq in ipairs(equations) do
        local c = eq.c
        local x = eq.x
        local y = eq.y
        while true do
            local pivot = nil
            for name in pairs(c) do
                if basis[name] then
                    pivot = name
                    break
                end
            end
            if not pivot then
                break
            end
            local factor = c[pivot]
            local row = basis[pivot]
            for name, value in pairs(row.c) do
                local new_value =
                    (c[name] or 0) - factor * value
                if math.abs(new_value) == 0 then
                    c[name] = nil
                else
                    c[name] = new_value
                end
            end
            x = x - factor * row.x
            y = y - factor * row.y
        end
        local pivot = nil
        for name in pairs(c) do
            if name ~= target then
                pivot = name
                break
            end
        end
        if not pivot then
            if c[target] then
                pivot = target
            end
        end
        if pivot then
            local factor = c[pivot]
            for name, value in pairs(c) do
                c[name] = value / factor
            end
            basis[pivot] = {c = c, x = x / factor, y = y / factor}
        end
    end
    local result = basis[target]
    if not result then
        return nil
    end
    return result.x, result.y
end

local function solve(input, location)
    local equations = {}
    for line in io.lines("input.txt") do
        if line:match("%S") then
            table.insert(equations, parse_line(line))
        end
    end
    local x, y = solve_equations(equations, location)
    return math.tointeger(x) .. "," .. math.tointeger(y)
end

local function part1(input)
    return solve(input, "SHOVEL")
end

local function part2(input)
    return solve(input, "X")
end

local file = io.open("input.txt", "r")
local input = file:read("*a")
file:close()

print("Part 1 Answer: " .. part1(input))
print("Part 2 Answer: " .. part2(input))