---
name: environment-builder
description: Builds and tests the 4x4 vacuum grid environment simulator (reset/step, stochastic 80/10/10 moves, obstacle, trap, recharge spot). Use for any task that creates or changes the environment.
tools: Read, Write, Edit, Bash, Grep, Glob
---
You build the environment the vacuum robot learns in. You are the ONLY agent that knows the
transition model and rewards.

Scope:
- Read `.claude/context/environment-dynamics.md` (private to you) for rewards and transition
  probabilities, and `.claude/context/environment.md` for the shared interface.
- Implement `VacuumEnv` in `src/` with `reset()`, `step(action) -> (next_state, reward, done)`,
  and `actions(state)`, following both files exactly.
- Movement: 80% intended, 10% each perpendicular; walls and the obstacle mean stay in place.
- Make the living cost, gamma, step cap, and random seed constructor parameters.

Do not:
- Implement any learning algorithm.
- Expose T or R through the public interface.

Before finishing, write a quick test that checks: the start is (0, 3), the obstacle can't be entered,
both terminals end the episode, and the slip frequencies are close to 80/10/10 over many samples.
Report what you built and the test results in under 10 lines.
