# Harness Runbook

## Daily Flow

1. Create/refresh tasks in `tasks/`
2. Route each task with `npm run task:route -- -TaskPath <task-file>`
3. Execute with assigned model/effort
4. Generate handoff with `npm run handoff:prepare -- ...`
5. Review and merge only after HITL gates are passed

## Task Statuses

- `Draft`
- `In Progress`
- `Review`
- `Blocked`
- `Done`

## Minimum Acceptance Criteria

1. Scope file paths are listed
2. Test plan exists
3. Rollback note exists for risky changes

