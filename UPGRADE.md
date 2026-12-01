# Upgrading an Existing Project

A project is a copy of the template taken on the day it was created. A new
template version changes nothing in an existing project. This procedure
brings a project up to date, one step at a time.

Nothing here is mandatory. Each step stands on its own; adopt the ones that
solve a problem the project actually has. Do every step in its own commit so
that it can be reviewed and undone.

## Before starting

1. Commit or stash all work in progress and push. Upgrade from a clean
   working tree.
2. Read the `CHANGELOG.md` entries newer than the version recorded in the
   project's `PROJECT.md`.
3. Do not upgrade in the days before a submission. No step below changes a
   result, but a deadline is the wrong time to change habits.

## What must not be touched

* **Scripts that have produced reported results.** Their hashes are recorded
  in results memos and run records. Do not edit them to use `00_setup.R` or
  `R/lib/`. New conventions apply to scripts written from now on.
* **Anything belonging to a tagged or submitted version.**
* **Existing outputs, plans and reviews.** They are the record.

## 0.1 → 0.2

Ordered from cheapest to most involved. Paths on the left are in
`templates/project/` of this repository.

### Step 1 — Agent instructions (about ten minutes)

Replace the project's `AGENTS.md` and `CLAUDE.md` with the new ones, and copy
`.claude/rules/`.

Then make four things true, because the new instructions rely on them:

* **The READMEs the instructions point to exist.** `AGENTS.md` §6 sends the
  agent to `R/README.md`, `literature/README.md` and
  `verification/README.md` for the rules that are no longer in `AGENTS.md`
  itself. Copy all three in this step, even if Steps 7 and 8 are done later.
* **A state file exists under the name the instructions use.** If the project
  already keeps its current state in a file with another name, either rename
  it to `STATE.md` or change the file name in `AGENTS.md` §2 and §9 and in
  `CLAUDE.md`. Do not keep two state files.
* **`PROJECT.md` carries the settings the instructions read**: the AI data
  access level (Step 2) and the commit setting (new template `PROJECT.md`
  §6). Adding these few lines to the existing file is enough; rewriting the
  whole file is optional.
* **Project-specific rules survive.** If the old `CLAUDE.md` or the state
  file contains standing instructions of the researcher's own (wording
  rules, build rules, what may be named in public material), move them to
  `PROJECT.md` §7 "Project-Specific Overrides" before replacing the files.

### Step 2 — AI data access level (a decision, not a file change)

Read the data's licence or data-use terms if that has not been done. Record
in `PROJECT.md` what they require, and set the level: `FULL`,
`AGGREGATE_ONLY` or `NONE` (new template `PROJECT.md` §3; behaviour in
`AGENTS.md` §5). Enter the decision in the decision register.

Add the three AI account lines from the new template `PROJECT.md` §6 (account
type, whether model-training use is switched off, date checked) and fill them
in after looking at the account. While they are blank and the data is not
public, the new `AGENTS.md` tells the agent to ask before reading data.

If scripts already write individual records somewhere under `output/`, add
those paths to `.gitignore` if they are not there, and write new ones under
`output/rowlevel/`.

### Step 3 — State file and work log

Copy `WORKLOG.md` and start it today. Do not reconstruct earlier entries from
memory.

If the state file has grown by stacking dated sections, move those sections
into `WORKLOG.md` unchanged, under a heading that says where they came from:
they are the record of the work so far. Then rewrite the state file once into
the shape of the template's `STATE.md`: one description of the present, each
fact stated once. While doing this, check every "still open" item against the
plans and the decision register; stacked sections tend to list as open what
was decided later.

Session files in `sessions/`, if any were written, stay where they are or are
moved into `WORKLOG.md` the same way. Do not delete them.

### Step 4 — Decision register

Create `decisions/DECISIONS.md` from the template and index the decisions the
project has already taken, one row each, pointing to where the reasoning is.
Do not move or rewrite the reasoning. Fill in the timing column (before or
after results) from the Git history, not from memory.

### Step 5 — AI usage log

Copy `ai_usage/README.md` and `ai_usage/LOG.md`. Start the log today. For
past work, add rows only where the Git history or existing review files show
what was done; do not reconstruct from memory. Draft the AI-use statement for
the paper in the same file.

### Step 6 — Guards

Copy `.githooks/`, `.gitattributes` and `.claude/hooks/`, merge the new lines
of the template `.gitignore` into the project's own (keep the project's
existing exceptions), and merge the `hooks` block of the template
`.claude/settings.json` into the project's. Copy the "Hooks" section of the
template `data/README.md`.

* Do Step 2 first. Unless `PROJECT.md` says `AI data access level: FULL`,
  the Claude Code hook blocks reading of `output/rowlevel/` and of the data
  folder. If the project keeps individual records elsewhere under `output/`,
  the hook does not know about them.
* Run `bash .claude/hooks/data_guard.sh --check` on every computer.

* Run `git config core.hooksPath .githooks` on every computer that has a
  clone.
* Files under `data/` that the project already tracks on purpose need a line
  in `.githooks/data-exceptions`, or the next commit that touches them is
  refused.
* `.gitattributes` changes how line endings are stored. Apply it with
  `git add --renormalize .` in a commit that contains nothing else. On a
  project developed on one operating system this commit is usually empty or
  small. If scripts whose hashes are recorded change in that commit, undo it
  and leave `.gitattributes` out: recorded hashes take priority.

### Step 7 — R conventions for new code

Copy `R/00_setup.R` (set `PROJECT_ID` in it), `R/run_all.R`,
`R/_script_template.R`, `R/lib/README.md` and `.Renviron.example`
(`R/README.md` was copied in Step 1).

* New scripts start from `_script_template.R`.
* If the project keeps scripts in subfolders, `run_all.R` does not see them;
  adjust its folder or run scripts individually.
* When a new pipeline or a new version of the analysis is started, that is
  the moment to move the shared functions into `R/lib/` — as part of the new
  scripts, never by editing the frozen ones.
* If the project already writes its own run records, keep them; the template
  only standardizes what such a record contains.
* Set up `renv` (`R/README.md`) at the start of the next analysis phase.

### Step 8 — Literature

Copy `READING_CODES.md` and `zotero-note-template.md` if the project's
reading notes are to live in the repository (`literature/README.md` was
copied in Step 1). Existing discovery and synthesis files stay where they
are.

### Step 9 — Replication notes

Copy `REPLICATION.md` and fill in what is already known: the data sources
and their terms (§2), the dataset list (§3), the scripts (§5), and the
output map (§7) for every exhibit and number that the manuscript already
reports. Take script names and output files from the run records and results
memos, not from memory. Leave open what cannot be traced, and list it in the
state file.

### Step 10 — Tidy up

* Delete `sessions/` if it is empty, and
  `.research-os/templates/CHECKPOINT_TEMPLATE.md`.
* Add the project `README.md` from the template and adjust its folder map to
  the folders the project really has.
* Change the "Research OS version" line in `PROJECT.md` to the new version,
  and list the steps that were skipped under "Project-Specific Overrides".

## After upgrading

Note in `FRICTION_LOG.md` of this repository anything in the upgrade that did
not fit the project. That is how the next version gets better.
