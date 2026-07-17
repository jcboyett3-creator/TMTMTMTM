param(
    [string]$TaskName = 'Sol-AI-HQ-Test',
    [int]$Minutes = 15
)

$ErrorActionPreference = 'Stop'
$Runner = Join-Path $PSScriptRoot 'ai-hq-runner.ps1'

if (-not (Test-Path $Runner)) {
    throw "Runner not found: $Runner"
}

$PowerShellExe = (Get-Command powershell.exe -ErrorAction Stop).Source
$Arguments = "-NoProfile -ExecutionPolicy Bypass -File `"$Runner`""
$Action = New-ScheduledTaskAction -Execute $PowerShellExe -Argument $Arguments
$Trigger = New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes $Minutes)
$Settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries

Register-ScheduledTask -TaskName $TaskName -Action $Action -Trigger $Trigger -Settings $Settings -Description 'Dry-run Sol AI HQ queue checker. It does not execute Claude or Grok until the task action is deliberately changed to include -Execute.' -Force | Out-Null

Write-Host "Installed $TaskName."
Write-Host "Mode: DRY RUN — checks the queue every $Minutes minutes but does not execute an AI agent."
Write-Host "Test manually: powershell -NoProfile -ExecutionPolicy Bypass -File `"$Runner`""
