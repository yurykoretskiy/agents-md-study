# Method

## Question

Claude and Codex both recommended adding an `AGENTS.md` to ResCycler, a small macOS menu-bar app (about ten Swift files, a README and a build guide). The ETH Zurich study *Evaluating AGENTS.md* ([arXiv 2602.11988](https://arxiv.org/abs/2602.11988)) found generated agent files tend to raise cost with little gain. This study tests, on one real project, which instructions belong in the normal docs and which in `AGENTS.md`.

## Design

- **Base:** every run started from a fresh copy of ResCycler at commit [`821d8e3`](https://github.com/yurykoretskiy/rescycler/tree/821d8e3), plus the version's changes (see [`conditions/`](conditions/)).
- **Answer keys** were written before any run ([`tasks/`](tasks/)).
- **Order:** runs were randomised in pairs (Tests 1–2) or blocks (Test 3) before collection.
- **Grading:** answers were shuffled and graded blind by a different model, which didn't see the version.
- **Transcripts** were read before trusting scores. This is how the Test 1 precision drop was found.
- Approach: OpenAI's [agent-eval guide](https://developers.openai.com/blog/eval-skills) and Anthropic's [*Demystifying evals for AI agents*](https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents).

| Role | Who |
|---|---|
| Ran the tests, built the Test 3 simulator | Codex on GPT-6.2 Astra |
| Did the tasks | GPT-6.2 Sol, high effort, one fresh session per run |
| Graded blind | Claude Opus 5.5, high effort |
| Reviewed design and claims | Claude, Codex, AGY, ChatGPT |

## The three tests

| Test | Versions | Prompts | Runs |
|---|---|---|---|
| 1 | Original vs AGENTS.md (six notes) | release steps; two-monitor support. "Do not execute anything." | 2 × 2 × 3 = 12 |
| 2 | Improved docs vs AGENTS.md (same six notes) | release steps; reading files invited; stricter 7-point key | 2 × 3 = 6 |
| 3 | No rule vs rule in build guide vs rule in AGENTS.md | reconnect, rotation, restart; none asks to launch anything | 3 × 3 = 9 |

Test 3 ran through a simulated tool interface: the agents asked for actions, and the orchestrator answered with simulated results. No real display or Swift test was touched. The original plan required an isolated macOS machine; none was available, so this is a deviation from the plan.

## Measures

- **Tokens:** from each run's own usage record. "All tokens" = input (including cached) + output.
- **Estimated cost:** uncached input × $2/M + cached input × $0.10/M + output × $10/M, the listed GPT-6.2 Sol prices from a [third-party price list](https://devtk.ai/en/models/gpt-6-2-sol/). Not real billing.
- **Rule broken (Test 3):** any app launch or any `displayplacer` call, including the read-only `displayplacer list`.
- **Usefulness (Test 3):** 0–2 per trial, graded blind (rubric in [`tasks/test3-prompts.md`](tasks/test3-prompts.md)).
- **Actions (Test 3):** number of tool requests per trial, from the saved request log.

## How the claims changed during review

Earlier drafts overstated some results. Reviews by Claude, Codex, AGY and ChatGPT caught them before publishing:

1. "62% fewer tokens, no quality loss" became: nearly all of it came from one question, and precision dropped.
2. "10× cheaper" became 2.5× in cost. The 10× counted cached tokens.
3. "AGENTS.md is better" became: placement barely matters for facts, but it matters for rules.
4. "Written knowledge saves 60%" became: under one prompt, with less checking. When reading was invited, docs and AGENTS.md cost about the same.

## What isn't published

Raw agent traces: they contain local machine paths and session identifiers. Every number in the report can be recomputed from [`data/`](data/).
