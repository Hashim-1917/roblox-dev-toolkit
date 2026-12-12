--[[
    Roblox Developer Toolkit
    MapValidator.luau

    Performs read-only structural validation
    on Roblox map hierarchies.
]]

local MapValidator = {}

function MapValidator.Validate(root: Instance, requiredNames: {string}?)
    assert(typeof(root) == "Instance", "MapValidator: root must be an Instance")

    local report = {
        Valid = true,
        TotalObjects = 0,
        MissingRequiredObjects = {},
        EmptyModels = {},
        Issues = {},
    }

    local foundNames = {}

    for _, object in ipairs(root:GetDescendants()) do
        report.TotalObjects += 1
        foundNames[object.Name] = true

        if object:IsA("Model") and #object:GetChildren() == 0 then
            table.insert(report.EmptyModels, object:GetFullName())
        end
    end

    if requiredNames then
        for _, requiredName in ipairs(requiredNames) do
            if not foundNames[requiredName]
                and root.Name ~= requiredName then
                table.insert(
                    report.MissingRequiredObjects,
                    requiredName
                )
            end
        end
    end

    for _, name in ipairs(report.MissingRequiredObjects) do
        table.insert(
            report.Issues,
            "Missing required object: " .. name
        )
    end

    for _, name in ipairs(report.EmptyModels) do
        table.insert(
            report.Issues,
            "Empty model: " .. name
        )
    end

    report.Valid = #report.Issues == 0

    return report
end

return MapValidator
