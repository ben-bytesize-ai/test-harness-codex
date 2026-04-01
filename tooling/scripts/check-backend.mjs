import { existsSync } from "node:fs";
import { spawnSync } from "node:child_process";

const backendProject = "apps/backend/pyproject.toml";
const uvCmd = process.platform === "win32" ? "uv.exe" : "uv";

if (!existsSync(backendProject)) {
  console.log("check:backend skipped (apps/backend/pyproject.toml not found)");
  process.exit(0);
}

const commands = [
  ["uv", ["run", "--project", "apps/backend", "ruff", "check", "apps/backend/app", "apps/backend/tests"]],
  ["uv", ["run", "--project", "apps/backend", "ruff", "format", "--check", "apps/backend/app", "apps/backend/tests"]],
  ["uv", ["run", "--project", "apps/backend", "mypy", "apps/backend/app"]],
  ["uv", ["run", "--project", "apps/backend", "pytest", "-q", "apps/backend/tests"]]
];

for (const [cmd, args] of commands) {
  const actualCmd = cmd === "uv" ? uvCmd : cmd;
  const result = spawnSync(actualCmd, args, { stdio: "inherit" });
  if (result.status !== 0) {
    process.exit(result.status ?? 1);
  }
}
