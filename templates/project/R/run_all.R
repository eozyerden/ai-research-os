# R/run_all.R
#
# Runs every numbered analysis script in R/ in name order, each in a fresh R
# process, and stops at the first failure.
#
#     Rscript R/run_all.R
#
# A script is included when its file name starts with two digits
# (01_..., 02_..., ...). 00_setup.R is not a script to run and is skipped.
# The order of the file names is the order of the pipeline.

if (!file.exists("PROJECT.md")) {
  stop("Run from the project root (the folder that contains PROJECT.md).",
       call. = FALSE)
}

scripts <- sort(
  list.files("R", pattern = "^[0-9]{2}.*\\.R$", full.names = TRUE),
  method = "radix"
)
scripts <- scripts[basename(scripts) != "00_setup.R"]

if (length(scripts) == 0L) {
  cat("No numbered scripts found in R/.\n")
  quit(status = 0)
}

rscript <- file.path(
  R.home("bin"),
  if (.Platform$OS.type == "windows") "Rscript.exe" else "Rscript"
)

for (s in scripts) {
  cat("\n==== ", s, " ====\n", sep = "")
  status <- system2(rscript, shQuote(s))
  if (status != 0) {
    stop("Stopped: ", s, " failed (exit status ", status, ").", call. = FALSE)
  }
}

cat("\nAll ", length(scripts), " script(s) finished.\n", sep = "")
