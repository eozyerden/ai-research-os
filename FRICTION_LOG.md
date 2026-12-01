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
| 1 | 2026-12 | One file per session and one file per decision were more bookkeeping than real work sustains; those folders went unused, and a single state file and a numbered decision list took their place. | `STATE.md`, decision register; `sessions/` removed | DONE in 0.2 |
| 2 | 2026-12 | `PROJECT.md` mixed stable configuration with fast-changing state and grew too long to stay current. | Split into `PROJECT.md` and `STATE.md` | DONE in 0.2 |
| 3 | 2026-12 | Nothing said how a state file should be kept; appended dated sections drift apart. | `STATE.md` is rewritten in place | DONE in 0.2 |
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
