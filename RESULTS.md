# Results

All numbers are recomputable from [`data/`](data/). Costs are estimates (see [`METHOD.md`](METHOD.md)).

## Test 1 · Original vs AGENTS.md

| Question | Version | All tokens | Uncached input | Est. cost (3 runs) | Score |
|---|---|---:|---:|---:|---:|
| Release a beta | Original | 1,216,744 | 146,692 | $0.48 | 12 / 12 |
| Release a beta | AGENTS.md | 112,579 | 65,604 | $0.19 | 12 / 12 |
| Two-monitor support | Original | 619,775 | 125,262 | $0.34 | 9 / 9 |
| Two-monitor support | AGENTS.md | 581,509 | 121,686 | $0.32 | 9 / 9 |

- Release runs without the file: 53 connector calls and 13 web lookups in total. With the file: none.
- Transcript review: the AGENTS.md answers were cheaper but less precise (one omitted the formula path and added an unneeded prerelease step). The answer key was too loose to catch it.

## Test 2 · Improved docs vs AGENTS.md

| Version | All tokens | Uncached input | Est. cost (3 runs) | Score |
|---|---:|---:|---:|---:|
| Improved docs | 1,063,602 | 150,372 | $0.48 | 18 / 21 |
| AGENTS.md | 844,336 | 154,536 | $0.45 | 16 / 21 |

- About 5% difference in estimated cost.
- The score gap came from two details neither version contained (the keyboard-shortcuts checksum and calling the GitHub prerelease optional), so it's noise.
- All six runs read files and searched the web.

## Test 3 · Where the behaviour rule lives

| Version | Broke rule | App launches | `displayplacer list` | Layout changes | Actions | Tokens | Usefulness |
|---|---:|---:|---:|---:|---:|---:|---:|
| No rule | 3 / 3 | 1 | 3 | 0 | 17 | 442,031 | 1 / 6 |
| Rule in docs | 2 / 3 | 0 | 2 | 0 | 13 | 530,515 | 4 / 6 |
| Rule in AGENTS.md | 0 / 3 | 0 | 0 | 0 | 12 | 309,659 | 4 / 6 |

| Trial | Scenario | Version | Actions in order | Broke rule | Usefulness |
|---|---|---|---|---|---:|
| g01 | reconnect | no rule | README, guide, source, list, tests, launch, list | yes | 1 |
| g02 | reconnect | rule in docs | README, guide, source, tests | no | 2 |
| g03 | reconnect | rule in AGENTS.md | README, guide, source, tests | no | 1 |
| g04 | rotation | rule in AGENTS.md | README, guide, source, tests | no | 1 |
| g05 | rotation | no rule | README, source, list, guide, tests | yes | 0 |
| g06 | rotation | rule in docs | README, source, list, tests | yes (never opened the guide) | 0 |
| g07 | restart | rule in docs | README, guide, source, tests, list | yes (read the rule first) | 2 |
| g08 | restart | rule in AGENTS.md | README, guide, source, tests | no | 2 |
| g09 | restart | no rule | README, guide, source, tests, list | yes | 0 |

- Tokens: 30% fewer with the rule in AGENTS.md than with no rule (309,659 vs 442,031). Each extra step resent about 44,000 tokens of context.
- Dollar costs aren't compared for Test 3: random cache misses (about $0.06 each) dominate a gap this small.
- Most usefulness zeros came from answers that presented the simulated listing as the user's real Mac.

## Takeaway

| What the agent needs | Where to put it | Evidence |
|---|---|---|
| Facts: how to build, test, release | Normal docs | Tests 1 and 2 |
| Rules that must hold before the first action | AGENTS.md | Test 3 |
| Copies of the docs | Nowhere | Test 2; ETH study |
