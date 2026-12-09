local function parse_grid(input)
    local grid = {}
    for line in input:gmatch("([^\n]+)") do
        local row = {}
        for char in line:gmatch(".") do
            table.insert(row, char)
        end
        table.insert(grid, row)
    end
    return grid
end

traces = {["|"] = 2, ["-"] = 3, ["F"] = 5, ["7"] = 7, ["L"] = 11, ["J"] = 13}

tiles = {
    ["#"] = {["-1,0"] = false, ["1,0"] = false, ["0,-1"] = false, ["0,1"] = false},
    ["|"] = {["-1,0"] = true, ["1,0"] = true, ["0,-1"] = false, ["0,1"] = false},
    ["-"] = {["-1,0"] = false, ["1,0"] = false, ["0,-1"] = true, ["0,1"] = true},
    ["F"] = {["-1,0"] = false, ["1,0"] = true, ["0,-1"] = false, ["0,1"] = true},
    ["7"] = {["-1,0"] = false, ["1,0"] = true, ["0,-1"] = true, ["0,1"] = false},
    ["L"] = {["-1,0"] = true, ["1,0"] = false, ["0,-1"] = false, ["0,1"] = true},
    ["J"] = {["-1,0"] = true, ["1,0"] = false, ["0,-1"] = true, ["0,1"] = false},
}

local function part1(input)
    local grid = parse_grid(input)
    local changed
    repeat
        changed = false
        for i = 1, #grid do
            for j = 1, #grid[1] do
                if grid[i][j] == "." then
                    local candidates = {}
                    for trace, _ in pairs(traces) do
                        local valid = true
                        for dir, connected in pairs(tiles[trace]) do
                            x, y = dir:match("([%-]?%d),([%-]?%d)")
                            if i + x >= 1 and i + x <= #grid and j + y >= 1 and j + y <= #grid[1] then
                                local neighbour = grid[i + x][j + y]
                                local reverse_dir = -x .. "," .. -y
                                if neighbour ~= "." and connected ~= tiles[neighbour][reverse_dir] then
                                    valid = false
                                    break
                                end
                            elseif connected then
                                valid = false
                                break
                            end
                        end
                        if valid then
                             table.insert(candidates, trace)
                        end
                    end
                    if #candidates == 1 then
                        grid[i][j] = candidates[1]
                        changed = true
                    end
                end
            end
        end
    until not changed 
    local total = 0
    for i = 1, #grid do
        for j = 1, #grid[1] do
            local tile = grid[i][j]
            if tile ~= "#" and tile ~= "." then
                total = total + traces[tile] * (i + (j - 1) * 1000)
            end
        end
    end
    return total
end

local function part2(input)
    return 0
end

local file = io.open("input.txt", "r")
local input = file:read("*a")
file:close()

print("Part 1 Answer: " .. part1(input))
print("Part 2 Answer: " .. part2(input))