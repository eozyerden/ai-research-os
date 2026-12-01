# Literature

## The human evidence gate

A paper counts as trusted evidence in this project only after the researcher
has read it and written a note on it. AI-found references and AI-written
summaries of unread papers are leads, not evidence.

| Folder | Holds | Trusted? |
|---|---|---|
| `discovery/` | Candidate papers, search logs, AI-assisted discovery output, screening lists. | No |
| `trusted/` | One note per paper the researcher has read, named `<citekey>.md`. | Yes, when the note says `status: read` |
| `synthesis/` | Comparisons, summaries and literature-review drafts built from `trusted/` only. | As good as the notes they cite |

The gate is the `status` field at the top of each note:

* `status: reading` — imported from Zotero, not finished. Provisional.
* `status: read` — the researcher has read the paper and written the summary
  from memory. Trusted.

The researcher changes `reading` to `read`. An AI agent never does.

An agent does not invent citations and does not treat model memory as
bibliographic evidence. A reference it cannot point to in `trusted/` is a
lead to be checked, and is presented as one.

When an agent writes a synthesis, or manuscript text that cites a paper, it
cites notes by citekey, keeps the researcher's own words apart from its
inferences, and marks every claim that should be checked against the original
paper.

## From Zotero to a note

Zotero holds the library, the PDFs and the highlights. Notes are exported
from Zotero as Markdown, one file per paper.

`zotero-note-template.md` in this folder is an export template for the
Zotero Integration plugin of Obsidian. To use it, open this `literature/`
folder as an Obsidian vault and point the plugin at the template, with
`trusted/{{citekey}}.md` as the output path. Any other export route works as
long as each note carries the `citekey` and `status` fields.

The template keeps three sections across re-imports (summary, relevance, own
notes); everything else is refreshed from Zotero each time. Write only in
those three sections.

## Reading codes

`READING_CODES.md` defines what the highlight colours mean and lists the
project's hashtags. Fill in the hashtags when the paper's structure is known.

## Quoted text

Notes contain passages copied from the papers. That is fine in a private
working repository. Before any part of this repository is made public, leave
`literature/trusted/` out or strip the highlights.
