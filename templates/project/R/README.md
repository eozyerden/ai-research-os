# R Code Conventions

Read this before writing, changing or running R code in this project.

## Layout

| File or folder | Role |
|---|---|
| `00_setup.R` | Sourced first by every script. Paths, shared code, run record. Base R only. |
| `lib/` | Functions used by more than one script. Each function is defined here once. |
| `NN_name.R` | Analysis scripts, numbered in pipeline order. One number per script. |
| `_script_template.R` | Starting point for a new script. |
| `run_all.R` | Runs all numbered scripts in order, each in a fresh R process. |

Run everything from the project root:

```text
Rscript R/03_primary.R
Rscript R/run_all.R
```

The project runs on macOS and Windows. Use `Rscript` (`Rscript.exe` on
Windows; plain `R` is an alias for something else in PowerShell).

## Rules

1. **One definition per function.** If a second script needs a function, move
   it to `R/lib/` and delete the copy. A rule that exists in two places will
   eventually be corrected in only one of them.
2. **Paths come from helpers.** `data_path()` for external data, `out_path()`
   and `out_dir()` for results, `rowlevel_path()` for individual records. No
   absolute paths and no `setwd()`.
3. **Every result has a run record.** A script that produces results calls
   `run_start()`, records deterministic checks with `check()`, and ends with
   `run_finish(out)`. That writes `run_info.json` beside the outputs: when it
   ran, the script's hash, the hashes of `00_setup.R` and of each `lib/` file,
   the Git commit, whether the code was committed, R and package versions,
   the design document, and every check with its result. A failed check makes
   the script exit with an error after the record is written.
4. **Commit the script before the run that counts.** Then `code_committed` is
   `true` and the results memo can cite script, hash and commit.
5. **Chronology is `AGENTS.md` §8.** It is what `run_start(design = ...)` and
   the `post_result_` file-name prefix are for.
6. **Individual records are written through `rowlevel_path()`.** Where they
   go and who may open them is `AGENTS.md` §5. Tables of counts and estimates
   go in the normal output folders.
7. **Merges are checked.** Before an important merge or transformation, check
   identifiers, duplicates, missingness and expected row counts. After every
   merge, report how many rows did not match on each side. When joining on
   Turkish text (province, district, institution or programme names), build
   the key with `tr_key()`; dotted and dotless I otherwise drop rows without
   an error.
8. **A script that has produced reported results is frozen.** Do not edit it
   afterwards; write a new numbered script. Its recorded hash is what ties
   the reported numbers to the code.

## Package versions

Once the first real analysis script exists, record the package environment:

```text
Rscript -e "install.packages('renv'); renv::init()"
```

and after adding or updating packages:

```text
Rscript -e "renv::snapshot()"
```

Commit `renv.lock`. On another computer, `renv::restore()` installs the same
versions. Until `renv` is set up, the versions of the loaded packages are
still written to each `run_info.json`.

## The data folder variable

`data_path()` reads `RESEARCH_DATA_ROOT`. Set it once per computer in your
user-level `.Renviron` (see `.Renviron.example` in the project root). The
value differs between computers; the code does not.
