-- Roblox Developer Toolkit
-- Basic automated tests

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Toolkit = ReplicatedStorage:WaitForChild("RobloxDevToolkit")

local PartCounter = require(Toolkit.PartCounter)
local ModelAudit = require(Toolkit.ModelAudit)
local MapValidator = require(Toolkit.MapValidator)
local ProjectHealthAnalyzer = require(Toolkit.ProjectHealthAnalyzer)

local passed = 0
local failed = 0

local function test(name, callback)
    local success, result = pcall(callback)

    if success then
        passed += 1
        print("[PASS]", name)
    else
        failed += 1
        warn("[FAIL]", name, result)
    end
end

test("PartCounter counts parts", function()
    local folder = Instance.new("Folder")
    local part = Instance.new("Part")
    part.Parent = folder

    local count = PartCounter.Count(folder)
    folder:Destroy()

    assert(count == 1, "Expected PartCounter to count one part")
end)

test("ModelAudit reports anchored parts", function()
    local folder = Instance.new("Folder")
    local part = Instance.new("Part")
    part.Anchored = true
    part.Parent = folder

    local report = ModelAudit.Run(folder)
    folder:Destroy()

    assert(report.TotalParts == 1, "Expected one part")
    assert(report.AnchoredParts == 1, "Expected one anchored part")
end)

test("MapValidator detects missing objects", function()
    local folder = Instance.new("Folder")
    folder.Name = "TestMap"

    local report = MapValidator.Validate(folder, {"Roads", "Buildings"})
    folder:Destroy()

    assert(report.Valid == false, "Expected an invalid map")
    assert(#report.MissingRequiredObjects == 2, "Expected two missing objects")
end)

test("ProjectHealthAnalyzer counts parts and anchoring", function()
    local folder = Instance.new("Folder")

    local anchoredPart = Instance.new("Part")
    anchoredPart.Anchored = true
    anchoredPart.Parent = folder

    local unanchoredPart = Instance.new("Part")
    unanchoredPart.Anchored = false
    unanchoredPart.Parent = folder

    local report = ProjectHealthAnalyzer.Run(folder)
    folder:Destroy()

    assert(report.TotalParts == 2, "Expected two parts")
    assert(report.AnchoredParts == 1, "Expected one anchored part")
    assert(report.UnanchoredParts == 1, "Expected one unanchored part")
end)

test("ProjectHealthAnalyzer counts non-collidable parts", function()
    local folder = Instance.new("Folder")
    local part = Instance.new("Part")
    part.CanCollide = false
    part.Parent = folder

    local report = ProjectHealthAnalyzer.Run(folder)
    folder:Destroy()

    assert(report.NonCollidableParts == 1, "Expected one non-collidable part")
end)

test("ProjectHealthAnalyzer detects empty containers", function()
    local folder = Instance.new("Folder")
    local emptyModel = Instance.new("Model")
    emptyModel.Name = "EmptyModel"
    emptyModel.Parent = folder

    local emptyFolder = Instance.new("Folder")
    emptyFolder.Name = "EmptyFolder"
    emptyFolder.Parent = folder

    local report = ProjectHealthAnalyzer.Run(folder)
    folder:Destroy()

    assert(#report.EmptyModels == 1, "Expected one empty model")
    assert(#report.EmptyFolders == 1, "Expected one empty folder")
end)

test("ProjectHealthAnalyzer rejects a nil root", function()
    local success = pcall(function()
        ProjectHealthAnalyzer.Run(nil)
    end)

    assert(success == false, "Expected nil root to be rejected")
end)

print(string.format(
    "Toolkit tests completed: %d passed, %d failed.",
    passed,
    failed
))
