# R/00_setup.R
#
# Shared setup. Every analysis script starts with
#     source("R/00_setup.R")
# and is run from the project root:
#     Rscript R/01_name.R
#
# This file uses base R only. It provides:
#   paths        data_path(), out_path(), out_dir(), rowlevel_path()
#   shared code  everything in R/lib/*.R, sourced once, in name order
#   run record   run_start(), check(), run_finish()  ->  run_info.json
#   text keys    tr_key() for joins on Turkish text
#
# Do not define analysis functions here. Put them in R/lib/.

PROJECT_ID <- "{{PROJECT_ID}}"

# ---- project root ----------------------------------------------------------

project_root <- normalizePath(getwd(), winslash = "/", mustWork = TRUE)

if (!file.exists(file.path(project_root, "PROJECT.md"))) {
  stop("Run scripts from the project root (the folder that contains ",
       "PROJECT.md). Current folder: ", project_root, call. = FALSE)
}
if (grepl("{{", PROJECT_ID, fixed = TRUE)) {
  stop("PROJECT_ID has not been set in R/00_setup.R.", call. = FALSE)
}
if (!isTRUE(l10n_info()[["UTF-8"]])) {
  stop("This R session does not use UTF-8, so Turkish and other non-ASCII ",
       "text would be read or matched wrongly. Use R 4.2 or later on ",
       "Windows; on macOS or Linux start R in a UTF-8 locale ",
       "(for example LC_ALL=en_US.UTF-8).", call. = FALSE)
}

# ---- paths -----------------------------------------------------------------

# Path inside the external data folder, e.g. data_path("raw", "survey.csv").
# Fails loudly instead of guessing when RESEARCH_DATA_ROOT is missing.
data_path <- function(...) {
  root <- Sys.getenv("RESEARCH_DATA_ROOT", unset = "")
  if (!nzchar(root)) {
    stop("RESEARCH_DATA_ROOT is not set. Define it in your user .Renviron ",
         "(see .Renviron.example). Refusing to guess a path.", call. = FALSE)
  }
  if (!dir.exists(root)) {
    stop("RESEARCH_DATA_ROOT points to a folder that does not exist: ", root,
         call. = FALSE)
  }
  file.path(normalizePath(root, winslash = "/"), PROJECT_ID, ...)
}

# Folder under output/, created if needed, e.g. out_dir("primary").
out_dir <- function(...) {
  d <- file.path(project_root, "output", ...)
  dir.create(d, recursive = TRUE, showWarnings = FALSE)
  d
}

# File under output/, parent folder created if needed,
# e.g. out_path("primary", "estimates.csv").
out_path <- function(...) {
  p <- file.path(project_root, "output", ...)
  dir.create(dirname(p), recursive = TRUE, showWarnings = FALSE)
  p
}

# File for row-level output (individual records). output/rowlevel/ is ignored
# by Git and must never be opened by an AI agent below data access level FULL.
rowlevel_path <- function(...) {
  out_path("rowlevel", ...)
}

# ---- text keys for joins on Turkish names ----------------------------------

# Upper-case ASCII key that does not depend on the computer's locale.
# Dotted and dotless I both become "I"; other Turkish letters lose their
# marks; surrounding and repeated spaces are removed. Use the key for
# matching only and keep the original text for display.
tr_key <- function(x) {
  x <- as.character(x)
  x <- chartr(
    "İıiŞşĞğÜüÖöÇçÂâÎîÛû",
    "IIISSGGUUOOCCAAIIUU",
    x
  )
  x <- chartr("abcdefghjklmnopqrstuvwxyz", "ABCDEFGHJKLMNOPQRSTUVWXYZ", x)
  x <- gsub("[[:space:]]+", " ", x)
  trimws(x)
}

# ---- file hash -------------------------------------------------------------

# SHA-256 when available (R >= 4.5, or the digest package), otherwise MD5.
# The algorithm is recorded next to the value.
file_hash <- function(path) {
  tools_ns <- asNamespace("tools")
  if (exists("sha256sum", envir = tools_ns, inherits = FALSE)) {
    f <- get("sha256sum", envir = tools_ns)
    return(list(algo = "sha256", value = unname(f(path))))
  }
  if (requireNamespace("digest", quietly = TRUE)) {
    return(list(algo = "sha256",
                value = digest::digest(file = path, algo = "sha256")))
  }
  list(algo = "md5", value = unname(tools::md5sum(path)))
}

# ---- shared code -----------------------------------------------------------

.lib_files <- sort(
  list.files(file.path(project_root, "R", "lib"), pattern = "\\.R$",
             full.names = TRUE),
  method = "radix"
)
for (.f in .lib_files) source(.f, encoding = "UTF-8")
rm(.f)

# ---- run record ------------------------------------------------------------

.run <- new.env()

# Call once near the top of a script.
#   script  path of the calling script, relative to the project root
#   design  the plan or design note this run implements (file and section)
run_start <- function(script, design = NA_character_) {
  if (!file.exists(file.path(project_root, script))) {
    stop("run_start(): script not found: ", script,
         " (give the path relative to the project root)", call. = FALSE)
  }
  .run$script  <- script
  .run$design  <- design
  .run$started <- Sys.time()
  .run$checks  <- list()
  invisible(TRUE)
}

# Record a deterministic check. Returns TRUE or FALSE invisibly; the script
# continues, and run_finish() stops with an error if any check failed.
check <- function(name, ok, detail = "") {
  if (is.null(.run$script)) stop("check(): call run_start() first.", call. = FALSE)
  ok <- isTRUE(ok)
  detail <- paste(as.character(detail), collapse = " ")
  .run$checks[[length(.run$checks) + 1L]] <- list(
    check = name, status = if (ok) "PASS" else "FAIL", detail = detail
  )
  cat(sprintf("[%s] %s%s\n", if (ok) "PASS" else "FAIL", name,
              if (nzchar(detail)) paste0(" -- ", detail) else ""))
  invisible(ok)
}

.git <- function(args) {
  out <- tryCatch(
    suppressWarnings(system2("git", args, stdout = TRUE, stderr = FALSE)),
    error = function(e) character(0)
  )
  status <- attr(out, "status")
  if (!is.null(status) && status != 0) return(NULL)
  out
}

.json_string <- function(s) {
  s <- gsub("\\", "\\\\", s, fixed = TRUE)
  s <- gsub("\"", "\\\"", s, fixed = TRUE)
  s <- gsub("\n", "\\n", s, fixed = TRUE)
  s <- gsub("\r", "\\r", s, fixed = TRUE)
  s <- gsub("\t", "\\t", s, fixed = TRUE)
  s <- gsub("[[:cntrl:]]", " ", s)
  paste0("\"", s, "\"")
}

.json_scalar <- function(v) {
  if (is.na(v)) return("null")
  if (is.logical(v)) return(if (v) "true" else "false")
  if (is.numeric(v)) return(format(v, digits = 15, scientific = FALSE, trim = TRUE))
  .json_string(as.character(v))
}

.to_json <- function(x, indent = 0L) {
  pad  <- strrep("  ", indent)
  pad1 <- strrep("  ", indent + 1L)
  if (is.null(x)) return("null")
  if (is.list(x)) {
    if (length(x) == 0L) return(if (is.null(names(x))) "[]" else "{}")
    items <- vapply(x, .to_json, character(1), indent = indent + 1L)
    if (!is.null(names(x))) {
      body <- paste0(pad1, .json_string(names(x)), ": ", items, collapse = ",\n")
      return(paste0("{\n", body, "\n", pad, "}"))
    }
    return(paste0("[\n", paste0(pad1, items, collapse = ",\n"), "\n", pad, "]"))
  }
  if (length(x) == 1L) return(.json_scalar(x))
  paste0("[", paste(vapply(x, .json_scalar, character(1)), collapse = ", "), "]")
}

# Call once at the end of a script. Writes run_info.json into `dir` (normally
# the folder that holds this script's outputs) and stops with an error if any
# recorded check failed.
run_finish <- function(dir) {
  if (is.null(.run$script)) stop("run_finish(): call run_start() first.", call. = FALSE)
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)

  fmt <- function(t) format(t, "%Y-%m-%d %H:%M:%S %z")
  script_hash <- file_hash(file.path(project_root, .run$script))
  setup_hash  <- file_hash(file.path(project_root, "R", "00_setup.R"))
  lib <- lapply(.lib_files, function(f) {
    list(file = paste0("R/lib/", basename(f)), hash = file_hash(f)$value)
  })

  commit   <- .git(c("rev-parse", "HEAD"))
  pending  <- .git(c("status", "--porcelain", "--", "R"))
  attached <- setdiff(
    loadedNamespaces(),
    c("base", "compiler", "datasets", "graphics", "grDevices", "grid",
      "methods", "parallel", "splines", "stats", "stats4", "tcltk", "tools",
      "utils")
  )
  packages <- as.list(vapply(sort(attached, method = "radix"), function(p) {
    as.character(utils::packageVersion(p))
  }, character(1)))

  statuses <- vapply(.run$checks, function(c) c$status, character(1))
  n_fail <- sum(statuses == "FAIL")

  info <- list(
    run_started     = fmt(.run$started),
    run_finished    = fmt(Sys.time()),
    project         = PROJECT_ID,
    script          = .run$script,
    design          = .run$design,
    hash_algorithm  = script_hash$algo,
    script_hash     = script_hash$value,
    setup_hash      = setup_hash$value,
    lib             = lib,
    git_commit      = if (length(commit)) commit[1] else NA_character_,
    code_committed  = if (is.null(pending)) NA else length(pending) == 0L,
    r_version       = R.version.string,
    platform        = R.version$platform,
    packages        = if (length(packages)) packages else structure(list(), names = character(0)),
    all_checks_pass = n_fail == 0L,
    n_checks        = length(.run$checks),
    checks          = .run$checks
  )

  target <- file.path(dir, "run_info.json")
  con <- file(target, open = "w", encoding = "UTF-8")
  writeLines(.to_json(info), con)
  close(con)
  cat("Run record written: ", target, "\n", sep = "")

  if (n_fail > 0L) {
    stop(n_fail, " check(s) failed. See ", target, call. = FALSE)
  }
  invisible(target)
}
