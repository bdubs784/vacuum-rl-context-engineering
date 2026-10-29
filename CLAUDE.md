# Vacuum Robot – Reinforcement Learning (CS440 Lab 4)

## Project goal
Teach a vacuum robot to reach its recharge spot on a 4x4 grid using **Q-learning**.
The robot does NOT know the transition model (T) or the reward function (R);
it must learn only from experience (`state, action, reward, next_state`).

## Always-true rules
- Language: Python 3.11.
- Plain Python + numpy only. Ask before adding any other dependency.
- The learning agent may only use the environment's `reset()` / `step(action)` interface. It must never read `T`, `R`, or the grid directly (that would make it model-based, not Q-learning).
- Coordinates: `(x, y)`, x = column, y counts **up from the bottom**.
- Actions: N `(0,1)`, E `(1,0)`, S `(0,-1)`, W `(-1,0)`.
- Every random run sets a seed so results are reproducible.
- Every training/evaluation run prints a path log: `step, state, action, next_state, reward`.
- Work in notebooks under `src/`; commit the `.ipynb` with outputs saved.

## Environment summary
@.claude/context/environment.md

## Where more context lives
- Detailed, task-specific context is in `.claude/context/` and is loaded automatically by the
  `UserPromptSubmit` hook (`scripts/context-switcher.sh`) based on the git branch and prompt keywords.
- Specialized sub-agents live in `.claude/agents/`. Delegate focused tasks to them
  (environment, Q-learning, experiments, review) instead of doing everything in one context.

## Decision rule
When several solutions work, choose the simplest one that keeps the agent model-free.
