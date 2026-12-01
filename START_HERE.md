# START HERE — AI Research OS

## What this repository is

This is a framework repository, not a research project. It holds the rules and
templates from which individual research projects are created.

Three layers:

* `PRINCIPLES.md` — the framework's rules, independent of any tool.
* `IMPLEMENTATION.md` and `researcher/PROFILE.md` — current tool choices and
  researcher preferences.
* `templates/project/` — copied to create each project. Never edit it while
  creating one.

`NEW_PROJECT.md`, `MIGRATE_PROJECT.md` and `UPGRADE.md` are procedures to
execute, not background reading.

## If you are an AI agent

Read in this order, stopping when you have what the task requires:

1. `PRINCIPLES.md`
2. `researcher/PROFILE.md`
3. `IMPLEMENTATION.md`
4. `NEW_PROJECT.md` (new project), `MIGRATE_PROJECT.md` (existing project) or
   `UPGRADE.md` (project made from an older template)

## Inside a project

A project is self-contained: it does not include this repository, and its
files do not refer to files here. When working inside a project, read:

1. the project's `AGENTS.md` — the rules for every agent (`CLAUDE.md` imports
   it and adds the Project Steward role);
2. `PROJECT.md` — the stable configuration;
3. `STATE.md` — where the project stands, and the documents it names as
   authoritative. `WORKLOG.md` is the dated record of how it got there.

## Authority

The researcher is the final scientific decision-maker. Technical work is
normally delegated; consequential scientific choices are escalated.

The boundary is defined in `PRINCIPLES.md` §2 and, inside a project, in
`AGENTS.md` §3. Read them rather than inferring the line.

## Durable memory

The repository is the project's memory, not the conversation. Reasoning that a
future session would need to reconstruct belongs in a file. See
`PRINCIPLES.md` §3 and §14.

An independent review is evidence for the researcher to weigh, not a decision.
Record material disagreements rather than resolving them silently.

## Data

Research data lives outside Git, under `RESEARCH_DATA_ROOT`. Raw data is
immutable. What an AI agent may see is set per project. See `PRINCIPLES.md`
§15 and `templates/project/data/README.md`.

## Git rhythm

Tell the researcher explicitly when to SAVE, COMMIT, PUSH, and PULL. The
sequence and its rationale are in `IMPLEMENTATION.md` §7.

## Before consequential work

State back to the researcher:

1. which documents govern this task;
2. which decisions you must not make alone;
3. what artifact you will produce, and when you will commit it.

If any of the three is unclear, ask rather than infer.
