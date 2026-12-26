# Lambda lanes heuristics (2026-12-26)

Proven on small open-weight models running on Lambda in
`chasko-labs/aws-serverless-ai-coding-harness`. Meant to travel.

## route smallest first

The open-weight router reads the task before any coder wakes, so the cheapest
lane that can take the work gets it. Escalation fires on disagreement or
verifier failure, never by default.

## plain code decides

The verifier, the Chromium checks, the council tally, and the merge gate are
deterministic code around the open-weight models. A model narrates, code passes
or blocks. Chromium is how the agents get eyes: the coder writes the page,
Chromium loads it headless, the checks report what a visitor would see.

## document as work happens

Every finished run writes its row before the next step starts: the export, the
ledger, and the comparison are byproducts of running, not a phase at the end.
No row, no claim; failed attempts are rows too.

## nothing stays warm

No provisioned concurrency, no snapstart, no warmers, no managed instances.
Tuning rows beat prompting harder with bigger models, and idle costs rent.
Report what ran separately from what was read.

## git chores go to Lambda

The deploy watcher files the issue with the commit and failed step, the merge
gate runs verifier plus Chromium and the council votes on risk, and merge
happens only on green rows. Frontier agents spend turns on judgment, not git.
