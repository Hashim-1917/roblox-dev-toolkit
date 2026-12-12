--[[
    Roblox Developer Toolkit
    ModelAudit.luau

    Inspects a Roblox Instance and returns
    a structured audit report.
]]

local ModelAudit = {}

function ModelAudit.Run(root: Instance)
    assert(typeof(root) == "Instance", "ModelAudit: root must be an Instance")

    local report = {
        TotalDescendants = 0,
        TotalParts = 0,
        AnchoredParts = 0,
        UnanchoredParts = 0,
        NonCollidableParts = 0,
        Scripts = 0,
        LocalScripts = 0,
        ModelsWithoutPrimaryPart = 0,
    }

    for _, object in ipairs(root:GetDescendants()) do
        report.TotalDescendants += 1

        if object:IsA("BasePart") then
            report.TotalParts += 1

            if object.Anchored then
                report.AnchoredParts += 1
            else
                report.UnanchoredParts += 1
            end

            if not object.CanCollide then
                report.NonCollidableParts += 1
            end

        elseif object:IsA("Script") then
            report.Scripts += 1

        elseif object:IsA("LocalScript") then
            report.LocalScripts += 1

        elseif object:IsA("Model") then
            if object.PrimaryPart == nil then
                report.ModelsWithoutPrimaryPart += 1
            end
        end
    end

    return report
end

return ModelAudit
