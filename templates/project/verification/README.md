# Verification

Read this before reviewing or verifying anything in this project, and before
asking another agent to do so.

## Order of preference

Generating an output and verifying it are separate tasks. Prefer, in order:

1. deterministic computational checks (`check()` in the script, recorded in
   `run_info.json`);
2. independent implementation;
3. independent AI review (fresh context or a different model);
4. researcher scientific review.

Verification effort rises with the scientific importance of the claim. The
producer of an output is never the sole authority that it is correct.

## Folders

| Folder | Holds |
|---|---|
| `technical/` | Checks of code and numbers. |
| `methods/` | Reviews of design and inference. |
| `independent/` | Reviews or re-implementations by another model, another agent or another person. |

## A review leaves a file

One file per review, named `YYYY-MM-DD-short-name.md`, written from
`.research-os/templates/REVIEW_TEMPLATE.md` and saved in the folder that fits.
`STATE.md` §6 lists which checks are done and which are pending.

A review is evidence for the researcher to weigh, not a decision. Material
disagreements between a review and the original work are recorded, not
resolved silently.

## Conduct of an independent review

* Do not assume the original is correct.
* Inspect sources and outputs directly, not a summary of them.
* Reproduce important numbers yourself where practical.
* Separate code correctness from scientific validity.
* Do not modify the work under review. A critic or verifier agent is
  read-only on it unless the researcher authorizes fixes.
* The AI data access level (`AGENTS.md` §5) applies to a reviewer exactly as
  it applies to the producer.
