param(
  [Parameter(Mandatory = $true)]
  [string]$Id,
  [Parameter(Mandatory = $true)]
  [string]$Title,
  [Parameter(Mandatory = $true)]
  [string]$Scope
)

$tasksDir = "tasks"
if (-not (Test-Path $tasksDir)) {
  New-Item -ItemType Directory -Path $tasksDir | Out-Null
}

$path = Join-Path $tasksDir "$Id.md"

$content = @"
# $Id - $Title

Status: Draft
Owner: TBD
Model: TBD
ReasoningEffort: TBD

## Scope

$Scope

## Acceptance Criteria

1. Implementation completed inside scope
2. Tests or validation notes included
3. Handoff file produced

## Notes

- Add constraints and risk notes here.
"@

Set-Content -Path $path -Value $content -Encoding UTF8
Write-Output "Created $path"

