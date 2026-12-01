# AI Usage Record

`LOG.md` in this folder records consequential AI involvement in the project,
so that the question "what did AI do here, and who checked it?" can be
answered without chat transcripts.

## Two separate things

**The internal record (this folder).** Kept for the researcher and
co-authors. It names tools and models, because the record is useless without
them. It stays in the private working repository.

**What appears in public.** Decided per project and recorded in `PROJECT.md`
§6:

* The paper carries the AI-use statement its outlet requires. Draft it in
  `LOG.md` early and agree it with co-authors before submission.
* A public replication package is built as a separate repository. Whether it
  names tools is the researcher's choice; this folder is not copied into it
  either way.

Keeping tool names out of public material is compatible with this record.
Having no record at all is not: a journal or co-author can ask what was done,
and the answer has to come from somewhere.

## What gets a row

Work whose result enters the paper or shapes a decision: analysis code,
data construction, a review that changed something, drafted or edited
manuscript text, literature synthesis. Routine technical work (formatting,
file organization, small fixes) does not need a row.

The agent that did the work adds the row at the end of the session. If
commit messages carry no AI attribution, this log is the only record, so do
not skip it.
