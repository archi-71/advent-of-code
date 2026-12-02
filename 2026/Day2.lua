local waypoints = "roygbv"

local function part1(input)
    local total = 0
    local current = 1
    for waypoint in input:gmatch(".") do
        local next = waypoints:gmatch("()"..waypoint)()
        local distance = next - current
        if distance <= 0 then
            distance = distance + #waypoints
        end
        total = total + distance
        current = next
    end
    return total
end

local function part2(input)
    local freq = {}
    for waypoint in input:gmatch(".") do
        freq[waypoint] = (freq[waypoint] or 0) + 1
    end
    local total = 0
    local current = 1
    local waypoints_ordered = waypoints:sub(1, 1) .. waypoints:sub(2):reverse()
    for waypoint in waypoints_ordered:gmatch(".") do
        if freq[waypoint] then
            local next = waypoints:gmatch("()"..waypoint)()
            local distance = next - current
            if distance <= 0 then
                distance = distance + #waypoints
            end
            distance = distance + (freq[waypoint] - 1) * #waypoints
            total = total + distance
            current = next
        end
    end
    return total
end

local file = io.open("input.txt", "r")
local input = file:read("*a")
file:close()

print("Part 1 Answer: " .. part1(input))
print("Part 2 Answer: " .. part2(input))