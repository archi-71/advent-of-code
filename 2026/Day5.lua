local function use_button(val, button)
    local num = button:match("%[(%d)%]")
    if num then
        return tonumber(tostring(val) .. num)
    end
    local mul = button:match("%[%*(%d)%]")
    if mul then
        return val * tonumber(mul)
    end
    local div = button:match("%[%/(%d)%]")
    if div then
        return val // tonumber(div)
    end
    local old, new = button:match("%[(%d)->(%d)%]")
    if old and new then
        return tonumber((tostring(val):gsub(old, new)))
    end
    if button == "[oct]" then
        return tonumber(string.format("%o", val))
    end
    if button == "[bksp]" then
        if val < 10 then
            return 0
        end
        return tonumber(tostring(val):sub(1, -2))
    end
end

local function part1(input)
    buttons = {}
    for button in input:gmatch("([^ ]+)") do
        table.insert(buttons, button)
    end
    local total = 0
    local frontier = {0}
    local visited = {[0] = true}
    for i = 1, 3 do
        new_frontier = {}
        for _, val in ipairs(frontier) do
            for _, button in ipairs(buttons) do
                new_val = use_button(val, button)
                if not visited[new_val] then
                    visited[new_val] = true
                    total = total + new_val
                    table.insert(new_frontier, new_val)
                end
            end
        end
        frontier = new_frontier
    end
    return total
end

local function part2(input)
    buttons = {}
    for button in input:gmatch("([^ ]+)") do
        table.insert(buttons, button)
    end
    local total = 0
    local frontier = {0}
    local visited = {[0] = true}
    while #frontier > 0 do
        local val = table.remove(frontier, 1)
        for _, button in ipairs(buttons) do
            new_val = use_button(val, button)
            if new_val <= 9999 and not visited[new_val] then
                visited[new_val] = true
                total = total + new_val
                table.insert(frontier, new_val)
            end
        end
    end
    return total
end

local file = io.open("input.txt", "r")
local input = file:read("*a")
file:close()

print("Part 1 Answer: " .. part1(input))
print("Part 2 Answer: " .. part2(input))