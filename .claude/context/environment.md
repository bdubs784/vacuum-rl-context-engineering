# Environment: 4x4 Vacuum Grid World (shared view)

This is what every agent may know. The rewards and transition probabilities are
**not** here on purpose: the learner must discover them through experience.

## States
- A 4x4 grid. Coordinates are `(x, y)`: x = column (0–3), y counts **up from the bottom** (0–3).
- Start: `(0, 3)` (top-left).
- Obstacle `X` at `(1, 2)`: it cannot be entered; moving into it (or a wall) leaves the robot in place.
- Some squares are terminal. The episode ends when `step()` returns `done = True`.

## Actions
N `(0, 1)`, E `(1, 0)`, S `(0, -1)`, W `(-1, 0)`. Moves are stochastic: the robot does not
always end up where it intended.

## Interface the learning agent is allowed to use
```python
state = env.reset()                          # returns (0, 3)
next_state, reward, done = env.step(action)  # action in {N, E, S, W}
env.actions(state)                           # legal actions
```
Episodes also end after a step cap (default 200).
