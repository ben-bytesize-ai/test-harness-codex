param(
  [Parameter(Mandatory = $true)]
  [string]$TaskId,
  [Parameter(Mandatory = $true)]
  [string]$Owner,
  [Parameter(Mandatory = $true)]
  [string]$Summary
)

$handoffDir = "handoffs"
if (-not (Test-Path $handoffDir)) {
  New-Item -ItemType Directory -Path $handoffDir | Out-Null
}

$file = Join-Path $handoffDir "$TaskId-$Owner.md"
$now = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

$isGitRepo = $false
try {
  git rev-parse --is-inside-work-tree *> $null
  if ($LASTEXITCODE -eq 0) {
    $isGitRepo = $true
  }
}
catch {
  $isGitRepo = $false
}

if ($isGitRepo) {
  $changed = git diff --name-only
  if (-not $changed) {
    $changed = @("No local diff found.")
  }
}
else {
  $changed = @("Git repository not initialized. Changed files are not tracked yet.")
}

$content = @"
# Handoff: $TaskId

Owner: $Owner
CreatedAt: $now

## Summary

$Summary

## Changed Files

$(($changed | ForEach-Object { "- $_" }) -join "`n")

## Validation

- Add test command outputs here.

## Open Risks

- None listed yet.
"@

Set-Content -Path $file -Value $content -Encoding UTF8
Write-Output "Created $file"
