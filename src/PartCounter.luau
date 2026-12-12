--[[
    Roblox Developer Toolkit
    PartCounter.luau

    Counts BaseParts inside an Instance and its descendants.
]]

local PartCounter = {}

function PartCounter.Count(root: Instance): number
    assert(typeof(root) == "Instance", "PartCounter: root must be an Instance")

    local count = 0

    for _, descendant in ipairs(root:GetDescendants()) do
        if descendant:IsA("BasePart") then
            count += 1
        end
    end

    if root:IsA("BasePart") then
        count += 1
    end

    return count
end

return PartCounter
