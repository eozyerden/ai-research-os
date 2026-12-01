# Replication Notes — {{PROJECT_TITLE}}

**Status:** [NOT STARTED / IN PROGRESS / COMPLETE FOR SUBMISSION] — last
checked [YYYY-MM-DD]

This file becomes the README of the replication package. It is filled in from
the first day and kept current: when a dataset is obtained, a script is
written or an exhibit enters the manuscript, its row is added here in the
same commit. Reconstructing all of this from memory at submission is what
this file exists to prevent.

The sections are the elements that the
[AEA Data and Code Availability Policy](https://www.aeaweb.org/journals/data/data-code-policy)
requires of a package README. Other outlets ask for the same things under
other headings. For widely used wording and worked examples see the
[Social Science Data Editors' template README](https://social-science-data-editors.github.io/template_README/);
the text below is this project's own.

The public package is built as a separate repository when the paper is
submitted. This file, the code and the data that may be shared go into it.

---

## 1. Overview

[Two or three sentences: what the code does, which results of the paper it
reproduces, from which data, and how long a full run takes.]

Not reproduced by this package, and why: [nothing / which results, for
example those that need the restricted data in §8]

---

## 2. Data Availability and Provenance

### 2.1 Rights

- [ ] The authors had legitimate access to all data used in the paper and
      permission to use it.
- [ ] The authors have permission to redistribute the data included in this
      package.

[If a box cannot be ticked, name the dataset and say why.]

### 2.2 Availability in one line

[All data are publicly available / some data cannot be made public / no data
can be made public]

### 2.3 Sources

One block per source, written on the day the data is obtained.

**[Source name]**

* Provider: [institution, URL]
* Content: [unit of observation, period, coverage]
* Obtained: [download address / application / agreement], on [YYYY-MM-DD]
* Version or vintage: [as the provider labels it]
* Terms: [licence or data-use agreement, and where its text is kept]
* Can another researcher obtain it: [yes, freely / yes, by application, see
  §8 / no]
* Cost and time for another researcher: [free and immediate / fee / typical
  waiting time]
* Included in the package: [yes / no, with the reason]
* Citation: [key in §9]

---

## 3. Dataset List

Files the code reads under `RESEARCH_DATA_ROOT/<project-id>/`, and the
analysis files it creates there.

| File | Source (§2.3) | Format | Provided in the package | Notes |
|---|---|---|---|---|
| `raw/[file]` | [source] | [csv / xlsx / …] | [yes / no] | |
| `intermediate/[file]` | created by `R/[NN_name].R` | | [yes / no] | |

---

## 4. Computational Requirements

* **Software:** R [version]. Package versions are in `renv.lock`. [Any other
  software, with its version.]
* **Recorded per run:** each `run_info.json` holds the R version, the
  platform and the versions of the loaded packages for that run.
* **Operating systems the code has run on:** [macOS … / Windows …]
* **Hardware of the reported run:** [processor, memory]
* **Storage:** [size of the data plus the outputs]
* **Run time:** [wall-clock time of a full run on that hardware; the longest
  scripts listed separately]. `run_started` and `run_finished` in each
  `run_info.json` give the time per script.
* **Randomness:** [where seeds are set / none]

---

## 5. Description of Programs

`R/run_all.R` runs every numbered script in order, each in a fresh R process.

| Script | What it does | Reads | Writes |
|---|---|---|---|
| `R/00_setup.R` | Paths, shared functions from `R/lib/`, run record. Sourced by every script. | — | — |
| `R/[NN_name].R` | | | `output/[name]/` |

---

## 6. Instructions to Replicators

1. Obtain the files in §3 that are not provided (see §2.3 and §8) and place
   them under `<data root>/<project-id>/` in the layout §3 shows.
2. Set `RESEARCH_DATA_ROOT` to `<data root>` (see `.Renviron.example`).
3. Install the recorded package versions: `Rscript -e "renv::restore()"`.
4. From the project root, run `Rscript R/run_all.R`.
5. [Any manual step, and why it cannot be scripted.]

Expected result: the files listed in §7 are recreated under `output/`.
[Known differences between platforms or software versions, if any.]

**The run log.** When the package is assembled, the full run is repeated from
a clean copy and its console output is saved as the master run log. That log
is read from beginning to end before it is shared: a script that reads
individual records can print them, and no automatic check looks inside a
log. During the project, logs are not tracked by Git; the tracked evidence of
each run is its `run_info.json`.

---

## 7. Output Map

Every table, every figure and every number quoted in the text, with the
script that produces it and the file it is read from. A number in the
manuscript that has no row here is not ready to be reported.

| Exhibit or number | Where in the manuscript | Script | Output file | Where in the file | Note |
|---|---|---|---|---|---|
| Table 1 | [section] | `R/[NN_name].R` | `output/[name]/[file]` | [whole file / rows, columns] | |
| Figure 1 | | | | | |
| "[number as quoted]" | [section, paragraph] | | | [row, column] | [`post_result_`, if so] |

---

## 8. Restricted or Confidential Data

Fill in when any source in §2.3 cannot be redistributed. Otherwise write "Not
applicable".

* **Which data:** [source names]
* **Why it cannot be shared:** [provider's terms, law, confidentiality]
* **What can be reproduced without it:** [the rows of §7 that run on the
  provided data alone, and the rows that do not]
* **How another researcher obtains it:** [provider, application procedure,
  contact address, eligibility conditions]
* **Cost and time of access:** [fee; typical waiting time]
* **Preservation:** [where the restricted files and the code are kept, by
  whom, and until when; the AEA policy asks for at least five years after
  publication]
* **Access for verification:** [whether a private copy can be given to a
  journal's data editor or a third-party replicator, and on what conditions]

Access that depends on asking the authors is generally not accepted as an
access procedure.

---

## 9. Data Citations

Every source in §2.3, cited in full here and in the reference list of the
manuscript.

* [Key] — [Author or institution (year). Title. Distributor. Version. URL or
  DOI. Date accessed.]
