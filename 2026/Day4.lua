local function part1(input)
    total = 0
    for line in input:gmatch("([^\n]+)") do
        local code = {}
        for char in line:gmatch(".") do
            table.insert(code, char)
        end
        for len = 1, #code do
            local valid = true
            for i = 1, len do
                local char = code[i]
                local j = 0
                while i + j <= #code do
                    if code[i + j] ~= "?" then
                        if char == "?" then
                            char = code[i + j]
                        end
                        if code[i + j] ~= char then
                            valid = false
                            break
                        end
                    end
                    j = j + len
                end
                if not valid then
                    break
                end
            end
            if valid then
                total = total + len
                break
            end
        end
    end
    return total
end

local function part2(input)
    return part1(input:gsub("\n", ""))
end

local file = io.open("input.txt", "r")
local input = file:read("*a")
file:close()

print("Part 1 Answer: " .. part1(input))
print("Part 2 Answer: " .. part2(input))