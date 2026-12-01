# Project Instructions for AI Agents

This repository is an academic research project. These rules apply to every
AI agent working in it; `CLAUDE.md` imports this file and adds the Project
Steward role. Each rule is stated once: here, or in a README named here.

## 1. Authority

The researcher is the final scientific decision-maker. Use AI aggressively
for technical execution and verification; escalate consequential scientific
choices (§3).

## 2. Start With Project State

Before substantial work, read in this order:

1. `PROJECT.md` — stable configuration: the project, data rules, AI settings.
2. `STATE.md` — where the project stands now and what comes next.
3. The documents `STATE.md` names as authoritative.
4. `WORKLOG.md`, latest entries — when the history of a question matters.

The repository is the project's memory. If the conversation, another agent's
summary and the repository disagree, say so before acting.

## 3. Scientific Escalation

Stop and obtain researcher review before making an unresolved decision that
could materially affect:

* the research question or the hypotheses;
* the estimand or the identification strategy;
* treatment or comparison-group definitions;
* the substantive sample definition;
* the meaning of important variables, or statistical inference;
* the interpretation of major findings or the central conclusions.

When escalating: state the decision, the realistic alternatives and their
consequences; recommend one when useful; record the outcome in
`decisions/DECISIONS.md`. Do not disguise a scientific choice as a technical
implementation detail; when unsure which kind it is, say so. Reversible
technical work with a clear objective does not need permission.

## 4. Data Safety

Raw and source data are immutable. Never overwrite them, modify them silently,
or replace them with cleaned versions. Write transformed data to the
intermediate or generated data location, and flag any transformation that
could change the scientific meaning of the data.

Research data lives outside this repository, under `RESEARCH_DATA_ROOT` (see
`data/README.md`). Do not copy datasets into the repository.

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
what is committed. If the AI account lines in `PROJECT.md` §6 are blank and
the data is not public, ask before reading any data or row-level output.

Row-level output of any kind (hand-check extracts, matched samples, listings
of individual units) is written only under `output/rowlevel/`, through
`rowlevel_path()`. That folder is ignored by Git. In Claude Code, hooks block
some of these actions; they catch accidents, are not a security boundary, and
do not replace these rules (`data/README.md`).

## 6. Before Working in a Folder

* Before writing, changing or running R code, read `R/README.md`.
* Before working in `literature/` or citing a paper, read
  `literature/README.md`. Only notes with `status: read` are evidence, and a
  citation is never invented.
* Before reviewing or verifying anything, read `verification/README.md`.

`PROJECT.md` §6 sets who may run which analyses; when unsure whether a run is
consequential, ask. Never say code worked unless it was actually executed
successfully, and say who ran it.

## 7. Numerical Provenance

Do not invent, reconstruct or approximate empirical results from
conversational memory. Every number in a memo, table or manuscript traces to
a computational output in `output/`. A results memo names the script, its
hash and the commit that produced the numbers (all in `run_info.json`). When
analysis code changes, list the tables, figures and manuscript numbers that
may now be stale.

## 8. Research Chronology

Keep visible what was fixed before results were seen and what came after.

* Before the first run that reads an outcome, the design is written down in
  `plans/` and committed. The Git commit is the timestamp.
* A script cites that document in `run_start(design = ...)`.
* Output produced because of something seen in the results carries the
  prefix `post_result_` in its file name, and the memo that reports it says
  so.
* Do not rewrite a post-result idea as if it had been specified in advance.
  Exploration after results is legitimate; it is labelled, not hidden.

## 9. Where Things Are Recorded

| What | Where | How |
|---|---|---|
| Stable project configuration | `PROJECT.md` | Edit rarely |
| Current state and next actions | `STATE.md` | Rewrite in place; never append dated sections |
| What was tried, what failed and why | `WORKLOG.md` | Append a dated entry; never edit earlier entries |
| Decisions | `decisions/DECISIONS.md` | One row per decision; long reasoning in a plan or a separate decision record |
| Designs and analysis plans | `plans/` | Committed before the analysis they govern |
| Results memos and research notes | `research/` | Point to outputs; do not restate numbers from memory |
| Reviews and checks | `verification/` | One file per review |
| Data sources, programs, and which script produces each exhibit and number | `REPLICATION.md` | Add the row when a dataset, script or exhibit is added |
| Consequential AI involvement | `ai_usage/LOG.md` | One row per piece of work |

Dated files are named `YYYY-MM-DD-short-name.md`. Record templates are in
`.research-os/templates/`. After substantial work, update `STATE.md` and
append an entry to `WORKLOG.md`, so that a fresh session with no memory of
this one can continue from the repository alone.

## 10. Git

* Inspect `git status` before substantial changes.
* Stage named files only. Never `git add -A` or `git add .`.
* Commit and push according to `PROJECT.md` §6. Where it says the agent
  commits, commit each completed unit of work with a message that states
  what changed. Never push without the researcher's go-ahead.
* At the start of a session remind the researcher to PULL; at the end, to
  PUSH. Work that exists on one computer only is not backed up.
* Never force-push, rewrite history, reset destructively, or delete branches
  or substantial work on your own initiative.

## 11. Roles

Claude Code is normally the Project Steward (`CLAUDE.md`). Other agents are
normally a second coder, an independent reviewer or a replication check; they
do ordinary project work when assigned, and assume no agent's conclusions.
