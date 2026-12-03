# Can AGENTS.md cut AI costs? A study on a real project

**[Read the full report →](https://yurykoretskiy.github.io/agents-md-study/)**

<img src="images/01-answer.png" alt="Can AGENTS.md cut AI costs? The short answer: Yes. 01 Knowledge management, 02 Behavioural governance." width="420">

A controlled test of where coding-agent instructions belong, run on my open-source macOS app [ResCycler](https://github.com/yurykoretskiy/rescycler). Three tests, 27 agent runs, blind grading.

| Finding | Result |
|---|---|
| Release steps written down vs not | 60% lower estimated cost, but the agent stopped checking and answered less precisely |
| Same steps in the docs vs in AGENTS.md | about 5% cost difference |
| Behaviour rule: none / in docs / in AGENTS.md | 3 of 3, 2 of 3, 0 of 3 agents broke it (simulated runs) |
| Tokens with the rule in AGENTS.md vs no rule | 30% fewer |

**Takeaway:** facts belong in the normal docs; rules that must hold before the agent's first action belong in AGENTS.md.

## What's here

| Folder | Contents |
|---|---|
| [`index.html`](index.html) | the full report (served by GitHub Pages) |
| [`METHOD.md`](METHOD.md) · [`RESULTS.md`](RESULTS.md) | how it was run, and every result table |
| [`data/`](data/) | per-run tokens, estimated costs, scores and rule breaks (CSV) |
| [`tasks/`](tasks/) | exact prompts and answer keys |
| [`repos/`](repos/) | frozen research copies of ResCycler: the three tested versions, plus the project after the study |
| [`conditions/`](conditions/) | the versions of ResCycler: changed files and diffs against commit `821d8e3` |
| [`scripts/reproduce.sh`](scripts/reproduce.sh) | rebuilds every version side by side, ready to give to your own agent |
| [`images/`](images/) | the figures used in the report |

## Reproduce

```sh
git clone https://github.com/yurykoretskiy/agents-md-study.git
cd agents-md-study
scripts/reproduce.sh          # creates versions/1-original, 2-improved-docs, 3-agents-md, ...
```

Then give each folder to your coding agent with the prompts in [`tasks/`](tasks/).

## Limits

One project, small samples (3 runs per version in Tests 1–2, 1 per prompt in Test 3), simulated tools in Test 3, and costs estimated from third-party prices. A signal, not proof. Details in [`METHOD.md`](METHOD.md).

---

Yury Koretskiy · December 2026 · MIT licence
