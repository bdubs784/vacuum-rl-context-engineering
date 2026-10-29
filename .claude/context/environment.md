# Environment: 4x4 Vacuum Grid World

Layout as given in the assignment (top row first):

```
start  0   0   0
  0    X   0   0
  0    0   0   0
  0   -1   0   10
```

| Element | Meaning | Coordinate (x, y) |
|---|---|---|
| start | robot's starting square | (0, 3) – top-left |
| X | obstacle, cannot be entered (moving into it = stay in place) | (1, 2) |
| -1 | trap – terminal, the robot gets stuck | (1, 0) |
| 10 | recharge spot – terminal, the goal | (3, 0) |
| 0 | normal square, reward = living cost | all others |

## Dynamics (hidden from the learning agent)
- Stochastic movement, same rule as Grid World: 80% intended direction, 10% each perpendicular
  direction (never backwards). Hitting a wall or the obstacle = stay in place.
- Reward on each normal square = living cost (configurable, default `-0.04`).
- Discount `gamma = 0.9` unless an experiment says otherwise.
- Episodes end when the robot enters a terminal square or hits a step cap (default 200).

## Interface the agent is allowed to use
```python
state = env.reset()                          # returns (0, 3)
next_state, reward, done = env.step(action)  # action in {N, E, S, W}
env.actions(state)                           # legal actions
```
