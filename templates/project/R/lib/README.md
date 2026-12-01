# Shared Functions

Every `.R` file in this folder is sourced by `R/00_setup.R`, in name order,
before any analysis script runs. The hash of each file is written to every
`run_info.json`.

Put a function here as soon as a second script needs it. Typical contents:
reading and cleaning routines for the project's data, classification and
sample-definition rules, variable construction, estimation wrappers.

Files here define functions only. They do not read data, write output or
print results when sourced.
