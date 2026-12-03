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

local function part1(input)
    local grid = parse_grid(input)
    local squares = 0
    for row = 1, #grid do
        for col = 1, #grid[row] do
            if grid[row][col] == "#" then
                for i = 1, #grid - math.max(row, col) do
                    if grid[row + i][col] == "#" and grid[row][col + i] == "#" and grid[row + i][col + i] == "#" then
                        squares = squares + 1
                    end
                end
            end
        end
    end
    return squares
end

local function part2(input)
    local grid = parse_grid(input)
    local squares = 0
    for row = 1, #grid do
        for col = 1, #grid[row] do
            if grid[row][col] == "#" then
                for i = 0, #grid - row do
                    for j = 1, #grid - col do
                        if row + i + j <= #grid then
                            if grid[row + i][col + j] == "#" and grid[row + j][col - i] == "#" and grid[row + i + j][col - i + j] == "#" then
                                squares = squares + 1
                            end
                        end
                    end
                end
            end
        end
    end
    return squares
end

local file = io.open("input.txt", "r")
local input = file:read("*a")
file:close()

print("Part 1 Answer: " .. part1(input))
print("Part 2 Answer: " .. part2(input))