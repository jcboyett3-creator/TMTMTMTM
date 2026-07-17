# Permanent Agent Instructions

1. Read `README.md`, this file, and everything in `control/` before acting.
2. Select the highest-priority task marked `READY` that matches your role.
3. Change its state to `CLAIMED` before beginning when writes are permitted.
4. Prefer the smallest safe, testable action. Run available tests.
5. Record outputs in `control/STATUS.md`; record real blockers in `control/BLOCKED.md`.
6. Create the next logical task when a handoff is needed.
7. Do