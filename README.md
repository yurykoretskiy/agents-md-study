# Can AGENTS.md cut AI costs? An experiment on a real project

**[Read the full report →](https://yurykoretskiy.github.io/agents-md-study/)**

<img src="images/01-answer.png" alt="Can AGENTS.md cut AI costs? The short answer: Yes. Knowledge management and behavioural governance." width="420">

While preparing my open-source macOS app, [ResCycler](https://github.com/yurykoretskiy/rescycler), for public release, both Claude and Codex suggested adding a central AGENTS.md file. I wanted to know what it actually changes, so I tested it.

📚 Documentation tells an agent what it needs to know.<br>
🛡 Agent instructions tell an agent how it should behave.

**Approach.** I compared three versions of the same repository:

1. Original docs
2. Improved general docs
3. The same instructions in AGENTS.md

Codex (GPT-6.2 Sol, high effort) did the tasks. Claude (Opus 5.5, high effort) graded the answers blind. The setup followed OpenAI's and Anthropic's agent testing guides.

**📚 Knowledge: good docs do the heavy lifting**

- At first, AGENTS.md reduced estimated costs by 60%. But the agent had answered from the file without checking anything, and the answers were less precise.
- When the agent could read the project normally, putting the same instructions in the docs or in AGENTS.md cost about the same: only a 5% difference.

**🛡 Behaviour: where AGENTS.md actually won**

Rule: don't launch the app or the display tool unless the user asks. Three display troubleshooting scenarios per setup, in a simulated environment. Agents that broke the rule:

- No rule: 3 of 3
- Rule in the docs: 2 of 3
- Rule in AGENTS.md: 0 of 3, using 30% fewer tokens than with no rule

**Takeaway:** write down what agents need to know, and put the rules they must follow where they read them first. This is one project, so it's a signal rather than proof.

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

One project, a few runs per setup, a simulated environment for the behaviour test, and estimated costs. A signal, not proof. Details in [`METHOD.md`](METHOD.md).

---

Yury Koretskiy · December 2026 · MIT licence
