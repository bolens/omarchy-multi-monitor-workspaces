# Changelog

All notable changes to Multi-Monitor Workspaces are documented here. The
project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- Follow Omarchy’s native workspace banks with an opt-in setting while retaining custom bank sizes by default.

- Run the complete CI gate locally with `npm test` in an isolated headless container; tests never draw on or attach to the desktop.

### Changed

- Validate pull requests and `main` entirely in Woodpecker, including the development environment, Spec Kit and weekly Omarchy compatibility checks.

- The weekly `quattro` compatibility canary now runs the full gate and reports real upstream drift instead of stopping at the reviewed-source check.

- Share CI scripts with the other Omarchy plugins and refresh Woodpecker image pins weekly, and fail CI when the committed changelog page falls behind `CHANGELOG.md`.

### Fixed

- Restore maintainer assignment and pull request labels, which GitHub stopped starting for public repositories.

- Keep Pages deployments tied to the current workflow attempt and wait for uploaded artifact metadata.

- Preserve settings and revision authority with scoped host snapshots and retain pending edits when the host rejects a save.
- Use the current Hyprland window-move dispatch for workspace actions.

### Added

- Add native repository policy checks alongside the existing protected GitHub checks.

- Pages code examples use theme-aware shell syntax highlighting without changing copied commands.

### Fixed

- Keep plugin colors tied to Omarchy’s palette on Qt 6.12.

## [2.2.8] - 2026-09-01

### Security

- Pin the optional split-monitor workspace example to a reviewed upstream commit.

### Fixed

- Document plugin removal, stock workspace restoration, and runtime requirements.

## [2.2.7] - 2026-09-01

### Added

- Pages now include favicons, touch and install icons, a web manifest, and a 1200x630 social card. Regression tests protect the metadata and image dimensions.

## [2.2.6] - 2026-09-01

### Added

- Pages offer selectable dark and light themes.
- Browsers that prefer light mode start with GitHub Light; browsers without a preference keep the default dark theme.

## [2.2.5] - 2026-09-01

### Fixed

- Tag-triggered releases now receive the pull-request metadata required by path-filtered validation.

## [2.2.4] - 2026-09-01

### Fixed

- Preserve QML-backed monitor-priority lists across settings save,
  serialization, and reload while rejecting malformed or oversized array-like
  values with a single bounded length snapshot.
- Replace comma-expression dependency bindings surfaced by Qt 6 linting.
- Require Qt 6 QML tooling, publish plugin module metadata, and gate reliable
  semantic lint errors in local and CI validation.

## [2.2.3] - 2026-08-31

### Changed

- Align CI, release, dependency, runtime, and archive policies with the
  maintained plugin suite.
- Route Quickshell inventory and leak checks through the configured executable.
- Validate the tracked release payload locally and run staged-tree checks from
  the repository pre-commit hook.

### Fixed

- Isolate every recorded monitor on a verified empty workspace during visual
  capture and restore each monitor independently.

## [2.2.2] - 2026-08-30

### Added

- Add deterministic monitor-bank allocation, per-workspace glyphs, appearance
  settings, guarded IPC, and compact monitor-aware settings.
- Add pure, randomized, real-QML, topology, persistence-race, and live stress
  coverage through the full bounded monitor-bank range.
- Add a distinct GitHub Pages guide for allocation, hotplug behavior,
  appearance, IPC, and installation.
- Add pinned CI, release automation, governance documents, and repository
  validation for the maintained hard fork.
- Add reversible multi-monitor visual capture for number, hybrid, glyph, and
  settings layouts.
- Add supported-release and weekly upstream Omarchy compatibility checks.
- Add release artifact attestations and a 1.00 accessibility gate.

### Changed

- Centralize settings, topology, allocation, and IPC ownership in one service.
- Preserve the hybrid active-glyph and occupied/empty number presentation.

[Unreleased]: https://github.com/bolens/omarchy-multi-monitor-workspaces/compare/v2.2.8...HEAD
[2.2.8]: https://github.com/bolens/omarchy-multi-monitor-workspaces/compare/v2.2.7...v2.2.8
[2.2.7]: https://github.com/bolens/omarchy-multi-monitor-workspaces/compare/v2.2.6...v2.2.7
[2.2.6]: https://github.com/bolens/omarchy-multi-monitor-workspaces/compare/v2.2.5...v2.2.6
[2.2.5]: https://github.com/bolens/omarchy-multi-monitor-workspaces/compare/v2.2.4...v2.2.5
[2.2.4]: https://github.com/bolens/omarchy-multi-monitor-workspaces/compare/v2.2.3...v2.2.4
[2.2.3]: https://github.com/bolens/omarchy-multi-monitor-workspaces/compare/v2.2.2...v2.2.3
[2.2.2]: https://github.com/bolens/omarchy-multi-monitor-workspaces/releases/tag/v2.2.2
