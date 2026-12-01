# Decision Register

One row per consequential decision. This is the index; the reasoning lives in
the document named in the last column (a plan, a design note, or a separate
decision record written from `.research-os/templates/DECISION_TEMPLATE.md`).

* **ID** — `D1`, `D2`, … in the order the questions arose. IDs are never
  reused.
* **Status** — `OPEN`, `DECIDED`, `SUPERSEDED` (name the ID that replaces it).
* **Timing** — `before results` if the decision was fixed before any outcome
  it concerns had been looked at, `after results` otherwise. Do not leave
  this blank for a decision about design, sample, variables or inference.

Change a row when its status changes; do not add a second row for the same
decision.

| ID | Date decided | Decision | Status | Timing | Reasoning in |
|---|---|---|---|---|---|
| D1 | [YYYY-MM-DD] | [What was decided, in one sentence] | [OPEN / DECIDED / SUPERSEDED] | [before results / after results / n.a.] | [`plans/...` §] |
