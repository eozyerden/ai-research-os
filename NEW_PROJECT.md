# New Project Initialization

This procedure creates a new project using the AI-Mediated Research OS.

The mechanical steps are done by a script, so that they come out the same
every time. The agent's job is to gather the information, run the script, and
help the researcher fill in the two files that need judgment.

## 1. Gather Minimum Project Information

Before creating anything, determine:

* working project title;
* short project ID;
* research type and primary output;
* field/subfield;
* working language and expected manuscript language;
* manuscript format and target outlet, if known;
* primary statistical software;
* data sensitivity, and whether the data comes with licence or data-use
  terms;
* the account the AI tool runs under (consumer plan or commercial terms),
  whether model-training use is switched off, and when that was last checked;
* execution mode, and whether the agent or the researcher commits.

Do not require information that is genuinely unknown at project creation. Use
`undecided` where appropriate.

## 2. Confirm the Project ID

Propose a short filesystem-safe project ID: lowercase letters, digits and
hyphens, for example `municipal-debt` rather than
`My New Municipal Debt Research Project 2026`.

The researcher approves or modifies the proposed ID.

## 3. Check the Two Locations

The computer must define:

* `RESEARCH_PROJECTS_ROOT` — the new repository goes in
  `RESEARCH_PROJECTS_ROOT/<PROJECT_ID>/`;
* `RESEARCH_DATA_ROOT` — external data goes in
  `RESEARCH_DATA_ROOT/<PROJECT_ID>/`.

Neither folder may sit inside a file-sync service such as iCloud Drive,
OneDrive or Dropbox when it holds a Git repository (`IMPLEMENTATION.md` §7).

R takes both values from the user's `.Renviron` and lets that file replace
values given on the command line. To try the script without touching the
real locations, set the two variables to temporary folders and run it with
`Rscript --no-environ`.

## 4. Run the Script

From this framework repository:

```text
Rscript tools/new_project.R <project-id> "Project title"
```

For confidential or restricted data, add `--no-data-dirs`: the external data
folders are then not created until the storage arrangement has been agreed.

The script copies `templates/project/`, fills in the project ID, title,
creation date and the Research OS version, creates the data folders
(`raw/`, `intermediate/`, `external/`, `generated/`), runs `git init`, and
enables the pre-commit check. It refuses to touch a folder that already
exists. It does not commit, create a remote, or push.

If R is not available, do the same steps by hand: copy the template, replace
the four `{{...}}` placeholders in `PROJECT.md`, `STATE.md`, `WORKLOG.md`,
`REPLICATION.md`, `README.md` and `R/00_setup.R`, run `git init`, then
`git config core.hooksPath .githooks`.

## 5. Fill In PROJECT.md and STATE.md

Fill in `PROJECT.md` from the information gathered in step 1. Three things
need the researcher's explicit answer:

* **AI data access level** (§3). If the data is licensed or confidential, or
  its terms have not been read yet, the level is `AGGREGATE_ONLY`.
* **AI account** (§6): account type, whether model-training use is switched
  off, and the date this was checked. The agent does not fill these in from
  assumption; if the researcher has not checked, the lines stay blank.
* **Commits** (§6).

Write the opening `STATE.md`: where things stand, unresolved setup questions,
next actions. Complete the first entry of `WORKLOG.md`, which the script has
dated. If data sources are already known, enter them in `REPLICATION.md`
§2.3; that file is kept from the first day, not written at submission.

Do not invent unknown scientific information. Use `undecided`, `unverified`
or `not yet defined`. Keep both files short.

If consequential decisions already exist, enter them in
`decisions/DECISIONS.md`.

## 6. First Commit

1. Inspect the created files.
2. Stage them and commit: `Initialize <PROJECT_ID> research project`.

Do not create or publish a GitHub remote, and do not push, without the
researcher's authorization. When a remote is created it is private unless the
researcher says otherwise.

## 7. Report Completion

Report:

* local repository location;
* external data location;
* Git status;
* project language and manuscript format;
* AI data access level, AI account lines (filled in or blank) and execution
  mode;
* unresolved setup issues;
* recommended next action.

Do not overwhelm the researcher with implementation details unless something
requires attention.

## Core Rule

Project initialization should reduce administrative burden.

Ask only the questions required to create a safe and usable project. Unknown
research details can be developed collaboratively after initialization.
