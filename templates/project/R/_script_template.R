# R/NN_short_name.R
#
# Purpose:  [what this script produces, in one or two sentences]
# Design:   [plans/... section this script implements]
# Reads:    [data_path(...) files, or outputs of earlier scripts]
# Writes:   [output/<name>/...]
# Outcome:  [does this script read an outcome variable? yes / no]
#
# Copy this file to R/NN_short_name.R (NN = next free two-digit number).
# Run from the project root:  Rscript R/NN_short_name.R

source("R/00_setup.R")

run_start("R/NN_short_name.R", design = "plans/[file].md, section [x]")

out <- out_dir("short_name")

# ---- read ------------------------------------------------------------------

# raw <- read.csv(data_path("raw", "file.csv"), fileEncoding = "UTF-8")
# check("Raw file has the expected number of rows", nrow(raw) == 1234,
#       detail = paste("got", nrow(raw)))

# ---- compute ---------------------------------------------------------------

# Functions used by more than one script belong in R/lib/, not here.

# ---- write -----------------------------------------------------------------

# Aggregate results:
# write.csv(estimates, file.path(out, "estimates.csv"), row.names = FALSE)
#
# Anything produced because of what earlier results showed:
# write.csv(x, file.path(out, "post_result_description.csv"), row.names = FALSE)
#
# Individual records (never tracked, never opened by an AI agent below FULL):
# write.csv(rows, rowlevel_path("short_name", "hand_check.csv"), row.names = FALSE)

run_finish(out)
