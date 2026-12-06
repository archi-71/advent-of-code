local function build_grid(input)
    local graph = {}
    for line in input:gmatch("([^\n]+)") do
        local light1, lights2 = line:match("(%d+)-(%d[,%d]*)")
        local connections1 = graph[light1] or {}
        for light2 in lights2:gmatch("(%d+)") do
            table.insert(connections1, light2)
            local connections2 = graph[light2] or {}
            table.insert(connections2, light1)
            graph[light2] = connections2
        end
        graph[light1] = connections1
    end
    local count = 0
    for _, light in pairs(graph) do
        count = count + 1
    end
    local grid_size = math.tointeger(math.sqrt(count))
    local frontier = {}
    local coords = {}
    for light, connections in pairs(graph) do
        if #connections == 2 then
            coords[light] = {x = 1, y = 1}
            table.insert(frontier, connections[1])
            coords[connections[1]] = {x = 1, y = 2}
            table.insert(frontier, connections[2])
            coords[connections[2]] = {x = 2, y = 1}
            break
        end
    end
    while #frontier > 0 do
        local light1 = table.remove(frontier, 1)
        local x1, y1 = coords[light1].x, coords[light1].y
        for _, light2 in ipairs(graph[light1]) do
            if not coords[light2] then
                table.insert(frontier, light2)
                local placed = false
                for _, light3 in ipairs(graph[light2]) do
                    if light3 ~= light1 and coords[light3] then
                        local x3, y3 = coords[light3].x, coords[light3].y
                        coords[light2] = {x = math.max(x1, x3), y = math.max(y1, y3)}
                        placed = true
                        break
                    end
                end
                if not placed then
                    if x1 == 1 then
                        coords[light2] = {x = x1, y = y1 + 1}
                    else
                        coords[light2] = {x = x1 + 1, y = y1}
                    end
                end
            end
        end
    end
    return coords, grid_size
end

local function part1(input)
    local coords, grid_size = build_grid(input)
    for light, coord in pairs(coords) do
        if coord.x == math.ceil(grid_size / 2) and coord.y == math.ceil(grid_size / 2) then
            return light
        end
    end
end

local function part2(input)
    local function transform(coord, size, rot, flip, offset)
        local x, y = coord.x, coord.y
        if flip == 1 then
            x = size - x + 1
        end
        for i = 1, rot do
            x, y = y, size - x + 1
        end
        return {x = x + offset.x, y = y + offset.y}
    end
    local coords, grid_size = build_grid(input)
    local target_coords = {["1"] = {x = 47, y = 30}, ["2"] = {x = 29, y = 59}, ["3"] = {x = 56, y = 35}}
    for rot = 0, 3 do
        for flip = 0, 1 do
            p1 = transform(coords["1"], grid_size, rot, flip, {x = 0, y = 0})
            local offset = {x = target_coords["1"].x - p1.x, y = target_coords["1"].y - p1.y}
            p2 = transform(coords["2"], grid_size, rot, flip, offset)
            p3 = transform(coords["3"], grid_size, rot, flip, offset)
            if p2.x == target_coords["2"].x and p2.y == target_coords["2"].y and p3.x == target_coords["3"].x and p3.y == target_coords["3"].y then
                local p2026 = transform(coords["2026"], grid_size, rot, flip, offset)
                return p2026.x .. "," .. p2026.y
            end
        end
    end
end

local file = io.open("input.txt", "r")
local input = file:read("*a")
file:close()

print("Part 1 Answer: " .. part1(input))
print("Part 2 Answer: " .. part2(input))