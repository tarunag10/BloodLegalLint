# Changelog

## 1.0.0

- Toolchain upgraded from Blood 0.0.26 to 0.0.28 (package.lock refreshed to the v0.0.28 pins; no code changes required).
- CI install script pins the checksum-verified 0.0.28 archives; macOS verification timeout raised to absorb runner queue latency.
- Docs/README/AGENTS updated to 0.0.28; Dependabot config added for GitHub Actions.


## 0.1.0 - initial experimental foundation

- Blood-native local document processing and CLI, 13 requested lint/comparison checks and an automatic-numbering warning.
- Bounded main-story DOCX extraction, recursive folder review, versioned JSON reports, and baseline comparison.
- Pinned toolchain and packages, tests, example inputs, smoke and benchmark scripts, documentation and CI.
