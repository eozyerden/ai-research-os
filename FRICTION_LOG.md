# Friction Log

`PRINCIPLES.md` §16 says that rules, automation and software are added "when
repeated experience demonstrates a need". This file is where that experience
is written down.

Add an entry when, in a real project, the template was ignored, worked
around, or missing something that had to be improvised. Describe the gap in
the template, in general terms: this repository is public, so no project
names, data, results, people or project-internal matters.

An entry stays `OPEN` until a template change addresses it or it is judged
not worth addressing. A change to the template should point back to one or
more entries here.

| # | Observed | Gap in the template | Change | Status |
|---|---|---|---|---|
| 1 | 2026-12 | One file per session and one file per decision were more bookkeeping than real work sustains, and those folders went unused. What was still needed from the session files is a dated record of what was tried, what failed and why; a state file does not hold that. | `STATE.md` for the present, append-only `WORKLOG.md` for the record, decision register; `sessions/` removed | DONE in 0.2 |
| 2 | 2026-12 | `PROJECT.md` mixed stable configuration with fast-changing state and grew too long to stay current. | Split into `PROJECT.md` and `STATE.md` | DONE in 0.2 |
| 3 | 2026-12 | Nothing said how a state file should be kept; appended dated sections drift apart. Rewriting it in place fixes that, but discards the record of attempts and failures unless they are written somewhere else. | `STATE.md` is rewritten in place; dated entries go to `WORKLOG.md` | DONE in 0.2 |
| 4 | 2026-12 | The template shipped an empty `R/` folder, so shared functions were copied from script to script. | `R/lib/`, `00_setup.R`, one-definition rule | DONE in 0.2 |
| 5 | 2026-12 | A useful convention was missing from the template: a per-run record with script hash, design reference and deterministic checks. | `run_info.json` | DONE in 0.2 |
| 6 | 2026-12 | The chronology principle had no concrete convention; "design before outcome" and a `post_result_` prefix work well in practice. | Written into the agent rules | DONE in 0.2 |
| 7 | 2026-12 | The template kept data out of Git but said nothing about what an AI agent may read when code runs or output is inspected. | AI data access level; `output/rowlevel/` | DONE in 0.2 |
| 8 | 2026-12 | The AI usage record was an empty folder without a format, and nothing separated the internal record from what appears in public material. | `ai_usage/LOG.md` and its README | DONE in 0.2 |
| 9 | 2026-12 | Template files referred to `PRINCIPLES.md` and `PROFILE.md`, which do not exist inside a project. | Project made self-contained | DONE in 0.2 |
| 10 | 2026-12 | The escalation list existed in five files and the verification order in three, with differences. | Single source in `AGENTS.md` | DONE in 0.2 |
| 11 | 2026-12 | The push-every-session rule lived only in the framework repository, not in the project files an agent reads. | Reminder in agent rules and project README | OPEN — see whether a reminder is enough |
| 12 | 2026-12 | The literature gate was a principle without a mechanism; a workable one (colour codes, hashtags, summary from memory, status field) had to be built outside the template. | Literature README, reading codes, note template | DONE in 0.2 |
| 13 | 2026-12 | Template improvements had no route to projects already created. | `CHANGELOG.md`, `UPGRADE.md` | DONE in 0.2 |
| 14 | 2026-12 | The instructions loaded in every session had grown to several hundred lines, most of them needed for one kind of task only. | Always-loaded files cut to under 200 lines; detail in folder READMEs; path-scoped rules | DONE in 0.2 |
| 15 | 2026-12 | Nothing prepared the replication package during the project: data provenance, run time and the link from each reported number to its script would have had to be reconstructed at submission. | `REPLICATION.md` | DONE in 0.2 |
| 16 | 2026-12 | The data rules were instructions only; nothing stopped an accidental tool call on a data file or on row-level output. | `.claude/hooks/data_guard.sh` | DONE in 0.2 — reduces accidents; not a security boundary |
| 17 | 2026-12 | The template recorded what an agent may read, but not under which account terms the AI tool runs. | AI account lines in `PROJECT.md` §6 | DONE in 0.2 |
| 18 | 2026-12 | There is no ledger of numeric claims with tolerances: `REPLICATION.md` §7 maps each reported number to its output file, but nothing compares the manuscript with the outputs. | — | OPEN — deliberately not done yet |
| 19 | 2026-12 | There are no conventions for cross-language replication (a second implementation in another language) or for plotting the data before estimating. | — | OPEN — deliberately not done yet |
| 20 | 2026-12 | There is no external preregistration option; the chronology rests on Git commits inside the project. | — | OPEN — deliberately not done yet |
| 21 | 2026-12 | There is no setup script that installs the packages a project needs; `renv::restore()` is the current answer. | — | OPEN — deliberately not done yet |
| 22 | 2026-12 | The data guard hook has been run on macOS only; its behaviour in Git Bash on Windows is untested. | — | OPEN — run the hook's `--check` and one blocked action on Windows |
