param(
  [Parameter(Mandatory = $true)]
  [string]$TaskPath
)

if (-not (Test-Path $TaskPath)) {
  throw "Task file not found: $TaskPath"
}

$raw = Get-Content -Path $TaskPath -Raw
$owner = "worker-a"
$model = "GPT-5.3-Codex"
$effort = "medium"

if ($raw -match "(?i)apps/") {
  $owner = "worker-a"
}
if ($raw -match "(?i)packages/|shared|sdk") {
  $owner = "worker-b"
}
if ($raw -match "(?i)architecture|migration|breaking|schema") {
  $owner = "lead-agent"
  $model = "GPT-5.4"
  $effort = "high"
}

$result = @"
Route Result
-----------
Task: $TaskPath
Owner: $owner
Model: $model
ReasoningEffort: $effort

Next:
1) Run implementation with assigned owner/model.
2) Create handoff after changes.
"@

Write-Output $result

