# Contributing

Thank you for your interest in Roblox Developer Toolkit!

## Ways to contribute

- Report a reproducible bug.
- Improve documentation or examples.
- Add focused utilities that solve a real Roblox development problem.
- Add tests for existing or new behaviour.
- Review open issues and pull requests before starting overlapping work.

## Development workflow

1. Fork the repository.
2. Create a branch for your change.
3. Keep each change focused and explain the problem it solves.
4. Add or update tests for behaviour changes.
5. Run the test script in Roblox Studio when possible.
6. Update the API reference and changelog when public behaviour changes.
7. Open a pull request with a clear summary and testing notes.

## Code guidelines

- Use Luau and Roblox engine APIs.
- Prefer readable, typed, modular code.
- Give public functions clear names and document their arguments and return values.
- Validate public inputs and provide actionable error messages.
- Keep utilities focused on one responsibility.
- Avoid unnecessary dependencies.
- Do not silently modify the inspected Instance hierarchy; inspection utilities should remain read-only.
- Treat findings such as unanchored or non-collidable parts as context-dependent review items, not universal defects.

## Tests

The current test runner is `tests/ToolkitTests.server.luau`.

To run it, install the source ModuleScripts under `ReplicatedStorage > RobloxDevToolkit`, place the test file in `ServerScriptService` as a Script, open the Output window, and press **Play**.

Please state clearly whether a change was tested in Roblox Studio. Do not describe tests as passing unless they were actually run.

## Bug reports

Include:

- A clear description of the issue.
- Steps to reproduce it.
- Expected behaviour.
- Actual behaviour.
- Relevant error messages and Studio output.
- Roblox Studio version or environment details when relevant.

## Pull requests

Explain what changed, why it was necessary, and how it was tested. Keep pull requests focused and include screenshots or output only when they help demonstrate the change.

All contributions must be original or appropriately licensed.
