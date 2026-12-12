# Roblox Developer Toolkit

A collection of reusable Luau utilities designed to help Roblox developers inspect, validate, and maintain their projects.

## Features

- **PartCounter:** Count BaseParts inside an Instance hierarchy.
- **ModelAudit:** Inspect parts, scripts, anchoring, collision settings, and model PrimaryParts.
- **MapValidator:** Validate required objects and identify empty models.
- **Automated tests:** Basic tests for core toolkit functionality.

## Project Structure

```text
roblox-dev-toolkit/
├── src/
│   ├── PartCounter.luau
│   ├── ModelAudit.luau
│   └── MapValidator.luau
├── tests/
│   └── ToolkitTests.server.luau
├── examples/
│   └── BasicUsage.luau
├── CONTRIBUTING.md
├── CHANGELOG.md
└── README.md
```

## Installation

1. Download or clone this repository.
2. Create a Folder named `RobloxDevToolkit` inside `ReplicatedStorage`.
3. Add the three source files as ModuleScripts.
4. Require the modules from your scripts.

## Example

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Toolkit = ReplicatedStorage:WaitForChild("RobloxDevToolkit")

local PartCounter = require(Toolkit.PartCounter)

print("Total parts:", PartCounter.Count(workspace))
```

## Compatibility

Designed for Roblox Studio and Luau.

## Project Status

This project is under active development. APIs and functionality may change as testing and community feedback progress.

## Contributing

Contributions, bug reports, suggestions, and improvements are welcome.

Please read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting changes.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
