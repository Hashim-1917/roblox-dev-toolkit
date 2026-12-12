
local PartCounter = require(
    game.ReplicatedStorage.RobloxDevToolkit.PartCounter
)

local ModelAudit = require(
    game.ReplicatedStorage.RobloxDevToolkit.ModelAudit
)

local workspaceMap = workspace:WaitForChild("Map")

print("Total parts:", PartCounter.Count(workspaceMap))

local report = ModelAudit.Run(workspaceMap)

for key, value in pairs(report) do
    print(key, value)
end
