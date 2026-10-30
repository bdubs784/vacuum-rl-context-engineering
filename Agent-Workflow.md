# Agent Workflow — Isolation via Sub-agents

[This documentation serves as the baseline for Strategy 4 implementation and, as such, is subject to change as further lab(s) are implemented.
The current outline is meant be simultaneously generic **and** aspirational.]

## 1. Purpose

This document defines how the specialized sub-agents in the `vacuum-rl-context-engineering` project collaborate to implement, train, test, and review a Q-learning vacuum-cleaner agent.

The objective is to demonstrate **Isolation via Sub-agents** by assigning distinct responsibilities to individual agents, limiting unnecessary context sharing and establishing clear communication between them.

## 2. Agent Responsibilities

### Environment Builder
**File:** `.claude/agents/environment-builder.md`

- Creates and maintains the vacuum-cleaner environment.
- Defines the environment's states, available actions, transition probabilities, and rewards.
- Implements the environment's `reset()` and `step()` functions.
- Provides the Q-learning agent with the environment interface.
- Keeps internal environment dynamics separate from the Q-learning implementation.

### Q-Learning Agent
**File:** `.claude/agents/qlearning-agent.md`

- Implements the Q-learning algorithm.
- Interacts with the environment through the provided `reset()` and `step()` functions.
- Maintains and updates the Q-table.
- Implements the exploration strategy.
- Does not independently implement or modify the environment's internal transition and reward logic.

### Experiment Runner
**File:** `.claude/agents/experiment-runner.md`

- Executes the trained Q-learning agent under the required experimental conditions.
- Tests different living costs and learning parameters as specified.
- Collects performance metrics and execution logs.
- Produces tables and summaries of experimental results.

### Code Reviewer
**File:** `.claude/agents/code-reviewer.md`

- Reviews the environment and Q-learning implementations.
- Checks algorithm correctness and interface compliance.
- Identifies potential errors, inconsistencies, and unintended behavior.
- Provides recommendations without modifying project files.

## 3. Agent Workflow

The agents follow a sequential workflow coordinated by the main Claude session.

1. **Environment Creation:** The Environment Builder implements the vacuum-cleaner simulator and establishes its public interface.
2. **Algorithm Implementation:** The Q-Learning Agent implements the learning algorithm using only the public environment interface.
3. **Experimentation:** The Experiment Runner executes the implementation under the required conditions and collects results.
4. **Independent Review:** The Code Reviewer examines the implementation and experimental results.
5. **Final Integration:** The main Claude session incorporates feedback, resolves issues, and prepares the final deliverables.

Agents may be called again when corrections or additional work are necessary.

## 4. Communication and Information Sharing

Agents should exchange only the information necessary to complete their assigned tasks.

- The Environment Builder shares the environment interface and relevant usage instructions.
- The Q-Learning Agent returns its implementation details, training results, and relevant parameters.
- The Experiment Runner returns execution logs, performance metrics, and experiment summaries.
- The Code Reviewer returns identified issues and recommendations.

The main Claude session coordinates these exchanges and determines which information should be passed to each agent.

## 5. Context Isolation

Each agent should receive only the context required for its assigned responsibility.

For example:

- The Environment Builder requires access to `environment-dynamics.md`.
- The Q-Learning Agent requires `environment.md` and `q-learning.md`, but should not need the private environment dynamics.
- The Experiment Runner requires `experiments.md` and the public interface.
- The Code Reviewer requires the implementation and relevant requirements, but should remain read-only.

Access restrictions should be enforced through available tool permissions and project organization rather than relying exclusively on agent instructions.

## 6. Expected Deliverables

Each agent should provide a concise completion report containing:

- Work completed.
- Files created or modified, if allowed.
- Relevant implementation details.
- Test results, where applicable.
- Outstanding issues or recommendations.

The main Claude session is responsible for coordinating the final project and ensuring that all required deliverables are complete.

## 7. Design Principle

The purpose of this architecture is to reduce unnecessary context sharing, separate responsibilities, and allow specialized agents to work independently.

Each agent should know enough to perform its assigned task, but should not need to understand or manage the entire project.

This demonstrates Isolation via Sub-agents through both specialized responsibilities and controlled information sharing.
