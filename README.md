# Sol AI HQ — Test Scaffold

This repository is a lightweight coordination layer for Jay, Sol, Claude Code, Grok Build, Codex, and future helper agents.

## Goal

The system should not depend on Jay remembering to check a document or manually passing prompts between agents. Agents read permanent instructions, claim the next queued task, perform the safest useful step, record the result, and hand off the next step.

## Current phase

**Test only.** Do not place secrets, customer information, financial information, trading strategies, credentials, or private business data here. This repository is public during the smoke test.

## Agent entry order

1. Read `AGENTS.md`.
2. Read the agent-specific instruction file, if present.
3. Read `control/STATUS.md` and `control/DECISIONS.md`.
4. Take the highest-priority unclaimed task in `control/QUEUE.md`.
5. Record progress and blockers.
6. Leave the workspace easier for the next agent to understand.

## Test commands

From PowerShell in a local clone:

```powershell
pwsh -File ./scripts/Smoke-Test.ps1
pwsh -File ./scripts/Invoke-AIHQ.ps1 -Mode TestOnly
```

To install the local 15-minute coordinator after the test is approved:

```powershell
pwsh -File ./scripts/Install-AIHQScheduledTask.ps1
```

## Safety boundary

Agents may read and edit files inside this repository, run tests, inspect Git state, and create local commits. They must not expose secrets, access unrelated personal folders, spend money, deploy publicly, change Windows security, delete broad directories, or push/merge without an explicit approved instruction.