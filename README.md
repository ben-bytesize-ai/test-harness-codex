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
npm run handoff:prepare -- -TaskId TASK-001 -Owner worker-a -Summary "Implemented auth skeleton"
```

See `docs/ops/agent-orchestration.md` for trigger rules and HITL gates.
