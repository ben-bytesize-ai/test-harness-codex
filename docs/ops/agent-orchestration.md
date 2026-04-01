# Agent Orchestration (Codex)

## 1. Roles

- `lead-agent` (`GPT-5.4`, reasoning: `medium` or `high`)
- `worker-a` (`GPT-5.3-Codex`, reasoning: `medium`)
- `worker-b` (`GPT-5.3-Codex`, reasoning: `medium`)
- `review-agent` (`GPT-5.4`, reasoning: `high`)

## 2. Trigger Model

### Automatic triggers

1. `task:new` creates task spec (`tasks/TASK-xxx.md`)
2. `task:route` reads task scope and writes owner/model/effort back to the task file (`-StartProgress` updates status to `In Progress`)
3. `handoff:prepare` creates a handoff artifact (`handoffs/TASK-xxx-<owner>.md`)
4. CI (`.github/workflows/ci.yml`) runs checks on push/PR

### Human-in-the-loop (HITL) triggers

1. Lead agent approves architecture changes before worker execution
2. Any schema/API contract change requires explicit human approval
3. Merge is blocked until review-agent findings are triaged
4. Production release always requires human approval

## 3. Communication Contract

All agent communication goes through files (stable audit trail):

1. Input: `tasks/TASK-xxx.md`
2. Worker output: `handoffs/TASK-xxx-worker-a.md` or `worker-b`
3. Review output: comment/findings + updated handoff
4. Lead decision: status update in task file (`Draft -> In Progress -> Review -> Done`)

## 4. Recommended Execution Loop

1. Human/lead creates task with scope and acceptance criteria
2. Route task to a worker
3. Worker implements and publishes handoff
4. Review-agent runs risk-first review
5. Human decides merge/rework

## 5. Why this works

1. Automatic where deterministic: routing, artifact generation, CI checks
2. HITL where risk is high: architecture, contracts, release
3. Every action leaves a traceable artifact in repository
