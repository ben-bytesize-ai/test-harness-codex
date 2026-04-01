param(
  [Parameter(Mandatory = $true)]
  [string]$TaskPath,
  [switch]$StartProgress
)

if (-not (Test-Path $TaskPath)) {
  throw "Task file not found: $TaskPath"
}

$raw = Get-Content -Path $TaskPath -Raw
$owner = "worker-a"
$model = "GPT-5.3-Codex"
$effort = "medium"
$routeSource = "full-task"

if ($raw -match "(?ms)^##\s*Scope\s*(.*?)^\s*##\s") {
  $scopeBlock = $Matches[1].Trim()
}
else {
  $scopeBlock = ""
}

$routingText = if ($scopeBlock) { $scopeBlock } else { $raw }
if ($scopeBlock) {
  $routeSource = "scope-block"
}

if ($routingText -match "(?i)apps/") {
  $owner = "worker-a"
}
if ($routingText -match "(?i)packages/|shared|sdk") {
  $owner = "worker-b"
}
if ($routingText -match "(?i)architecture|migration|breaking|schema") {
  $owner = "lead-agent"
  $model = "GPT-5.4"
  $effort = "high"
}

$updated = $raw
$updated = [regex]::Replace($updated, "(?m)^Owner:\s*.*$", "Owner: $owner")
$updated = [regex]::Replace($updated, "(?m)^Model:\s*.*$", "Model: $model")
$updated = [regex]::Replace($updated, "(?m)^ReasoningEffort:\s*.*$", "ReasoningEffort: $effort")
if ($StartProgress -and $updated -match "(?m)^Status:\s*Draft\s*$") {
  $updated = [regex]::Replace($updated, "(?m)^Status:\s*Draft\s*$", "Status: In Progress")
}

if ($updated -ne $raw) {
  Set-Content -Path $TaskPath -Value $updated -Encoding UTF8
}

$result = @"
Route Result
-----------
Task: $TaskPath
Owner: $owner
Model: $model
ReasoningEffort: $effort
AppliedTo: $TaskPath
RouteSource: $routeSource
StartProgress: $($StartProgress.IsPresent)

Next:
1) Run implementation with assigned owner/model.
2) Create handoff after changes.
"@

Write-Output $result
