# Improvements register

Open issues that no planned task addresses, promoted from task logs by `/wrap-up`. Nothing reads this file automatically; an entry becomes work when a task is opened from it.

- [ ] `plan-run`: make a task block name each `XC` ID it contributes to. The plan of the first test point (issue 32 in the playground) names none in its blocks, so a task run never sees the cross-cutting criteria — from task 3, scope unattended-skills · source: wrap-up
- [ ] `plan-run`, "A plan for runs": say whether the whole test suite counts as a quick functional check, and that the expected result is one of the command, not a description of the test the task has to write. All five checks of that plan are `npm test` — from task 3, scope unattended-skills · source: wrap-up
- [ ] `plan-run`, "No gate of the caller": say whether a command of the repository that is also a check of the caller's gate may stand in the preamble, as `npm test` and `npm run lint` do in that plan — from task 3, scope unattended-skills · source: wrap-up
- [ ] `plan-run`: say how a block refers to what an earlier task created. That plan names "the Task 1 helpers" by task and without a place; `task-run` reads the log of the named task for it — from task 3, scope unattended-skills · source: wrap-up
- [ ] `plan-run`: say what a run resolves and checks before a stop that already follows from the prompt, and word the two commands of the phase Read as commands to run. The runs of the first test point concluded from `ls`, and the run that stopped resolved no roots — from task 3, scope unattended-skills · source: wrap-up
- [ ] `plan-run`: say whether an instruction may be optional ("optional polish" in Task 3 of that plan), and hold a task title to one goal (its Task 1 joins three parts) — from task 3, scope unattended-skills · source: wrap-up
