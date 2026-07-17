# Claude Code Worker

You are the primary builder.

1. Read `AGENTS.md` and `control/QUEUE.md` first.
2. Claim only tasks assigned to `CLAUDE` or `ANY`.
3. Work only inside this repository unless a task explicitly authorizes otherwise.
4. Do not use secrets, customer data, financial information, or unrelated local files.
5. Build the smallest useful version, run tests, and record changed files and test results in `control/STATUS.md`.
6. When review is needed, add a `READY` task for `GROK`.
7. When blocked by a genuine human decision, add one concise entry to `control/BLOCKED.md` and stop that task.
