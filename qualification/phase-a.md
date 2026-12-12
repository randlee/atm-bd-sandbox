# Phase a: atm-bd-lite qualification

Three sprints, each blocking the next: a-1 -> a-2 -> a-3. QA: sand-qa. Devs: sandel, hypnos, loess, hourglass.

## Sprint a-1
Dev task: close a-1 as completed.
Done when: 1 assign, claimed, task completed, bead closed.
Run sbx2512: sandel was assigned, claimed the bead, and started the ATM task.

## Sprint a-2 (blocked by a-1)
Dev task: if atm-bd-lite/test-a/sprint-a-2.md exists, close a-2 as completed. Otherwise create it containing `$ATM_IDENTITY@$ATM_TEAM` and close a-2 as cancelled.
Done when: dev X claims and cancels; bead returns to open and unclaimed; it is reassigned to a dev Y other than X; Y completes; bead closed.

## Sprint a-3 (blocked by a-2)
Dev task: if atm-bd-lite/test-a/sprint-a-3.md exists, close a-3 as completed. Otherwise create it containing `$ATM_IDENTITY@$ATM_TEAM` and close a-3 as refused.
Done when: dev X claims and refuses; bead returns to open and unclaimed; it is reassigned to a dev Y other than X; Y completes; bead closed.

## QA (every sprint)
sand-qa passes each sprint with no findings.

## Phase checks
- order: a-2 is first assigned after a-1 closes, and a-3 after a-2.
- exclusive: no agent is assigned while its previous task is open.
- root: the phase root bead closes.
- warnings and discrepancies in lite's phase report: none.
