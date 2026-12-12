# Sandbox run 4, prerelease/v0.25.5: BROKEN (stopped at 24 min)

Setup passed: atm-bd 0.25.5 installed fresh and as an upgrade, the atm-bd-lite compile ran, beads-init ran.
The phase never started:
- F1 (harness): every agent pane stopped at Claude Code's "trust this folder" prompt (pane-p1.txt, pane-p2.txt). No agent ever ran.
- F2 (harness): `.atm.toml` pane `dir` is /Users/randlee/github/atm-bd-sandbox, not the run repo, so agents would not have seen the run's .beads/.
- bd list --all --json: [] (no plan was poured). ATM log for team atm-bd-sandbox: 0 records. No cron ticks. No .atm-bd/phase-a.toml, so no phase.json.
- F3 (harness): the poll had no wall-clock stop below 60 min. timeout_minutes is now 5 (Rand: "if it doesn't complete in 5 minutes it is broken").
Teardown done by hand: herdr workspace closed, temp DB sbx_tmp_3907 dropped.
No atm-bd defect found: the run never reached atm-bd's phase code.
