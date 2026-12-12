--[[
    Roblox Developer Toolkit
    BasicUsage.luau

    Place this Script in ServerScriptService after installing the
    toolkit ModuleScripts in ReplicatedStorage > RobloxDevToolkit.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Toolkit = ReplicatedStorage:WaitForChild("RobloxDevToolkit")

local PartCounter = require(Toolkit.PartCounter)
local ModelAudit = require(Toolkit.ModelAudit)
local MapValidator = require(Toolkit.MapValidator)
local ProjectHealthAnalyzer = require(Toolkit.ProjectHealthAnalyzer)
local InstanceFinder = require(Toolkit.InstanceFinder)

local map = workspace:WaitForChild("Map")

-- Count all BaseParts in the map hierarchy.
print("Part count:", PartCounter.Count(map))

-- Print a structured audit report.
local modelReport = ModelAudit.Run(map)
print("Model audit - total parts:", modelReport.TotalParts)
print("Model audit - models without PrimaryPart:", modelReport.ModelsWithoutPrimaryPart)

-- Find objects by name or class.
local spawnLocations = InstanceFinder.FindByClass(map, "SpawnLocation")
print("Spawn locations:", #spawnLocations)

local namedBuildings = InstanceFinder.FindByName(map, "Building")
print('Objects named "Building":', #namedBuildings)

-- Replace these names with the required top-level or nested names in your map.
local mapReport = MapValidator.Validate(map, {"Buildings", "Roads"})
print("Map valid:", mapReport.Valid)

for _, issue in ipairs(mapReport.Issues) do
    warn("[MapValidator]", issue)
end

-- Review structural findings. Unanchored and non-collidable parts
-- are not automatically errors; they may be intentional gameplay objects.
local healthReport = ProjectHealthAnalyzer.Run(map)
print("Project objects:", healthReport.TotalObjects)
print("Unanchored parts to review:", healthReport.UnanchoredParts)
print("Non-collidable parts to review:", healthReport.NonCollidableParts)

for _, warning in ipairs(healthReport.Warnings) do
    warn("[ProjectHealthAnalyzer]", warning)
end
