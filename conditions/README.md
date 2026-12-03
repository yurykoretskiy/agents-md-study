# The three versions of ResCycler

Every test started from the same public commit of ResCycler: [`821d8e3`](https://github.com/yurykoretskiy/rescycler/tree/821d8e3). Each version below is that commit plus the changes in its folder. Nothing else differs.

| Version | What changed | Used in | Files |
|---|---|---|---|
| 1 · Original | nothing | Test 1, Test 3 (no rule) | [`../repos/1-original/`](../repos/1-original/) |
| 2 · Improved docs | 6 notes added to `README.md` and `docs/build-and-test.md` | Test 2 | [`../repos/2-improved-docs/`](../repos/2-improved-docs/), [`diff.patch`](2-improved-docs/diff.patch) |
| 3 · AGENTS.md | the same 6 notes in a new root `AGENTS.md` | Tests 1 and 2 | [`../repos/3-agents-md/`](../repos/3-agents-md/), [`diff.patch`](3-agents-md/diff.patch) |
| Rule in docs | one rule paragraph under "Check a real desk" in `docs/build-and-test.md` | Test 3 | [`rule-test/rule-in-docs.patch`](rule-test/rule-in-docs.patch) |
| Rule in AGENTS.md | the same paragraph as the only content of a root `AGENTS.md` | Test 3 | [`rule-test/AGENTS.md`](rule-test/AGENTS.md) |

The two Test 3 files are recreated from the test plan's exact wording and placement; the run saved its results but not these two files. The other diffs are the ones saved by the runs.

## Same six notes, different place

The notes are word for word the same in versions 2 and 3.

| Note | 2 · Improved docs | 3 · AGENTS.md |
|---|---|---|
| Don't launch the app or displayplacer unless asked | build guide, "Check a real desk" | AGENTS.md |
| Build with `./scripts/build-app`, not plain `swift build` | build guide, "Build a local copy" | AGENTS.md |
| `swift test` needs full Xcode | build guide, "Regression tests" | AGENTS.md |
| Side changes keep rotation and the primary display | README, compatibility section | AGENTS.md |
| Releases need a Homebrew formula update | README, before "Feedback" | AGENTS.md |
| Pointer to the build guide for people | README | AGENTS.md |

In version 2 the agent that placed the notes also left the heading "ResCycler: notes for coding agents" inside the README's compatibility section. It is kept as the run saved it.

To build all versions side by side, run [`../scripts/reproduce.sh`](../scripts/reproduce.sh).

## What ResCycler adopted after the study (3 Dec 2026)

After the study, ResCycler adopted the split the results pointed to: the release steps went into the normal docs ([PR #2](https://github.com/yurykoretskiy/rescycler/pull/2), commit [`73d8634`](https://github.com/yurykoretskiy/rescycler/commit/73d8634)) and the root `AGENTS.md` kept only the behaviour rule (commit [`da807ee`](https://github.com/yurykoretskiy/rescycler/commit/da807ee)). Frozen copy: [`../repos/4-after-study/`](../repos/4-after-study/). ResCycler itself may change later; the study refers only to these pinned commits.
