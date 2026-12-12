# Roblox Developer Toolkit

A small collection of reusable, read-only Luau utilities for inspecting and validating Roblox experiences.

The toolkit is intended for developers who want quick structural checks without modifying their place.

## Features

| Module | Purpose |
| --- | --- |
| [PartCounter](src/PartCounter.luau) | Counts `BasePart` instances, including the supplied root when it is a part. |
| [ModelAudit](src/ModelAudit.luau) | Reports part, anchoring, collision, script, and Model PrimaryPart statistics. |
| [MapValidator](src/MapValidator.luau) | Checks for required object names and empty Models. |
| [ProjectHealthAnalyzer](src/ProjectHealthAnalyzer.luau) | Summarizes hierarchy contents and flags items worth reviewing. |
| [InstanceFinder](src/InstanceFinder.luau) | Finds instances by exact name or class, including the supplied root. |

All utilities return information; they do not delete, reparent, or change properties on your game objects.

## Repository structure

```text
roblox-dev-toolkit/
├── src/
│   ├── PartCounter.luau
│   ├── ModelAudit.luau
│   ├── MapValidator.luau
│   ├── ProjectHealthAnalyzer.luau
│   └── InstanceFinder.luau
├── tests/
│   └── ToolkitTests.server.luau
├── examples/
│   └── BasicUsage.luau
├── docs/
│   ├── API_REFERENCE.md
│   └── ROBLOX_STUDIO_SETUP.md
├── CONTRIBUTING.md
├── CHANGELOG.md
└── README.md
```

## Installation

1. Download or clone this repository.
2. In Roblox Studio, create a Folder named `RobloxDevToolkit` inside `ReplicatedStorage`.
3. Create one ModuleScript per file in `src/`, using the file name without the `.luau` extension.
4. Copy each source file into its matching ModuleScript.
5. Require the modules from a Script or LocalScript as appropriate.

For detailed instructions, see [Roblox Studio Setup](docs/ROBLOX_STUDIO_SETUP.md).

## Quick start

Place the ModuleScripts in `ReplicatedStorage > RobloxDevToolkit`:

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Toolkit = ReplicatedStorage:WaitForChild("RobloxDevToolkit")

local PartCounter = require(Toolkit.PartCounter)
local InstanceFinder = require(Toolkit.InstanceFinder)

local map = workspace:WaitForChild("Map")

print("Parts in map:", PartCounter.Count(map))

local spawnLocations = InstanceFinder.FindByClass(map, "SpawnLocation")
print("Spawn locations:", #spawnLocations)
```

More examples and each function's return values are documented in [API Reference](docs/API_REFERENCE.md).

## Tests

The repository includes a Studio test script at [tests/ToolkitTests.server.luau](tests/ToolkitTests.server.luau).

To run it, place the Script in `ServerScriptService` and press **Play** in Studio. See the [setup guide](docs/ROBLOX_STUDIO_SETUP.md).

**Testing status:** Tests are provided but have not been confirmed as executed in Roblox Studio. Please run them in a test place before relying on the results.

## Compatibility

- Runtime: Roblox Studio / Roblox Luau.
- Dependencies: Roblox engine APIs only.
- The utilities are read-only with respect to the inspected hierarchy.
- Some findings, such as unanchored or non-collidable parts, may be intentional and should be reviewed in context.

## Contributing

Bug reports, documentation improvements, tests, and focused utilities are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

## License

MIT. See [LICENSE](LICENSE).
