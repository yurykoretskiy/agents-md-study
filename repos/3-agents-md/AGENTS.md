# ResCycler: notes for coding agents

- Running the app or displayplacer moves the user's real monitors. Do not launch ResCycler (`open`, `rescycler`, `.build/ResCycler.app`) or run `displayplacer` unless the user asks in this session. Check behaviour with `swift test`, which uses simulated displays.
- Build with `./scripts/build-app`, not plain `swift build`: it installs the displayplacer helper into `Sources/ResCycler/Resources`, patches the KeyboardShortcuts bundle lookup and copies the resource bundles into the app.
- `swift test` needs full Xcode selected (`xcode-select`), not only the Command Line Tools.
- Side changes must keep the current rotation (including 270°) and the primary display. Mirroring or more than one external display disables arrangement changes. `Tests/ResCyclerTests/DisplaySafetyTests.swift` covers these rules.
- Releases: users install from the Homebrew formula in github.com/yurykoretskiy/homebrew-tap, which pins the source archive by sha256. A new tag needs a formula update (version, url, sha256), or `brew install` keeps the old version.
- More detail for people: `docs/build-and-test.md`.
