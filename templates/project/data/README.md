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
