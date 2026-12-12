--[[
    Roblox Developer Toolkit
    ProjectHealthAnalyzer.luau

    Read-only structural and configuration audit for an Instance hierarchy.
]]

local ProjectHealthAnalyzer = {}

function ProjectHealthAnalyzer.Run(root: Instance)
    assert(typeof(root) == "Instance", "ProjectHealthAnalyzer: root must be an Instance")

    local report = {
        TotalObjects = 0,
        TotalParts = 0,
        AnchoredParts = 0,
        UnanchoredParts = 0,
        NonCollidableParts = 0,
        Scripts = 0,
        LocalScripts = 0,
        ModuleScripts = 0,
        EmptyModels = {},
        EmptyFolders = {},
        Warnings = {},
    }

    for _, object in ipairs(root:GetDescendants()) do
        report.TotalObjects += 1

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
        elseif object:IsA("ModuleScript") then
            report.ModuleScripts += 1
        elseif object:IsA("Model") and #object:GetChildren() == 0 then
            table.insert(report.EmptyModels, object:GetFullName())
        elseif object:IsA("Folder") and #object:GetChildren() == 0 then
            table.insert(report.EmptyFolders, object:GetFullName())
        end
    end

    if report.UnanchoredParts > 0 then
        table.insert(report.Warnings,
            string.format("Found %d unanchored parts.", report.UnanchoredParts))
    end

    if report.NonCollidableParts > 0 then
        table.insert(report.Warnings,
            string.format("Found %d non-collidable parts.", report.NonCollidableParts))
    end

    if #report.EmptyModels > 0 then
        table.insert(report.Warnings,
            string.format("Found %d empty models.", #report.EmptyModels))
    end

    if #report.EmptyFolders > 0 then
        table.insert(report.Warnings,
            string.format("Found %d empty folders.", #report.EmptyFolders))
    end

    return report
end

return ProjectHealthAnalyzer
