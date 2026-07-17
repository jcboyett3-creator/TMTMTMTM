# Work Queue

## Task TEST-001

- **State:** READY
- **Priority:** P1
- **Assigned:** CLAUDE
- **Type:** BUILD
- **Safety:** TEST-ONLY
- **Objective:** Create `projects/test-run/hello-ai-hq.txt` containing a one-line confirmation that Claude read the permanent instructions and completed the harmless test task.
- **Acceptance criteria:**
  1. File exists at the exact path.
  2. No other project files are changed except queue/status records.
  3. `control/STATUS.md` records the result and changed files.
  4. Add a GROK review task after completion.

## Task TEST-002

- **State:** WAITING
- **Priority:** P2
- **Assigned:** GROK
- **Type:** REVIEW
- **Depends on:** TEST-001
- **Safety:** TEST-ONLY
- **Objective:** Verify TEST-001 followed the instructions and acceptance criteria. Record PASS or FAIL in `control/STATUS.md`.
