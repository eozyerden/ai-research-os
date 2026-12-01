# {{PROJECT_TITLE}}

Research project `{{PROJECT_ID}}`, created from the AI-Mediated Research OS
template (version {{RESEARCH_OS_VERSION}}).

Start with `PROJECT.md` (what the project is) and `STATE.md` (where it
stands). `WORKLOG.md` is the dated record of what was tried, what worked and
what failed. `REPLICATION.md` is the README of the future replication
package, kept current from the first day. AI agents start with `AGENTS.md`.

## Folder map

| Folder | Holds |
|---|---|
| `R/` | Analysis code. `00_setup.R` is sourced by every script; shared functions live in `R/lib/`. See `R/README.md`. |
| `data/` | Nothing but a README. Data lives outside Git under `RESEARCH_DATA_ROOT`. |
| `output/` | What the code produces: `tables/`, `figures/`, `diagnostics/` (not tracked), `rowlevel/` (never tracked). |
| `plans/` | Designs and analysis plans, committed before the analysis they govern. |
| `decisions/` | `DECISIONS.md`, the register of decisions, and any long decision records. |
| `research/` | Results memos, institutional notes, data-provenance notes. |
| `literature/` | `discovery/` (unread candidates), `trusted/` (notes on papers the researcher has read), `synthesis/` (built on trusted notes only). See `literature/README.md`. |
| `verification/` | Reviews and checks: `technical/`, `methods/`, `independent/`. See `verification/README.md`. |
| `manuscript/` | Manuscript source; `journal/` for the chosen outlet's template and instructions. |
| `ai_usage/` | Internal log of consequential AI involvement. |
| `.research-os/templates/` | Templates for decision records and review reports. |
| `.claude/` | Claude Code settings; `rules/`: short reminders that load when an R script or a file in `literature/`, `manuscript/` or `verification/` is opened; `hooks/data_guard.sh`: blocks accidental reads and edits of data (see `data/README.md`). |

## On a new computer

1. Clone the repository. On Windows, Git for Windows is required: the
   pre-commit check and the Claude Code hook run in its Git Bash.
2. Run `git config core.hooksPath .githooks` inside it (enables the
   pre-commit check; needed once per clone).
3. Set `RESEARCH_DATA_ROOT` for R (see `.Renviron.example`).
4. Run `bash .claude/hooks/data_guard.sh --check` and confirm that it shows
   the data folder and the AI data access level you expect.
5. If the project uses `renv`: `Rscript -e "renv::restore()"`.

## Every session

1. **PULL** before editing.
2. Work; **SAVE** files in the editor.
3. **COMMIT** each completed unit of work, staging named files.
4. Before the last commit, `STATE.md` describes the present and `WORKLOG.md`
   has an entry for the session.
5. **PUSH** at the end. Work that is on one computer only is not backed up.

Never edit the project on two computers without synchronizing in between.
