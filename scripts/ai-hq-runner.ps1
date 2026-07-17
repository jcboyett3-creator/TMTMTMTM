param(
    [switch]$Execute
)

$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent $PSScriptRoot
$QueuePath = Join-Path $RepoRoot 'control\QUEUE.md'
$LogDir = Join-Path $RepoRoot 'logs'
$LogPath = Join-Path $LogDir 'runner.log'

New-Item -ItemType Directory -Path $LogDir -Force | Out-Null

function Write-Log([string]$Message) {
    $line = "$(Get-Date -Format s) $Message"
    Add-Content -Path $LogPath -Value $line
    Write-Host $line
}

if (-not (Test-Path $QueuePath)) {
    throw "Queue not found: $QueuePath"
}

Push-Location $RepoRoot
try {
    if (Get-Command git -ErrorAction SilentlyContinue) {
        git pull --ff-only | Out-Null
    }

    $queue = Get-Content $QueuePath -Raw
    $claudeReady = $queue -match '(?s)State:\*\* READY.*?Assigned:\*\* CLAUDE'
    $grokReady = $queue -match '(?s)State:\*\* READY.*?Assigned:\*\* GROK'

    if (-not $claudeReady -and -not $grokReady) {
        Write-Log 'No READY task found.'
        exit 0
    }

    $worker = if ($claudeReady) { 'CLAUDE' } else { 'GROK' }
    Write-Log "READY task detected for $worker."

    if (-not $Execute) {
        Write-Log 'DRY RUN only. No agent command executed.'
        exit 0
    }

    if ($worker -eq 'CLAUDE') {
        $command = Get-Command claude -ErrorAction SilentlyContinue
        if (-not $command) { throw 'Claude CLI command `claude` was not found.' }
        & claude -p 'Read AGENTS.md, CLAUDE.md, and control/QUEUE.md. Claim and complete the highest-priority READY task assigned to CLAUDE. Stay inside this repository, run tests where applicable, and update control/QUEUE.md and control/STATUS.md.'
    }
    else {
        $command = Get-Command grok -ErrorAction SilentlyContinue
        if (-not $command) { throw 'Grok CLI command `grok` was not found.' }
        & grok -p 'Read AGENTS.md, GROK.md, control/QUEUE.md, and control/STATUS.md. Claim and complete the highest-priority READY review task assigned to GROK. Stay inside this repository and update the queue and status.'
    }

    if ($LASTEXITCODE -ne 0) {
        throw "$worker exited with code $LASTEXITCODE."
    }

    if (Get-Command git -ErrorAction SilentlyContinue) {
        git add AGENTS.md CLAUDE.md GROK.md control projects logs 2>$null
        if (git status --porcelain) {
            git commit -m "AI HQ: $worker completes queued task"
            git push
        }
    }

    Write-Log "$worker cycle completed."
}
catch {
    Write-Log "ERROR: $($_.Exception.Message)"
    exit 1
}
finally {
    Pop-Location
}
