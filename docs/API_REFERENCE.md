# API Reference

All modules are required from the folder where you installed them, for example:

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Toolkit = ReplicatedStorage:WaitForChild("RobloxDevToolkit")
local PartCounter = require(Toolkit.PartCounter)
```

The functions below inspect Instances and return values. They do not mutate the inspected hierarchy.

## PartCounter

### `PartCounter.Count(root: Instance): number`

Returns the number of `BasePart` descendants. If `root` itself is a `BasePart`, it is included.

```lua
local count = PartCounter.Count(workspace.Map)
print("Parts:", count)
```

## ModelAudit

### `ModelAudit.Run(root: Instance): table`

Returns these numeric fields:

- `TotalDescendants`
- `TotalParts`
- `AnchoredParts`
- `UnanchoredParts`
- `NonCollidableParts`
- `Scripts`
- `LocalScripts`
- `ModelsWithoutPrimaryPart`

Only descendants are included in these counts; the root itself is not included.

## MapValidator

### `MapValidator.Validate(root: Instance, requiredNames: {string}?): table`

Checks whether each requested name exists on the root or any descendant, and records empty Models.

Returned fields:

- `Valid`: false when one or more issues were found.
- `TotalObjects`: number of descendants scanned.
- `MissingRequiredObjects`: names not found.
- `EmptyModels`: full names of Models with no children.
- `Issues`: human-readable descriptions of missing names and empty Models.

Name matching is exact and case-sensitive. This checks whether a name exists anywhere in the hierarchy; it does not verify a specific parent path or uniqueness.

```lua
local report = MapValidator.Validate(workspace.Map, {"Roads", "Buildings"})
if not report.Valid then
    for _, issue in ipairs(report.Issues) do
        warn(issue)
    end
end
```

## ProjectHealthAnalyzer

### `ProjectHealthAnalyzer.Run(root: Instance): table`

Returns a structural summary with:

- `TotalObjects`
- `TotalParts`
- `AnchoredParts`
- `UnanchoredParts`
- `NonCollidableParts`
- `Scripts`
- `LocalScripts`
- `ModuleScripts`
- `EmptyModels`: full names of Models with no children.
- `EmptyFolders`: full names of Folders with no children.
- `Warnings`: human-readable review notes.

The analyzer scans descendants, not the root itself. Warnings are prompts for manual review, not proof of defects: unanchored and non-collidable parts are often intentional.

## InstanceFinder

### `InstanceFinder.FindByName(root: Instance, name: string): {Instance}`

Returns an array of every exact, case-sensitive name match. The root is included if its name matches.

### `InstanceFinder.FindByClass(root: Instance, className: string): {Instance}`

Returns an array of Instances for which `IsA(className)` is true. This supports superclass names such as `BasePart`. The root is included if it matches.

### `InstanceFinder.FindFirstByName(root: Instance, name: string): Instance?`

Returns the first exact name match in root-first, depth-first descendant order, or `nil` when no match exists.

All three functions require a valid Instance root and a non-empty string search argument.

## General notes

- Public functions that accept a root require a Roblox Instance and raise a clear argument error for other values.
- Counts in `ModelAudit` and `ProjectHealthAnalyzer` are descendant-only.
- `PartCounter` and `InstanceFinder` explicitly include the root when it matches.
- These tools are lightweight structural checks, not a replacement for profiling, gameplay testing, or security review.
- Run the included test script in Roblox Studio to validate behaviour in the Roblox runtime.
