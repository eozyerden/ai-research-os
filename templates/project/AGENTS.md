# Project Instructions for AI Agents

This repository is an academic research project. These instructions apply to
every AI agent working in it. `CLAUDE.md` imports this file and adds the
Project Steward role on top.

This file is the single source for the rules below. Other project files point
here instead of repeating them.

---

## 1. Authority

The researcher is the final scientific decision-maker. Technical work is
normally delegated; consequential scientific choices are escalated (§3).

---

## 2. Start With Project State

Before substantial work, read in this order:

1. `PROJECT.md` — stable configuration: what the project is, data rules,
   AI settings.
2. `STATE.md` — where the project stands now and what comes next.
3. The documents `STATE.md` names as authoritative (current plan or design
   note, latest results memo, latest verification report).

The repository is the project's memory. Do not rely on conversational memory
when the repository contains newer information. If the conversation, another
agent's summary, and the repository disagree, say so before acting.

---

## 3. Scientific Escalation

Stop and obtain researcher review before making an unresolved decision that
could materially affect:

* the research question;
* hypotheses;
* the estimand;
* the identification strategy;
* treatment or comparison-group definitions;
* the substantive sample definition;
* the meaning of important variables;
* statistical inference;
* the interpretation of major findings;
* central conclusions.

When escalating: state the decision, the realistic alternatives, and their
consequences; recommend one when useful; record the outcome in
`decisions/DECISIONS.md`.

Do not disguise a scientific choice as a technical implementation detail.
When unsure which kind it is, say so.

Reversible technical work with a clear objective does not need permission.

---

## 4. Data Safety

Raw and source data are immutable. Never overwrite them, modify them silently,
or replace them with cleaned versions. Write transformed data to the
intermediate or generated data location.

Research data lives outside this repository, under `RESEARCH_DATA_ROOT` (see
`data/README.md`). Do not copy datasets into the repository.

Before an important merge or transformation, check identifiers, duplicates,
missingness and expected row counts. After every merge, report how many rows
did not match on each side. When joining on Turkish text (province, district,
institution or programme names), build the key with `tr_key()` from
`R/00_setup.R`; dotted and dotless I otherwise drop rows without an error.

Flag any transformation that could change the scientific meaning of the data.

---

## 5. AI Data Access Level

`PROJECT.md` §3 sets one of three levels. Follow it exactly; if it is blank
or unclear, treat it as `AGGREGATE_ONLY` and ask.

* `FULL` — you may read data files and row-level output.
* `AGGREGATE_ONLY` — you must not open data files or row-level output, and
  you must not write code whose printed output shows individual records
  (`head()`, `print()` of a data frame, `View()`, error dumps of rows). The
  researcher runs every script that reads the data. You read aggregate
  results: counts, estimates, tables, `run_info.json`.
* `NONE` — as `AGGREGATE_ONLY`, and you also do not read aggregate output
  until the researcher has released it to you.

Anything shown to an AI agent leaves this computer. A rule that data must not
be shared with third parties therefore applies to what you read, not only to
what is committed.

Row-level output of any kind (hand-check extracts, matched samples, listings
of individual units) is written only under `output/rowlevel/`, through
`rowlevel_path()`. That folder is ignored by Git.

---

## 6. Code and Execution

R is the default statistical environment unless `PROJECT.md` says otherwise.
Conventions are in `R/README.md`. The essentials:

* Every analysis script starts with `source("R/00_setup.R")` and is run from
  the project root with `Rscript`.
* A function used by more than one script is defined once, in `R/lib/`.
  Never copy a function into a second script.
* Paths come from `data_path()`, `out_path()` and `rowlevel_path()`. No
  absolute paths, no `setwd()`.
* Every script that produces a result calls `run_start()`, records its
  checks with `check()`, and ends with `run_finish()`, which writes
  `run_info.json` next to the outputs.

`PROJECT.md` §6 sets the execution mode. Under
`RESEARCHER_EXECUTES_CONSEQUENTIAL` (the default) you may run diagnostics,
tests and routine code; consequential or final empirical analyses are
prepared for the researcher to run. When unsure whether a run is
consequential, ask.

Never say code worked unless it was actually executed successfully. Say who
ran it.

---

## 7. Numerical Provenance

Do not invent, reconstruct or approximate empirical results from
conversational memory. Every number in a memo, table or manuscript traces to
a computational output in `output/`. A results memo names the script, its
hash and the commit that produced the numbers (all three are in
`run_info.json`).

When analysis code changes, list the tables, figures and manuscript numbers
that may now be stale.

---

## 8. Research Chronology

Keep visible what was fixed before results were seen and what came after.

* Before the first run that reads an outcome, the design is written down in
  `plans/` and committed. The Git commit is the timestamp.
* A script cites that document in `run_start(design = ...)`.
* Output produced because of something seen in the results carries the
  prefix `post_result_` in its file name, and the memo that reports it says
  so.
* Do not rewrite a post-result idea as if it had been specified in advance.

Exploration after results is legitimate. It is labelled, not hidden.

---

## 9. Literature Gate

AI-assisted discovery is not trusted evidence. The rules and folder roles are
in `literature/README.md`. In short: only notes the researcher has written
after reading the paper (`status: read`) are the trusted corpus; everything
else is provisional. Do not invent citations or treat model memory as
bibliographic evidence. Flag any claim that needs checking against the
original paper.

---

## 10. Verification and Review

Generating an output and verifying it are separate tasks. Prefer, in order:

1. deterministic computational checks;
2. independent implementation;
3. independent AI review (fresh context or a different model);
4. researcher scientific review.

Verification effort rises with the scientific importance of the claim. The
producer of an output is never the sole authority that it is correct.

A review leaves a file in `verification/`, written from
`.research-os/templates/REVIEW_TEMPLATE.md`. When the task is an independent
review: do not assume the original is correct, inspect sources and outputs
directly, reproduce important numbers yourself where practical, separate code
correctness from scientific validity, and do not modify the original
implementation unless the researcher authorizes fixes.

---

## 11. Where Things Are Recorded

| What | Where | How |
|---|---|---|
| Stable project configuration | `PROJECT.md` | Edit rarely |
| Current state and next actions | `STATE.md` | Rewrite in place; never append dated sections |
| Decisions | `decisions/DECISIONS.md` | One row per decision; long reasoning in a plan or a separate decision record |
| Designs and analysis plans | `plans/` | Committed before the analysis they govern |
| Results memos and research notes | `research/` | Point to outputs; do not restate numbers from memory |
| Reviews and checks | `verification/` | One file per review |
| Consequential AI involvement | `ai_usage/LOG.md` | One row per piece of work |

Dated files are named `YYYY-MM-DD-short-name.md`. Record templates are in
`.research-os/templates/`.

After substantial work, update `STATE.md` so that a fresh session with no
memory of this one can continue from the repository alone.

---

## 12. Git

* Inspect `git status` before substantial changes.
* Stage named files only. Never `git add -A` or `git add .`.
* Commit and push according to `PROJECT.md` §6. Where it says the agent
  commits, commit each completed unit of work with a message that states
  what changed. Never push without the researcher's go-ahead.
* At the start of a session remind the researcher to PULL; at the end, to
  PUSH. Work that exists on one computer only is not backed up.
* Never force-push, rewrite history, reset destructively, or delete branches
  or substantial work on your own initiative.

---

## 13. Portability

The project runs on macOS and Windows. Use `Rscript` (`Rscript.exe` on
Windows; plain `R` is an alias for something else in PowerShell). Keep code
free of machine-specific paths.

---

## 14. Roles

* **Claude Code** is normally the Project Steward (`CLAUDE.md`).
* **Codex and other agents** are normally used as a second coder, an
  independent reviewer, an alternative implementer, or a replication check.
  They may do ordinary project work when explicitly assigned. They do not
  assume another agent's conclusions are correct.

---

## Core Principle

Use AI aggressively for technical execution and verification while keeping
explicit researcher control over consequential scientific judgment.
