# Changelog

All notable changes to RAVAM are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.3.0] - 2026-12-10

### Added
- Desktop apps built with Electron 33 and electron-builder:
  - Windows 10/11 (x64): installer and portable `.exe`.
  - macOS: `.dmg` and `.zip` for Apple Silicon (arm64) and Intel (x64). The apps are unsigned.
  - Linux (x64): AppImage, `.deb` and `.rpm`.
- GitHub Actions workflow (`build-mac.yml`) that builds the macOS DMGs and attaches them to a release.
- MIT license.
- Desktop build instructions, download links, license badge and desktop screenshots in the README.

### Changed
- Package metadata now points to the GitHub repository (`homepage`, `repository`) and declares the MIT license.

[Unreleased]: https://github.com/soorajacontec/ravam/compare/v1.3.0...HEAD
[1.3.0]: https://github.com/soorajacontec/ravam/releases/tag/v1.3.0
