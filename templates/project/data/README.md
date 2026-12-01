# Project Data

Research datasets are stored outside the Git repository.

The default external location is:

`RESEARCH_DATA_ROOT/<PROJECT_ID>/`

Expected external structure:

```text
raw/
intermediate/
external/
generated/
```

## Rules

- `raw/` contains immutable original/source data.
- `intermediate/` contains cleaned, merged, or transformed data that may be expensive to recreate.
- `external/` contains supplementary data obtained from external sources.
- `generated/` contains temporary or easily reproducible data products.

Project code reaches these folders through `data_path()` in `R/00_setup.R`,
which reads `RESEARCH_DATA_ROOT`. No Mac or Windows paths in code.

## What may enter the repository

- Aggregate results (tables of counts and estimates) are written under
  `output/` and tracked.
- Individual records never enter the repository. Where scripts write them
  and who may open them is in `AGENTS.md` §5.
- A small public aggregate file may be tracked under `data/` if the
  researcher decides so. That takes two entries, each with a comment giving
  the reason: an exception in `.gitignore` and a line in
  `.githooks/data-exceptions`.

## Before the first analysis

Read the licence or data-use terms and record in `PROJECT.md` §3 what they
require, then set the AI data access level there. What applies until that is
done is in `AGENTS.md` §5.

Enter each data source in `REPLICATION.md` §2.3 on the day it is obtained:
where it came from, on what terms, and how someone else would get it.

Confidential or restricted data may require a different storage arrangement
defined by the individual project.

## Hooks

In Claude Code, `.claude/hooks/data_guard.sh` runs before every file and
shell tool call. It blocks:

- Edit and Write under `data/` (README files excepted) and under
  `RESEARCH_DATA_ROOT`, at every AI data access level;
- unless `PROJECT.md` contains the line `AI data access level: FULL`: Read
  and search under `output/rowlevel/` and under `RESEARCH_DATA_ROOT`, and
  shell commands that name `output/rowlevel`. At `FULL`, only this project's
  own folder under `RESEARCH_DATA_ROOT` can be read.

The hooks reduce accidents. They are not a security boundary:

- A script that reads data through `data_path()` is not stopped, whoever
  runs it. Under `AGGREGATE_ONLY` the rule that the researcher runs such
  scripts is kept by the agent, not by a hook.
- A shell command that reaches the data under another name is not stopped.
- Nothing stops an agent from editing `PROJECT.md`. Setting the level is the
  researcher's decision.
- If the hook cannot find `RESEARCH_DATA_ROOT`, it guards only the folders
  inside the project.
- The hooks exist only in Claude Code. Other agents are bound by `AGENTS.md`
  alone.

The rules in `AGENTS.md` §4 and §5 apply whether or not a hook catches a
violation. For data that must never reach an AI provider, do not rely on
these hooks.

On each computer, check once what the hook found:

```text
bash .claude/hooks/data_guard.sh --check
```

On Windows the hook runs in Git Bash, so Git for Windows must be installed.

**Setting the level to `FULL`.** Besides the line in `PROJECT.md`, delete
`"Read(./output/rowlevel/**)"` from `.claude/settings.json`. That line keeps
the Read tool and project-wide searches out of the folder at every level,
which the hook cannot do for searches.
