# Changelog

Format follows [Keep a Changelog](https://keepachangelog.com/). Versions follow semantic versioning.

## [Unreleased]

## [0.1.0] - 2026-11-30

First release.

- Native Wayland overlay (wlr-layer-shell) that shows what a coding agent is doing: idle, thinking, working, waiting for permission, success, error.
- Claude Code support: `petrix hooks install claude-code`. Anything else can drive the pet with `petrix emit`.
- Optional approval from the pet (`Approval via pet`): Allow once or Deny, off by default, no "always allow".
- Walking and Pinned modes, drag, multiple monitors, HiDPI, tray icon, right-click menu, detail panel, start at login.
- Seven built-in pets (Slime, Robot, Ghost, Devling, Bluebolt, Starry, Coco), a Pet Creator and `.petrix` files to share your own.
- `petrix --version` and `petrix update` (checks for a newer release and prints the upgrade command).
- Linux x86_64 tarball with SHA-256 checksum, tested on Fedora KDE Plasma (Wayland).

[Unreleased]: https://github.com/anggaaaaaaaaaaar/petrix-release/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/anggaaaaaaaaaaar/petrix-release/releases/tag/v0.1.0
