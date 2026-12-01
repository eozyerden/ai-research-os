---
citekey: {{citekey}}
title: "{{title | replace('"', "'")}}"
authors: "{{authors}}"
year: {{date | format("YYYY")}}
venue: "{{publicationTitle or repository or publisher or institution}}"
doi: "{{DOI}}"
zotero: {{desktopURI}}
tags: [literature{% for t in tags %}, "{{t.tag | replace(" ", "-")}}"{% endfor %}]
status: reading
---

# {{title}}

**{{authors}} ({{date | format("YYYY")}})** · {{publicationTitle or repository or publisher or institution}} · [Zotero]({{desktopURI}}){% if pdfZoteroLink %} · {{pdfZoteroLink}}{% endif %}

## Summary (mine, from memory)
{% persist "summary" %}{% if isFirstImport %}
- **Claim:** 
- **Method:** 
- **Result:** 
{% endif %}{% endpersist %}

## Relevance to our paper
{% persist "relevance" %}{% if isFirstImport %}
- **Feeds:** <!-- hashtags from READING_CODES.md -->
- **How:** 
{% endif %}{% endpersist %}

## My notes and questions
{% persist "mynotes" %}{% if isFirstImport %}
- 
{% endif %}{% endpersist %}

## Abstract
{{abstractNote}}

{%- set colorMeaning = {
  "#2ea8e5": "Relevance to our paper (blue)",
  "#ffd400": "Findings and numbers (yellow)",
  "#5fb236": "Method and definitions (green)",
  "#ff6666": "Limitations and disagreements (red)"
} -%}
{%- set order = ["#2ea8e5", "#ffd400", "#5fb236", "#ff6666"] -%}
{%- set annots = annotations -%}
{%- if annots.length > 0 %}

## Highlights (from Zotero, refreshed {{importDate | format("YYYY-MM-DD")}})
{%- for hex in order -%}
{%- set group = annots | filterby("color", "startswith", hex) -%}
{%- if group.length > 0 %}

### {{colorMeaning[hex]}}
{%- for a in group %}

> [!quote] p. {{a.pageLabel}} · [open]({{a.desktopURI}})
{%- if a.annotatedText %}
> {{a.annotatedText | replace("\n", " ")}}
{%- endif %}
{%- if a.imageRelativePath %}
> ![[{{a.imageRelativePath}}]]
{%- endif %}
{%- if a.ocrText %}
> {{a.ocrText | replace("\n", " ")}}
{%- endif %}
{%- if a.comment %}
> **Me:** {{a.comment}}
{%- endif %}
{%- endfor -%}
{%- endif -%}
{%- endfor -%}
{%- set rest = [] -%}
{%- for a in annots -%}{%- if a.color not in order -%}{%- set rest = (rest.push(a), rest) -%}{%- endif -%}{%- endfor -%}
{%- if rest.length > 0 %}

### Other colours (unsorted)
{%- for a in rest %}

> [!quote] p. {{a.pageLabel}} · [open]({{a.desktopURI}})
{%- if a.annotatedText %}
> {{a.annotatedText | replace("\n", " ")}}
{%- endif %}
{%- if a.imageRelativePath %}
> ![[{{a.imageRelativePath}}]]
{%- endif %}
{%- if a.comment %}
> **Me:** {{a.comment}}
{%- endif %}
{%- endfor -%}
{%- endif -%}
{%- endif %}
