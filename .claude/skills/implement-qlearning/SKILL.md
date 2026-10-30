---
name: implement-qlearning
description: Step-by-step procedure for building and training the vacuum Q-learning agent. Use when asked to implement, build, or train the Q-learning solution.
---
# Implement the vacuum Q-learning solution

1. Delegate the simulator to the `environment-builder` sub-agent. Wait for its test results.
2. Delegate the learner to the `qlearning-agent` sub-agent. It may only use `reset()` and `step()`.
3. Delegate training and evaluation to the `experiment-runner` sub-agent, following
   `.claude/context/experiments.md`.
4. Ask the `code-reviewer` sub-agent to review everything before committing.
5. Summarize: the learned policy (arrow grid), the success rate, and the hyperparameters used.
