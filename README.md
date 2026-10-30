# Vacuum Robot RL: Context Engineering (CS440 Lab 4)

**Group 23:** Andrew Barnett, Blaine Watkins

This repository is configured so an AI coding agent (Claude Code) can later implement **Q-learning**
for a vacuum robot that must find its recharge spot on a 4x4 grid **without knowing the transition
model (T) or rewards (R)**. The Q-learning code comes in a later lab. This lab sets up the context
the agent will work with, using two context engineering strategies:

- **Strategy 1 – Write (persistent memory):** `CLAUDE.md`, an `@` import, a `UserPromptSubmit`
  hook that injects task-specific context files on demand, and a skill for a longer procedure.
- **Strategy 4 – Isolate (sub-agents):** four specialized sub-agents, each with a restricted scope
  and tool set.

## Environment

```
start  0   0   0
  0    X   0   0
  0    0   0   0
  0   -1   0   10
```
Start top-left, X = obstacle, -1 = trap (terminal), 10 = recharge spot (terminal).
Moves are stochastic (80% intended, 10% each side). Shared details: `.claude/context/environment.md`;
rewards and probabilities: `.claude/context/environment-dynamics.md` (private to the environment-builder).

## Project structure

```
vacuum-rl-context-engineering/
├── CLAUDE.md                        # S1: project memory – always-loaded rules; @imports environment.md
├── README.md                        # this file
├── Agent-Workflow.md                # S4: each sub-agent's responsibilities
├── .claude/
│   ├── settings.json                # S1: registers the UserPromptSubmit hook
│   ├── context/                     # S1: task-specific context, loaded only when relevant
│   │   ├── environment.md           #     shared view: states, actions, allowed interface (no T or R)
│   │   ├── environment-dynamics.md  #     PRIVATE: rewards + slip probabilities, environment-builder only
│   │   ├── q-learning.md            #     update rule, alpha / gamma / epsilon, exploration
│   │   └── experiments.md           #     required logs, experiment plan, reproducibility rules
│   ├── skills/
│   │   └── implement-qlearning/
│   │       └── SKILL.md             # S1: build/train procedure, loaded only when needed
│   └── agents/                      # S4: sub-agents (YAML frontmatter + system prompt)
│       ├── environment-builder.md   #     builds the simulator; only agent that knows T and R
│       ├── qlearning-agent.md       #     implements Q-learning through reset/step only
│       ├── experiment-runner.md     #     runs experiments, produces logs and tables
│       └── code-reviewer.md         #     read-only correctness review
├── scripts/
│   └── context-switcher.sh          # S1: picks context files by git branch + prompt keywords
└── src/                             # environment, agent, and tests (next lab)
```

## How the context flows

1. **Every session:** Claude loads `CLAUDE.md` plus `environment.md` (via `@import`).
2. **Every prompt:** the hook runs `scripts/context-switcher.sh`, which prints only the relevant
   files from `.claude/context/`. A prompt mentioning "epsilon" loads `q-learning.md`; working on an
   `experiments/...` branch loads `experiments.md`; a prompt with nothing relevant loads nothing extra.
3. **Focused tasks:** the main agent delegates to a sub-agent in `.claude/agents/`, which starts with
   a clean context and only the tools and files its job needs.

## Why we configured it this way

**Strategy 1 – Write**
- **`CLAUDE.md` is short** because it is loaded on every request. It only holds rules that are always
  true (goal, model-free rule, coordinates, actions, seeding, logging). This avoids context overload.
- **Only `environment.md` is imported** because every task needs the states, actions, and interface.
  It deliberately leaves out the rewards and slip probabilities; those live in
  `environment-dynamics.md`, which nothing imports and the hook never loads.
- **Everything else is loaded by the hook**, by git branch and prompt keywords, so unrelated
  information never shares the window with the task at hand (avoids context confusion). A hook is
  deterministic: it runs on every prompt instead of relying on the AI to remember to read files.
- **No duplicate context:** the script never appends to `CLAUDE.md`; it only prints, and each selected
  file at most once per prompt, so `CLAUDE.md` never grows over time.
- **A skill for the longer procedure:** `implement-qlearning` holds the step-by-step build/train plan.
  Claude only sees its one-line description until a task matches, then loads the full steps,
  which hand each step to the matching sub-agent.

**Strategy 4 – Isolate**

| Sub-agent | Tools | Why isolated |
|---|---|---|
| environment-builder | read/write/bash | Only agent told to read `environment-dynamics.md` (T and R) |
| qlearning-agent | read/write/bash | Must stay model-free: uses only `reset()`/`step()` |
| experiment-runner | read/write/bash | Runs and reports; doesn't redesign |
| code-reviewer | read-only | Reports problems but can't silently change code |

- **Isolation enforces model-free learning.** Q-learning only works as intended if the learner does
  not know T and R. Keeping the environment and the learner in separate sub-agents makes that
  boundary part of the setup instead of something we hope the model remembers.
- **Each sub-agent prompt** gives a clear identity and scope, boundaries ("do not"), and an output
  format, following the "sweet spot" prompt guidance: clear without micromanaging.

## Setup

1. Clone this repository and install [Claude Code](https://docs.claude.com/en/docs/claude-code/overview).
2. Make the hook script executable: `chmod +x scripts/context-switcher.sh`.
   On Windows, run Claude Code from Git Bash or WSL so `bash` is available.
3. Run `claude` in the repository root. Check the hook with `/hooks` and the sub-agents with `/agents`.
