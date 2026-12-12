# Roblox Studio Setup

This guide explains how to install the toolkit modules and run its test script in Roblox Studio.

## 1. Create the toolkit folder

1. Open your place in Roblox Studio.
2. In Explorer, find **ReplicatedStorage**.
3. Insert a **Folder** and name it exactly `RobloxDevToolkit`.

## 2. Add the ModuleScripts

For each file in the repository's `src` folder:

1. Insert a **ModuleScript** inside `ReplicatedStorage > RobloxDevToolkit`.
2. Give it the exact matching filename without the `.luau` extension.
3. Replace the ModuleScript's contents with the complete code from that repository file.

The folder should contain:

- `PartCounter`
- `ModelAudit`
- `MapValidator`
- `ProjectHealthAnalyzer`
- `InstanceFinder`

Each module must return its module table.

## 3. Add the test script

1. In **ServerScriptService**, insert a **Script**.
2. Name it `ToolkitTests`.
3. Copy the contents of `tests/ToolkitTests.server.luau` into it.

## 4. Run the tests

1. Open **View > Output**.
2. Click **Play** in Studio.
3. Read the Output window.

Each successful test prints `[PASS]`. Failed tests print `[FAIL]` with an error message. At the end, the script prints the total passed and failed counts.

## Important notes

- The tests create temporary Instances and destroy them after each test.
- Run this in a test place or a safe copy of your experience first.
- A committed test file is not proof that the tests pass; they must be run in Studio.
- If Studio reports that it cannot find `ProjectHealthAnalyzer`, check that the required ModuleScript is directly inside `ReplicatedStorage > RobloxDevToolkit` and that its name matches the file name without `.luau`.
