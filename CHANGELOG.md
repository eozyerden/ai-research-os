# Changelog

Each version lists what changed in the template and why. Projects are copies
of the template: a new version does not change an existing project. To adopt
changes in an existing project, follow `UPGRADE.md`.

## 0.2 — 2026-12-01

Based on a review of the template after three months of use. The gaps it
addresses are listed in `FRICTION_LOG.md`.

### Project state

* **`PROJECT.md` now holds only stable configuration; the new `STATE.md`
  holds the current state.** One long file mixing both does not stay
  current.
* **`STATE.md` is rewritten in place, never appended to.** Stacked dated
  status sections drift apart.
* **`WORKLOG.md` is the dated record of the work**: append-only entries that
  say what was attempted, what worked, what failed and why, with pointers to
  decisions. A state file that is rewritten in place cannot hold that, and
  the Git history of one file is not a log anyone reads.
* **Decisions are one register, `decisions/DECISIONS.md`**, with long
  reasoning kept in plans. One file per decision is more bookkeeping than
  real work sustains.
* **`sessions/` and the checkpoint template are removed.** `STATE.md` and
  `WORKLOG.md` do that job with two files instead of one file per session.
* **New project `README.md`** with a folder map, the steps for a new
  computer, and the session rhythm.

### Agent instructions

* **`AGENTS.md` is the single source of the rules; `CLAUDE.md` imports it**
  and adds only the Project Steward role. The escalation list existed in five
  places and the verification order in three, with differences.
* **The instructions loaded in every session are at most 200 lines**
  (`AGENTS.md` plus `CLAUDE.md`). The Claude Code documentation gives 200
  lines as the target; the first draft of this version had 344. `AGENTS.md`
  keeps what every session needs. The rules for R code, literature and
  verification are in `R/README.md`, `literature/README.md` and the new
  `verification/README.md`, each stated in one place, and `AGENTS.md` §6
  points to them.
* **Path-scoped rules in `.claude/rules/`** point Claude Code to the same
  READMEs when it opens an R script or a file in `literature/`,
  `manuscript/` or `verification/`. They contain no rule text of their own.
* **The project is self-contained.** Template files no longer refer to
  `PRINCIPLES.md` or `PROFILE.md`, which are not copied into a project.
* **The instructions now name the folders** for record templates and for the
  AI usage log.
* **Commit and push authority is one setting** in `PROJECT.md` §6.

### Code

* **`R/00_setup.R`, `R/lib/`, `R/run_all.R`, `R/_script_template.R`,
  `R/README.md`.** The template shipped an empty `R/` folder, which
  invites copying shared functions from script to script.
* **Run records are part of the template**: `run_start()`, `check()`,
  `run_finish()` write `run_info.json` (hashes, commit, versions, design
  document, checks).
* **`tr_key()`** for joins on Turkish text.
* **`.Renviron.example`**, and `renv` instructions in `R/README.md`.

### Replication

* **`REPLICATION.md` is part of the project from the first day.** It is the
  README of the future replication package: data availability, provenance
  and rights, dataset list, computational requirements with run time,
  description of programs, instructions to replicators, a map from every
  table, figure and quoted number to its script and output file, a section
  for restricted data, and data citations. These are the elements the AEA
  Data and Code Availability Policy requires; assembling them at submission
  means reconstructing them from memory.
* **Run logs stay untracked.** The console log of a script that reads
  individual records can contain them, and the pre-commit check does not
  look inside files. The tracked evidence of a run is `run_info.json`; the
  master run log is produced, and read, when the package is assembled.

### Chronology

* **Design before outcome, `post_result_` after.** The rule and the file-name
  prefix are now in `AGENTS.md` §8; the decision register records whether a
  decision came before or after results.

### Data and AI

* **AI data access level** (`FULL`, `AGGREGATE_ONLY`, `NONE`) in `PROJECT.md`
  §3, with the behaviour for each in `AGENTS.md` §5. Keeping data out of Git
  did not address what an agent sees when code runs.
* **The AI account is recorded** in `PROJECT.md` §6: consumer plan or
  commercial terms, whether model-training use is switched off, and the date
  this was checked. An access level says what an agent may read; it does not
  say what the provider may do with it. While the lines are blank and the
  data is not public, `AGENTS.md` §5 tells the agent to ask before reading
  data or row-level output.
* **`output/rowlevel/`** is the only place for individual records; ignored by
  Git and denied to Claude Code's file reader in `.claude/settings.json`.
* **Pre-commit check** (`.githooks/pre-commit`) refuses data folders, dataset
  file formats and large files; researcher-approved exceptions are listed in
  `.githooks/data-exceptions`.
* **A Claude Code hook, `.claude/hooks/data_guard.sh`,** blocks Edit and
  Write under `data/` and under `RESEARCH_DATA_ROOT`, and, unless the level
  is `FULL`, Read of row-level output and of the data root and shell
  commands that name `output/rowlevel`. An instruction does not stop an
  accidental tool call. The hook is plain bash: nothing to install on macOS,
  Git for Windows on Windows. It reduces accidents and is not a security
  boundary; `data/README.md` lists what it does not stop.
* **The pre-commit check and the hook run under `LC_ALL=C`**, so that
  matching file names cannot depend on the computer's locale (in a Turkish
  locale some systems fold `I` to dotless `ı`).
* **`.gitignore`** also covers dataset formats, LaTeX and Python build files,
  `renv` libraries and Obsidian settings. **`.gitattributes`** fixes line
  endings so that script hashes agree across macOS and Windows.
* **`ai_usage/LOG.md`** replaces the empty folder, and `ai_usage/README.md`
  separates the internal record from what appears in public material.

### Literature

* **`literature/README.md`** defines the gate as the `status` field of each
  note, and **`READING_CODES.md`** and **`zotero-note-template.md`** give it a
  working mechanism.

### Framework

* **`tools/new_project.R`** performs the mechanical steps of project
  creation; `NEW_PROJECT.md` is rewritten around it.
* **`UPGRADE.md`**, **`FRICTION_LOG.md`** and this changelog are new.
* `PRINCIPLES.md` §2 and §14, `IMPLEMENTATION.md`, `MIGRATE_PROJECT.md` and
  `researcher/PROFILE.md` are brought in line with the above.

## 0.1 — 2026-08-27 to 2026-09-02

Initial version: principles, researcher profile, current implementation,
project template, record templates, new-project and migration procedures,
agent entry points.
