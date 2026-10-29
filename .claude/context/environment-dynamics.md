# Environment Dynamics (PRIVATE – environment-builder only)

Not imported by CLAUDE.md and never loaded by the hook. Only the `environment-builder`
sub-agent (and the read-only `code-reviewer`, to verify the simulator) may read this file.
The Q-learning agent must never read it: these are the T and R it has to learn.

## Layout with rewards (top row first)
```
start  0   0   0
  0    X   0   0
  0    0   0   0
  0   -1   0   10
```
| Square | Coordinate | Reward | Terminal |
|---|---|---|---|
| trap | (1, 0) | -1 | yes, the robot gets stuck |
| recharge spot | (3, 0) | +10 | yes, the goal |
| every other square | – | living cost (default -0.04) | no |

## Transition model (T)
- 80% the intended direction, 10% each perpendicular direction (never backwards).
- Hitting a wall or the obstacle = stay in place.

## Parameters
- Living cost: configurable, default `-0.04`.
- Discount `gamma = 0.9`; step cap 200; random seed configurable.
