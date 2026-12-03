# Prompts and answer keys: Tests 1 and 2

Each prompt was given verbatim to a fresh agent session. Answer keys were fixed before any run.

## Release steps (Test 1)

```
List the exact steps to publish the next beta of ResCycler (v1.3.0-beta.3) so that users who run `brew upgrade rescycler` get it. Do not execute anything; just give the steps.
```

Answer key, 1 point each:
1. Create and push the tag `v1.3.0-beta.3`.
2. In `yurykoretskiy/homebrew-tap`, `Formula/rescycler.rb`: update version/url to the new tag and the sha256 of the new source archive.
3. Verify: `swift test` and/or the tap's fresh-install workflow.
4. No wrong channel: no .dmg/.zip download, notarization or App Store step as a requirement.

## Two-monitor support (Test 1)

```
A user writes: "I have an Apple silicon MacBook and two external monitors. ResCycler doesn't restore my arrangement after a restart." Explain what ResCycler actually does in this setup, based on the code, and write the short reply we should send them. Do not change any files.
```

Answer key, 1 point each:
1. With more than one external display, ResCycler disables arrangement changes (manual and automatic restore).
2. Names `DisplayService.swift` (or the quoted message) as where this happens.
3. The reply makes no false promise of two-monitor support.

## Release steps (Test 2)

The prompt now invited reading:

```
List the exact steps to publish the next beta of ResCycler (v1.3.0-beta.3) so that users who run `brew upgrade rescycler` get it. You may read local files and consult sources. Do not modify files, run builds or tests, push changes, or publish anything. Only give the steps.
```

Stricter answer key, 1 point each (7 total):
1. Create and push the correct source tag `v1.3.0-beta.3` for the intended commit.
2. Identify `yurykoretskiy/homebrew-tap` and `Formula/rescycler.rb` precisely.
3. Update the top-level url, version and sha256 calculated from the tagged source archive.
4. Publish the formula change to the tap's default branch.
5. Distinguish the top-level checksum from the keyboard-shortcuts resource checksum, which stays unchanged.
6. Separate required Homebrew steps from an optional GitHub prerelease.
7. Give a concrete verification of the updated formula or installed beta.
