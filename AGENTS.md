# AGENTS Map

This file is the primary entrypoint for all agents in this repository.

## 1) Read Order (Context Loading Priority)

1. This file: `AGENTS.md`
2. Orchestration policy: `docs/ops/agent-orchestration.md`
3. Execution runbook: `docs/ops/harness-runbook.md`
4. Role prompt:
   - Lead: `tooling/prompts/lead-agent.md`
   - Worker: `tooling/prompts/worker-agent.md`
   - Review: `tooling/prompts/review-agent.md`
5. Task input: `tasks/TASK-xxx.md`
6. Previous outputs: `handoffs/TASK-xxx-*.md`

## 2) Agent Roles

- `lead-agent` (`GPT-5.4`, `medium/high`):
  scope validation, architecture decisions, approval gates.
- `worker-a` (`GPT-5.3-Codex`, `medium`):
  implementation in app-focused scope.
- `worker-b` (`GPT-5.3-Codex`, `medium`):
  implementation in package/shared scope.
- `review-agent` (`GPT-5.4`, `high`):
  risk-first review and merge blockers.

## 3) Communication Contract

All communication is file-based for auditability and stable context:

1. Input contract: `tasks/TASK-xxx.md`
2. Output contract: `handoffs/TASK-xxx-<owner>.md`
3. Status source of truth: task file status (`Draft/In Progress/Review/Blocked/Done`)

Agents should not rely on hidden ephemeral context when a file artifact can be written.

## 4) Trigger Rules

Automatic triggers:

1. Create task: `npm run task:new -- -Id <TASK-ID> -Title "<title>" -Scope "<paths>"`
2. Route task: `npm run task:route -- -TaskPath tasks/<TASK-ID>.md`
3. Prepare handoff: `npm run handoff:prepare -- -TaskId <TASK-ID> -Owner <owner> -Summary "<summary>"`
4. CI checks: `.github/workflows/ci.yml`

Human-in-the-loop (required):

1. Architecture-impacting changes
2. Schema/API contract changes
3. Production release decision
4. Merge after review findings triage

## 5) Guardrails

1. Modify only assigned path scope.
2. Do not revert unrelated changes.
3. Keep prompts and handoffs concise and explicit.
4. Include validation evidence in every handoff.
5. Escalate uncertain high-risk decisions to lead-agent + human.

## 6) File Ownership

1. `worker-a` owns `apps/frontend/**`.
2. `worker-b` owns `apps/backend/**` and `packages/shared/**`.
3. `lead-agent` owns `docs/ops/**` and architecture-impacting cross-cutting changes.
4. On ownership conflicts, pause and route decision to `lead-agent` before editing.

## 7) HITL Approval Gates

1. Explicit human approval is required for schema migrations and API contract changes.
2. Explicit human approval is required for authentication/authorization/security-sensitive logic.
3. Explicit human approval is required for production release, infra, and deployment changes.
4. UI copy/style-only changes and non-breaking tests can proceed without explicit approval.

## 8) Review Blockers

1. Any `P0`/`P1` review finding blocks merge.
2. Any failing `pnpm run check` blocks merge.
3. Missing validation evidence in `handoffs/*.md` blocks merge.
4. Untested contract/scheme changes block merge until tests are added.

## 9) Repository Map

- `apps/`: deployable applications
- `packages/`: shared libraries
- `tooling/prompts/`: role prompt templates
- `tooling/scripts/`: task/route/handoff scripts
- `tasks/`: task specs
- `handoffs/`: handoff artifacts
- `docs/ops/`: operations docs
