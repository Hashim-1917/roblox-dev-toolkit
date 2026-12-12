
-- Roblox Developer Toolkit
-- Basic automated tests

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Toolkit = ReplicatedStorage:WaitForChild("RobloxDevToolkit")

local PartCounter = require(Toolkit.PartCounter)
local ModelAudit = require(Toolkit.ModelAudit)
local MapValidator = require(Toolkit.MapValidator)

local function test(name, callback)
    local success, result = pcall(callback)

    if success then
        print("[PASS]", name)
    else
        warn("[FAIL]", name, result)
    end
end

test("PartCounter counts parts", function()
    local folder = Instance.new("Folder")
    local part = Instance.new("Part")
    part.Parent = folder

    assert(PartCounter.Count(folder) == 1)

    folder:Destroy()
end)

test("ModelAudit reports parts", function()
    local folder = Instance.new("Folder")
    local part = Instance.new("Part")
    part.Parent = folder

    local report = ModelAudit.Run(folder)

    assert(report.TotalParts == 1)
    assert(report.AnchoredParts == 1)

    folder:Destroy()
end)

test("MapValidator detects missing objects", function()
    local folder = Instance.new("Folder")
    folder.Name = "TestMap"

    local report = MapValidator.Validate(
        folder,
        {"Roads", "Buildings"}
    )

    assert(report.Valid == false)
    assert(#report.MissingRequiredObjects == 2)

    folder:Destroy()
end)

print("Toolkit tests completed.")
