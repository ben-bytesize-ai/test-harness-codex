# Monorepo Harness Starter

This repository is bootstrapped for Codex-centered multi-agent delivery.

## Structure

- `apps/`: deployable applications
- `packages/`: shared libraries
- `tooling/prompts/`: agent prompt templates
- `tooling/scripts/`: task routing and handoff scripts
- `tasks/`: task specs
- `handoffs/`: generated handoff docs
- `docs/ops/`: operating guides

## Quick Start

```powershell
npm run task:new -- -Id TASK-001 -Title "Bootstrap auth module" -Scope "packages/shared"
npm run task:route -- -TaskPath tasks/TASK-001.md
npm run task:route -- -TaskPath tasks/TASK-001.md -StartProgress
npm run handoff:prepare -- -TaskId TASK-001 -Owner worker-a -Summary "Implemented auth skeleton"
pnpm run check
```

`task:route` automatically updates `Owner`, `Model`, and `ReasoningEffort` fields in the task file.
`-StartProgress` also changes `Status: Draft` to `Status: In Progress`.

See `docs/ops/agent-orchestration.md` for trigger rules and HITL gates.

## Quality Gates

- Frontend gate: `apps/frontend` `check` script (if present)
- Backend gate: `uv` based `ruff + mypy + pytest` in `apps/backend`
- Unified gate: `pnpm run check`
