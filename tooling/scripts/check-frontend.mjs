import { existsSync } from "node:fs";
import { spawnSync } from "node:child_process";

const frontendPackage = "apps/frontend/package.json";
const pnpmCmd = "pnpm";

if (!existsSync(frontendPackage)) {
  console.log("check:frontend skipped (apps/frontend/package.json not found)");
  process.exit(0);
}

const run = spawnSync(pnpmCmd, ["-C", "apps/frontend", "run", "check"], {
  stdio: "inherit"
});

if (run.error) {
  console.error(run.error.message);
  process.exit(1);
}

if (run.status !== 0) {
  process.exit(run.status ?? 1);
}
