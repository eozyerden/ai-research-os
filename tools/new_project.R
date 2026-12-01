# tools/new_project.R
#
# Creates a new research project from templates/project/.
#
#   Rscript tools/new_project.R <project-id> ["Project title"] [--no-data-dirs]
#
# Reads two environment variables (see templates/project/.Renviron.example):
#   RESEARCH_PROJECTS_ROOT   the new repository is created in <root>/<project-id>/
#   RESEARCH_DATA_ROOT       data folders are created in <root>/<project-id>/
#
# R reads the user's .Renviron at startup, and values found there replace
# variables given on the command line. To create a project somewhere else
# (for example a throw-away project in a temporary folder), start R without
# that file:
#   RESEARCH_PROJECTS_ROOT=... RESEARCH_DATA_ROOT=... \
#     Rscript --no-environ tools/new_project.R <project-id>
#
# What it does: copies the template, fills in the project ID, title, date and
# Research OS version, creates the external data folders, runs `git init` and
# enables the pre-commit check. It does not commit, create a remote, or push.
#
# --no-data-dirs   skip the external data folders (use for confidential or
#                  restricted projects until the storage arrangement is agreed)

args <- commandArgs(trailingOnly = TRUE)
flags <- args[startsWith(args, "--")]
positional <- args[!startsWith(args, "--")]

fail <- function(...) {
  cat("Error: ", ..., "\n", sep = "")
  quit(status = 1)
}

if (length(positional) < 1L || length(positional) > 2L ||
    length(setdiff(flags, "--no-data-dirs")) > 0L) {
  fail("usage: Rscript tools/new_project.R <project-id> [\"Project title\"] [--no-data-dirs]")
}

project_id <- positional[1]
title <- if (length(positional) == 2L) positional[2] else project_id
make_data_dirs <- !("--no-data-dirs" %in% flags)

if (!grepl("^[a-z][a-z0-9]*(-[a-z0-9]+)*$", project_id)) {
  fail("project ID must be lowercase letters, digits and single hyphens, ",
       "starting with a letter (for example: municipal-debt). Got: ", project_id)
}

# ---- locate the framework repository ----------------------------------------

file_arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (length(file_arg) != 1L) fail("run this script with Rscript.")
script_path <- normalizePath(sub("^--file=", "", file_arg), winslash = "/")
framework <- dirname(dirname(script_path))
template <- file.path(framework, "templates", "project")
if (!dir.exists(template)) fail("template folder not found: ", template)

# ---- locations ---------------------------------------------------------------

projects_root <- Sys.getenv("RESEARCH_PROJECTS_ROOT", unset = "")
data_root <- Sys.getenv("RESEARCH_DATA_ROOT", unset = "")

if (!nzchar(projects_root)) fail("RESEARCH_PROJECTS_ROOT is not set.")
if (!dir.exists(projects_root)) fail("RESEARCH_PROJECTS_ROOT does not exist: ", projects_root)
if (make_data_dirs) {
  if (!nzchar(data_root)) fail("RESEARCH_DATA_ROOT is not set (or pass --no-data-dirs).")
  if (!dir.exists(data_root)) fail("RESEARCH_DATA_ROOT does not exist: ", data_root)
}

dest <- file.path(normalizePath(projects_root, winslash = "/"), project_id)
if (file.exists(dest)) fail("already exists, nothing was changed: ", dest)

# ---- Research OS version -----------------------------------------------------

git_in <- function(dir, args) {
  out <- tryCatch(
    suppressWarnings(system2("git", c("-C", shQuote(dir), args),
                             stdout = TRUE, stderr = FALSE)),
    error = function(e) character(0)
  )
  status <- attr(out, "status")
  if (!is.null(status) && status != 0) return(character(0))
  out
}

version <- git_in(framework, c("describe", "--tags", "--always"))
if (length(version) == 0L) {
  version <- "unknown (framework folder is not a Git repository)"
} else {
  version <- version[1]
  dirty <- git_in(framework, c("status", "--porcelain", "--", "templates"))
  if (length(dirty) > 0L) version <- paste0(version, " + uncommitted template changes")
}

# ---- copy the template and fill in the placeholders ---------------------------
#
# Text is handled as bytes so that a title with non-ASCII letters is written
# correctly whatever the locale of the R session (the files are UTF-8).

today <- format(Sys.Date(), "%Y-%m-%d")
replacements <- c(
  "{{PROJECT_ID}}" = project_id,
  "{{PROJECT_TITLE}}" = title,
  "{{CREATED_DATE}}" = today,
  "{{RESEARCH_OS_VERSION}}" = version
)

files <- list.files(template, all.files = TRUE, recursive = TRUE, no.. = TRUE)
dir.create(dest)

built <- tryCatch({
  for (f in files) {
    target <- file.path(dest, f)
    dir.create(dirname(target), recursive = TRUE, showWarnings = FALSE)
    if (!file.copy(file.path(template, f), target, copy.mode = TRUE)) {
      stop("could not copy ", f)
    }
  }
  for (f in c("PROJECT.md", "STATE.md", "WORKLOG.md", "REPLICATION.md",
              "README.md", file.path("R", "00_setup.R"))) {
    path <- file.path(dest, f)
    con <- file(path, open = "rb")
    text <- readLines(con, warn = FALSE)
    close(con)
    for (key in names(replacements)) {
      text <- gsub(key, replacements[[key]], text, fixed = TRUE, useBytes = TRUE)
    }
    con <- file(path, open = "wb")
    writeLines(text, con, sep = "\n", useBytes = TRUE)
    close(con)
  }
  TRUE
}, error = function(e) conditionMessage(e))

if (!isTRUE(built)) {
  # Remove the half-built folder; it did not exist before this run.
  unlink(dest, recursive = TRUE)
  fail(built, " (nothing was left behind in ", dest, ")")
}

# ---- external data folders ---------------------------------------------------

data_dir <- NA_character_
if (make_data_dirs) {
  data_dir <- file.path(normalizePath(data_root, winslash = "/"), project_id)
  for (d in c("raw", "intermediate", "external", "generated")) {
    dir.create(file.path(data_dir, d), recursive = TRUE, showWarnings = FALSE)
  }
}

# ---- Git ---------------------------------------------------------------------

git_ok <- length(git_in(dest, c("init", "-q"))) == 0L &&
  dir.exists(file.path(dest, ".git"))
if (git_ok) {
  git_in(dest, c("config", "core.hooksPath", ".githooks"))
  Sys.chmod(file.path(dest, ".githooks", "pre-commit"), mode = "0755")
}

# ---- report ------------------------------------------------------------------

cat("\nCreated project '", project_id, "'\n", sep = "")
cat("  Repository:        ", dest, "\n", sep = "")
cat("  Data folders:      ",
    if (make_data_dirs) data_dir else "not created (--no-data-dirs)", "\n", sep = "")
cat("  Research OS:       ", version, "\n", sep = "")
cat("  Git:               ",
    if (git_ok) "initialized, pre-commit check enabled, nothing committed"
    else "NOT initialized (is git installed?)", "\n", sep = "")
cat("\nNext:\n")
cat("  1. Fill in PROJECT.md (summary, language, data sensitivity,\n")
cat("     AI data access level, AI account, commit setting), STATE.md and\n")
cat("     the first entry of WORKLOG.md.\n")
cat("  2. Review the files, then make the first commit:\n")
cat("       git add .        (first commit only; afterwards stage named files)\n")
cat("       git commit -m \"Initialize ", project_id, " research project\"\n", sep = "")
cat("  3. Create a private GitHub repository and push when you are ready.\n")
