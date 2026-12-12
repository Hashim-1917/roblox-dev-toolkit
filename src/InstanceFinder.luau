--[[
    Roblox Developer Toolkit
    InstanceFinder.luau

    Read-only helpers for finding Instances by name or class.
]]

local InstanceFinder = {}

local function validateRoot(root: Instance)
    assert(typeof(root) == "Instance", "InstanceFinder: root must be an Instance")
end

local function validateText(value: string, argumentName: string)
    assert(type(value) == "string" and value ~= "",
        "InstanceFinder: " .. argumentName .. " must be a non-empty string")
end

function InstanceFinder.FindByName(root: Instance, name: string): {Instance}
    validateRoot(root)
    validateText(name, "name")

    local matches = {}

    if root.Name == name then
        table.insert(matches, root)
    end

    for _, object in ipairs(root:GetDescendants()) do
        if object.Name == name then
            table.insert(matches, object)
        end
    end

    return matches
end

function InstanceFinder.FindByClass(root: Instance, className: string): {Instance}
    validateRoot(root)
    validateText(className, "className")

    local matches = {}

    if root:IsA(className) then
        table.insert(matches, root)
    end

    for _, object in ipairs(root:GetDescendants()) do
        if object:IsA(className) then
            table.insert(matches, object)
        end
    end

    return matches
end

function InstanceFinder.FindFirstByName(root: Instance, name: string): Instance?
    validateRoot(root)
    validateText(name, "name")

    if root.Name == name then
        return root
    end

    for _, object in ipairs(root:GetDescendants()) do
        if object.Name == name then
            return object
        end
    end

    return nil
end

return InstanceFinder
