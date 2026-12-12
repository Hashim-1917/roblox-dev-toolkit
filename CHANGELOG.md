# Changelog

All notable changes to Roblox Developer Toolkit are documented here.

## [Unreleased]

### Added
- ProjectHealthAnalyzer for structural summaries and review warnings.
- InstanceFinder for finding Instances by exact name or class.
- API reference and expanded Studio installation instructions.
- Expanded usage example and automated test coverage for InstanceFinder.

### Improved
- Test output now reports passed and failed test totals.
- Corrected the ModelAudit test to explicitly anchor its test part.

### Notes
- Tests are provided but have not yet been confirmed as executed in Roblox Studio.
- Unanchored and non-collidable parts are reported for review, not automatically classified as defects.

## [0.1.0] - Initial Development

### Added
- PartCounter utility for counting BaseParts.
- ModelAudit utility for inspecting model hierarchies.
- MapValidator utility for structural validation.
- Basic automated test script.
- Basic usage example.
- Initial project documentation.
- Contribution guidelines.

### Status
Early development. APIs may change as testing and development continue.
